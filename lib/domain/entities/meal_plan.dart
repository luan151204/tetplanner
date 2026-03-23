import 'dish.dart';

enum MealType { breakfast, lunch, dinner }

class MealPlan {
  final String id;
  final DateTime date;
  final MealType mealType;
  final Dish? dish;

  MealPlan({
    required this.id,
    required this.date,
    required this.mealType,
    this.dish,
  });

  MealPlan copyWith({
    String? id,
    DateTime? date,
    MealType? mealType,
    Dish? dish,
  }) {
    return MealPlan(
      id: id ?? this.id,
      date: date ?? this.date,
      mealType: mealType ?? this.mealType,
      dish: dish ?? this.dish,
    );
  }
}
