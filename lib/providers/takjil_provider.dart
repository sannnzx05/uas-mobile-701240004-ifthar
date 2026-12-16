
import 'package:flutter/foundation.dart';

import '../database/database_helper.dart';
import '../models/takjil.dart';

class TakjilProvider extends ChangeNotifier {
  List<Takjil> _takjils = [];
  Set<int> _triedTakjilIds = {};

  int _totalPoints = 0;
  bool _isLoading = false;
  bool _isSaving = false;
  String? _error;

  List<Takjil> get takjils => List.unmodifiable(_takjils);

  Set<int> get triedTakjilIds => Set.unmodifiable(_triedTakjilIds);

  int get totalPoints => _totalPoints;

  int get triedCount => _triedTakjilIds.length;

  bool get isLoading => _isLoading;

  bool get isSaving => _isSaving;

  String? get error => _error;

  bool isTried(int takjilId) {
    return _triedTakjilIds.contains(takjilId);
  }

  Takjil? getTakjilById(int id) {
    try {
      return _takjils.firstWhere((item) => item.id == id);
    } catch (_) {
      return null;
    }
  }

  Future<void> loadTakjils() async {
    if (_isLoading) return;

    _isLoading = true;
    _error = null;
    notifyListeners();

    try {
      final db = await DatabaseHelper.instance.database;

      final takjilRows = await db.query(
        'takjils',
        orderBy: 'name ASC',
      );

      final progressRows = await db.query(
        'takjil_progress',
      );

      final loadedTakjils = takjilRows
          .map((map) => Takjil.fromMap(map))
          .toList();

      final triedIds = progressRows
          .map((row) => row['takjil_id'] as int)
          .toSet();

      final points = progressRows.fold<int>(
        0,
        (total, row) =>
            total + ((row['points_awarded'] as num?)?.toInt() ?? 0),
      );

      _takjils = loadedTakjils;
      _triedTakjilIds = triedIds;
      _totalPoints = points;
    } catch (e) {
      _error = 'Gagal memuat data takjil: $e';
    } finally {
      _isLoading = false;
      notifyListeners();
    }
  }

  Future<void> refreshProgress() async {
    try {
      final db = await DatabaseHelper.instance.database;

      final progressRows = await db.query('takjil_progress');

      _triedTakjilIds = progressRows
          .map((row) => row['takjil_id'] as int)
          .toSet();

      _totalPoints = progressRows.fold<int>(
        0,
        (total, row) =>
            total + ((row['points_awarded'] as num?)?.toInt() ?? 0),
      );

      _error = null;
      notifyListeners();
    } catch (e) {
      _error = 'Gagal memperbarui progres: $e';
      notifyListeners();
    }
  }

  Future<bool> markAsTried({
    required int takjilId,
    int? rating,
    String notes = '',
  }) async {
    if (_isSaving) return false;

    if (_triedTakjilIds.contains(takjilId)) {
      _error = 'Takjil ini sudah pernah dicoba.';
      notifyListeners();
      return false;
    }

    if (rating != null && (rating < 1 || rating > 5)) {
      _error = 'Rating harus berada antara 1 sampai 5.';
      notifyListeners();
      return false;
    }

    final takjil = getTakjilById(takjilId);

    if (takjil == null) {
      _error = 'Data takjil tidak ditemukan.';
      notifyListeners();
      return false;
    }

    _isSaving = true;
    _error = null;
    notifyListeners();

    try {
      final db = await DatabaseHelper.instance.database;

      final points = takjil.points;

      await db.insert('takjil_progress', {
        'takjil_id': takjilId,
        'tried_at': DateTime.now().toIso8601String(),
        'rating': rating,
        'notes': notes.trim(),
        'points_awarded': points,
      });

      _triedTakjilIds.add(takjilId);
      _totalPoints += points;

      return true;
    } catch (e) {
      _error = 'Gagal menyimpan progres takjil: $e';
      return false;
    } finally {
      _isSaving = false;
      notifyListeners();
    }
  }

  void clearError() {
    _error = null;
    notifyListeners();
  }
}
