import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import '../../domain/entities/dish.dart';
import '../../domain/entities/meal_plan.dart';
import '../../viewmodels/home/home_viewmodel.dart';
import '../../viewmodels/favorites/favorites_viewmodel.dart';
import '../../viewmodels/menu/meal_plan_viewmodel.dart';
import '../widgets/dish_card.dart';
import '../widgets/meal_plan_card.dart';
import '../menu/dish_detail_page.dart';
import '../menu/dish_selection_page.dart';

class HomePage extends StatelessWidget {
  const HomePage({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text('Trang chủ'),
      ),
      body: SingleChildScrollView(
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            // 1. Banner
            Image.asset(
              'assets/images/banhchung.webp',
              width: double.infinity,
              height: 200,
              fit: BoxFit.cover,
              errorBuilder: (context, error, stackTrace) {
                return Container(
                  width: double.infinity,
                  height: 200,
                  color: Colors.grey[300],
                  child: const Center(
                    child: Text('Tet Banner (Image asset missing)', style: TextStyle(color: Colors.black54)),
                  ),
                );
              },
            ),

            // 2. Meal Plan Generator Section
            const Padding(
              padding: EdgeInsets.fromLTRB(16.0, 24.0, 16.0, 8.0),
              child: Text(
                'Gợi ý thực đơn',
                style: TextStyle(
                  fontSize: 22, 
                  fontWeight: FontWeight.bold,
                  color: Color(0xFFC62828), // Red
                ),
              ),
            ),
            
            Consumer<MealPlanViewModel>(
              builder: (context, mealPlanViewModel, child) {
                final currentPlan = mealPlanViewModel.dailyPlans;

                return Column(
                  children: [
                    // Generator Buttons
                    Padding(
                      padding: const EdgeInsets.symmetric(horizontal: 16.0),
                      child: Column(
                        crossAxisAlignment: CrossAxisAlignment.stretch,
                        children: [
                          ElevatedButton.icon(
                            onPressed: () => mealPlanViewModel.generatePlan(3),
                            icon: const Icon(Icons.calendar_month, size: 18),
                            label: const Text('Tạo thực đơn 3 ngày', textAlign: TextAlign.center),
                            style: ElevatedButton.styleFrom(
                              backgroundColor: const Color(0xFFC62828),
                              foregroundColor: const Color(0xFFFFD700),
                              shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(12)),
                              padding: const EdgeInsets.symmetric(vertical: 12),
                            ),
                          ),
                          const SizedBox(height: 8),
                          ElevatedButton.icon(
                            onPressed: () => mealPlanViewModel.generatePlan(7),
                            icon: const Icon(Icons.date_range, size: 18),
                            label: const Text('Tạo thực đơn 7 ngày', textAlign: TextAlign.center),
                            style: ElevatedButton.styleFrom(
                              backgroundColor: const Color(0xFFC62828),
                              foregroundColor: const Color(0xFFFFD700),
                              shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(12)),
                              padding: const EdgeInsets.symmetric(vertical: 12),
                            ),
                          ),
                        ],
                      ),
                    ),
                    
                    if (currentPlan.isNotEmpty)
                      Padding(
                        padding: const EdgeInsets.only(top: 8.0, right: 16.0, left: 16.0),
                        child: Row(
                          mainAxisAlignment: MainAxisAlignment.spaceBetween,
                          children: [
                            TextButton.icon(
                              onPressed: () => mealPlanViewModel.suggestDishes(),
                              icon: const Icon(Icons.auto_awesome, size: 18),
                              label: const Text('Gợi ý món'),
                              style: TextButton.styleFrom(
                                foregroundColor: const Color(0xFFC62828),
                                textStyle: const TextStyle(fontWeight: FontWeight.bold),
                              ),
                            ),
                            TextButton.icon(
                              onPressed: () => mealPlanViewModel.clearPlan(),
                              icon: const Icon(Icons.clear, size: 18),
                              label: const Text('Xóa tất cả'),
                              style: TextButton.styleFrom(foregroundColor: Colors.grey[700]),
                            ),
                          ],
                        ),
                      ),

                    // Generated Plan Vertical List
                    if (currentPlan.isNotEmpty)
                      ListView.builder(
                        shrinkWrap: true,
                        physics: const NeverScrollableScrollPhysics(),
                        itemCount: currentPlan.length,
                        itemBuilder: (context, index) {
                          final dailyPlan = currentPlan[index];
                          return MealPlanCard(
                            dailyPlan: dailyPlan,
                            onSelectDish: (date, mealType) async {
                              // Identify if the slot is currently filled
                              Dish? currentDish;
                              if (mealType == MealType.breakfast) currentDish = dailyPlan.breakfast?.dish;
                              if (mealType == MealType.lunch) currentDish = dailyPlan.lunch?.dish;
                              if (mealType == MealType.dinner) currentDish = dailyPlan.dinner?.dish;

                              // If it's already filled, the Xóa button on the card tapped this. We clear it.
                              if (currentDish != null) {
                                mealPlanViewModel.updateMeal(date, mealType, null);
                                return;
                              }

                              // Otherwise, open the selection page
                              final selectedDish = await Navigator.push(
                                context,
                                MaterialPageRoute(
                                  builder: (context) => const DishSelectionPage(),
                                ),
                              );
                              if (selectedDish != null) {
                                mealPlanViewModel.updateMeal(date, mealType, selectedDish);
                              }
                            },
                            onTapSelectedDish: (dish) {
                              Navigator.push(
                                context,
                                MaterialPageRoute(
                                  builder: (context) => DishDetailPage(dish: dish),
                                ),
                              );
                            },
                          );
                        },
                      ),
                  ],
                );
              },
            ),

            const SizedBox(height: 24),
            
            // 3. Featured Dishes
            const Padding(
              padding: EdgeInsets.symmetric(horizontal: 16.0),
              child: Text(
                'Món ăn nổi bật',
                style: TextStyle(
                  fontSize: 22, 
                  fontWeight: FontWeight.bold,
                  color: Color(0xFFC62828),
                ),
              ),
            ),
            const SizedBox(height: 8),

            Consumer<HomeViewModel>(
              builder: (context, homeViewModel, child) {
                // To display as a horizontal list we use a SizedBox with fixed height
                // Note: using the same DishCard but wrapped in a Container to constrain width for horizontal scrolling.
                final dishes = homeViewModel.featuredDishes;
                return SizedBox(
                  height: 320, 
                  child: ListView.builder(
                    scrollDirection: Axis.horizontal,
                    padding: const EdgeInsets.symmetric(horizontal: 8),
                    itemCount: dishes.length,
                    itemBuilder: (context, index) {
                      final dish = dishes[index];
                      return Container(
                        width: 260, // Fixed width for horizontal display
                        margin: const EdgeInsets.symmetric(horizontal: 8),
                        child: Consumer<FavoritesViewModel>(
                          builder: (context, favoritesViewModel, child) {
                            final isFavorite = favoritesViewModel.isFavorite(dish.id);
                            return DishCard(
                              dish: dish,
                              isFavorite: isFavorite,
                              onFavoriteToggle: () {
                                favoritesViewModel.toggleFavorite(dish);
                              },
                              onTap: () {
                                Navigator.push(
                                  context,
                                  MaterialPageRoute(
                                    builder: (context) => DishDetailPage(dish: dish),
                                  ),
                                );
                              },
                            );
                          },
                        ),
                      );
                    },
                  ),
                );
              },
            ),

            const SizedBox(height: 32),
          ],
        ),
      ),
    );
  }
}
