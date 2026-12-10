import 'package:food_app/core/services/network_services.dart';

class AuthRepositories {
  final NetworkServices _services = NetworkServices();

  Future<List<dynamic>> getApi() async {
    try {
      final url = 'https://dummyjson.com/recipes?limit=3';
      
      // Apni custom NetworkServices ka get method use karein
      final response = await _services.get(url);

      // Kyunki NetworkServices response ko pehle hi jsonDecode kar deta hai
      return response['recipes'] ?? [];
    } catch (e) {
      throw Exception("failed to load data: $e");
    }
  }
}




// class AuthRepositories {
//   NetworkServices _services = NetworkServices();

//   Future<List<dynamic>> getApi() async {
//     try {
//       final baseUrl = Uri.parse('https://dummyjson.com/products?limit=3').toString();
//       final response = await _services.get(baseUrl);

//       // if (response.statusCode == 200) {
//       //   final data = jsonDecode(response.body);
//       //   response = await _services.getApi();
//       //   return response['products'] ?? null;
//       // } else {
//       //   throw Exception("sorry");
//       // }
//       return response['products'] ?? [];
//     } catch (e) {
//       throw Exception("failed to show image");
//     }
//   }
// }
