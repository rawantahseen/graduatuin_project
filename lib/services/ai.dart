import 'dart:convert';
import 'package:http/http.dart' as http;

class ApiService {
  final String baseUrl = "http://10.0.2.2:80";

  Future<Map<String, dynamic>> getRecommendation({
    required String serviceName,
    required String location,
    required double minPrice,
    required double maxPrice,
  }) async {
    final url = Uri.parse(
      "$baseUrl/recommend?service_name=$serviceName&location=$location&min_price=$minPrice&max_price=$maxPrice",
    );

    final response = await http.get(url);

    if (response.statusCode == 200) {
      return jsonDecode(response.body);
    } else {
      throw Exception("Failed to fetch recommendation");
    }
  }
}
