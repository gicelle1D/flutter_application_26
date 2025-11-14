import 'dart:convert';
import 'package:http/http.dart' as http;
import 'weatherModel.dart';

class WeatherService {
  final String apiKey = '99350be992d563d165948c6ec9570607';
  final String baseUrl = 'https://api.openweathermap.org/data/2.5/weather';

  Future<Weather> fetchWeather(String city) async {
    // ✅ If you're using Flutter Web, uncomment this proxy line to avoid CORS error:
    // final String proxy = 'https://corsproxy.io/?';
    // final Uri url = Uri.parse('${proxy}${baseUrl}?q=$city&appid=$apiKey&units=metric');

    // ✅ Otherwise, for Android or iOS:
    final Uri url = Uri.parse('$baseUrl?q=$city&appid=$apiKey&units=metric');

    print('🔍 Fetching weather from: $url');

    final response = await http.get(url);
    print('🌐 Response status: ${response.statusCode}');
    print('📦 Response body: ${response.body}');

    if (response.statusCode == 200) {
      return Weather.fromJson(json.decode(response.body));
    } else {
      final errorBody = json.decode(response.body);
      throw Exception('Error: ${errorBody['message']}');
    }
  }
}
