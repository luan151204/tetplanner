import 'package:flutter/foundation.dart';
import '../../domain/entities/dish.dart';
import '../../domain/interfaces/dish_repository.dart';

class HomeViewModel extends ChangeNotifier {
  final DishRepository _dishRepository;
  List<Dish> _featuredDishes = [];
  bool _isLoading = false;

  HomeViewModel(this._dishRepository) {
    loadFeaturedDishes();
  }

  List<Dish> get featuredDishes => _featuredDishes;
  bool get isLoading => _isLoading;

  Future<void> loadFeaturedDishes() async {
    _isLoading = true;
    notifyListeners();

    final allDishes = await _dishRepository.getDishes();
    _featuredDishes = allDishes.take(5).toList();

    _isLoading = false;
    notifyListeners();
  }
}
