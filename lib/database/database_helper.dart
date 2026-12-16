import 'package:path/path.dart';
import 'package:sqflite/sqflite.dart';

import '../services/seed_data.dart';

class DatabaseHelper {
  DatabaseHelper._();

  static final DatabaseHelper instance = DatabaseHelper._();

  static Database? _database;

  Future<Database> get database async {
    if (_database != null) return _database!;

    _database = await _initDatabase();
    return _database!;
  }

  Future<Database> _initDatabase() async {
    final dbPath = await getDatabasesPath();
    final path = join(dbPath, 'ifthar.db');

    return openDatabase(
      path,
      version: 3,
      onConfigure: (db) async {
        await db.execute('PRAGMA foreign_keys = ON');
      },
      onCreate: _createDatabase,
      onUpgrade: _upgradeDatabase,
    );
  }

  // Migrasi database lama secara aman tanpa menghapus data pengguna.
  Future<void> _upgradeDatabase(
    Database db,
    int oldVersion,
    int newVersion,
  ) async {
    if (oldVersion < 2) {
      await _createFavoritesTable(db);
    }
    if (oldVersion < 3) {
      await _migrateToV3(db);
    }
  }

  Future<void> _migrateToV3(Database db) async {
    final tableInfo = await db.rawQuery('PRAGMA table_info(foods)');
    final existingColumns =
        tableInfo.map((row) => row['name'] as String).toSet();

    Future<void> addColumnIfMissing(String name, String definition) async {
      if (!existingColumns.contains(name)) {
        await db.execute('ALTER TABLE foods ADD COLUMN $name $definition');
      }
    }

    await addColumnIfMissing(
      'difficulty',
      "TEXT NOT NULL DEFAULT 'Mudah'",
    );
    await addColumnIfMissing(
      'servings',
      'INTEGER NOT NULL DEFAULT 2',
    );
    await addColumnIfMissing(
      'estimated_cost',
      "TEXT NOT NULL DEFAULT 'Rp15.000 - Rp25.000'",
    );
    await addColumnIfMissing(
      'cooking_tips',
      "TEXT NOT NULL DEFAULT ''",
    );
    await addColumnIfMissing(
      'storage_info',
      "TEXT NOT NULL DEFAULT ''",
    );
    await addColumnIfMissing(
      'tags',
      "TEXT NOT NULL DEFAULT ''",
    );

    await _createV3Tables(db);
    await _syncSeedCatalog(db);
  }

  Future<void> _createFavoritesTable(Database db) async {
    await db.execute('''
      CREATE TABLE IF NOT EXISTS favorites (
        id INTEGER PRIMARY KEY AUTOINCREMENT,
        food_id INTEGER,
        takjil_id INTEGER,
        created_at TEXT NOT NULL,
        FOREIGN KEY (food_id) REFERENCES foods(id)
          ON DELETE CASCADE,
        FOREIGN KEY (takjil_id) REFERENCES takjils(id)
          ON DELETE CASCADE,
        CHECK (
          (food_id IS NOT NULL AND takjil_id IS NULL)
          OR
          (food_id IS NULL AND takjil_id IS NOT NULL)
        )
      )
    ''');

    await db.execute('''
      CREATE UNIQUE INDEX IF NOT EXISTS unique_favorite_food
      ON favorites(food_id)
      WHERE food_id IS NOT NULL
    ''');

    await db.execute('''
      CREATE UNIQUE INDEX IF NOT EXISTS unique_favorite_takjil
      ON favorites(takjil_id)
      WHERE takjil_id IS NOT NULL
    ''');
  }

  Future<void> _createV3Tables(Database db) async {
    await db.execute('''
      CREATE TABLE IF NOT EXISTS food_progress (
        id INTEGER PRIMARY KEY AUTOINCREMENT,
        food_id INTEGER NOT NULL UNIQUE,
        tried_at TEXT NOT NULL,
        FOREIGN KEY (food_id) REFERENCES foods(id)
          ON DELETE CASCADE
      )
    ''');

    await db.execute('''
      CREATE TABLE IF NOT EXISTS app_settings (
        key TEXT PRIMARY KEY,
        value TEXT NOT NULL
      )
    ''');

    await db.execute('''
      CREATE TABLE IF NOT EXISTS quests (
        id INTEGER PRIMARY KEY AUTOINCREMENT,
        code TEXT NOT NULL UNIQUE,
        title TEXT NOT NULL,
        description TEXT NOT NULL,
        category TEXT NOT NULL,
        target INTEGER NOT NULL,
        progress INTEGER NOT NULL DEFAULT 0,
        reward_points INTEGER NOT NULL DEFAULT 10,
        status TEXT NOT NULL DEFAULT 'active',
        completed_at TEXT,
        reset_key TEXT NOT NULL DEFAULT '',
        reward_claimed INTEGER NOT NULL DEFAULT 0
      )
    ''');

    await db.execute('''
      CREATE TABLE IF NOT EXISTS user_activity_log (
        id INTEGER PRIMARY KEY AUTOINCREMENT,
        event_type TEXT NOT NULL,
        ref_id INTEGER,
        meta TEXT NOT NULL DEFAULT '',
        event_date TEXT NOT NULL
      )
    ''');
  }

