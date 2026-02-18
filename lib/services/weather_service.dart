import 'dart:convert';
import 'package:http/http.dart' as http;
import '../models/weather_model.dart';
import '../constants/api_constants.dart';

class WeatherService {
  static Future<WeatherModel> fetchWeather(
      double lat, double lon) async {
    final url = ApiConstants.buildWeatherUrl(lat, lon);

    final response = await http.get(Uri.parse(url));

    if (response.statusCode == 200) {
      final data = json.decode(response.body);
      return WeatherModel.fromJson(data);
    } else {
      throw Exception("Failed to load weather data");
    }
  }
}