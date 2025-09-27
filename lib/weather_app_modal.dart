
class WeatherAppModal {
  final String cityName;
  final double temperature;
  final String description;
  final double windSpeed;
  final int humidity;

  WeatherAppModal({
    required this.cityName,
    required this.temperature,
    required this.description,
    required this.windSpeed,
    required this.humidity,
  });
  factory WeatherAppModal.fromJson(Map<String, dynamic> json) {
    return WeatherAppModal(
      cityName: json['name'],
      temperature: (json['main']['temp'] as num).toDouble(),
      description: json['weather'][0]['description'],
      windSpeed: (json['wind']['speed'] as num).toDouble(),
      humidity: json['main']['humidity'],
    );
  }
}
