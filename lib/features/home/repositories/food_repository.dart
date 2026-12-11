import 'package:food_app/core/services/exceptions/app_exception.dart';
import 'package:food_app/core/services/network_services.dart';
import 'package:food_app/features/home/models/food_model.dart';

class FoodRepository {
  FoodRepository({NetworkServices? networkServices})
    : _networkServices = networkServices ?? NetworkServices();

  final NetworkServices _networkServices;

  Future<List<FoodModel>> fetchFoods({int limit = 30}) async {
    try {
      final response = await _networkServices.get(
        'https://dummyjson.com/recipes?limit=$limit',
      );
      final recipes = response is Map ? response['recipes'] : null;
      if (recipes is! List) {
        throw const ParseException('Food API returned an invalid response.');
      }

      return recipes
          .whereType<Map>()
          .map(
            (item) => FoodModel.fromJson(Map<String, dynamic>.from(item)),
          )
          .toList();
    } on AppException {
      rethrow;
    } catch (error, stackTrace) {
      Error.throwWithStackTrace(
        UnknownException('Unable to load food data. $error'),
        stackTrace,
      );
    }
  }
}
