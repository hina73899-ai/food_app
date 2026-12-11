import 'package:material_ui/material_ui.dart';
import 'package:food_app/core/constants/app_colors.dart';
import 'package:food_app/features/home/providers/food_provider.dart';
import 'package:food_app/features/home/view/food_detail_screen.dart';
import 'package:provider/provider.dart';

class MenuScreen extends StatelessWidget {
  const MenuScreen({super.key});

  @override
  Widget build(BuildContext context) {
    final provider = context.watch<FoodProvider>();
    return Scaffold(
      appBar: AppBar(
        title: const Text('Menu'),
        backgroundColor: AppColors.yellowBase,
      ),
      body: provider.isLoading && provider.allFoods.isEmpty
          ? const Center(child: CircularProgressIndicator())
          : GridView.builder(
              padding: const EdgeInsets.all(16),
              gridDelegate: const SliverGridDelegateWithFixedCrossAxisCount(
                crossAxisCount: 2,
                mainAxisSpacing: 12,
                crossAxisSpacing: 12,
                childAspectRatio: .72,
              ),
              itemCount: provider.allFoods.length,
              itemBuilder: (_, index) {
                final food = provider.allFoods[index];
                return InkWell(
                  onTap: () => Navigator.push(
                    context,
                    MaterialPageRoute(
                      builder: (_) => FoodDetailScreen(food: food),
                    ),
                  ),
                  child: Card(
                    clipBehavior: Clip.antiAlias,
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        Expanded(
                          child: food.image.isEmpty
                              ? const ColoredBox(
                                  color: AppColors.primaryYellow,
                                  child: Center(
                                    child: Icon(
                                      Icons.restaurant,
                                      color: AppColors.orangeBase,
                                      size: 48,
                                    ),
                                  ),
                                )
                              : Image.network(
                                  food.image,
                                  width: double.infinity,
                                  fit: BoxFit.cover,
                                  errorBuilder: (_, _, _) =>
                                      const ColoredBox(
                                        color: AppColors.primaryYellow,
                                        child: Center(
                                          child: Icon(
                                            Icons.restaurant,
                                            color: AppColors.orangeBase,
                                          ),
                                        ),
                                      ),
                                ),
                        ),
                        Padding(
                          padding: const EdgeInsets.all(10),
                          child: Column(
                            crossAxisAlignment: CrossAxisAlignment.start,
                            children: [
                              Text(
                                food.name,
                                maxLines: 1,
                                overflow: TextOverflow.ellipsis,
                                style: const TextStyle(
                                  fontWeight: FontWeight.bold,
                                ),
                              ),
                              Text(
                                '\$${food.price.toStringAsFixed(2)}',
                                style: const TextStyle(
                                  color: AppColors.orangeBase,
                                  fontWeight: FontWeight.bold,
                                ),
                              ),
                            ],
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
