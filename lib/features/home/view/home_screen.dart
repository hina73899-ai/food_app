import 'package:flutter/material.dart';
import 'package:food_app/core/constants/app_colors.dart';
import 'package:food_app/core/constants/app_text_styles.dart';
import 'package:food_app/core/extentions/space_extention.dart';
import 'package:food_app/core/widgets/app_text_field.dart';

class HomeScreen extends StatefulWidget {
  const HomeScreen({super.key});

  @override
  State<HomeScreen> createState() => _HomeScreenState();
}

class _HomeScreenState extends State<HomeScreen> {
  final TextEditingController _searchController = TextEditingController();
  int _navIndex = 0;
  int _bannerIndex = 2;

  final List<_Category> _categories = const [
    _Category('Snacks', Icons.ramen_dining_outlined),
    _Category('Meal', Icons.restaurant_outlined),
    _Category('Vegan', Icons.eco_outlined),
    _Category('Dessert', Icons.cake_outlined),
    _Category('Drinks', Icons.local_drink_outlined),
  ];

  // Put images in assets/images/ and declare them in pubspec.yaml
  final List<_Food> _bestSellers = const [
    _Food('assets/images/sushi.jpg', r'$103.0'),
    _Food('assets/images/curry.jpg', r'$50.0'),
    _Food('assets/images/lasagna.jpg', r'$12.99'),
    _Food('assets/images/cupcake.jpg', r'$8.20'),
  ];

