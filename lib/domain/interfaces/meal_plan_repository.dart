import '../entities/meal_plan.dart';

abstract class MealPlanRepository {
  /// Lấy tất cả kế hoạch bữa ăn
  Future<List<MealPlan>> getMealPlans();

  /// Thêm một kế hoạch bữa ăn mới
  Future<void> addMealPlan(MealPlan plan);

  /// Xóa một kế hoạch bữa ăn theo ID
  Future<void> deleteMealPlan(String id);
}
