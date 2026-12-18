import 'package:material_ui/material_ui.dart';
import 'package:food_app/core/constants/app_assets.dart';
import 'package:food_app/core/constants/app_colors.dart';
import 'package:food_app/core/constants/app_text_styles.dart';
import 'package:food_app/core/extentions/space_extention.dart';
import 'package:food_app/core/widgets/app_button.dart';
import 'package:food_app/routes/router_name.dart';
import 'package:go_router/go_router.dart'; // Adjust path if needed

class MainScreen extends StatelessWidget {
  const MainScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: AppColors.orangeBase, // Background Orange Color
      body: SafeArea(
        child: Padding(
          padding: const EdgeInsets.symmetric(horizontal: 24.0),
          child: Column(
            mainAxisAlignment: MainAxisAlignment.center,
            children: [
              const Spacer(),

              // Heart Logo
              Image.asset(
                AppAssets.logos,
                width: 180,
                height: 180,
                fit: BoxFit.contain,
                errorBuilder: (context, error, stackTrace) {
                  return const Icon(
                    Icons.broken_image,
                    size: 80,
                    color: AppColors.lightBlack,
                  );
                },
              ),
              24.heightBox,

              // Description Text
              Text(
                // 'Lorem ipsum dolor sit amet, consectetur adipiscing elit, sed do eiusmod.',
                'Enjoy your favorite meals and tasty food with ease from our app!',
                textAlign: TextAlign.center,
                style: AppTextStyles.bodyMedium14.copyWith(
                  color: AppColors.lightWhite,
                ),
              ),

              12.heightBox,

              // Log In Button
              AppButton(
                text: "Log In",
                backgroundColor: AppColors.yellowBase,
                textColor: AppColors.orangeBase,
                onPressed: () {
                  context.go(RouterName.loginView);
                  // Navigate to Login Screen
                },
              ),
              4.heightBox,

              // Sign Up Button
              AppButton(
                text: "Sign Up",
                backgroundColor: AppColors.primaryYellow,
                textColor: AppColors.orangeBase,
                onPressed: () {
                  context.go(RouterName.signup);
                },
              ),
              32.heightBox,
            ],
          ),
        ),
      ),
    );
  }
}
