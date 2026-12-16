class Takjil {
  final int? id;
  final String name;
  final String description;
  final String category;
  final String image;
  final int points;

  const Takjil({
    this.id,
    required this.name,
    required this.description,
    required this.category,
    required this.image,
    this.points = 10,
  });

  Map<String, dynamic> toMap() {
    return {
      if (id != null) 'id': id,
      'name': name,
      'description': description,
      'category': category,
      'image': image,
      'points': points,
    };
  }

  factory Takjil.fromMap(Map<String, dynamic> map) {
    return Takjil(
      id: map['id'] as int?,
      name: map['name'] as String,
      description: map['description'] as String,
      category: map['category'] as String,
      image: map['image'] as String,
      points: map['points'] as int,
    );
  }
}
