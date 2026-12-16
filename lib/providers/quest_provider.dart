import 'package:flutter/foundation.dart';
import 'package:intl/intl.dart';
import 'package:sqflite/sqflite.dart';

import '../database/database_helper.dart';
import '../models/quest.dart';
import '../services/seed_data.dart';

class QuestProvider extends ChangeNotifier {
  static const String _questXpKey = 'quest_xp_total';

  List<Quest> _quests = [];
  int _totalQuestPoints = 0;
  bool _isLoading = false;
  String? _error;

  List<Quest> get quests => List.unmodifiable(_quests);
  int get totalQuestPoints => _totalQuestPoints;
  bool get isLoading => _isLoading;
  String? get error => _error;

  List<Quest> get dailyQuests =>
      _quests.where((q) => q.category == 'daily').toList();

  List<Quest> get weeklyQuests =>
      _quests.where((q) => q.category == 'weekly').toList();

  List<Quest> get ramadanQuests =>
      _quests.where((q) => q.category == 'ramadan').toList();

  List<Quest> get completedQuests =>
      _quests.where((q) => q.isCompleted).toList();

  String _currentDayKey(DateTime now) => DateFormat('yyyy-MM-dd').format(now);

  DateTime _currentWeekStart(DateTime now) {
    final normalized = DateTime(now.year, now.month, now.day);
    return normalized.subtract(Duration(days: normalized.weekday - 1));
  }

  String _currentWeekKey(DateTime now) {
    final start = _currentWeekStart(now);
    return DateFormat('yyyy-MM-dd').format(start);
  }

  Future<void> loadQuests() async {
    _isLoading = true;
    _error = null;
    notifyListeners();

    try {
      await _syncInternal();
    } catch (e) {
      _error = 'Gagal memuat quest: $e';
    } finally {
      _isLoading = false;
      notifyListeners();
    }
  }

  /// Recalculates all quest progresses from real SQLite user activity.
  /// Returns quests that newly transitioned to completed during this sync.
  Future<List<Quest>> syncQuestProgress() async {
    try {
      final newlyCompleted = await _syncInternal();
      notifyListeners();
      return newlyCompleted;
    } catch (e) {
      _error = 'Gagal memperbarui progres quest: $e';
      notifyListeners();
      return const [];
    }
  }

  Future<List<Quest>> _syncInternal() async {
    final db = await DatabaseHelper.instance.database;
    final now = DateTime.now();
    final dayKey = _currentDayKey(now);
    final weekStart = _currentWeekStart(now);
    final weekKey = _currentWeekKey(now);

    final xpRows = await db.query(
      'app_settings',
      where: 'key = ?',
      whereArgs: [_questXpKey],
      limit: 1,
    );
    var questXpTotal = xpRows.isNotEmpty
        ? int.tryParse(xpRows.first['value'] as String) ?? 0
        : 0;

    final defaults = SeedData.defaultQuests(dayKey: dayKey, weekKey: weekKey);
    final existingRows = await db.query('quests');
    final existingByCode = <String, Quest>{
      for (final row in existingRows)
        row['code'] as String: Quest.fromMap(row),
    };

    for (final template in defaults) {
      final current = existingByCode[template.code];
      if (current == null) {
        await db.insert('quests', template.toMap());
      } else if ((template.category == 'daily' ||
              template.category == 'weekly') &&
          current.resetKey != template.resetKey) {
        await db.update(
          'quests',
          {
            'progress': 0,
            'status': 'active',
            'completed_at': null,
            'reset_key': template.resetKey,
            'reward_claimed': 0,
          },
          where: 'code = ?',
          whereArgs: [template.code],
        );
      }
    }

    // Gather real counts from SQLite
    final progressMap = await _computeProgressMap(
      db,
      dayKey: dayKey,
      weekStartIso: DateFormat('yyyy-MM-dd').format(weekStart),
    );

    final refreshedRows = await db.query('quests', orderBy: 'id ASC');
    final allQuests = refreshedRows.map(Quest.fromMap).toList();
    final newlyCompleted = <Quest>[];

    // First pass: update non-master quests
    var completedMainRamadanCount = 0;
    for (final quest in allQuests) {
      if (quest.code == 'ramadan_master') continue;

      final rawProgress = progressMap[quest.code] ?? 0;
      final clampedProgress = rawProgress.clamp(0, quest.target);
      final isNowCompleted = clampedProgress >= quest.target;

      if (quest.category == 'ramadan' && isNowCompleted) {
        completedMainRamadanCount++;
      }

      final nextStatus = isNowCompleted ? 'completed' : 'active';
      final nextCompletedAt = isNowCompleted
          ? (quest.completedAt ?? now.toIso8601String())
          : null;

      var nextClaimed = quest.rewardClaimed;
      if (isNowCompleted && !quest.rewardClaimed) {
        questXpTotal += quest.rewardPoints;
        nextClaimed = true;
        newlyCompleted.add(
          quest.copyWith(
            progress: clampedProgress,
            status: nextStatus,
            completedAt: nextCompletedAt,
            rewardClaimed: true,
          ),
        );
      }

      if (clampedProgress != quest.progress ||
          nextStatus != quest.status ||
          nextClaimed != quest.rewardClaimed) {
        await db.update(
          'quests',
          {
            'progress': clampedProgress,
            'status': nextStatus,
            'completed_at': nextCompletedAt,
            'reward_claimed': nextClaimed ? 1 : 0,
          },
          where: 'code = ?',
          whereArgs: [quest.code],
        );
      }
    }

    // Second pass: update ramadan_master based on the 4 main Ramadan challenges
    for (final quest in allQuests) {
      if (quest.code != 'ramadan_master') continue;

      final clamped = completedMainRamadanCount.clamp(0, quest.target);
      final isNowCompleted = clamped >= quest.target;
      final nextStatus = isNowCompleted
          ? 'completed'
          : (clamped > 0 ? 'active' : 'locked');
      final nextCompletedAt = isNowCompleted
          ? (quest.completedAt ?? now.toIso8601String())
          : null;

      var nextClaimed = quest.rewardClaimed;
      if (isNowCompleted && !quest.rewardClaimed) {
        questXpTotal += quest.rewardPoints;
        nextClaimed = true;
        newlyCompleted.add(
          quest.copyWith(
            progress: clamped,
            status: nextStatus,
            completedAt: nextCompletedAt,
            rewardClaimed: true,
          ),
        );
      }

      if (clamped != quest.progress ||
          nextStatus != quest.status ||
          nextClaimed != quest.rewardClaimed) {
        await db.update(
          'quests',
          {
            'progress': clamped,
            'status': nextStatus,
            'completed_at': nextCompletedAt,
            'reward_claimed': nextClaimed ? 1 : 0,
          },
          where: 'code = ?',
          whereArgs: [quest.code],
        );
      }
    }

    await db.insert(
      'app_settings',
      {
        'key': _questXpKey,
        'value': '$questXpTotal',
      },
      conflictAlgorithm: ConflictAlgorithm.replace,
    );

    final finalRows = await db.query('quests', orderBy: 'id ASC');
    _quests = finalRows.map(Quest.fromMap).toList();
    _totalQuestPoints = questXpTotal;
    return newlyCompleted;
  }

