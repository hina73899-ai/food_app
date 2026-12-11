import 'package:material_ui/material_ui.dart';
import 'package:food_app/core/constants/app_colors.dart';
import 'package:food_app/core/extentions/space_extention.dart';
import 'package:food_app/core/widgets/app_button.dart';
import 'package:food_app/features/home/models/food_model.dart';
import 'package:food_app/features/home/providers/food_provider.dart';
import 'package:provider/provider.dart';

class FoodDetailScreen extends StatelessWidget {
  const FoodDetailScreen({super.key, required this.food});

  final FoodModel food;

  @override
  Widget build(BuildContext context) {
    final provider = context.watch<FoodProvider>();
    return Scaffold(
      appBar: AppBar(
        title: Text(food.name),
        backgroundColor: AppColors.yellowBase,
      ),
      body: ListView(
        padding: const EdgeInsets.all(20),
        children: [
          ClipRRect(
            borderRadius: BorderRadius.circular(24),
            child: AspectRatio(
              aspectRatio: 16 / 10,
              child: food.image.isEmpty
                  ? Container(
                      color: AppColors.primaryYellow,
                      child: const Icon(
                        Icons.restaurant,
                        size: 80,
                        color: AppColors.orangeBase,
                      ),
                    )
                  : Image.network(
                      food.image,
                      fit: BoxFit.cover,
                      errorBuilder: (_, _, _) => Container(
                        color: AppColors.primaryYellow,
                        child: const Icon(
                          Icons.restaurant,
                          size: 80,
                          color: AppColors.orangeBase,
                        ),
                      ),
                    ),
            ),
          ),
          20.heightBox,
          Row(
            mainAxisAlignment: MainAxisAlignment.spaceBetween,
            children: [
              Expanded(
                child: Text(
                  food.name,
                  style: const TextStyle(
                    fontSize: 26,
                    fontWeight: FontWeight.bold,
                  ),
                ),
              ),
              IconButton(
                onPressed: () => provider.toggleFavorite(food),
                icon: Icon(
                  provider.isFavorite(food.id)
                      ? Icons.favorite
                      : Icons.favorite_border,
                  color: AppColors.orangeBase,
                ),
              ),
            ],
          ),
          Text(
            '${food.cuisine} · ${food.prepMinutes} min · ${food.calories} kcal',
            style: const TextStyle(color: Colors.grey),
          ),
          16.heightBox,
          Text(
            '\$${food.price.toStringAsFixed(2)}',
            style: const TextStyle(
              color: AppColors.orangeBase,
              fontSize: 24,
              fontWeight: FontWeight.bold,
            ),
          ),
          24.heightBox,
          const Text(
            'Ingredients',
            style: TextStyle(fontSize: 20, fontWeight: FontWeight.bold),
          ),
          8.heightBox,
          for (final ingredient in food.ingredients)
            Padding(
              padding: const EdgeInsets.only(bottom: 6),
              child: Row(
                children: [
                  const Icon(
                    Icons.check_circle,
                    size: 18,
                    color: AppColors.orangeBase,
                  ),
                  8.widthBox,
                  Expanded(child: Text(ingredient)),
                ],
              ),
            ),
          20.heightBox,
          const Text(
            'Instructions',
            style: TextStyle(fontSize: 20, fontWeight: FontWeight.bold),
          ),
          8.heightBox,
          for (var i = 0; i < food.instructions.length; i++)
            Padding(
              padding: const EdgeInsets.only(bottom: 10),
              child: Text('${i + 1}. ${food.instructions[i]}'),
            ),
          24.heightBox,
          AppButton(
            text: 'Add to cart',
            backgroundColor: AppColors.orangeBase,
            textColor: Colors.white,
            onPressed: () async {
              await provider.addToCart(food);
              if (context.mounted) {
                ScaffoldMessenger.of(context).showSnackBar(
                  const SnackBar(content: Text('Added to cart')),
                );
              }
            },
          ),
        ],
      ),
    );
  }
}
