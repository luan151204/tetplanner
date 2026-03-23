import '../../domain/entities/dish.dart';
import '../../domain/interfaces/dish_repository.dart';
import '../db/database_helper.dart';
import '../dtos/dish_model.dart';

class DishRepositoryImpl implements DishRepository {
  final DatabaseHelper _dbHelper;

  DishRepositoryImpl(this._dbHelper);

  @override
  Future<List<Dish>> getDishes() async {
    final db = await _dbHelper.database;
    final List<Map<String, dynamic>> maps = await db.query('dishes');

    return List.generate(maps.length, (i) {
      return DishModel.fromMap(maps[i]);
    });
  }

  @override
  Future<void> addDish(Dish dish) async {
    final db = await _dbHelper.database;
    final model = DishModel.fromEntity(dish);
    await db.insert('dishes', model.toMap());
  }

  @override
  Future<void> updateDish(Dish dish) async {
    final db = await _dbHelper.database;
    final model = DishModel.fromEntity(dish);
    await db.update(
      'dishes',
      model.toMap(),
      where: 'id = ?',
      whereArgs: [model.id],
    );
  }

  @override
  Future<void> deleteDish(int id) async {
    final db = await _dbHelper.database;
    await db.delete(
      'dishes',
      where: 'id = ?',
      whereArgs: [id],
    );
  }
}
