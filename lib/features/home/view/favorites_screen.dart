import 'package:material_ui/material_ui.dart';
import 'package:food_app/core/constants/app_colors.dart';
import 'package:food_app/features/home/providers/food_provider.dart';
import 'package:food_app/features/home/view/food_detail_screen.dart';
import 'package:provider/provider.dart';

class FavoritesScreen extends StatelessWidget {
  const FavoritesScreen({super.key});

  @override
  Widget build(BuildContext context) {
    final provider = context.watch<FoodProvider>();
    final favorites = provider.favoriteFoods;
    return Scaffold(
      appBar: AppBar(
        title: const Text('Favorites'),
        backgroundColor: AppColors.yellowBase,
      ),
      body: favorites.isEmpty
          ? const Center(
              child: Text('Tap the heart on a food to save it here.'),
            )
          : ListView.separated(
              padding: const EdgeInsets.all(16),
              itemCount: favorites.length,
              separatorBuilder: (_, _) => const SizedBox(height: 10),
              itemBuilder: (_, index) {
                final food = favorites[index];
                return ListTile(
                  shape: RoundedRectangleBorder(
                    borderRadius: BorderRadius.circular(14),
                  ),
                  tileColor: Colors.white,
                  leading: const CircleAvatar(
                    backgroundColor: AppColors.primaryYellow,
                    child: Icon(Icons.restaurant, color: AppColors.orangeBase),
                  ),
                  title: Text(food.name),
                  subtitle: Text('\$${food.price.toStringAsFixed(2)}'),
                  trailing: IconButton(
                    onPressed: () => provider.toggleFavorite(food),
                    icon: const Icon(Icons.favorite, color: AppColors.orangeBase),
                  ),
                  onTap: () => Navigator.push(
                    context,
                    MaterialPageRoute(
                      builder: (_) => FoodDetailScreen(food: food),
                    ),
                  ),
                );
              },
            ),
    );
  }
}
