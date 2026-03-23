import 'package:flutter/foundation.dart';
import '../../domain/entities/dish.dart';
import '../../domain/interfaces/dish_repository.dart';

class MenuViewModel extends ChangeNotifier {
  final DishRepository _dishRepository;
  List<Dish> _dishes = [];
  bool _isLoading = false;

  MenuViewModel(this._dishRepository) {
    loadDishes();
  }

  List<Dish> get dishes => _dishes;
  bool get isLoading => _isLoading;

  Future<void> loadDishes() async {
    _isLoading = true;
    notifyListeners();

    _dishes = await _dishRepository.getDishes();
    
    _isLoading = false;
    notifyListeners();
  }
}
