import 'package:flutter/material.dart';

import '../database/database_helper.dart';
import '../models/food.dart';
import '../models/takjil.dart';
import '../models/meal_plan.dart';

class AppProvider extends ChangeNotifier {
  final DatabaseHelper _databaseHelper = DatabaseHelper.instance;

  List<Food> _foods = [];
  List<Takjil> _takjils = [];
  List<MealPlan> _mealPlans = [];

  bool _isLoading = false;
  String? _errorMessage;

  List<Food> get foods => _foods;
  List<Takjil> get takjils => _takjils;
  List<MealPlan> get mealPlans => _mealPlans;

  bool get isLoading => _isLoading;
  String? get errorMessage => _errorMessage;

  List<Food> get sahurFoods =>
      _foods.where((food) => food.category == 'sahur').toList();

  List<Food> get iftarFoods =>
      _foods.where((food) => food.category == 'iftar').toList();

  // Memuat seluruh data awal aplikasi.
  Future<void> loadData() async {
    _isLoading = true;
    _errorMessage = null;
    notifyListeners();

    try {
      final db = await _databaseHelper.database;

      final foodData = await db.query('foods', orderBy: 'name ASC');
      final takjilData = await db.query('takjils', orderBy: 'name ASC');
      final mealPlanData = await db.query(
        'meal_plans',
        orderBy: 'meal_date ASC',
      );

      _foods = foodData.map((item) => Food.fromMap(item)).toList();
      _takjils = takjilData.map((item) => Takjil.fromMap(item)).toList();
      _mealPlans = mealPlanData.map((item) => MealPlan.fromMap(item)).toList();
    } catch (e) {
      _errorMessage = 'Gagal memuat data: $e';
    } finally {
      _isLoading = false;
      notifyListeners();
    }
  }

  // Menambahkan jadwal makan.
  Future<bool> addMealPlan(MealPlan mealPlan) async {
    try {
      final db = await _databaseHelper.database;

      await db.insert('meal_plans', mealPlan.toMap());

      await loadMealPlans();
      return true;
    } catch (e) {
      _errorMessage = 'Gagal menambahkan jadwal: $e';
      notifyListeners();
      return false;
    }
  }

  // Mengubah jadwal makan.
  Future<bool> updateMealPlan(MealPlan mealPlan) async {
    if (mealPlan.id == null) return false;

    try {
      final db = await _databaseHelper.database;

      final result = await db.update(
        'meal_plans',
        mealPlan.toMap(),
        where: 'id = ?',
        whereArgs: [mealPlan.id],
      );

      await loadMealPlans();
      return result > 0;
    } catch (e) {
      _errorMessage = 'Gagal mengubah jadwal: $e';
      notifyListeners();
      return false;
    }
  }

  // Menghapus jadwal makan.
  Future<bool> deleteMealPlan(int id) async {
    try {
      final db = await _databaseHelper.database;

      final result = await db.delete(
        'meal_plans',
        where: 'id = ?',
        whereArgs: [id],
      );

      await loadMealPlans();
      return result > 0;
    } catch (e) {
      _errorMessage = 'Gagal menghapus jadwal: $e';
      notifyListeners();
      return false;
    }
  }

  // Memuat ulang jadwal makan.
  Future<void> loadMealPlans() async {
    try {
      final db = await _databaseHelper.database;

      final data = await db.query('meal_plans', orderBy: 'meal_date ASC');

      _mealPlans = data.map((item) => MealPlan.fromMap(item)).toList();
      notifyListeners();
    } catch (e) {
      _errorMessage = 'Gagal memuat jadwal: $e';
      notifyListeners();
    }
  }

  // Mengambil jadwal berdasarkan tanggal.
  List<MealPlan> getMealPlansByDate(String date) {
    return _mealPlans.where((plan) => plan.mealDate == date).toList();
  }

  // Mengambil data makanan berdasarkan ID.
  Food? getFoodById(int? id) {
    if (id == null) return null;

    try {
      return _foods.firstWhere((food) => food.id == id);
    } catch (_) {
      return null;
    }
  }
}
