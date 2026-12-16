class Quest {
  final int? id;
  final String code;
  final String title;
  final String description;
  final String category; // 'daily', 'weekly', 'ramadan'
  final int target;
  final int progress;
  final int rewardPoints;
  final String status; // 'locked', 'active', 'completed'
  final String? completedAt;
  final String resetKey;
  final bool rewardClaimed;

  const Quest({
    this.id,
    required this.code,
    required this.title,
    required this.description,
    required this.category,
    required this.target,
    this.progress = 0,
    required this.rewardPoints,
    this.status = 'active',
    this.completedAt,
    this.resetKey = '',
    this.rewardClaimed = false,
  });

  bool get isCompleted => status == 'completed';
  bool get isLocked => status == 'locked';
  bool get isActive => status == 'active';

  double get progressRatio =>
      target <= 0 ? 1.0 : (progress / target).clamp(0.0, 1.0);

  Quest copyWith({
    int? id,
    String? code,
    String? title,
    String? description,
    String? category,
    int? target,
    int? progress,
    int? rewardPoints,
    String? status,
    String? completedAt,
    String? resetKey,
    bool? rewardClaimed,
  }) {
    return Quest(
      id: id ?? this.id,
      code: code ?? this.code,
      title: title ?? this.title,
      description: description ?? this.description,
      category: category ?? this.category,
      target: target ?? this.target,
      progress: progress ?? this.progress,
      rewardPoints: rewardPoints ?? this.rewardPoints,
      status: status ?? this.status,
      completedAt: completedAt ?? this.completedAt,
      resetKey: resetKey ?? this.resetKey,
      rewardClaimed: rewardClaimed ?? this.rewardClaimed,
    );
  }

  Map<String, dynamic> toMap() {
    return {
      if (id != null) 'id': id,
      'code': code,
      'title': title,
      'description': description,
      'category': category,
      'target': target,
      'progress': progress,
      'reward_points': rewardPoints,
      'status': status,
      'completed_at': completedAt,
      'reset_key': resetKey,
      'reward_claimed': rewardClaimed ? 1 : 0,
    };
  }

  factory Quest.fromMap(Map<String, dynamic> map) {
    return Quest(
      id: map['id'] as int?,
      code: map['code'] as String,
      title: map['title'] as String,
      description: map['description'] as String,
      category: map['category'] as String,
      target: (map['target'] as num).toInt(),
      progress: (map['progress'] as num?)?.toInt() ?? 0,
      rewardPoints: (map['reward_points'] as num).toInt(),
      status: map['status'] as String? ?? 'active',
      completedAt: map['completed_at'] as String?,
      resetKey: map['reset_key'] as String? ?? '',
      rewardClaimed: ((map['reward_claimed'] as num?)?.toInt() ?? 0) == 1,
    );
  }
}
