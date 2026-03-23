import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import '../../viewmodels/favorites/favorites_viewmodel.dart';
import '../widgets/dish_card.dart';
import '../menu/dish_detail_page.dart';

class FavoritesPage extends StatelessWidget {
  const FavoritesPage({Key? key}) : super(key: key);

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text('Yêu thích'),
      ),
      body: Consumer<FavoritesViewModel>(
        builder: (context, favoritesViewModel, child) {
          final favorites = favoritesViewModel.favorites;
          
          if (favorites.isEmpty) {
            return Center(
              child: Column(
                mainAxisAlignment: MainAxisAlignment.center,
                children: [
                  Icon(Icons.favorite_border, size: 64, color: Colors.grey[400]),
                  const SizedBox(height: 16),
                  Text(
                    'Chưa có món ăn yêu thích nào',
                    style: TextStyle(fontSize: 18, color: Colors.grey[600]),
                  ),
                ],
              ),
            );
          }

          return ListView.builder(
            itemCount: favorites.length,
            itemBuilder: (context, index) {
              final dish = favorites[index];
              return DishCard(
                dish: dish,
                isFavorite: true,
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
      ),
    );
  }
}
