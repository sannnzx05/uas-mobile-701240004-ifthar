class MealPlan {
  final int? id;
  final int? foodId;
  final String mealDate;
  final String mealType;
  final String notes;

  const MealPlan({
    this.id,
    this.foodId,
    required this.mealDate,
    required this.mealType,
    this.notes = '',
  });

  Map<String, dynamic> toMap() {
    return {
      if (id != null) 'id': id,
      'food_id': foodId,
      'meal_date': mealDate,
      'meal_type': mealType,
      'notes': notes,
    };
  }

  factory MealPlan.fromMap(Map<String, dynamic> map) {
    return MealPlan(
      id: map['id'] as int?,
      foodId: map['food_id'] as int?,
      mealDate: map['meal_date'] as String,
      mealType: map['meal_type'] as String,
      notes: map['notes'] as String? ?? '',
    );
  }
}
