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
                return InkWell(
                  borderRadius: BorderRadius.circular(12),
                  onTap: () => Navigator.push(
                    context,
                    MaterialPageRoute(
                      builder: (_) => FoodDetailScreen(food: food),
                    ),
                  ),
                  child: Container(
                    padding: const EdgeInsets.all(10),
                    decoration: BoxDecoration(
                      color: Colors.white,
                      borderRadius: BorderRadius.circular(12),
                      boxShadow: const [
                        BoxShadow(
                          color: Colors.black12,
                          blurRadius: 8,
                          offset: Offset(0, 3),
                        ),
                      ],
                    ),
                    child: Row(
                      children: [
                        ClipRRect(
                          borderRadius: BorderRadius.circular(12),
                          child: SizedBox(
                            width: 92,
                            height: 92,
                            child: _FavoriteImage(food.image),
                          ),
                        ),
                        const SizedBox(width: 12),
                        Expanded(
                          child: Column(
                            crossAxisAlignment: CrossAxisAlignment.start,
                            children: [
                              Text(
                                food.name,
                                maxLines: 2,
                                overflow: TextOverflow.ellipsis,
                                style: const TextStyle(
                                  fontSize: 16,
                                  fontWeight: FontWeight.bold,
                                ),
                              ),
                              const SizedBox(height: 6),
                              Text(
                                '\$${food.price.toStringAsFixed(2)}',
                                style: const TextStyle(
                                  color: AppColors.orangeBase,
                                  fontWeight: FontWeight.bold,
                                ),
                              ),
                              const SizedBox(height: 4),
                              Text(
                                '${food.prepMinutes} min',
                                style: const TextStyle(color: Colors.grey),
                              ),
                            ],
                          ),
                        ),
                        IconButton(
                          onPressed: () => provider.toggleFavorite(food),
                          icon: const Icon(
                            Icons.favorite,
                            color: AppColors.orangeBase,
                          ),
                        ),
                      ],
                    ),
                  ),
                );
              },
            ),
    );
  }
}

class _FavoriteImage extends StatelessWidget {
  const _FavoriteImage(this.url);

  final String url;

  @override
  Widget build(BuildContext context) {
    if (url.isEmpty) {
      return _ImageFallback();
    }

    return Image.network(
      url,
      fit: BoxFit.cover,
      errorBuilder: (_, _, _) => _ImageFallback(),
    );
  }
}

class _ImageFallback extends StatelessWidget {
  @override
  Widget build(BuildContext context) {
    return Container(
      color: AppColors.primaryYellow,
      child: const Icon(
        Icons.restaurant,
        size: 42,
        color: AppColors.orangeBase,
      ),
    );
  }
}
