import 'dart:math';
import 'package:flutter/foundation.dart';
import '../../domain/entities/dish.dart';
import '../../domain/entities/meal_plan.dart';
import '../../domain/interfaces/meal_plan_repository.dart';
import '../../domain/interfaces/dish_repository.dart';

// Helper class for UI to display meals grouped by day easily
class DailyMealPlan {
  final int dayIndex;
  final DateTime date;
  MealPlan? breakfast;
  MealPlan? lunch;
  MealPlan? dinner;

  DailyMealPlan({required this.dayIndex, required this.date, this.breakfast, this.lunch, this.dinner});
}

class MealPlanViewModel extends ChangeNotifier {
  final MealPlanRepository _repository;
  final DishRepository _dishRepository;
  List<MealPlan> _currentPlan = [];
  bool _isLoading = false;

  MealPlanViewModel(this._repository, this._dishRepository) {
    loadPlans();
  }

  List<MealPlan> get currentPlan => _currentPlan;
  bool get isLoading => _isLoading;

  // Group MealPlans by Date for UI Rendering
  List<DailyMealPlan> get dailyPlans {
    final Map<String, DailyMealPlan> grouped = {};
    
    // Default to at least showing today if no plans
    if (_currentPlan.isEmpty) return [];

    // Sort plans by date
    final sortedPlans = List<MealPlan>.from(_currentPlan)..sort((a, b) => a.date.compareTo(b.date));
    
    // Find the earliest date to establish 'Day 1'
    final startDate = sortedPlans.first.date;

    for (var plan in sortedPlans) {
      final dateStr = "${plan.date.year}-${plan.date.month}-${plan.date.day}";
      final dayDiff = plan.date.difference(startDate).inDays + 1;

      if (!grouped.containsKey(dateStr)) {
        grouped[dateStr] = DailyMealPlan(dayIndex: dayDiff, date: plan.date);
      }

      if (plan.mealType == MealType.breakfast) grouped[dateStr]!.breakfast = plan;
      if (plan.mealType == MealType.lunch) grouped[dateStr]!.lunch = plan;
      if (plan.mealType == MealType.dinner) grouped[dateStr]!.dinner = plan;
    }

    return grouped.values.toList()..sort((a, b) => a.date.compareTo(b.date));
  }

  Future<void> loadPlans() async {
    _isLoading = true;
    notifyListeners();
    
    _currentPlan = await _repository.getMealPlans();

    _isLoading = false;
    notifyListeners();
  }

  Future<void> generatePlan(int days) async {
    // We clear current plans first
    await clearPlan();

    final List<MealPlan> newPlans = [];
    final today = DateTime.now();

    for (int day = 0; day < days; day++) {
      final planDate = today.add(Duration(days: day));
      final epochStr = DateTime.now().millisecondsSinceEpoch.toString();
      
      final bPlan = MealPlan(id: '${epochStr}_b_$day', date: planDate, mealType: MealType.breakfast, dish: null);
      final lPlan = MealPlan(id: '${epochStr}_l_$day', date: planDate, mealType: MealType.lunch, dish: null);
      final dPlan = MealPlan(id: '${epochStr}_d_$day', date: planDate, mealType: MealType.dinner, dish: null);
      
      newPlans.addAll([bPlan, lPlan, dPlan]);
      await _repository.addMealPlan(bPlan);
      await _repository.addMealPlan(lPlan);
      await _repository.addMealPlan(dPlan);
    }
    
    _currentPlan.addAll(newPlans);
    notifyListeners();
  }

  Future<void> updateMeal(DateTime date, MealType mealType, Dish? selectedDish) async {
    // Find existing meal slot
    final index = _currentPlan.indexWhere((p) => 
        p.date.year == date.year && 
        p.date.month == date.month && 
        p.date.day == date.day && 
        p.mealType == mealType);

    if (index != -1) {
      // Update by deleting old, creating new in its place
      final oldPlan = _currentPlan[index];
      await _repository.deleteMealPlan(oldPlan.id);
      _currentPlan.removeAt(index);
    }

    final newPlan = MealPlan(
      id: DateTime.now().millisecondsSinceEpoch.toString(), 
      date: date, 
      mealType: mealType, 
      dish: selectedDish
    );
      
    await _repository.addMealPlan(newPlan);
    _currentPlan.add(newPlan);
    
    notifyListeners();
  }

  Future<void> suggestDishes() async {
    // Fill empty slots with random dishes from DB
    final allDishes = await _dishRepository.getDishes();
    if (allDishes.isEmpty) return;

    final random = Random();
    bool changed = false;

    for (int i = 0; i < _currentPlan.length; i++) {
      if (_currentPlan[i].dish == null) {
        final randomDish = allDishes[random.nextInt(allDishes.length)];
        
        final newPlan = MealPlan(
          id: _currentPlan[i].id, 
          date: _currentPlan[i].date, 
          mealType: _currentPlan[i].mealType, 
          dish: randomDish
        );

        await _repository.deleteMealPlan(_currentPlan[i].id); // Delete empty slot from DB
        await _repository.addMealPlan(newPlan); // Add filled slot to DB
        _currentPlan[i] = newPlan;
        
        changed = true;
      }
    }

    if (changed) {
      notifyListeners();
    }
  }

  Future<void> clearPlan() async {
    for (var plan in _currentPlan) {
      await _repository.deleteMealPlan(plan.id);
    }
    _currentPlan = [];
    notifyListeners();
  }
}

