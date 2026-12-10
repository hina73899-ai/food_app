import 'package:flutter/material.dart';
import 'package:firebase_core/firebase_core.dart'; // <-- 1. Yeh import karein
import 'firebase_options.dart'; // <-- 2. Yeh file flutterfire configure ne banai hai
import 'package:food_app/features/auth/view_models/log_in_view_models.dart';
import 'package:food_app/routes/app_routers.dart';
import 'package:provider/provider.dart';
import 'core/storage/shared_prefs_service.dart';
import 'features/splash/view_models/onboarding_view_model.dart';

void main() async {
  WidgetsFlutterBinding.ensureInitialized();
  
  // 3. Firebase ko initialize karein (ZAROORI HAI)
  await Firebase.initializeApp(
    options: DefaultFirebaseOptions.currentPlatform,
  );
  
  // SharedPreferences se check kar rahe hain ke pehli baar app khuli hai ya nahi
  bool isFirstTime = await SharedPrefService.isFirstTimeUser();

  runApp(MyApp(isFirstTime: isFirstTime));
}

class MyApp extends StatelessWidget {
  final bool isFirstTime;
  const MyApp({super.key, required this.isFirstTime});

  @override
  Widget build(BuildContext context) {
    return MultiProvider(
      providers: [
        ChangeNotifierProvider(create: (_) => OnboardingViewModel()),
        ChangeNotifierProvider(create: (_) => LogInViewModels()),
      ],
      child: MaterialApp.router(
        debugShowCheckedModeBanner: false,
        title: 'YUMQUICK',
        theme: ThemeData(
          primarySwatch: Colors.orange,
        ),
        routerConfig: AppRouters.router,
      ),
    );
  }
}