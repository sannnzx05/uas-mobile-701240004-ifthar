class Achievement {
  final int? id;
  final String code;
  final String title;
  final String description;
  final String icon;
  final String? unlockedAt;

  const Achievement({
    this.id,
    required this.code,
    required this.title,
    required this.description,
    required this.icon,
    this.unlockedAt,
  });

  Map<String, dynamic> toMap() {
    return {
      if (id != null) 'id': id,
      'code': code,
      'title': title,
      'description': description,
      'icon': icon,
      'unlocked_at': unlockedAt,
    };
  }

  factory Achievement.fromMap(Map<String, dynamic> map) {
    return Achievement(
      id: map['id'] as int?,
      code: map['code'] as String,
      title: map['title'] as String,
      description: map['description'] as String,
      icon: map['icon'] as String,
      unlockedAt: map['unlocked_at'] as String?,
    );
  }
}