  final List<_Food> _recommended = const [
    _Food('assets/images/burger.jpg', r'$10.0', rating: '5.0'),
    _Food('assets/images/spring_roll.jpg', r'$25.0', rating: '5.0'),
  ];
  final List favrt = [];
  @override
  void dispose() {
    _searchController.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: AppColors.yellowBase,
      body: Stack(
        children: [
          Column(
            children: [
              _buildHeader(context),
              Expanded(
                child: Container(
                  width: double.infinity,
                  decoration: const BoxDecoration(
                    color: AppColors.lightWhite,
                    borderRadius: BorderRadius.vertical(
                      top: Radius.circular(36),
                    ),
                  ),
                  child: SingleChildScrollView(
                    padding: const EdgeInsets.fromLTRB(16, 20, 16, 110),
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        _buildCategories(),
                        18.heightBox,
                        _buildSectionTitle('Best Seller', showViewAll: true),
                        Divider(
                          color: AppColors.orangeBase.withOp(0.3),
                          height: 14,
                          thickness: 1,
                        ),
                        8.heightBox,
                        _buildBestSellers(),
                        18.heightBox,
                        _buildPromoBanner(),
                        10.heightBox,
                        _buildDots(),
                        14.heightBox,
                        _buildSectionTitle('Recommend'),
                        12.heightBox,
                        _buildRecommended(),
                      ],
                    ),
                  ),
                ),
              ),
            ],
          ),
          Positioned(left: 0, right: 0, bottom: 0, child: _buildBottomNav()),
        ],
      ),
    );
  }

  // ---- Header (uses AppTextField for search) ------------------------------
  Widget _buildHeader(BuildContext context) {
    // total width - side padding(32) - 3 icons(3*32) - gaps(2*8) - gap(12)
    final double searchWidth = context.screenWidth - 32 - 96 - 16 - 12;

    return SafeArea(
      bottom: false,
      child: Padding(
        padding: const EdgeInsets.fromLTRB(16, 12, 16, 18),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Row(
              children: [
                AppTextField(
                  hintText: 'Search',
                  controller: _searchController,
                  width: searchWidth,
                  fillColor: Colors.white,
                  // borderRadius: 20,
                  contentPadding: const EdgeInsets.symmetric(horizontal: 14),
                  // suffixIcon: Icons.tune,
                  suffixIcon: Icon(
                    Icons.tune,
                    color: AppColors.brown,
                    size: 12,
                  ),
                  isSuffixCircle: true,
                  // suffixCircleColor: AppColors.orangeBase,
                  onSuffixTap: () {
                    // open filter
                  },
                ),
                12.widthBox,
                _circleIcon(Icons.shopping_cart_outlined),
                8.widthBox,
                _circleIcon(Icons.notifications_none),
                8.widthBox,
                _circleIcon(Icons.person_outline),
              ],
            ),
            18.heightBox,
            Text(
              'Good Morning',
              style: AppTextStyles.headingExtraBold24.copyWith(
                color: Colors.white,
                fontSize: 34,
                height: 1.1,
              ),
            ),
            Text(
              "Rise And Shine! It's Breakfast Time",
              style: AppTextStyles.bodyMedium14.copyWith(
                color: AppColors.orangeBase,
                fontSize: 13,
                fontWeight: FontWeight.w600,
              ),
            ),
          ],
        ),
      ),
    );
  }

  Widget _circleIcon(IconData icon) {
    return Container(
      width: 32,
      height: 32,
      decoration: BoxDecoration(
        color: Colors.white,
        shape: BoxShape.circle,
        border: Border.all(color: AppColors.orangeBase, width: 1.2),
      ),
      child: Icon(icon, size: 17, color: AppColors.orangeBase),
    );
  }

  // ---- Categories ---------------------------------------------------------
  Widget _buildCategories() {
    return Row(
      mainAxisAlignment: MainAxisAlignment.spaceBetween,
      children: _categories.map((c) {
        return Column(
          children: [
            Container(
              width: 54,
              height: 64,
              decoration: BoxDecoration(
                color: AppColors.primaryYellow,
                borderRadius: BorderRadius.circular(30),
              ),
              child: Icon(c.icon, size: 30, color: AppColors.orangeBase),
            ),
            6.heightBox,
            Text(
              c.label,
              style: AppTextStyles.bodyMedium14.copyWith(
                fontSize: 12,
                color: AppColors.lightBlack,
              ),
            ),
          ],
        );
      }).toList(),
    );
  }

  // ---- Section title ------------------------------------------------------
  Widget _buildSectionTitle(String title, {bool showViewAll = false}) {
    return Row(
      mainAxisAlignment: MainAxisAlignment.spaceBetween,
      children: [
        Text(
          title,
          style: AppTextStyles.headingExtraBold24.copyWith(
            fontSize: 18,
            color: AppColors.lightBlack,
          ),
        ),
        if (showViewAll)
          GestureDetector(
            onTap: () {},
            child: Row(
              children: [
                Text(
                  'View All',
                  style: AppTextStyles.bodyMedium14.copyWith(
                    fontSize: 12,
                    fontWeight: FontWeight.w700,
                    color: AppColors.orangeBase,
                  ),
                ),
                6.widthBox,
                const Icon(
                  Icons.chevron_right,
                  size: 18,
                  color: AppColors.orangeBase,
                ),
              ],
            ),
          ),
      ],
    );
  }

  // ---- Best sellers -------------------------------------------------------
  Widget _buildBestSellers() {
    return Row(
      children: List.generate(_bestSellers.length, (i) {
        return Expanded(
          child: Padding(
            padding: EdgeInsets.only(
              right: i == _bestSellers.length - 1 ? 0 : 8,
            ),
            child: AspectRatio(
              aspectRatio: 0.68,
              child: _FoodCard(food: _bestSellers[i], priceFontSize: 12),
            ),
          ),
        );
      }),
    );
  }

  // ---- Promo banner -------------------------------------------------------
  Widget _buildPromoBanner() {
    return Container(
      height: 100,
      decoration: BoxDecoration(
        color: AppColors.orangeBase,
        borderRadius: BorderRadius.circular(24),
      ),
      clipBehavior: Clip.antiAlias,
      child: Stack(
        children: [
          Positioned(top: -26, left: 70, child: _ring(60)),
          Positioned(bottom: -22, left: -22, child: _ring(50)),
          Positioned(
            right: 0,
            top: 0,
            bottom: 0,
            width: 170,
            child: const ClipRRect(
              borderRadius: BorderRadius.horizontal(
                left: Radius.circular(50),
                right: Radius.circular(24),
              ),
              child: _FoodImage('assets/images/pizza.jpg'),
            ),
          ),
          Positioned(
            left: 16,
            top: 0,
            bottom: 0,
            child: Column(
              mainAxisAlignment: MainAxisAlignment.center,
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(
                  'Experience our\ndelicious new dish',
                  style: AppTextStyles.bodyMedium14.copyWith(
                    color: Colors.white,
                    fontSize: 13,
                    height: 1.2,
                  ),
                ),
                4.heightBox,
                Text(
                  '30% OFF',
                  style: AppTextStyles.headingExtraBold24.copyWith(
                    color: Colors.white,
                    fontSize: 26,
                  ),
                ),
              ],
            ),
          ),
        ],
      ),
    );
  }

  Widget _ring(double size) {
    return Container(
      width: size,
      height: size,
      decoration: BoxDecoration(
        shape: BoxShape.circle,
        border: Border.all(color: AppColors.yellowBase, width: 8),
      ),
    );
  }

  Widget _buildDots() {
    return Row(
      mainAxisAlignment: MainAxisAlignment.center,
      children: List.generate(5, (i) {
        final active = i == _bannerIndex;
        return GestureDetector(
          onTap: () => setState(() => _bannerIndex = i),
          child: Container(
            margin: const EdgeInsets.symmetric(horizontal: 2),
            width: active ? 18 : 14,
            height: 4,
            decoration: BoxDecoration(
              color: active ? AppColors.orangeBase : AppColors.primaryYellow,
              borderRadius: BorderRadius.circular(4),
            ),
          ),
        );
      }),
    );
  }

  // ---- Recommended --------------------------------------------------------
  Widget _buildRecommended() {
    return Row(
      children: List.generate(_recommended.length, (i) {
        return Expanded(
          child: Padding(
            padding: EdgeInsets.only(right: i == 0 ? 10 : 0),
            child: SizedBox(
              height: 112,
              child: _FoodCard(
                food: _recommended[i],
                priceFontSize: 13,
                icon: favrt.contains(i)
                    ? Icons.favorite
                    : Icons.favorite_border_outlined,
                onTap: () {
                  if (favrt.contains(i)) {
                    favrt.remove(i);
                    setState(() {});
                  } else {
                    favrt.add(i);
                    setState(() {});
                  }
                  print('favrt: $favrt');
                },
              ),
            ),
          ),
        );
      }),
    );
  }

  // ---- Bottom navigation --------------------------------------------------
  Widget _buildBottomNav() {
    const icons = [
      Icons.home_outlined,
      Icons.room_service_outlined,
      Icons.favorite_border,
      Icons.assignment_outlined,
      Icons.headset_mic_outlined,
    ];

    return Container(
      height: 76,
      padding: const EdgeInsets.only(bottom: 8),
      decoration: const BoxDecoration(
        color: AppColors.orangeBase,
        borderRadius: BorderRadius.vertical(top: Radius.circular(30)),
      ),
      child: Row(
        mainAxisAlignment: MainAxisAlignment.spaceEvenly,
        children: List.generate(icons.length, (i) {
          final selected = i == _navIndex;
          return GestureDetector(
            onTap: () => setState(() => _navIndex = i),
            behavior: HitTestBehavior.opaque,
            child: Padding(
              padding: const EdgeInsets.all(8),
              child: Icon(
                icons[i],
                size: 28,
                color: selected
                    ? AppColors.lightWhite
                    : AppColors.lightWhite.withOp(0.8),
              ),
            ),
          );
        }),
      ),
    );
  }
}

