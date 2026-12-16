import 'package:flutter/foundation.dart';

import '../database/database_helper.dart';
import '../models/food.dart';

class FoodProvider extends ChangeNotifier {
  List<Food> _foods = [];
  Set<int> _triedFoodIds = {};
  Map<String, int> _categoryViewCounts = {};
  bool _isLoading = false;
  String? _error;

  List<Food> get foods => List.unmodifiable(_foods);
  Set<int> get triedFoodIds => Set.unmodifiable(_triedFoodIds);
  bool get isLoading => _isLoading;
  String? get error => _error;

  List<Food> get sahurFoods =>
      _foods.where((food) => food.category == 'sahur').toList();

  List<Food> get iftarFoods =>
      _foods.where((food) => food.category == 'iftar').toList();

  bool isTried(int? foodId) =>
      foodId != null && _triedFoodIds.contains(foodId);

  int get totalTriedFoods => _triedFoodIds.length;

  int get triedSahurCount => sahurFoods
      .where((food) => food.id != null && _triedFoodIds.contains(food.id))
      .length;

  int get triedIftarCount => iftarFoods
      .where((food) => food.id != null && _triedFoodIds.contains(food.id))
      .length;

  Future<void> loadFoods() async {
    _isLoading = true;
    _error = null;
    notifyListeners();

    try {
      final db = await DatabaseHelper.instance.database;
      final result = await db.query('foods', orderBy: 'id ASC');
      _foods = result.map((map) => Food.fromMap(map)).toList();

      final progressRows = await db.query('food_progress');
      _triedFoodIds =
          progressRows.map((row) => (row['food_id'] as num).toInt()).toSet();

      final viewRows = await db.query(
        'user_activity_log',
        where: 'event_type = ?',
        whereArgs: ['view_food'],
      );
      final counts = <String, int>{};
      for (final row in viewRows) {
        final meta = (row['meta'] as String?) ?? '';
        if (meta.isNotEmpty) {
          counts[meta] = (counts[meta] ?? 0) + 1;
        }
      }
      _categoryViewCounts = counts;
    } catch (e) {
      _error = 'Gagal memuat data menu: $e';
    } finally {
      _isLoading = false;
      notifyListeners();
    }
  }

  Future<bool> markFoodAsTried(int foodId) async {
    if (_triedFoodIds.contains(foodId)) return false;

    try {
      final db = await DatabaseHelper.instance.database;
      final now = DateTime.now().toIso8601String();
      await db.insert('food_progress', {
        'food_id': foodId,
        'tried_at': now,
      });

      final food = getFoodById(foodId);
      await db.insert('user_activity_log', {
        'event_type': 'try_food',
        'ref_id': foodId,
        'meta': food?.category ?? '',
        'event_date': now,
      });

      _triedFoodIds.add(foodId);
      notifyListeners();
      return true;
    } catch (e) {
      _error = 'Gagal menyimpan progres menu: $e';
      notifyListeners();
      return false;
    }
  }

  Future<void> recordFoodViewed(Food food) async {
    if (food.id == null) return;
    try {
      final db = await DatabaseHelper.instance.database;
      await db.insert('user_activity_log', {
        'event_type': 'view_food',
        'ref_id': food.id,
        'meta': food.category,
        'event_date': DateTime.now().toIso8601String(),
      });
      _categoryViewCounts[food.category] =
          (_categoryViewCounts[food.category] ?? 0) + 1;
    } catch (_) {
      // Non-critical analytics log
    }
  }

  Food? getFoodById(int? id) {
    if (id == null) return null;
    try {
      return _foods.firstWhere((food) => food.id == id);
    } catch (_) {
      return null;
    }
  }

  // Recommendation sections sourced from SQLite data
  List<Food> get dailyRecommendations {
    if (_foods.isEmpty) return const [];
    final now = DateTime.now();
    final dayOfYear = now.difference(DateTime(now.year, 1, 1)).inDays;
    final sahurs = sahurFoods;
    final iftars = iftarFoods;
    final result = <Food>[];
    if (sahurs.isNotEmpty) {
      result.add(sahurs[dayOfYear % sahurs.length]);
      if (sahurs.length > 1) {
        result.add(sahurs[(dayOfYear + 3) % sahurs.length]);
      }
    }
    if (iftars.isNotEmpty) {
      result.add(iftars[dayOfYear % iftars.length]);
      if (iftars.length > 1) {
        result.add(iftars[(dayOfYear + 5) % iftars.length]);
      }
    }
    return result;
  }

  List<Food> get practicalSahurFoods => sahurFoods
      .where((f) => f.hasTag('praktis') || f.prepTime <= 20)
      .toList();

  List<Food> get iftarFavoriteStyleFoods => iftarFoods
      .where((f) => f.hasTag('populer') || f.hasTag('spesial'))
      .toList();

  List<Food> get budgetFriendlyFoods =>
      _foods.where((f) => f.hasTag('hemat')).toList();

  List<Food> get healthyFoods =>
      _foods.where((f) => f.hasTag('sehat')).toList();

  List<Food> get familyFoods =>
      _foods.where((f) => f.hasTag('keluarga')).toList();

  List<Food> get specialRamadanFoods =>
      _foods.where((f) => f.hasTag('spesial')).toList();

  List<Food> get quickCookFoods =>
      _foods.where((f) => f.prepTime <= 20).toList();

  List<Food> get popularFoods =>
      _foods.where((f) => f.hasTag('populer')).toList();

  List<Food> similarFoods(Food food, {int limit = 6}) {
    final targetTags = food.tagList.toSet();
    final candidates = _foods.where((item) => item.id != food.id).toList();
    candidates.sort((a, b) {
      final aScore = (a.category == food.category ? 3 : 0) +
          a.tagList.where(targetTags.contains).length;
      final bScore = (b.category == food.category ? 3 : 0) +
          b.tagList.where(targetTags.contains).length;
      return bScore.compareTo(aScore);
    });
    return candidates.take(limit).toList();
  }

  List<Food> personalizedFoods(List<Food> favoriteFoods, {int limit = 6}) {
    if (_foods.isEmpty) return const [];
    final favCategories = <String, int>{};
    final favTags = <String, int>{};
    for (final fav in favoriteFoods) {
      favCategories[fav.category] = (favCategories[fav.category] ?? 0) + 2;
      for (final tag in fav.tagList) {
        favTags[tag] = (favTags[tag] ?? 0) + 1;
      }
    }

    final candidates = List<Food>.from(_foods);
    candidates.sort((a, b) {
      int score(Food item) {
        var total = 0;
        total += _categoryViewCounts[item.category] ?? 0;
        total += (favCategories[item.category] ?? 0) * 2;
        for (final tag in item.tagList) {
          total += favTags[tag] ?? 0;
        }
        if (item.hasTag('populer')) total += 1;
        return total;
      }

      return score(b).compareTo(score(a));
    });

    return candidates.take(limit).toList();
  }
}
