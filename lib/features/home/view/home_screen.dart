import 'package:material_ui/material_ui.dart';
import 'package:food_app/core/constants/app_colors.dart';
import 'package:food_app/core/constants/app_text_styles.dart';
import 'package:food_app/core/extentions/space_extention.dart';
import 'package:food_app/core/widgets/app_text_field.dart';
import 'package:food_app/features/home/models/food_model.dart';
import 'package:food_app/features/home/providers/food_provider.dart';
import 'package:food_app/features/home/view/food_detail_screen.dart';
import 'package:provider/provider.dart';

class HomeScreen extends StatefulWidget {
  const HomeScreen({
    super.key,
    required this.onCart,
    required this.onProfile,
  });

  final VoidCallback onCart;
  final VoidCallback onProfile;

  @override
  State<HomeScreen> createState() => _HomeScreenState();
}

class _HomeScreenState extends State<HomeScreen> {
  final _searchController = TextEditingController();

  @override
  void dispose() {
    _searchController.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    final provider = context.watch<FoodProvider>();
    final foods = provider.foods;

    return Scaffold(
      backgroundColor: AppColors.yellowBase,
      body: SafeArea(
        bottom: false,
        child: Column(
          children: [
            Padding(
              padding: const EdgeInsets.fromLTRB(16, 12, 16, 18),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Row(
                    children: [
                      Expanded(
                        child: AppTextField(
                          hintText: 'Search food',
                          controller: _searchController,
                          onChanged: provider.search,
                          fillColor: Colors.white,
                          suffixIcon: const Icon(
                            Icons.search,
                            color: AppColors.orangeBase,
                          ),
                        ),
                      ),
                      8.widthBox,
                      _headerIcon(
                        Icons.shopping_cart_outlined,
                        widget.onCart,
                        badge: provider.cartCount,
                      ),
                      8.widthBox,
                      _headerIcon(Icons.person_outline, widget.onProfile),
                    ],
                  ),
                  18.heightBox,
                  Text(
                    'Good Morning',
                    style: AppTextStyles.headingExtraBold24.copyWith(
                      color: Colors.white,
                      fontSize: 32,
                    ),
                  ),
                  Text(
                    'Fresh meals are waiting for you',
                    style: AppTextStyles.bodyMedium14.copyWith(
                      color: AppColors.lightBlack,
                      fontWeight: FontWeight.w600,
                    ),
                  ),
                ],
              ),
            ),
            Expanded(
              child: Container(
                width: double.infinity,
                decoration: const BoxDecoration(
                  color: AppColors.lightWhite,
                  borderRadius: BorderRadius.vertical(top: Radius.circular(36)),
                ),
                child: provider.isLoading && provider.allFoods.isEmpty
                    ? const Center(
                        child: CircularProgressIndicator(
                          color: AppColors.orangeBase,
                        ),
                      )
                    : RefreshIndicator(
                        color: AppColors.orangeBase,
                        onRefresh: provider.loadFoods,
                        child: ListView(
                          padding: const EdgeInsets.fromLTRB(16, 20, 16, 28),
                          children: [
                            if (provider.errorMessage != null)
                              _ErrorBanner(
                                message: provider.errorMessage!,
                                onRetry: provider.loadFoods,
                              ),
                            _CategoryRow(
                              selected: provider.category,
                              onSelected: provider.selectCategory,
                            ),
                            20.heightBox,
                            _SectionTitle(
                              title: 'Popular food',
                              onViewAll: () => provider.selectCategory('All'),
                            ),
                            12.heightBox,
                            if (foods.isEmpty)
                              const _EmptyState()
                            else
                              SizedBox(
                                height: 220,
                                child: ListView.separated(
                                  scrollDirection: Axis.horizontal,
                                  itemCount: foods.length,
                                  separatorBuilder: (_, _) => 12.widthBox,
                                  itemBuilder: (_, index) {
                                    final food = foods[index];
                                    return SizedBox(
                                      width: 170,
                                      child: _FoodCard(food: food),
                                    );
                                  },
                                ),
                              ),
                            20.heightBox,
                            Container(
                              padding: const EdgeInsets.all(20),
                              decoration: BoxDecoration(
                                color: AppColors.orangeBase,
                                borderRadius: BorderRadius.circular(24),
                              ),
                              child: const Text(
                                'Taste something new today\n30% OFF',
                                style: TextStyle(
                                  color: Colors.white,
                                  fontSize: 22,
                                  fontWeight: FontWeight.bold,
                                ),
                              ),
                            ),
                          ],
                        ),
                      ),
              ),
            ),
          ],
        ),
      ),
    );
  }

  Widget _headerIcon(IconData icon, VoidCallback onTap, {int badge = 0}) {
    return Stack(
      clipBehavior: Clip.none,
      children: [
        IconButton(
          onPressed: onTap,
          style: IconButton.styleFrom(
            backgroundColor: Colors.white,
            foregroundColor: AppColors.orangeBase,
          ),
          icon: Icon(icon),
        ),
        if (badge > 0)
          Positioned(
            right: -2,
            top: -4,
            child: CircleAvatar(
              radius: 9,
              backgroundColor: AppColors.lightBlack,
              child: Text(
                '$badge',
                style: const TextStyle(fontSize: 10, color: Colors.white),
              ),
            ),
          ),
      ],
    );
  }
}

