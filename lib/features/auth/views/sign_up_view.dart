import 'package:material_ui/material_ui.dart';
import 'package:food_app/core/constants/app_colors.dart';
import 'package:food_app/core/extentions/space_extention.dart';
import 'package:food_app/core/widgets/app_button.dart';
import 'package:food_app/core/widgets/app_text_field.dart';
import 'package:food_app/features/auth/view_models/log_in_view_models.dart';
import 'package:food_app/routes/router_name.dart';
import 'package:go_router/go_router.dart';
import 'package:provider/provider.dart';

class SignUpView extends StatelessWidget {
  const SignUpView({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: AppColors.yellowBase,
      appBar: AppBar(
        backgroundColor: AppColors.yellowBase,
        foregroundColor: Colors.white,
        title: const Text('Create account'),
      ),
      body: Container(
        width: double.infinity,
        padding: const EdgeInsets.all(24),
        decoration: const BoxDecoration(
          color: AppColors.lightWhite,
          borderRadius: BorderRadius.vertical(top: Radius.circular(35)),
        ),
        child: Consumer<LogInViewModels>(
          builder: (_, viewModel, _) => ListView(
            children: [
              const Text(
                'Join YUMQUICK',
                style: TextStyle(fontSize: 28, fontWeight: FontWeight.bold),
              ),
              8.heightBox,
              const Text('Create an account to save favourites and order food.'),
              28.heightBox,
              AppTextField(
                hintText: 'Email',
                controller: viewModel.emailController,
                keyboardType: TextInputType.emailAddress,
                width: double.infinity,
              ),
              16.heightBox,
              AppTextField(
                hintText: 'Password (6+ characters)',
                controller: viewModel.passwordController,
                isPassword: true,
                width: double.infinity,
              ),
              24.heightBox,
              AppButton(
                text: viewModel.isLoading ? 'Creating...' : 'Create account',
                backgroundColor: AppColors.orangeBase,
                textColor: Colors.white,
                width: double.infinity,
                onPressed: viewModel.isLoading
                    ? () {}
                    : () => viewModel.signUp(context, () {
                        context.go(RouterName.homeScreen);
                      }),
              ),
              20.heightBox,
              TextButton(
                onPressed: () => context.go(RouterName.loginView),
                child: const Text('Already have an account? Log In'),
              ),
            ],
          ),
        ),
      ),
    );
  }
}
