import 'package:material_ui/material_ui.dart';
import 'package:food_app/core/constants/app_colors.dart';
import 'package:food_app/core/extentions/space_extention.dart';
import 'package:food_app/core/widgets/app_button.dart';
import 'package:food_app/features/auth/view_models/log_in_view_models.dart';
import 'package:food_app/routes/router_name.dart';
import 'package:go_router/go_router.dart';
import 'package:provider/provider.dart';

class SetFingerprintScreen extends StatefulWidget {
  const SetFingerprintScreen({super.key});

  @override
  State<SetFingerprintScreen> createState() => _SetFingerprintScreenState();
}

class _SetFingerprintScreenState extends State<SetFingerprintScreen> {
  // Yeh variable track karega ke fingerprint touch hua hai ya nahi
  bool _isTouched = false;

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: const Color(0xFFFFB74D), // App Theme Yellow/Orange color
      body: Column(
        children: [
          // Top Header Section
          Container(
            padding: const EdgeInsets.only(
              top: 50,
              left: 20,
              right: 20,
              bottom: 20,
            ),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                IconButton(
                  icon: const Icon(
                    Icons.arrow_back_ios,
                    color: Colors.white,
                    size: 20,
                  ),
                  onPressed: () => context.go(RouterName.homeScreen),
                ),
                const SizedBox(height: 10),
                const Center(
                  child: Text(
                    "Set Your Fingerprint",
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

          // Main Body White Container
          Expanded(
            child: Container(
              width: double.infinity,
              decoration: const BoxDecoration(
                color: Colors.white,
                borderRadius: BorderRadius.only(
                  topLeft: Radius.circular(30),
                  topRight: Radius.circular(30),
                ),
              ),
              child: Padding(
                padding: const EdgeInsets.all(24.0),
                child: Column(
                  mainAxisAlignment: MainAxisAlignment.center,
                  children: [
                    const Text(
                      "Place your finger on the scanner",
                      textAlign: TextAlign.center,
                      style: TextStyle(color: Colors.grey, fontSize: 14),
                    ),
                    const SizedBox(height: 40),

                    // Fingerprint Icon with GestureDetector
                    GestureDetector(
                      onTap: () {
                        final viewModel = context.read<LogInViewModels>();
                        viewModel.authenticateUser(context, () {
                          setState(() {
                            _isTouched = true;
                          });
                        });
                      },
                      child: Icon(
                        Icons.fingerprint,
                        size: 150,
                        // Agar touch hua toh dark orange, warna light orange color show hoga
                        color: _isTouched
                            ? const Color(0xFFE65100) // 2nd Screen Color
                            : const Color(0xFFFFCCBC), // 1st Screen Color
                      ),
                    ),
                    const SizedBox(height: 40),

                    // Skip and Continue Buttons
                    Row(
                      children: [
                        Expanded(
                          child: AppButton(
                            text: "Skip",
                            textColor: AppColors.orangeBase,
                            backgroundColor: AppColors.lightOrange,
                            onPressed: () {
                              context.go(RouterName.homeScreen);
                            },
                          ),
                        ),
                        16.widthBox,
                        Expanded(
                          child: AppButton(
                            text: "Continue",
                            textColor: AppColors.lightWhite,
                            backgroundColor: AppColors.orangeBase,
                            onPressed: () {
                              final viewModel = context.read<LogInViewModels>();
                              viewModel.authenticateUser(context, () {
                                context.go(RouterName.homeScreen);
                              });
                            },
                          ),
                        ),
                      ],
                    ),
                  ],
                ),
              ),
            ),
          ),
        ],
      ),
    );
  }
}
