import 'dart:convert';

import 'package:flutter/foundation.dart';
import 'package:hive_flutter/hive_flutter.dart';
import 'package:food_app/core/services/exceptions/app_exception.dart';
import 'package:food_app/features/home/models/food_model.dart';
import 'package:food_app/features/home/repositories/food_repository.dart';

class FoodProvider extends ChangeNotifier {
  FoodProvider({
    required this._appBox,
    FoodRepository? repository,
  }) : _repository = repository ?? FoodRepository();

  final Box _appBox;
  final FoodRepository _repository;

  List<FoodModel> _foods = [];
  List<FoodModel> _filteredFoods = [];
  Set<int> _favorites = {};
  Map<int, int> _cart = {};
  bool _isLoading = false;
  String? _errorMessage;
  String _query = '';
  String _category = 'All';

  List<FoodModel> get foods => _filteredFoods;
  List<FoodModel> get allFoods => _foods;
  List<FoodModel> get favoriteFoods =>
      _foods.where((food) => _favorites.contains(food.id)).toList();
  List<FoodModel> get cartFoods =>
      _foods.where((food) => _cart.containsKey(food.id)).toList();
  bool get isLoading => _isLoading;
  String? get errorMessage => _errorMessage;
  String get category => _category;
  int get cartCount => _cart.values.fold(0, (sum, quantity) => sum + quantity);
  int quantityFor(int id) => _cart[id] ?? 0;
  bool isFavorite(int id) => _favorites.contains(id);

  Future<void> loadFoods() async {
    _isLoading = true;
    _errorMessage = null;
    notifyListeners();

    try {
      final cached = _appBox.get('cached_recipes');
      if (cached is String) {
        _foods = _decodeRecipes(cached);
        _applyFilters();
      }

      final remote = await _repository.fetchFoods();
      _foods = remote;
      await _appBox.put(
        'cached_recipes',
        jsonEncode(remote.map((food) => food.toJson()).toList()),
      );
      _restoreLocalState();
      _applyFilters();
      _errorMessage = null;
    } on AppException catch (error) {
      if (_foods.isEmpty) {
        _foods = _fallbackFoods();
      }
      _restoreLocalState();
      _applyFilters();
      _errorMessage = error.message;
      debugPrint('Food load failed: ${error.message}');
    } catch (error, stackTrace) {
      if (_foods.isEmpty) {
        _foods = _fallbackFoods();
      }
      _restoreLocalState();
      _applyFilters();
      _errorMessage = 'Unable to load food data.';
      debugPrint('Unexpected food load error: $error');
      debugPrintStack(stackTrace: stackTrace);
    } finally {
      _isLoading = false;
      notifyListeners();
    }
  }

  void search(String query) {
    _query = query.trim().toLowerCase();
    _applyFilters();
    notifyListeners();
  }

  void selectCategory(String category) {
    _category = category;
    _applyFilters();
    notifyListeners();
  }

  Future<void> toggleFavorite(FoodModel food) async {
    if (_favorites.contains(food.id)) {
      _favorites.remove(food.id);
    } else {
      _favorites.add(food.id);
    }
    await _appBox.put('favorites', _favorites.toList());
    notifyListeners();
  }

  Future<void> addToCart(FoodModel food) async {
    _cart.update(food.id, (quantity) => quantity + 1, ifAbsent: () => 1);
    await _saveCart();
    notifyListeners();
  }

  Future<void> decreaseFromCart(FoodModel food) async {
    final quantity = _cart[food.id] ?? 0;
    if (quantity <= 1) {
      _cart.remove(food.id);
    } else {
      _cart[food.id] = quantity - 1;
    }
    await _saveCart();
    notifyListeners();
  }

  Future<void> clearCart() async {
    _cart.clear();
    await _appBox.delete('cart');
    notifyListeners();
  }

  void _restoreLocalState() {
    final favoriteData = _appBox.get('favorites');
    if (favoriteData is List) {
      _favorites = favoriteData
          .whereType<num>()
          .map((item) => item.toInt())
          .toSet();
    }

    final cartData = _appBox.get('cart');
    if (cartData is String) {
      try {
        final decoded = jsonDecode(cartData);
        if (decoded is Map) {
          _cart = decoded.map(
            (key, value) => MapEntry(
              int.tryParse(key.toString()) ?? 0,
              value is num ? value.toInt() : 0,
            ),
          );
        }
      } on FormatException catch (error) {
        debugPrint('Invalid cart cache: ${error.message}');
      }
    }
  }

  Future<void> _saveCart() async {
    await _appBox.put(
      'cart',
      jsonEncode(_cart.map((key, value) => MapEntry(key.toString(), value))),
    );
  }

  void _applyFilters() {
    _filteredFoods = _foods.where((food) {
      final matchesQuery =
          _query.isEmpty ||
          food.name.toLowerCase().contains(_query) ||
          food.cuisine.toLowerCase().contains(_query);
      final matchesCategory =
          _category == 'All' ||
          food.cuisine.toLowerCase() == _category.toLowerCase();
      return matchesQuery && matchesCategory;
    }).toList();
  }

  List<FoodModel> _decodeRecipes(String raw) {
    final decoded = jsonDecode(raw);
    if (decoded is! List) return [];
    return decoded
        .whereType<Map>()
        .map((item) => FoodModel.fromJson(Map<String, dynamic>.from(item)))
        .toList();
  }

  List<FoodModel> _fallbackFoods() => const [
    FoodModel(
      id: 1001,
      name: 'Classic Burger',
      image: '',
      rating: 4.8,
      price: 10,
      cuisine: 'American',
      calories: 620,
      prepMinutes: 20,
      ingredients: ['Beef patty', 'Brioche bun', 'Cheddar', 'Lettuce'],
      instructions: ['Grill the patty', 'Toast the bun', 'Assemble and serve'],
    ),
    FoodModel(
      id: 1002,
      name: 'Creamy Pasta',
      image: '',
      rating: 4.7,
      price: 14,
      cuisine: 'Italian',
      calories: 540,
      prepMinutes: 25,
      ingredients: ['Pasta', 'Cream', 'Parmesan', 'Garlic'],
      instructions: ['Cook pasta', 'Prepare sauce', 'Mix and serve'],
    ),
    FoodModel(
      id: 1003,
      name: 'Fresh Garden Salad',
      image: '',
      rating: 4.6,
      price: 9,
      cuisine: 'Mediterranean',
      calories: 280,
      prepMinutes: 15,
      ingredients: ['Leafy greens', 'Tomato', 'Cucumber', 'Olive oil'],
      instructions: ['Chop vegetables', 'Dress', 'Serve fresh'],
    ),
  ];
}
