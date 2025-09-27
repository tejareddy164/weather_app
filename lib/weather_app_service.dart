import 'dart:convert';
import 'package:flutter/material.dart';
import 'package:http/http.dart' as http;
import 'weather_app_modal.dart';

class WeatherAppService with ChangeNotifier {
  WeatherAppModal? _weather;
  bool _isLoading = false;

  WeatherAppModal? get weather => _weather;
  bool get isLoading => _isLoading;

  set weather(WeatherAppModal? newWeather) {
  _weather = newWeather;
  notifyListeners();
}

set isLoading(bool value) {
  _isLoading = value;
  notifyListeners();
}

  static const String apiKey = '523dd76d01fc1b037cab077090f2e017';
  static const String baseUrl = 'https://api.openweathermap.org/data/2.5/weather';

  Future<void> fetchWeather(String city) async {
    _isLoading = true;
    notifyListeners();

    try {
      final response = await http.get(
        Uri.parse('$baseUrl?q=$city&appid=$apiKey&units=metric'),
      );

      if (response.statusCode == 200) {
        final data = jsonDecode(response.body);
        _weather = WeatherAppModal.fromJson(data);
      } else {
        _weather = null;
      }
    } catch (e) {
      _weather = null;
    } finally {
      _isLoading = false;
      notifyListeners();
    }
  }

}
