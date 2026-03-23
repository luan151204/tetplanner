import 'package:flutter/foundation.dart';
import '../../domain/entities/dish.dart';
import '../../domain/interfaces/dish_repository.dart';

class FavoritesViewModel extends ChangeNotifier {
  final DishRepository _dishRepository;
  List<Dish> _favorites = [];
  bool _isLoading = false;

  FavoritesViewModel(this._dishRepository) {
    loadFavorites();
  }

  List<Dish> get favorites => _favorites;
  bool get isLoading => _isLoading;

  Future<void> loadFavorites() async {
    _isLoading = true;
    notifyListeners();

    final allDishes = await _dishRepository.getDishes();
    _favorites = allDishes.where((d) => d.isFavorite).toList();

    _isLoading = false;
    notifyListeners();
  }

  Future<void> toggleFavorite(Dish dish) async {
    final isFav = isFavorite(dish.id);
    final updatedDish = dish.copyWith(isFavorite: !isFav);

    if (isFav) {
      _favorites.removeWhere((d) => d.id == dish.id);
    } else {
      _favorites.add(updatedDish);
    }
    notifyListeners();

    await _dishRepository.updateDish(updatedDish);
  }

  bool isFavorite(String dishId) {
    return _favorites.any((d) => d.id == dishId);
  }
}

