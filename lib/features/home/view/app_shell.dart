import 'package:material_ui/material_ui.dart';
import 'package:food_app/core/constants/app_colors.dart';
import 'package:food_app/features/home/view/cart_screen.dart';
import 'package:food_app/features/home/view/favorites_screen.dart';
import 'package:food_app/features/home/view/home_screen.dart';
import 'package:food_app/features/home/view/menu_screen.dart';
import 'package:food_app/features/home/view/orders_screen.dart';
import 'package:food_app/features/home/view/profile_screen.dart';
import 'package:food_app/features/home/view/support_screen.dart';

class AppShell extends StatefulWidget {
  const AppShell({super.key});

  @override
  State<AppShell> createState() => _AppShellState();
}

class _AppShellState extends State<AppShell> {
  int _index = 0;

  void _openScreen(Widget screen) {
    Navigator.push(context, MaterialPageRoute(builder: (_) => screen));
  }

  @override
  Widget build(BuildContext context) {
    final screens = [
      HomeScreen(
        onCart: () => _openScreen(const CartScreen()),
        onProfile: () => _openScreen(const ProfileScreen()),
      ),
      const MenuScreen(),
      const FavoritesScreen(),
      const OrdersScreen(),
      const SupportScreen(),
    ];

    return Scaffold(
      body: IndexedStack(index: _index, children: screens),
      bottomNavigationBar: NavigationBar(
        selectedIndex: _index,
        backgroundColor: AppColors.orangeBase,
        indicatorColor: AppColors.yellowBase,
        onDestinationSelected: (index) => setState(() => _index = index),
        destinations: const [
          NavigationDestination(
            icon: Icon(Icons.home_outlined, color: Colors.white),
            selectedIcon: Icon(Icons.home, color: AppColors.lightBlack),
            label: 'Home',
          ),
          NavigationDestination(
            icon: Icon(Icons.restaurant_menu_outlined, color: Colors.white),
            selectedIcon: Icon(Icons.restaurant_menu, color: AppColors.lightBlack),
            label: 'Menu',
          ),
          NavigationDestination(
            icon: Icon(Icons.favorite_border, color: Colors.white),
            selectedIcon: Icon(Icons.favorite, color: AppColors.lightBlack),
            label: 'Favorites',
          ),
          NavigationDestination(
            icon: Icon(Icons.receipt_long_outlined, color: Colors.white),
            selectedIcon: Icon(Icons.receipt_long, color: AppColors.lightBlack),
            label: 'Orders',
          ),
          NavigationDestination(
            icon: Icon(Icons.support_agent_outlined, color: Colors.white),
            selectedIcon: Icon(Icons.support_agent, color: AppColors.lightBlack),
            label: 'Support',
          ),
        ],
      ),
    );
  }
}
