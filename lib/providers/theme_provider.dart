import 'package:flutter/material.dart';
import 'package:sqflite/sqflite.dart';

import '../database/database_helper.dart';
import '../utils/app_colors.dart';
import '../utils/app_theme.dart';

class ThemeProvider extends ChangeNotifier {
  static const String _themeSettingKey = 'app_theme';

  AppThemeType _themeType = AppThemeType.original;
  bool _isLoaded = false;

  AppThemeType get themeType => _themeType;
  bool get isLoaded => _isLoaded;
  ThemeData get currentTheme => AppTheme.buildTheme(_themeType);
  AppThemeColors get colors => AppThemeColors.forType(_themeType);

  Future<void> loadTheme() async {
    try {
      final db = await DatabaseHelper.instance.database;
      final rows = await db.query(
        'app_settings',
        where: 'key = ?',
        whereArgs: [_themeSettingKey],
        limit: 1,
      );
      if (rows.isNotEmpty) {
        _themeType = AppThemeTypeX.fromKey(rows.first['value'] as String?);
      }
    } catch (_) {
      _themeType = AppThemeType.original;
    } finally {
      _isLoaded = true;
      notifyListeners();
    }
  }

  Future<void> setTheme(AppThemeType newType) async {
    if (_themeType == newType) return;
    _themeType = newType;
    notifyListeners();

    try {
      final db = await DatabaseHelper.instance.database;
      await db.insert(
        'app_settings',
        {
          'key': _themeSettingKey,
          'value': newType.storageKey,
        },
        conflictAlgorithm: ConflictAlgorithm.replace,
      );
    } catch (_) {
      // Theme stays active in memory even if persistence fails.
    }
  }
}
