class FoodModel {
  const FoodModel({
    required this.id,
    required this.name,
    required this.image,
    required this.rating,
    required this.price,
    required this.cuisine,
    required this.calories,
    required this.prepMinutes,
    required this.ingredients,
    required this.instructions,
  });

  final int id;
  final String name;
  final String image;
  final double rating;
  final double price;
  final String cuisine;
  final int calories;
  final int prepMinutes;
  final List<String> ingredients;
  final List<String> instructions;

  factory FoodModel.fromJson(Map<String, dynamic> json) {
    final rawIngredients = json['ingredients'];
    final rawInstructions = json['instructions'];

    return FoodModel(
      id: json['id'] is int ? json['id'] as int : 0,
      name: json['name']?.toString() ?? 'Delicious meal',
      image: json['image']?.toString() ?? '',
      rating: _asDouble(json['rating']),
      price: _asDouble(json['price']) == 0
          ? _asDouble(json['caloriesPerServing']) / 10
          : _asDouble(json['price']),
      cuisine: json['cuisine']?.toString() ?? 'International',
      calories: _asInt(json['caloriesPerServing']),
      prepMinutes: _asInt(json['prepTimeMinutes']),
      ingredients: rawIngredients is List
          ? rawIngredients.map((item) => item.toString()).toList()
          : const [],
      instructions: rawInstructions is List
          ? rawInstructions.map((item) => item.toString()).toList()
          : const [],
    );
  }

  Map<String, dynamic> toJson() => {
    'id': id,
    'name': name,
    'image': image,
    'rating': rating,
    'price': price,
    'cuisine': cuisine,
    'caloriesPerServing': calories,
    'prepTimeMinutes': prepMinutes,
    'ingredients': ingredients,
    'instructions': instructions,
  };

  static double _asDouble(dynamic value) {
    if (value is num) return value.toDouble();
    return double.tryParse(value?.toString() ?? '') ?? 0;
  }

  static int _asInt(dynamic value) {
    if (value is num) return value.toInt();
    return int.tryParse(value?.toString() ?? '') ?? 0;
  }
}
