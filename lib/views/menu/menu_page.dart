import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import '../../viewmodels/menu/menu_viewmodel.dart';
import '../../viewmodels/favorites/favorites_viewmodel.dart';
import '../widgets/dish_card.dart';
import 'dish_detail_page.dart';

class MenuPage extends StatelessWidget {
  const MenuPage({Key? key}) : super(key: key);

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text('Món ăn'),
      ),
      body: Consumer<MenuViewModel>(
        builder: (context, menuViewModel, child) {
          final dishes = menuViewModel.dishes;
          return ListView.builder(
            itemCount: dishes.length,
            itemBuilder: (context, index) {
              final dish = dishes[index];
              return Consumer<FavoritesViewModel>(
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
              );
            },
          );
        },
      ),
    );
  }
}
