import 'dart:convert';
import 'package:http/http.dart' as http;

class WeatherService {

  // Your Weather API Key
  static const String apiKey =
      "1f8c8d33b00249549bd204908262205";

  static Future<Map<String, dynamic>> getWeather(
      String city) async {

    final url =
        "https://api.weatherapi.com/v1/current.json?key=$apiKey&q=$city&aqi=no";

    final response = await http.get(Uri.parse(url));

    if (response.statusCode == 200) {

      return jsonDecode(response.body);

    } else {

      throw Exception("City not found");

    }
  }
}