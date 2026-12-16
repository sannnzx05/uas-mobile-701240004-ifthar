class Food {
  final int? id;
  final String name;
  final String category;
  final String description;
  final String ingredients;
  final String steps;
  final int prepTime;
  final String image;
  final String difficulty;
  final int servings;
  final String estimatedCost;
  final String cookingTips;
  final String storageInfo;
  final String tags;

  const Food({
    this.id,
    required this.name,
    required this.category,
    required this.description,
    required this.ingredients,
    required this.steps,
    required this.prepTime,
    required this.image,
    this.difficulty = 'Mudah',
    this.servings = 2,
    this.estimatedCost = 'Rp15.000 - Rp25.000',
    this.cookingTips = '',
    this.storageInfo = '',
    this.tags = '',
  });

  List<String> get tagList => tags
      .split(',')
      .map((e) => e.trim().toLowerCase())
      .where((e) => e.isNotEmpty)
      .toList();

  bool hasTag(String tag) => tagList.contains(tag.toLowerCase());

  Map<String, dynamic> toMap() {
    return {
      if (id != null) 'id': id,
      'name': name,
      'category': category,
      'description': description,
      'ingredients': ingredients,
      'steps': steps,
      'prep_time': prepTime,
      'image': image,
      'difficulty': difficulty,
      'servings': servings,
      'estimated_cost': estimatedCost,
      'cooking_tips': cookingTips,
      'storage_info': storageInfo,
      'tags': tags,
    };
  }

  factory Food.fromMap(Map<String, dynamic> map) {
    return Food(
      id: map['id'] as int?,
      name: map['name'] as String,
      category: map['category'] as String,
      description: map['description'] as String,
      ingredients: map['ingredients'] as String,
      steps: map['steps'] as String,
      prepTime: (map['prep_time'] as num?)?.toInt() ?? 0,
      image: map['image'] as String? ?? '',
      difficulty: map['difficulty'] as String? ?? 'Mudah',
      servings: (map['servings'] as num?)?.toInt() ?? 2,
      estimatedCost:
          map['estimated_cost'] as String? ?? 'Rp15.000 - Rp25.000',
      cookingTips: map['cooking_tips'] as String? ?? '',
      storageInfo: map['storage_info'] as String? ?? '',
      tags: map['tags'] as String? ?? '',
    );
  }
}
