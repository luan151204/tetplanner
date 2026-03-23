import 'package:sqflite/sqflite.dart';
import 'package:path/path.dart';
import '../../domain/entities/dish.dart';
import '../../domain/entities/meal_plan.dart';
import '../../domain/entities/mock_dishes.dart';

class DatabaseHelper {
  static final DatabaseHelper instance = DatabaseHelper._init();

  static Database? _database;

  DatabaseHelper._init();

  Future<Database> get database async {
    if (_database != null) return _database!;
    _database = await _initDB('meal_planner.db');
    return _database!;
  }

  Future<Database> _initDB(String filePath) async {
    final dbPath = await getDatabasesPath();
    final path = join(dbPath, filePath);

    return await openDatabase(
      path,
      version: 4, // Bumped version to force recreate for ingredient quantities
      onCreate: _createDB,
      onUpgrade: _upgradeDB,
    );
  }

  Future<void> _upgradeDB(Database db, int oldVersion, int newVersion) async {
    await db.execute('DROP TABLE IF EXISTS meal_plans');
    await db.execute('DROP TABLE IF EXISTS dishes');
    await _createDB(db, newVersion);
  }

  Future<void> _createDB(Database db, int version) async {
    const idType = 'INTEGER PRIMARY KEY AUTOINCREMENT';
    const textType = 'TEXT NOT NULL';
    const intType = 'INTEGER NOT NULL';

    // Create Dishes Table (Matching DishModel)
    await db.execute('''
      CREATE TABLE dishes (
        id $idType,
        name $textType,
        description $textType,
        image $textType,
        ingredients $textType,
        steps $textType,
        isFavorite $intType
      )
    ''');

    // Create MealPlans Table
    await db.execute('''
      CREATE TABLE meal_plans (
        id TEXT PRIMARY KEY,
        date $textType,
        mealType $textType,
        dishId INTEGER,
        FOREIGN KEY (dishId) REFERENCES dishes (id)
      )
    ''');

    // Seed Data
    await _seedDishes(db);
  }

  Future<void> _seedDishes(Database db) async {
    // Insert mock dishes into the database when it's first created
    for (Dish dish in mockTetDishes) {
       await db.insert('dishes', {
         'name': dish.name,
         'description': dish.description,
         'image': dish.image,
         'ingredients': dish.ingredients.join('|'),
         'steps': dish.steps.join('|'),
         'isFavorite': dish.isFavorite ? 1 : 0,
       });
    }
  }

  Future<void> close() async {
    final db = await instance.database;
    db.close();
  }
}

