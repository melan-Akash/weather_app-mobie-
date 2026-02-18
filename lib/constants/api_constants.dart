class ApiConstants {
  static const String baseUrl =
      "https://api.openweathermap.org/data/2.5/weather";

  // 🔥 Replace with your real API key
  static const String apiKey = "b3ff87fa032c34e732f857684083c4a7";

  static String buildWeatherUrl(double lat, double lon) {
    return "$baseUrl?lat=$lat&lon=$lon&appid=$apiKey&units=metric";
  }
}