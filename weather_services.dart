import 'package:weather_app/models/weather_model.dart';

import 'dart:convert';
import 'package:http/http.dart' as http;

class WeatherServices {
  final String apiKey = '1dea6f6bd41b7bd3f77daee6d76e1d30';

  Future<Weather> fetchWeather(String cityName) async {
    final url = Uri.parse(
        'https://api.openweathermap.org/data/2.5/weather?q=$cityName&appid=$apiKey&units=metric');
    final response = await http.get(url);

    if (response.statusCode == 200) {
      final data = jsonDecode(response.body);
      return Weather.fromJson(data);
    } else {
      throw Exception('Failed to load weather data');
    }
}
}