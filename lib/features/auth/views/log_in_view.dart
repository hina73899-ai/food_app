import 'package:material_ui/material_ui.dart';
import 'package:food_app/core/constants/app_colors.dart';
import 'package:food_app/core/constants/app_text_styles.dart';
import 'package:food_app/core/extentions/space_extention.dart';
import 'package:food_app/core/widgets/app_button.dart';
import 'package:food_app/core/widgets/app_text_field.dart';
import 'package:food_app/features/auth/view_models/log_in_view_models.dart';
import 'package:food_app/routes/router_name.dart';
import 'package:go_router/go_router.dart';
import 'package:provider/provider.dart';
import 'package:flutter_svg/flutter_svg.dart';

// import 'package:food_app/features/views/login_view_models';

class LogInView extends StatefulWidget {
  const LogInView({super.key});

  @override
  State<LogInView> createState() => _LogInViewState();
}

class _LogInViewState extends State<LogInView> {
  bool isTouch = false;
  @override
  Widget build(BuildContext context) {
    // final viewModel = context.watch<LogInViewModels>();
    return Scaffold(
      backgroundColor: AppColors.yellowBase, // Upar yellow background
      body: Column(
        children: [
          // ---------- TOP APP BAR / HEADER ----------
          SafeArea(
            child: Padding(
              padding: const EdgeInsets.symmetric(horizontal: 20, vertical: 12),
              child: Row(
                children: [
                  // GestureDetector(
                  //   onTap: () => Navigator.pop(context),
                  //   child: const Icon(
                  //     Icons.arrow_back_ios,
                  //     color: AppColors.orangeBase,
                  //     size: 20,
                  //   ),
                  // ),
                  const Expanded(
                    child: Text(
                      'Log In',
                      textAlign: TextAlign.center,
                      style: TextStyle(
                        fontFamily: AppTextStyles.leagueSpartan,
                        fontSize: 24,
                        fontWeight: FontWeight.w700,
                        color: AppColors.lightWhite,
                      ),
                    ),
                  ),
                  20.widthBox,
                ],
              ),
            ),
          ),
          20.heightBox,

          // ---------- BOTTOM ROUNDED CONTENT CARD ----------
          Expanded(
            child: Container(
              width: double.infinity,
              padding: const EdgeInsets.symmetric(horizontal: 24, vertical: 28),
              decoration: const BoxDecoration(
                color: AppColors.lightWhite,
                borderRadius: BorderRadius.only(
                  topLeft: Radius.circular(35),
                  topRight: Radius.circular(35),
                ),
              ),
              child: SingleChildScrollView(
                child: Consumer<LogInViewModels>(
                  builder: (context, viewModel, child) {
                    return Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        // Welcome Title
                        const Text(
                          'Welcome',
                          style: TextStyle(
                            fontFamily: AppTextStyles.leagueSpartan,
                            fontSize: 26,
                            fontWeight: FontWeight.w800,
                            color: AppColors.brown,
                          ),
                        ),
                        8.heightBox,

                        // Description
                        Text(
                          'Enter your email and password to log in',
                          style: AppTextStyles.bodyMedium14.copyWith(
                            color: AppColors.brown.withValues(alpha: 0.7),
                            height: 1.4,
                          ),
                        ),
                        24.heightBox,

                        // Email / Mobile Field Label
                        const Text(
                          'Email or Mobile Number',
                          style: TextStyle(
                            fontFamily: AppTextStyles.leagueSpartan,
                            fontSize: 15,
                            fontWeight: FontWeight.w600,
                            color: AppColors.brown,
                          ),
                        ),
                        8.heightBox,
                        AppTextField(
                          hintText: 'example@example.com',
                          controller: viewModel.emailController,
                          keyboardType: TextInputType.emailAddress,

                          width: double.infinity,
                          contentPadding: EdgeInsets.symmetric(
                            horizontal: 16,
                            vertical: 1,
                          ),
                        ),
                        20.heightBox,

                        // Password Field Label
                        const Text(
                          'Password',
                          style: TextStyle(
                            fontFamily: AppTextStyles.leagueSpartan,
                            fontSize: 15,
                            fontWeight: FontWeight.w600,
                            color: AppColors.brown,
                          ),
                        ),
                        8.heightBox,
                        AppTextField(
                          hintText: '************',
                          controller: viewModel.passwordController,
                          isPassword: true,
                          //see
                          width: double.infinity,
                          contentPadding: EdgeInsets.symmetric(
                            horizontal: 16,
                            vertical: 16,
                          ),
                        ),
                        10.heightBox,

                        // Forgot Password
                        Align(
                          alignment: Alignment.centerRight,
                          child: TextButton(
                            onPressed: () {
                              context.go(RouterName.forgotPassword);
                            },
                            child: const Text(
                              'Forgot Password',
                              style: TextStyle(
                                fontFamily: AppTextStyles.leagueSpartan,
                                fontSize: 14,
                                fontWeight: FontWeight.w600,
                                color: AppColors.orangeBase,
                              ),
                            ),
                          ),
                        ),
                        20.heightBox,

                        // Log In Button
                        Center(
                          child: AppButton(
                            text: viewModel.isLoading
                                ? 'Logging in...'
                                : 'Log In',
                            isLoading: viewModel.isLoading,
                            onPressed: () {
                              viewModel.loginUser(context, () {
                                context.go(RouterName.homeScreen);
                              });
                            },
                            backgroundColor: AppColors.orangeBase,
                            textColor: AppColors.lightWhite,
                            width: 250,
                            height: 50,
                            borderRadius: 25,
                          ),
                        ),
                        24.heightBox,

                        // 'or' Divider text
                        const Center(
                          child: Text(
                            'or',
                            style: TextStyle(
                              fontFamily: AppTextStyles.leagueSpartan,
                              fontSize: 14,
                              color: AppColors.brown,
                            ),
                          ),
                        ),
                        16.heightBox,

                        // Social Media / Fingerprint Login Icons Row
                        Row(
                          mainAxisAlignment: MainAxisAlignment.center,
                          children: [
                            GestureDetector(
                              onTap: () {
                                if (viewModel.isGoogleLoading) return;
                                viewModel.signInWithGoogle(context, () {
                                  context.go(RouterName.homeScreen);
                                });
                              },
                              child: Container(
                                height: 48,
                                width: 48,
                                decoration: BoxDecoration(
                                  shape: BoxShape.circle,
                                  border: Border.all(
                                    color: AppColors.orangeBase,
                                    width: 1.5,
                                  ),
                                  color: AppColors.lightWhite,
                                ),
                                alignment: Alignment.center,
                                child: viewModel.isGoogleLoading
                                    ? const SizedBox(
                                        width: 20,
                                        height: 20,
                                        child: CircularProgressIndicator(
                                          strokeWidth: 2,
                                          valueColor:
                                              AlwaysStoppedAnimation<Color>(
                                                AppColors.orangeBase,
                                              ),
                                        ),
                                      )
                                    : SvgPicture.asset(
                                        'assets/icons/google (4).svg',
                                        width: 24,
                                        height: 24,
                                        fit: BoxFit.contain,
                                      ),
                              ),
                            ),
                            // 16.widthBox,
                            // _buildSocialIcon(Icons.facebook, () {}),
                            16.widthBox,
                            GestureDetector(
                              onTap: () async {
                                setState(() {
                                  isTouch = true;
                                });
                                await viewModel.authenticateUser(context, () {
                                  context.go(RouterName.homeScreen);
                                });
                              },
                              child: Container(
                                height: 48,
                                width: 48,
                                decoration: BoxDecoration(
                                  color: AppColors.lightWhite,
                                  shape: BoxShape.circle,
                                  border: BoxBorder.all(
                                    color: AppColors.orangeBase,
                                    width: 1.5,
                                  ),
                                ),
                                child: Icon(
                                  Icons.fingerprint,
                                  color: AppColors.orangeBase,
                                  size: 25,
                                ),
                              ),
                            ),
                          ],
                        ),
                        30.heightBox,

                        // Don't have an account? Sign Up
                        Row(
                          mainAxisAlignment: MainAxisAlignment.center,
                          children: [
                            Text(
                              "Don't have an account? ",
                              style: AppTextStyles.bodyMedium14.copyWith(
                                color: AppColors.brown,
                              ),
                            ),
                            GestureDetector(
                              onTap: () {
                                context.go(RouterName.signup);
                              },
                              child: const Text(
                                'Sign Up',
                                style: TextStyle(
                                  fontFamily: AppTextStyles.leagueSpartan,
                                  fontSize: 14,
                                  fontWeight: FontWeight.w700,
                                  color: AppColors.orangeBase,
                                ),
                              ),
                            ),
                          ],
                        ),
                      ],
                    );
                  },
                ),
              ),
            ),
          ),
        ],
      ),
    );
  }
}
