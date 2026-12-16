
import 'package:flutter/material.dart';

import '../database/database_helper.dart';
import '../models/food.dart';

class FavoriteProvider extends ChangeNotifier {
  List<Food> _favoriteFoods = [];

  bool _isLoading = false;
  String? _error;

  List<Food> get favoriteFoods => _favoriteFoods;

  bool get isLoading => _isLoading;

  String? get error => _error;

  int get totalFavorites => _favoriteFoods.length;

  bool isFavorite(int? foodId) {
    if (foodId == null) return false;

    return _favoriteFoods.any((food) => food.id == foodId);
  }

  Future<void> loadFavorites() async {
    _isLoading = true;
    _error = null;
    notifyListeners();

    try {
      final db = await DatabaseHelper.instance.database;

      final result = await db.rawQuery('''
        SELECT foods.*
        FROM foods
        INNER JOIN favorites
          ON favorites.food_id = foods.id
        WHERE favorites.food_id IS NOT NULL
        ORDER BY favorites.created_at DESC
      ''');

      _favoriteFoods = result
          .map((item) => Food.fromMap(item))
          .toList();
    } catch (e) {
      _error = 'Gagal memuat menu favorit: $e';
    } finally {
      _isLoading = false;
      notifyListeners();
    }
  }

  Future<bool> toggleFavorite(int foodId) async {
    try {
      final db = await DatabaseHelper.instance.database;

      final existing = await db.query(
        'favorites',
        where: 'food_id = ?',
        whereArgs: [foodId],
        limit: 1,
      );

      if (existing.isNotEmpty) {
        await db.delete(
          'favorites',
          where: 'food_id = ?',
          whereArgs: [foodId],
        );

        await loadFavorites();
        return false;
      } else {
        await db.insert('favorites', {
          'food_id': foodId,
          'takjil_id': null,
          'created_at': DateTime.now().toIso8601String(),
        });

        await loadFavorites();
        return true;
      }
    } catch (e) {
      _error = 'Gagal memperbarui favorit: $e';
      notifyListeners();
      return isFavorite(foodId);
    }
  }

  Future<void> removeFavorite(int foodId) async {
    try {
      final db = await DatabaseHelper.instance.database;

      await db.delete(
        'favorites',
        where: 'food_id = ?',
        whereArgs: [foodId],
      );

      await loadFavorites();
    } catch (e) {
      _error = 'Gagal menghapus favorit: $e';
      notifyListeners();
    }
  }
}
