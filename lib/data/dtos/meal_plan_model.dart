import '../../domain/entities/meal_plan.dart';
import '../../domain/entities/dish.dart';

class MealPlanModel extends MealPlan {
  MealPlanModel({
    required super.id,
    required super.date,
    required super.mealType,
    super.dish,
  });

  factory MealPlanModel.fromMap(Map<String, dynamic> map, Dish? dish) {
    return MealPlanModel(
      id: map['id'],
      date: DateTime.parse(map['date']),
      mealType: MealType.values.firstWhere(
        (e) => e.name == map['mealType'],
        orElse: () => MealType.lunch,
      ),
      dish: dish,
    );
  }

  Map<String, dynamic> toMap() {
    return {
      'id': id,
      'date': date.toIso8601String(),
      'mealType': mealType.name,
      'dishId': dish?.id,
    };
  }
  
  // Helper method to convert Entity to Model
  factory MealPlanModel.fromEntity(MealPlan plan) {
    return MealPlanModel(
      id: plan.id,
      date: plan.date,
      mealType: plan.mealType,
      dish: plan.dish,
    );
  }
}
