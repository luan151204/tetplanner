import 'package:flutter/material.dart';
import '../../domain/entities/meal_plan.dart';
import '../../domain/entities/dish.dart';
import '../../viewmodels/menu/meal_plan_viewmodel.dart';

class MealPlanCard extends StatelessWidget {
  final DailyMealPlan dailyPlan;
  final Function(DateTime date, MealType mealType) onSelectDish;
  final Function(Dish dish) onTapSelectedDish;

  const MealPlanCard({
    super.key,
    required this.dailyPlan,
    required this.onSelectDish,
    required this.onTapSelectedDish,
  });

  Widget _buildMealSlot(BuildContext context, String title, MealType mealType, MealPlan? plan) {
    final Dish? dish = plan?.dish;
    
    return Padding(
      padding: const EdgeInsets.symmetric(vertical: 4.0),
      child: Row(
        crossAxisAlignment: CrossAxisAlignment.center,
        children: [
          SizedBox(
            width: 80,
            child: Text(
              title,
              style: const TextStyle(
                fontWeight: FontWeight.bold,
                fontSize: 16,
                color: Color(0xFFC62828), // Tet Red
              ),
            ),
          ),
          const SizedBox(width: 12),
          Expanded(
            child: dish == null
                ? OutlinedButton.icon(
                    onPressed: () => onSelectDish(dailyPlan.date, mealType),
                    icon: const Icon(Icons.add_circle_outline, size: 18),
                    label: const Text('[Chọn món]'),
                    style: OutlinedButton.styleFrom(
                      foregroundColor: const Color(0xFFC62828),
                      side: const BorderSide(color: Color(0xFFC62828)),
                      shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(8)),
                      padding: const EdgeInsets.symmetric(vertical: 12),
                    ),
                  )
                : Row(
                    children: [
                      Expanded(
                        child: InkWell(
                          onTap: () => onTapSelectedDish(dish),
                          borderRadius: BorderRadius.circular(8),
                          child: Container(
                            padding: const EdgeInsets.all(8),
                            decoration: BoxDecoration(
                              color: Colors.white,
                              border: Border.all(color: const Color(0xFFFFD700), width: 1.5), // Gold border
                              borderRadius: BorderRadius.circular(8),
                              boxShadow: [
                                BoxShadow(
                                  color: Colors.black.withOpacity(0.05),
                                  blurRadius: 2,
                                  offset: const Offset(0, 1),
                                )
                              ],
                            ),
                            child: Row(
                              children: [
                                ClipRRect(
                                  borderRadius: BorderRadius.circular(6),
                                  child: dish.image.startsWith('http')
                                      ? Image.network(
                                          dish.image,
                                          width: 40,
                                          height: 40,
                                          fit: BoxFit.cover,
                                        )
                                      : Image.asset(
                                          dish.image,
                                          width: 40,
                                          height: 40,
                                          fit: BoxFit.cover,
                                          errorBuilder: (context, error, stackTrace) =>
                                              Container(width: 40, height: 40, color: Colors.grey),
                                        ),
                                ),
                                const SizedBox(width: 12),
                                Expanded(
                                  child: Text(
                                    dish.name,
                                    style: const TextStyle(
                                      fontSize: 14,
                                      fontWeight: FontWeight.bold,
                                    ),
                                    maxLines: 1,
                                    overflow: TextOverflow.ellipsis,
                                  ),
                                ),
                              ],
                            ),
                          ),
                        ),
                      ),
                      const SizedBox(width: 4),
                      TextButton(
                        onPressed: () => onSelectDish(dailyPlan.date, mealType),
                        style: TextButton.styleFrom(
                          foregroundColor: Colors.red,
                          padding: EdgeInsets.zero,
                          minimumSize: const Size(40, 40),
                        ),
                        child: const Text('Xóa', style: TextStyle(fontWeight: FontWeight.bold)),
                      ),
                    ],
                  ),
          ),
        ],
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
    return Card(
      margin: const EdgeInsets.symmetric(horizontal: 16.0, vertical: 8.0),
      elevation: 4,
      shape: RoundedRectangleBorder(
        borderRadius: BorderRadius.circular(16),
        side: const BorderSide(color: Color(0xFFFFD700), width: 2), // Tet Gold border
      ),
      color: const Color(0xFFFFF8E1), // Warm background
      child: Padding(
        padding: const EdgeInsets.all(16.0),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Row(
              children: [
                const Icon(Icons.wb_sunny, color: Color(0xFFC62828), size: 24),
                const SizedBox(width: 8),
                Text(
                  'Ngày ${dailyPlan.dayIndex} (${dailyPlan.date.day}/${dailyPlan.date.month})',
                  style: const TextStyle(
                    fontSize: 20,
                    fontWeight: FontWeight.w800,
                    color: Color(0xFFC62828), // Tet Red
                  ),
                ),
              ],
            ),
            const Divider(color: Color(0xFFFFD700), thickness: 1.5),
            const SizedBox(height: 8),
            _buildMealSlot(context, 'Bữa sáng', MealType.breakfast, dailyPlan.breakfast),
            const SizedBox(height: 4),
            _buildMealSlot(context, 'Bữa trưa', MealType.lunch, dailyPlan.lunch),
            const SizedBox(height: 4),
            _buildMealSlot(context, 'Bữa tối', MealType.dinner, dailyPlan.dinner),
          ],
        ),
      ),
    );
  }
}