// ============================================================================
// Models
// ============================================================================
class _Category {
  final String label;
  final IconData icon;
  const _Category(this.label, this.icon);
}

class _Food {
  final String image;
  final String price;
  final String? rating;
  const _Food(this.image, this.price, {this.rating});
}

// ============================================================================
// Reusable widgets
// ============================================================================
class _FoodImage extends StatelessWidget {
  final String path;
  const _FoodImage(this.path);

  @override
  Widget build(BuildContext context) {
    return Image.asset(
      path,
      fit: BoxFit.cover,
      width: double.infinity,
      height: double.infinity,
      errorBuilder: (_, context, index) => Container(
        color: AppColors.lightBlack,
        child: Icon(Icons.fastfood, color: AppColors.lightWhite.withOp(0.5)),
      ),
    );
  }
}

class _FoodCard extends StatelessWidget {
  final _Food food;
  final double priceFontSize;
  final VoidCallback? onTap;
  final IconData? icon;

  const _FoodCard({
    required this.food,
    required this.priceFontSize,
    this.onTap,
    this.icon,
  });

  @override
  Widget build(BuildContext context) {
    return ClipRRect(
      borderRadius: BorderRadius.circular(22),
      child: Stack(
        fit: StackFit.expand,
        children: [
          _FoodImage(food.image),
          if (food.rating != null)
            Positioned(
              top: 8,
              left: 8,
              child: Container(
                padding: const EdgeInsets.symmetric(horizontal: 6, vertical: 2),
                decoration: BoxDecoration(
                  color: Colors.white,
                  borderRadius: BorderRadius.circular(10),
                ),
                child: Row(
                  mainAxisSize: MainAxisSize.min,
                  children: [
                    Text(
                      food.rating!,
                      style: AppTextStyles.bodyMedium14.copyWith(
                        fontSize: 10,
                        color: AppColors.lightBlack,
                      ),
                    ),
                    2.widthBox,
                    const Icon(Icons.star, size: 10, color: Colors.amber),
                    3.widthBox,
                    GestureDetector(
                      onTap: onTap,
                      child: Icon(icon, size: 10, color: AppColors.orangeBase),
                    ),
                  ],
                ),
              ),
            ),
          Positioned(
            right: 0,
            bottom: 8,
            child: Container(
              padding: const EdgeInsets.symmetric(horizontal: 8, vertical: 3),
              decoration: const BoxDecoration(
                color: AppColors.orangeBase,
                borderRadius: BorderRadius.all(Radius.circular(10)),
              ),
              child: Text(
                food.price,
                style: AppTextStyles.bodyMedium14.copyWith(
                  color: Colors.white,
                  fontSize: priceFontSize,
                  fontWeight: FontWeight.w700,
                ),
              ),
            ),
          ),
        ],
      ),
    );
  }
}
