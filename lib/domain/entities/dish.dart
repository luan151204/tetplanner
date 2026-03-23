class Dish {
  final String id;
  final String name;
  final String image;
  final String description;
  final List<String> ingredients;
  final List<String> steps;
  bool isFavorite;

  Dish({
    required this.id,
    required this.name,
    required this.image,
    required this.description,
    required this.ingredients,
    required this.steps,
    this.isFavorite = false,
  });

  Dish copyWith({
    String? id,
    String? name,
    String? image,
    String? description,
    List<String>? ingredients,
    List<String>? steps,
    bool? isFavorite,
  }) {
    return Dish(
      id: id ?? this.id,
      name: name ?? this.name,
      image: image ?? this.image,
      description: description ?? this.description,
      ingredients: ingredients ?? this.ingredients,
      steps: steps ?? this.steps,
      isFavorite: isFavorite ?? this.isFavorite,
    );
  }
}
