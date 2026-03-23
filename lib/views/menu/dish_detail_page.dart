import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import '../../domain/entities/dish.dart';
import '../../viewmodels/favorites/favorites_viewmodel.dart';
import '../../core/utils/ingredient_scaler.dart';

class DishDetailPage extends StatefulWidget {
  final Dish dish;

  const DishDetailPage({Key? key, required this.dish}) : super(key: key);

  @override
  State<DishDetailPage> createState() => _DishDetailPageState();
}

class _DishDetailPageState extends State<DishDetailPage> {
  int _servings = 4; // Default to 4 persons

  void _incrementServings() {
    if (_servings < 12) {
      setState(() {
        _servings++;
      });
    }
  }

  void _decrementServings() {
    if (_servings > 1) {
      setState(() {
        _servings--;
      });
    }
  }

  @override
  Widget build(BuildContext context) {
    final dish = widget.dish;
    return Scaffold(
      appBar: AppBar(
        title: Text(dish.name),
        actions: [
          Consumer<FavoritesViewModel>(
            builder: (context, favoritesViewModel, child) {
              final isFavorite = favoritesViewModel.isFavorite(dish.id);
              return IconButton(
                icon: Icon(
                  isFavorite ? Icons.favorite : Icons.favorite_border,
                  color: isFavorite ? Colors.white : null,
                ),
                onPressed: () {
                  favoritesViewModel.toggleFavorite(dish);
                },
              );
            },
          ),
        ],
      ),
      body: SingleChildScrollView(
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            dish.image.startsWith('http')
                ? Image.network(
                    dish.image,
                    width: double.infinity,
                    height: 250,
                    fit: BoxFit.cover,
                    errorBuilder: (context, error, stackTrace) {
                      return Container(
                        width: double.infinity,
                        height: 250,
                        color: Colors.grey[300],
                        child: const Icon(Icons.broken_image, size: 50, color: Colors.grey),
                      );
                    },
                  )
                : Image.asset(
                    dish.image,
                    width: double.infinity,
                    height: 250,
                    fit: BoxFit.cover,
                    errorBuilder: (context, error, stackTrace) {
                      return Container(
                        width: double.infinity,
                        height: 250,
                        color: Colors.grey[300],
                        child: const Icon(Icons.broken_image, size: 50, color: Colors.grey),
                      );
                    },
                  ),
            Padding(
              padding: const EdgeInsets.all(16.0),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Text(
                    dish.name,
                    style: const TextStyle(
                      fontSize: 28,
                      fontWeight: FontWeight.bold,
                      color: Color(0xFFC62828),
                    ),
                  ),
                  const SizedBox(height: 8),
                  Text(
                    dish.description,
                    style: TextStyle(
                      fontSize: 16,
                      color: Colors.grey[800],
                      fontStyle: FontStyle.italic,
                    ),
                  ),
                  const SizedBox(height: 24),
                  if (dish.ingredients.isNotEmpty) ...[
                    Row(
                      mainAxisAlignment: MainAxisAlignment.spaceBetween,
                      crossAxisAlignment: CrossAxisAlignment.center,
                      children: [
                        const Text(
                          'Nguyên liệu',
                          style: TextStyle(fontSize: 22, fontWeight: FontWeight.bold),
                        ),
                        Container(
                          decoration: BoxDecoration(
                            color: Colors.white,
                            borderRadius: BorderRadius.circular(20),
                            border: Border.all(color: Colors.grey[300]!),
                            boxShadow: [
                              BoxShadow(color: Colors.black.withOpacity(0.05), blurRadius: 4, offset: const Offset(0, 2))
                            ]
                          ),
                          child: Row(
                            children: [
                              IconButton(
                                icon: const Icon(Icons.remove),
                                onPressed: _servings > 1 ? _decrementServings : null,
                                color: const Color(0xFFC62828),
                                iconSize: 20,
                                constraints: const BoxConstraints(minWidth: 36, minHeight: 36),
                                padding: EdgeInsets.zero,
                              ),
                              Container(
                                constraints: const BoxConstraints(minWidth: 40),
                                alignment: Alignment.center,
                                child: Text(
                                  '$_servings người',
                                  style: const TextStyle(fontWeight: FontWeight.bold, fontSize: 14),
                                ),
                              ),
                              IconButton(
                                icon: const Icon(Icons.add),
                                onPressed: _servings < 12 ? _incrementServings : null,
                                color: const Color(0xFFC62828),
                                iconSize: 20,
                                constraints: const BoxConstraints(minWidth: 36, minHeight: 36),
                                padding: EdgeInsets.zero,
                              ),
                            ],
                          ),
                        ),
                      ],
                    ),
                    const SizedBox(height: 12),
                    ...dish.ingredients.map((ingredient) {
                          final scaledIngredient = IngredientScaler.scale(ingredient, _servings);
                          return Padding(
                            padding: const EdgeInsets.symmetric(vertical: 6.0),
                            child: Row(
                              children: [
                                const Icon(Icons.circle, size: 8, color: Color(0xFFC62828)),
                                const SizedBox(width: 8),
                                Expanded(child: Text(scaledIngredient, style: const TextStyle(fontSize: 16))),
                              ],
                            ),
                          );
                        }),
                    const SizedBox(height: 24),
                  ],
                  if (dish.steps.isNotEmpty) ...[
                    const Text(
                      'Cách làm',
                      style: TextStyle(fontSize: 22, fontWeight: FontWeight.bold),
                    ),
                    const SizedBox(height: 8),
                    ...dish.steps.asMap().entries.map((entry) => Padding(
                          padding: const EdgeInsets.symmetric(vertical: 8.0),
                          child: Row(
                            crossAxisAlignment: CrossAxisAlignment.start,
                            children: [
                              Container(
                                width: 28,
                                height: 28,
                                decoration: const BoxDecoration(
                                  color: Color(0xFFC62828),
                                  shape: BoxShape.circle,
                                ),
                                child: Center(
                                  child: Text(
                                    '${entry.key + 1}',
                                    style: const TextStyle(color: Colors.white, fontWeight: FontWeight.bold),
                                  ),
                                ),
                              ),
                              const SizedBox(width: 12),
                              Expanded(
                                child: Text(entry.value, style: const TextStyle(fontSize: 16, height: 1.5)),
                              ),
                            ],
                          ),
                        )),
                  ],
                  const SizedBox(height: 32),
                  SizedBox(
                    width: double.infinity,
                    child: Consumer<FavoritesViewModel>(
                      builder: (context, favoritesViewModel, child) {
                        final isFavorite = favoritesViewModel.isFavorite(dish.id);
                        return ElevatedButton.icon(
                          onPressed: () {
                            favoritesViewModel.toggleFavorite(dish);
                          },
                          icon: Icon(isFavorite ? Icons.favorite : Icons.favorite_border),
                          label: Text(isFavorite ? 'Đã yêu thích' : 'Thêm vào yêu thích'),
                          style: ElevatedButton.styleFrom(
                            backgroundColor: isFavorite ? Colors.grey[300] : const Color(0xFFC62828),
                            foregroundColor: isFavorite ? Colors.black87 : Colors.white,
                            padding: const EdgeInsets.symmetric(vertical: 16),
                            textStyle: const TextStyle(fontSize: 18, fontWeight: FontWeight.bold),
                            shape: RoundedRectangleBorder(
                              borderRadius: BorderRadius.circular(12),
                            ),
                          ),
                        );
                      },
                    ),
                  ),
                  const SizedBox(height: 32),
                ],
              ),
            ),
          ],
        ),
      ),
    );
  }
}
