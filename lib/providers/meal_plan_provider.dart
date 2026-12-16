import 'package:flutter/foundation.dart';

import '../database/database_helper.dart';
import '../models/meal_plan.dart';

class MealPlanProvider extends ChangeNotifier {
  List<MealPlan> _mealPlans = [];
  bool _isLoading = false;
  String? _error;

  List<MealPlan> get mealPlans => List.unmodifiable(_mealPlans);
  bool get isLoading => _isLoading;
  String? get error => _error;

  Future<void> loadMealPlans() async {
    _isLoading = true;
    _error = null;
    notifyListeners();

    try {
      final db = await DatabaseHelper.instance.database;

      final result = await db.query('meal_plans', orderBy: 'meal_date ASC');

      _mealPlans = result.map((map) => MealPlan.fromMap(map)).toList();
    } catch (e) {
      _error = 'Gagal memuat jadwal makan: $e';
    } finally {
      _isLoading = false;
      notifyListeners();
    }
  }

  Future<bool> addMealPlan(MealPlan mealPlan) async {
    try {
      final db = await DatabaseHelper.instance.database;

      final insertedId = await db.insert('meal_plans', mealPlan.toMap());
      await db.insert('user_activity_log', {
        'event_type':
            mealPlan.mealType == 'sahur' ? 'add_sahur_plan' : 'add_iftar_plan',
        'ref_id': insertedId,
        'meta': mealPlan.mealDate,
        'event_date': DateTime.now().toIso8601String(),
      });

      await loadMealPlans();
      return true;
    } catch (e) {
      _error = 'Gagal menambahkan jadwal: $e';
      notifyListeners();
      return false;
    }
  }

  Future<bool> updateMealPlan(MealPlan mealPlan) async {
    if (mealPlan.id == null) return false;

    try {
      final db = await DatabaseHelper.instance.database;

      final affectedRows = await db.update(
        'meal_plans',
        mealPlan.toMap(),
        where: 'id = ?',
        whereArgs: [mealPlan.id],
      );

      await loadMealPlans();
      return affectedRows > 0;
    } catch (e) {
      _error = 'Gagal mengubah jadwal: $e';
      notifyListeners();
      return false;
    }
  }

  Future<bool> deleteMealPlan(int id) async {
    try {
      final db = await DatabaseHelper.instance.database;

      final affectedRows = await db.delete(
        'meal_plans',
        where: 'id = ?',
        whereArgs: [id],
      );

      await loadMealPlans();
      return affectedRows > 0;
    } catch (e) {
      _error = 'Gagal menghapus jadwal: $e';
      notifyListeners();
      return false;
    }
  }

  List<MealPlan> getPlansByDate(String date) {
    return _mealPlans.where((plan) => plan.mealDate == date).toList();
  }

  List<MealPlan> getPlansByType(String type) {
    return _mealPlans.where((plan) => plan.mealType == type).toList();
  }
}
