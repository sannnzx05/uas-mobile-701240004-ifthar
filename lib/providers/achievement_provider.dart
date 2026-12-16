

import 'package:flutter/foundation.dart';

import '../database/database_helper.dart';
import '../models/achievement.dart';

class AchievementProvider extends ChangeNotifier {
  List<Achievement> _achievements = [];
  bool _isLoading = false;
  String? _error;

  List<Achievement> get achievements =>
      List.unmodifiable(_achievements);

  bool get isLoading => _isLoading;
  String? get error => _error;

  List<Achievement> get unlockedAchievements =>
      _achievements.where((item) => item.unlockedAt != null).toList();

  List<Achievement> get lockedAchievements =>
      _achievements.where((item) => item.unlockedAt == null).toList();

  Future<void> loadAchievements() async {
    _isLoading = true;
    _error = null;
    notifyListeners();

    try {
      final db = await DatabaseHelper.instance.database;

      final data = await db.query(
        'achievements',
        orderBy: 'id ASC',
      );

      _achievements = data
          .map((item) => Achievement.fromMap(item))
          .toList();
    } catch (e) {
      _error = 'Gagal memuat pencapaian: $e';
    } finally {
      _isLoading = false;
      notifyListeners();
    }
  }

  Future<void> checkAchievements(int triedCount) async {
    final requirements = <String, int>{
      'first_bite': 1,
      'sweet_explorer': 5,
      'savory_hunter': 10,
      'halfway_hunter': 15,
      'master_hunter': 30,
    };

    try {
      final db = await DatabaseHelper.instance.database;

      for (final entry in requirements.entries) {
        if (triedCount < entry.value) continue;

        final existing = await db.query(
          'achievements',
          columns: ['unlocked_at'],
          where: 'code = ?',
          whereArgs: [entry.key],
          limit: 1,
        );

        if (existing.isEmpty) continue;

        if (existing.first['unlocked_at'] != null) continue;

        await db.update(
          'achievements',
          {
            'unlocked_at': DateTime.now().toIso8601String(),
          },
          where: 'code = ?',
          whereArgs: [entry.key],
        );
      }

      await loadAchievements();
    } catch (e) {
      _error = 'Gagal memeriksa pencapaian: $e';
      notifyListeners();
    }
  }
}
