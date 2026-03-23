import '../../domain/entities/dish.dart';
import '../../domain/entities/meal_plan.dart';
import '../../domain/interfaces/meal_plan_repository.dart';
import '../db/database_helper.dart';
import '../dtos/dish_model.dart';
import '../dtos/meal_plan_model.dart';

class MealPlanRepositoryImpl implements MealPlanRepository {
  final DatabaseHelper _dbHelper;

  MealPlanRepositoryImpl(this._dbHelper);

  @override
  Future<List<MealPlan>> getMealPlans() async {
    final db = await _dbHelper.database;
    // Join tables to get MealPlan along with the Dish details
    final List<Map<String, dynamic>> maps = await db.rawQuery('''
      SELECT 
        m.id AS meal_plan_id, m.date, m.mealType, m.dishId,
        d.id AS dish_id, d.name, d.description, d.image, d.ingredients, d.steps, d.isFavorite
      FROM meal_plans m
      LEFT JOIN dishes d ON m.dishId = d.id
    ''');

    return List.generate(maps.length, (i) {
      DishModel? dish;
      if (maps[i]['dish_id'] != null) {
        // Reconstruct the Dish map manually due to the JOIN query aliases
        final dishMap = {
          'id': maps[i]['dish_id'],
          'name': maps[i]['name'],
          'description': maps[i]['description'],
          'image': maps[i]['image'],
          'ingredients': maps[i]['ingredients'],
          'steps': maps[i]['steps'],
          'isFavorite': maps[i]['isFavorite'],
        };
        dish = DishModel.fromMap(dishMap);
      }
      
      return MealPlanModel.fromMap({
        'id': maps[i]['meal_plan_id'],
        'date': maps[i]['date'],
        'mealType': maps[i]['mealType'],
      }, dish);
    });
  }

  @override
  Future<void> addMealPlan(MealPlan plan) async {
    final db = await _dbHelper.database;
    final model = MealPlanModel.fromEntity(plan);
    await db.insert('meal_plans', model.toMap());
  }

  @override
  Future<void> deleteMealPlan(String id) async {
    final db = await _dbHelper.database;
    await db.delete(
      'meal_plans',
      where: 'id = ?',
      whereArgs: [id],
    );
  }
}