  Future<Map<String, int>> _computeProgressMap(
    Database db, {
    required String dayKey,
    required String weekStartIso,
  }) async {
    Future<int> scalarCount(String sql, [List<Object?>? args]) async {
      final res = await db.rawQuery(sql, args);
      if (res.isEmpty) return 0;
      return (res.first.values.first as num?)?.toInt() ?? 0;
    }

    return {
      'daily_try_takjil': await scalarCount(
        'SELECT COUNT(*) FROM takjil_progress WHERE substr(tried_at, 1, 10) = ?',
        [dayKey],
      ),
      'daily_plan_sahur': await scalarCount(
        "SELECT COUNT(*) FROM user_activity_log WHERE event_type = 'add_sahur_plan' AND substr(event_date, 1, 10) = ?",
        [dayKey],
      ),
      'daily_plan_iftar': await scalarCount(
        "SELECT COUNT(*) FROM user_activity_log WHERE event_type = 'add_iftar_plan' AND substr(event_date, 1, 10) = ?",
        [dayKey],
      ),
      'daily_try_food': await scalarCount(
        'SELECT COUNT(*) FROM food_progress WHERE substr(tried_at, 1, 10) = ?',
        [dayKey],
      ),
      'daily_favorite': await scalarCount(
        'SELECT COUNT(*) FROM favorites WHERE substr(created_at, 1, 10) = ?',
        [dayKey],
      ),
      'weekly_takjil_5': await scalarCount(
        'SELECT COUNT(*) FROM takjil_progress WHERE substr(tried_at, 1, 10) >= ?',
        [weekStartIso],
      ),
      'weekly_plan_3': await scalarCount(
        "SELECT COUNT(*) FROM user_activity_log WHERE event_type IN ('add_sahur_plan', 'add_iftar_plan') AND substr(event_date, 1, 10) >= ?",
        [weekStartIso],
      ),
      'weekly_sahur_3': await scalarCount(
        "SELECT COUNT(DISTINCT fp.food_id) FROM food_progress fp INNER JOIN foods f ON f.id = fp.food_id WHERE f.category = 'sahur' AND substr(fp.tried_at, 1, 10) >= ?",
        [weekStartIso],
      ),
      'weekly_iftar_3': await scalarCount(
        "SELECT COUNT(DISTINCT fp.food_id) FROM food_progress fp INNER JOIN foods f ON f.id = fp.food_id WHERE f.category = 'iftar' AND substr(fp.tried_at, 1, 10) >= ?",
        [weekStartIso],
      ),
      'weekly_discover_5': await scalarCount(
        "SELECT COUNT(DISTINCT ref_id) FROM user_activity_log WHERE event_type = 'view_food' AND substr(event_date, 1, 10) >= ?",
        [weekStartIso],
      ),
      'ramadan_takjil_10': await scalarCount(
        'SELECT COUNT(*) FROM takjil_progress',
      ),
      'ramadan_sahur_10': await scalarCount(
        "SELECT COUNT(DISTINCT fp.food_id) FROM food_progress fp INNER JOIN foods f ON f.id = fp.food_id WHERE f.category = 'sahur'",
      ),
      'ramadan_iftar_10': await scalarCount(
        "SELECT COUNT(DISTINCT fp.food_id) FROM food_progress fp INNER JOIN foods f ON f.id = fp.food_id WHERE f.category = 'iftar'",
      ),
      'ramadan_food_20': await scalarCount(
        'SELECT COUNT(*) FROM food_progress',
      ),
    };
  }
}
