import 'package:get_it/get_it.dart';
import 'package:provider/provider.dart';
import 'package:provider/single_child_widget.dart';

import 'data/db/database_helper.dart';
import 'domain/interfaces/dish_repository.dart';
import 'domain/interfaces/meal_plan_repository.dart';
import 'data/implementations/dish_repository_impl.dart';
import 'data/implementations/meal_plan_repository_impl.dart';

import 'viewmodels/home/home_viewmodel.dart';
import 'viewmodels/menu/menu_viewmodel.dart';
import 'viewmodels/favorites/favorites_viewmodel.dart';
import 'viewmodels/menu/meal_plan_viewmodel.dart';

final getIt = GetIt.instance;

Future<void> setupDependencies() async {
  // 1. Data Sources (Local DB)
  getIt.registerLazySingleton<DatabaseHelper>(() => DatabaseHelper.instance);

  // 2. Repositories
  getIt.registerLazySingleton<DishRepository>(
      () => DishRepositoryImpl(getIt<DatabaseHelper>()));
  getIt.registerLazySingleton<MealPlanRepository>(
      () => MealPlanRepositoryImpl(getIt<DatabaseHelper>()));

  // 3. ViewModels (Factory creates new instance if needed, or Singleton)
  getIt.registerFactory(() => HomeViewModel(getIt<DishRepository>()));
  getIt.registerFactory(() => MenuViewModel(getIt<DishRepository>()));
  getIt.registerFactory(() => FavoritesViewModel(getIt<DishRepository>()));
  getIt.registerFactory(() => MealPlanViewModel(getIt<MealPlanRepository>(), getIt<DishRepository>()));
}

final List<SingleChildWidget> globalProviders = [
  ChangeNotifierProvider(create: (_) => getIt<HomeViewModel>()),
  ChangeNotifierProvider(create: (_) => getIt<MenuViewModel>()),
  ChangeNotifierProvider(create: (_) => getIt<FavoritesViewModel>()),
  ChangeNotifierProvider(create: (_) => getIt<MealPlanViewModel>()),
];
