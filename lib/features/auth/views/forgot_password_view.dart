import 'package:material_ui/material_ui.dart';
import 'package:food_app/core/constants/app_colors.dart';
import 'package:food_app/core/extentions/space_extention.dart';
import 'package:food_app/core/widgets/app_button.dart';
import 'package:food_app/core/widgets/app_text_field.dart';
import 'package:food_app/features/auth/view_models/log_in_view_models.dart';
import 'package:food_app/routes/router_name.dart';
import 'package:go_router/go_router.dart';
import 'package:provider/provider.dart';

class ForgotPasswordView extends StatelessWidget {
  const ForgotPasswordView({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: AppColors.yellowBase,
      appBar: AppBar(
        backgroundColor: AppColors.yellowBase,
        foregroundColor: Colors.white,
        title: const Text('Forgot password'),
        leading: IconButton(
          onPressed: () => context.go(RouterName.loginView),
          icon: const Icon(Icons.arrow_back),
        ),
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
                'Reset your password',
                style: TextStyle(fontSize: 28, fontWeight: FontWeight.bold),
              ),
              8.heightBox,
              const Text(
                'Enter your account email and we will send a reset link.',
              ),
              28.heightBox,
              AppTextField(
                hintText: 'Email',
                controller: viewModel.emailController,
                keyboardType: TextInputType.emailAddress,
                width: double.infinity,
              ),
              24.heightBox,
              AppButton(
                text: viewModel.isLoading ? 'Sending...' : 'Send reset email',
                backgroundColor: AppColors.orangeBase,
                textColor: Colors.white,
                width: double.infinity,
                onPressed: viewModel.isLoading
                    ? () {}
                    : () => viewModel.sendPasswordReset(context),
              ),
            ],
          ),
        ),
      ),
    );
  }
}