class _CategoryRow extends StatelessWidget {
  const _CategoryRow({required this.selected, required this.onSelected});

  final String selected;
  final ValueChanged<String> onSelected;

  @override
  Widget build(BuildContext context) {
    const categories = ['All', 'American', 'Italian', 'Mediterranean'];
    return SizedBox(
      height: 42,
      child: ListView.separated(
        scrollDirection: Axis.horizontal,
        itemCount: categories.length,
        separatorBuilder: (_, _) => 8.widthBox,
        itemBuilder: (_, index) {
          final category = categories[index];
          final isSelected = category == selected;
          return ChoiceChip(
            label: Text(category),
            selected: isSelected,
            selectedColor: AppColors.orangeBase,
            labelStyle: TextStyle(
              color: isSelected ? Colors.white : AppColors.lightBlack,
            ),
            onSelected: (_) => onSelected(category),
          );
        },
      ),
    );
  }
}

class _SectionTitle extends StatelessWidget {
  const _SectionTitle({required this.title, required this.onViewAll});

  final String title;
  final VoidCallback onViewAll;

  @override
  Widget build(BuildContext context) {
    return Row(
      mainAxisAlignment: MainAxisAlignment.spaceBetween,
      children: [
        Text(
          title,
          style: AppTextStyles.headingExtraBold24.copyWith(fontSize: 20),
        ),
        TextButton(onPressed: onViewAll, child: const Text('View All')),
      ],
    );
  }
}

class _FoodCard extends StatelessWidget {
  const _FoodCard({required this.food});

  final FoodModel food;

  @override
  Widget build(BuildContext context) {
    final provider = context.watch<FoodProvider>();
    return InkWell(
      onTap: () => Navigator.push(
        context,
        MaterialPageRoute(builder: (_) => FoodDetailScreen(food: food)),
      ),
      child: Container(
        decoration: BoxDecoration(
          color: Colors.white,
          borderRadius: BorderRadius.circular(22),
          boxShadow: const [
            BoxShadow(color: Colors.black12, blurRadius: 8, offset: Offset(0, 3)),
          ],
        ),
        clipBehavior: Clip.antiAlias,
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Expanded(
              child: Stack(
                fit: StackFit.expand,
                children: [
                  _FoodImage(food.image),
                  Positioned(
                    right: 8,
                    top: 8,
                    child: IconButton(
                      style: IconButton.styleFrom(
                        backgroundColor: Colors.white,
                        foregroundColor: AppColors.orangeBase,
                      ),
                      onPressed: () => provider.toggleFavorite(food),
                      icon: Icon(
                        provider.isFavorite(food.id)
                            ? Icons.favorite
                            : Icons.favorite_border,
                      ),
                    ),
                  ),
                ],
              ),
            ),
            Padding(
              padding: const EdgeInsets.all(12),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Text(
                    food.name,
                    maxLines: 1,
                    overflow: TextOverflow.ellipsis,
                    style: const TextStyle(fontWeight: FontWeight.bold),
                  ),
                  4.heightBox,
                  Row(
                    mainAxisAlignment: MainAxisAlignment.spaceBetween,
                    children: [
                      Text(
                        '\$${food.price.toStringAsFixed(2)}',
                        style: const TextStyle(
                          color: AppColors.orangeBase,
                          fontWeight: FontWeight.bold,
                        ),
                      ),
                      Row(
                        children: [
                          const Icon(Icons.star, size: 14, color: Colors.amber),
                          Text(' ${food.rating.toStringAsFixed(1)}'),
                        ],
                      ),
                    ],
                  ),
                ],
              ),
            ),
          ],
        ),
      ),
    );
  }
}

class _FoodImage extends StatelessWidget {
  const _FoodImage(this.url);

  final String url;

  @override
  Widget build(BuildContext context) {
    if (url.isEmpty) {
      return Container(
        color: AppColors.primaryYellow,
        child: const Icon(Icons.restaurant, size: 52, color: AppColors.orangeBase),
      );
    }
    return Image.network(
      url,
      fit: BoxFit.cover,
      errorBuilder: (_, _, _) => Container(
        color: AppColors.primaryYellow,
        child: const Icon(Icons.restaurant, size: 52, color: AppColors.orangeBase),
      ),
    );
  }
}

class _ErrorBanner extends StatelessWidget {
  const _ErrorBanner({required this.message, required this.onRetry});

  final String message;
  final VoidCallback onRetry;

  @override
  Widget build(BuildContext context) {
    return Container(
      margin: const EdgeInsets.only(bottom: 16),
      padding: const EdgeInsets.all(12),
      decoration: BoxDecoration(
        color: AppColors.lightOrange,
        borderRadius: BorderRadius.circular(12),
      ),
      child: Row(
        children: [
          const Icon(Icons.wifi_off, color: AppColors.orangeBase),
          10.widthBox,
          Expanded(child: Text(message)),
          TextButton(onPressed: onRetry, child: const Text('Retry')),
        ],
      ),
    );
  }
}

class _EmptyState extends StatelessWidget {
  const _EmptyState();

  @override
  Widget build(BuildContext context) {
    return const Padding(
      padding: EdgeInsets.all(24),
      child: Center(
        child: Text('No food found. Try another search.'),
      ),
    );
  }
}
