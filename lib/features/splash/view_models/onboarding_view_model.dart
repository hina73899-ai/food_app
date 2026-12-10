import 'package:flutter/material.dart';
import 'package:food_app/core/constants/app_assets.dart';
import 'package:food_app/core/storage/shared_prefs_service.dart';
import 'package:food_app/features/splash/models/onboarding_models.dart';
import 'package:food_app/features/splash/repositories/auth_repositories.dart';
import 'package:food_app/routes/router_name.dart';
import 'package:go_router/go_router.dart';

class OnboardingViewModel extends ChangeNotifier {
  final PageController pageController = PageController();
  final AuthRepositories _repositories = AuthRepositories();
  int _currentIndex = 0;

  int get currentIndex => _currentIndex;
  bool get isLastPage =>
      _currentIndex - 1 < pages.length && _currentIndex == pages.length - 1;
  bool? isLoading;
  String? errorMessage;
  List<String> favouriteItems = [];

  void addFavourite(String recipyTitle) {
    if (favouriteItems.contains(recipyTitle)) {
      favouriteItems.remove(recipyTitle);
      debugPrint('favouriteItems: $favouriteItems');
    } else {
      favouriteItems.add(recipyTitle);
      debugPrint('favouriteItems: $favouriteItems');
    }
    notifyListeners();
  }

  // Dynamic pages list jo pehle static hogi ya API se update hogi
  List<OnboardingModel> pages = [
    // const OnboardingModel(
    //   image: AppAssets.food,
    //   icon: Icons.receipt_long_outlined,
    //   title: 'Order For Food',
    //   description: 'Lorem ipsum dolor sit amet, consectetur adipiscing elit, sed do eiusmod tempor incididunt ut labore et dolore magna.',
    // ),
    // const OnboardingModel(
    //   image: AppAssets.food,
    //   icon: Icons.credit_card_outlined,
    //   title: 'Easy Payment',
    //   description: 'Lorem ipsum dolor sit amet, consectetur adipiscing elit, sed do eiusmod tempor incididunt ut labore et dolore magna.',
    // ),
  ];

  OnboardingViewModel() {
    loadOnboardingData();
  }

  Future<void> loadOnboardingData() async {
    isLoading = true;
    errorMessage = null;
    notifyListeners();
    try {
      final data = await _repositories.getApi();

      // API se aane wale data ko pages list me assign kar rahe hain
      pages = data.map<OnboardingModel>((item) {
        return OnboardingModel(
          image: item['image'] ?? AppAssets.food,
          icon: Icons.fastfood,
          title: item['name'] ?? "Order For Food",
          description: item['description'] ?? 'Lorem ipsum dolor sit amet...',
        );
      }).toList();

      isLoading = false;
      notifyListeners();
    } catch (e) {
      isLoading = false;
      errorMessage = e.toString();
      // Error aane par static fallback pages use honge jo already defined hain
      notifyListeners();
    }
  }

  void onPageChanged(int index) {
    _currentIndex = index;
    notifyListeners();
  }

  void nextPage() {
    pageController.nextPage(
      duration: const Duration(milliseconds: 400),
      curve: Curves.easeInOut,
    );
  }

  @override
  void dispose() {
    pageController.dispose();
    super.dispose();
  }

  void navigateToNextScreen(BuildContext context) async {
    await SharedPrefService.setOnboardingCompleted();

    if (context.mounted) {
      context.go(RouterName.mainScreen);
    }
  }
}
