import 'package:shared_preferences/shared_preferences.dart';

class SharedPrefService {
  static const String _keyIsFirstTime = 'is_first_time';
  static const String _favouriteList = 'favourite';

  // Onboarding complete hone par status save karna
  static Future<void> setOnboardingCompleted() async {
    // debugprint("save");
    final prefs = await SharedPreferences.getInstance();
    await prefs.setBool(_keyIsFirstTime, false);
  }

  // App start par check karna ke Onboarding ho chuki hai ya nahi
  static Future<bool> isFirstTimeUser() async {
    // print('good');
    final prefs = await SharedPreferences.getInstance();
    return prefs.getBool(_keyIsFirstTime) ??
        true; // Default true (pehli baar dikhao)
  }

  // Clear preferences (e.g., Logout ke waqt)
  static Future<void> clearAll() async {
    // print('great');
    final prefs = await SharedPreferences.getInstance();
    await prefs.clear();
  }

  //add or remove something on your app
  static Future<void> toggleRecipes(String recipyTitle) async {
    // print('hjh');
    final prefs = await SharedPreferences.getInstance();
    List<String> favourite = prefs.getStringList(_favouriteList) ?? [];

    if (favourite.contains(recipyTitle)) {
      favourite.remove(recipyTitle);
    } else {
      favourite.add(recipyTitle);
    }
    await prefs.setStringList(_favouriteList, favourite);
  }

  //check is faavorutie things
  static Future<bool> isFavouriteRecipy(String recipyTitle) async {
    // print('fds');
    final prefs = await SharedPreferences.getInstance();
    List<String> favourites = prefs.getStringList(_favouriteList) ?? [];
    return favourites.contains(recipyTitle);
  }

  static Future<List<String>> saveFavourite(String recipyTitle) async {
    // print('jnb');
    final prefs = await SharedPreferences.getInstance();
    return prefs.getStringList(_favouriteList) ?? [];
  }
  
}
