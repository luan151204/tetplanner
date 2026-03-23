import '../../domain/entities/dish.dart';

import '../../domain/entities/dish.dart';

class DishModel extends Dish {
  DishModel({
    required super.id,
    required super.name,
    required super.image,
    required super.description,
    required super.ingredients,
    required super.steps,
    super.isFavorite,
  });

  factory DishModel.fromMap(Map<String, dynamic> map) {
    return DishModel(
      id: map['id'].toString(),
      name: map['name'],
      description: map['description'],
      image: map['image'],
      ingredients: (map['ingredients'] as String).split('|'),
      steps: (map['steps'] as String).split('|'),
      isFavorite: map['isFavorite'] == 1,
    );
  }

  Map<String, dynamic> toMap() {
    return {
      if (id != "0") 'id': id, // SQLite AUTOINCREMENT if omitted
      'name': name,
      'description': description,
      'image': image,
      'ingredients': ingredients.join('|'), // Storing list as delimited string
      'steps': steps.join('|'),
      'isFavorite': isFavorite ? 1 : 0,
    };
  }

  // Helper method to convert Entity to Model
  factory DishModel.fromEntity(Dish dish) {
    return DishModel(
      id: dish.id,
      name: dish.name,
      description: dish.description,
      image: dish.image,
      ingredients: dish.ingredients,
      steps: dish.steps,
      isFavorite: dish.isFavorite,
    );
  }
}
