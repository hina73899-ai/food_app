import 'package:flutter/material.dart';
import 'package:food_app/core/constants/app_colors.dart';
import 'package:food_app/core/constants/app_text_styles.dart';
import 'package:food_app/core/extentions/space_extention.dart';
import 'package:food_app/core/widgets/app_button.dart';
import 'package:food_app/features/splash/view_models/onboarding_view_model.dart';
import 'package:food_app/routes/router_name.dart';
import 'package:go_router/go_router.dart';
import 'package:provider/provider.dart';

class OnboardingScreen extends StatelessWidget {
  const OnboardingScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return ChangeNotifierProvider(
      create: (_) => OnboardingViewModel(),
      child: const _OnboardingContent(),
    );
  }
}

class _OnboardingContent extends StatefulWidget {
  const _OnboardingContent();

  @override
  State<_OnboardingContent> createState() => _OnboardingContentState();
}

class _OnboardingContentState extends State<_OnboardingContent> {
  void _navigateToNextScreen(BuildContext context) {
    context.go(RouterName.mainScreen);
  }

  @override
  Widget build(BuildContext context) {
    final viewModel = context.watch<OnboardingViewModel>();

    // 1. Agar data load ho raha hai, toh sirf clean loading spinner dikhayein
    if (viewModel.isLoading == true || viewModel.pages.isEmpty) {
      return Scaffold(
        backgroundColor: AppColors.lightWhite,
        body: const Center(
          child: CircularProgressIndicator(
            color: AppColors.orangeBase,
          ),
        ),
      );
    }

    final currentPage = viewModel.pages[viewModel.currentIndex];

    return Scaffold(
      backgroundColor: AppColors.lightWhite,
      body: Column(
        children: [
          // ---------- IMAGE SECTION (sirf upar ka hissa) ----------
          Expanded(
            child: Stack(
              children: [
                PageView.builder(
                  controller: viewModel.pageController,
                  itemCount: viewModel.pages.length,
                  onPageChanged: viewModel.onPageChanged,
                  itemBuilder: (context, index) {
                    final pageItem = viewModel.pages[index];
                    return pageItem.image.startsWith('http')
                        ? Image.network(
                            pageItem.image,
                            height: double.infinity,
                            width: double.infinity,
                            fit: BoxFit.cover,
                            errorBuilder: (context, error, stackTrace) =>
                                Container(
                              decoration: const BoxDecoration(
                                color: AppColors.brown,
                              ),
                              child: const Icon(Icons.broken_image, size: 50, color: Colors.white),
                            ),
                          )
                        : Image.asset(
                            pageItem.image,
                            width: double.infinity,
                            height: double.infinity,
                            fit: BoxFit.cover,
                          );
                  },
                ),

                // Skip button (image ke upar)
                SafeArea(
                  child: Align(
                    alignment: Alignment.topRight,
                    child: Padding(
                      padding: const EdgeInsets.only(top: 12, right: 20),
                      child: GestureDetector(
                        behavior: HitTestBehavior.opaque,
                        onTap: () => _navigateToNextScreen(context),
                        child: Row(
                          mainAxisSize: MainAxisSize.min,
                          children: [
                            Text(
                              'Skip',
                              style: AppTextStyles.bodyMedium14.copyWith(
                                color: AppColors.orangeBase,
                              ),
                            ),
                            2.widthBox,
                            const Icon(
                              Icons.chevron_right,
                              size: 18,
                              color: AppColors.orangeBase,
                            ),
                          ],
                        ),
                      ),
                    ),
                  ),
                ),
              ],
            ),
          ),

          // ---------- CONTENT CARD (image ke neeche, rounded) ----------
          Transform.translate(
            offset: const Offset(0, -30),
            child: Container(
              width: double.infinity,
              padding: const EdgeInsets.symmetric(
                horizontal: 32,
                vertical: 24,
              ),
              decoration: const BoxDecoration(
                color: AppColors.lightWhite,
                borderRadius: BorderRadius.only(
                  topLeft: Radius.circular(30),
                  topRight: Radius.circular(30),
                ),
              ),
              child: Column(
                mainAxisSize: MainAxisSize.min,
                children: [
                  Icon(
                    currentPage.icon,
                    size: 44,
                    color: AppColors.orangeBase,
                  ),
                  16.heightBox,
                  Text(
                    currentPage.title,
                    textAlign: TextAlign.center,
                    style: AppTextStyles.interHeadingExtraBold24.copyWith(
                      color: AppColors.orangeBase,
                    ),
                  ),
                  16.heightBox,
                  Text(
                    currentPage.description,
                    textAlign: TextAlign.center,
                    style: AppTextStyles.bodyMedium14.copyWith(
                      color: AppColors.brown,
                    ),
                  ),
                  24.heightBox,
                  Row(
                    mainAxisAlignment: MainAxisAlignment.center,
                    children: List.generate(
                      viewModel.pages.length,
                      (index) => _buildDot(index == viewModel.currentIndex),
                    ),
                  ),
                  24.heightBox,
                  SizedBox(
                    width: 150,
                    child: AppButton(
                      text: viewModel.isLastPage ? 'Get Started' : 'Next',
                      onPressed: () {
                        if (viewModel.isLastPage) {
                          _navigateToNextScreen(context);
                        } else {
                          viewModel.nextPage();
                        }
                      },
                      backgroundColor: AppColors.orangeBase,
                      textColor: AppColors.lightWhite,
                    ),
                  ),
                  30.heightBox,
                ],
              ),
            ),
          ),
        ],
      ),
    );
  }

  Widget _buildDot(bool isActive) {
    return AnimatedContainer(
      duration: const Duration(milliseconds: 250),
      margin: const EdgeInsets.symmetric(horizontal: 3),
      width: isActive ? 28 : 20,
      height: 4,
      decoration: BoxDecoration(
        color: isActive
            ? AppColors.orangeBase
            : AppColors.yellowBase.withValues(alpha: 0.5),
        borderRadius: BorderRadius.circular(10),
      ),
    );
  }
}