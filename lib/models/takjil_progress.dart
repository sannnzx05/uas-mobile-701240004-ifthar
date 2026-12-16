class TakjilProgress {
  final int? id;
  final int takjilId;
  final String triedAt;
  final int? rating;
  final String notes;
  final int pointsAwarded;

  const TakjilProgress({
    this.id,
    required this.takjilId,
    required this.triedAt,
    this.rating,
    this.notes = '',
    this.pointsAwarded = 10,
  });

  Map<String, dynamic> toMap() {
    return {
      if (id != null) 'id': id,
      'takjil_id': takjilId,
      'tried_at': triedAt,
      'rating': rating,
      'notes': notes,
      'points_awarded': pointsAwarded,
    };
  }

  factory TakjilProgress.fromMap(Map<String, dynamic> map) {
    return TakjilProgress(
      id: map['id'] as int?,
      takjilId: (map['takjil_id'] as num).toInt(),
      triedAt: map['tried_at'] as String,
      rating: (map['rating'] as num?)?.toInt(),
      notes: map['notes'] as String? ?? '',
      pointsAwarded: (map['points_awarded'] as num?)?.toInt() ?? 10,
    );
  }
}