  Future<void> _createDatabase(Database db, int version) async {
    await db.execute('''
      CREATE TABLE foods (
        id INTEGER PRIMARY KEY AUTOINCREMENT,
        name TEXT NOT NULL,
        category TEXT NOT NULL CHECK(category IN ('sahur', 'iftar')),
        description TEXT NOT NULL,
        ingredients TEXT NOT NULL,
        steps TEXT NOT NULL,
        prep_time INTEGER NOT NULL DEFAULT 0,
        image TEXT NOT NULL DEFAULT '',
        difficulty TEXT NOT NULL DEFAULT 'Mudah',
        servings INTEGER NOT NULL DEFAULT 2,
        estimated_cost TEXT NOT NULL DEFAULT 'Rp15.000 - Rp25.000',
        cooking_tips TEXT NOT NULL DEFAULT '',
        storage_info TEXT NOT NULL DEFAULT '',
        tags TEXT NOT NULL DEFAULT ''
      )
    ''');

    await db.execute('''
      CREATE TABLE meal_plans (
        id INTEGER PRIMARY KEY AUTOINCREMENT,
        food_id INTEGER,
        meal_date TEXT NOT NULL,
        meal_type TEXT NOT NULL CHECK(meal_type IN ('sahur', 'iftar')),
        notes TEXT NOT NULL DEFAULT '',
        FOREIGN KEY (food_id) REFERENCES foods(id)
          ON DELETE SET NULL
      )
    ''');

    await db.execute('''
      CREATE TABLE takjils (
        id INTEGER PRIMARY KEY AUTOINCREMENT,
        name TEXT NOT NULL,
        description TEXT NOT NULL,
        category TEXT NOT NULL,
        image TEXT NOT NULL DEFAULT '',
        points INTEGER NOT NULL DEFAULT 10
      )
    ''');

    await db.execute('''
      CREATE TABLE takjil_progress (
        id INTEGER PRIMARY KEY AUTOINCREMENT,
        takjil_id INTEGER NOT NULL UNIQUE,
        tried_at TEXT NOT NULL,
        rating INTEGER,
        notes TEXT NOT NULL DEFAULT '',
        points_awarded INTEGER NOT NULL DEFAULT 10,
        FOREIGN KEY (takjil_id) REFERENCES takjils(id)
          ON DELETE CASCADE,
        CHECK(rating IS NULL OR (rating >= 1 AND rating <= 5))
      )
    ''');

    await _createFavoritesTable(db);

    await db.execute('''
      CREATE TABLE achievements (
        id INTEGER PRIMARY KEY AUTOINCREMENT,
        code TEXT NOT NULL UNIQUE,
        title TEXT NOT NULL,
        description TEXT NOT NULL,
        icon TEXT NOT NULL,
        unlocked_at TEXT
      )
    ''');

    await _createV3Tables(db);
    await _insertInitialData(db);
  }

  Future<void> _insertInitialData(Database db) async {
    final batch = db.batch();

    for (final food in SeedData.allFoods) {
      batch.insert('foods', food);
    }

    for (final takjil in SeedData.takjils) {
      batch.insert('takjils', takjil);
    }

    for (final achievement in SeedData.achievements) {
      batch.insert('achievements', achievement);
    }

    await batch.commit(noResult: true);
  }

  Future<void> _syncSeedCatalog(Database db) async {
    final existingFoods = await db.query('foods', columns: ['id', 'name']);
    final foodByName = <String, int>{
      for (final row in existingFoods) row['name'] as String: row['id'] as int,
    };

    final existingTakjils = await db.query('takjils', columns: ['id', 'name']);
    final takjilByName = <String, int>{
      for (final row in existingTakjils)
        row['name'] as String: row['id'] as int,
    };

    final batch = db.batch();

    for (final food in SeedData.allFoods) {
      final name = food['name'] as String;
      final existingId = foodByName[name];
      if (existingId != null) {
        batch.update(
          'foods',
          food,
          where: 'id = ?',
          whereArgs: [existingId],
        );
      } else {
        batch.insert('foods', food);
      }
    }

    for (final takjil in SeedData.takjils) {
      final name = takjil['name'] as String;
      final existingId = takjilByName[name];
      if (existingId != null) {
        batch.update(
          'takjils',
          takjil,
          where: 'id = ?',
          whereArgs: [existingId],
        );
      } else {
        batch.insert('takjils', takjil);
      }
    }

    for (final achievement in SeedData.achievements) {
      batch.insert(
        'achievements',
        achievement,
        conflictAlgorithm: ConflictAlgorithm.ignore,
      );
    }

    await batch.commit(noResult: true);
  }

  Future<void> close() async {
    final db = await database;
    await db.close();
    _database = null;
  }
}
