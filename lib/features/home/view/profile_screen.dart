import 'package:material_ui/material_ui.dart';
import 'package:food_app/core/constants/app_colors.dart';
import 'package:food_app/core/extentions/space_extention.dart';
import 'package:food_app/core/storage/shared_prefs_service.dart';
import 'package:food_app/routes/router_name.dart';
import 'package:go_router/go_router.dart';

class ProfileScreen extends StatelessWidget {
  const ProfileScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text('Profile'),
        backgroundColor: AppColors.yellowBase,
      ),
      body: ListView(
        padding: const EdgeInsets.all(20),
        children: [
          const CircleAvatar(
            radius: 48,
            backgroundColor: AppColors.primaryYellow,
            child: Icon(
              Icons.person,
              size: 56,
              color: AppColors.orangeBase,
            ),
          ),
          16.heightBox,
          const Center(
            child: Text(
              'Demo User',
              style: TextStyle(fontSize: 22, fontWeight: FontWeight.bold),
            ),
          ),
          const Center(child: Text('demo@yumquick.app')),
          28.heightBox,
          ListTile(
            leading: const Icon(Icons.notifications_outlined),
            title: const Text('Notifications'),
            trailing: const Icon(Icons.chevron_right),
            onTap: () {},
          ),
          ListTile(
            leading: const Icon(Icons.lock_outline),
            title: const Text('Privacy & security'),
            trailing: const Icon(Icons.chevron_right),
            onTap: () {},
          ),
          ListTile(
            leading: const Icon(Icons.logout),
            title: const Text('Log out'),
            trailing: const Icon(Icons.chevron_right),
            onTap: () async {
              await SharedPrefService.clearAll();
              if (context.mounted) {
                context.go(RouterName.mainScreen);
              }
            },
          ),
        ],
      ),
    );
  }
}
