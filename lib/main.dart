import 'package:material_ui/material_ui.dart';
import 'package:firebase_core/firebase_core.dart'; // <-- 1. Yeh import karein
import 'package:hive_flutter/hive_flutter.dart';

import 'firebase_options.dart'; // <-- 2. Yeh file flutterfire configure ne banai hai

import 'package:food_app/features/auth/view_models/log_in_view_models.dart';
import 'package:food_app/routes/app_routers.dart';
import 'package:provider/provider.dart';

import 'core/storage/shared_prefs_service.dart';
import 'features/home/providers/food_provider.dart';
import 'features/splash/view_models/onboarding_view_model.dart';

void main() async {
  WidgetsFlutterBinding.ensureInitialized();

  await Hive.initFlutter();
  final appBox = await Hive.openBox('food_app');

  try {
    await Firebase.initializeApp(
      options: DefaultFirebaseOptions.currentPlatform,
    );
  } catch (error, stackTrace) {
    debugPrint('Firebase initialization failed: $error');
    debugPrintStack(stackTrace: stackTrace);
  }

  // SharedPreferences se check kar rahe hain ke pehli baar app khuli hai ya nahi
  bool isFirstTime = await SharedPrefService.isFirstTimeUser();

  runApp(MyApp(isFirstTime: isFirstTime, appBox: appBox));
}

class MyApp extends StatelessWidget {
  final bool isFirstTime;
  final Box appBox;
  const MyApp({super.key, required this.isFirstTime, required this.appBox});

  @override
  Widget build(BuildContext context) {
    return MultiProvider(
      providers: [
        ChangeNotifierProvider(create: (_) => OnboardingViewModel()),
        ChangeNotifierProvider(create: (_) => LogInViewModels()),
        ChangeNotifierProvider(
          create: (_) => FoodProvider(appBox: appBox)..loadFoods(),
        ),
      ],
      child: MaterialApp.router(
        debugShowCheckedModeBanner: false,
        title: 'YUMQUICK',
        theme: ThemeData(primarySwatch: Colors.orange),
        routerConfig: AppRouters.createRouter(isFirstTime: isFirstTime),
      ),
    );
  }
}
