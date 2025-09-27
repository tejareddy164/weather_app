import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import 'weather_app_service.dart';

class WeatherAppUi extends StatelessWidget {
  WeatherAppUi({super.key});

  final TextEditingController _controller = TextEditingController();

  // Function to get an icon based on weather description
  IconData getWeatherIcon(String description) {
    description = description.toLowerCase();
    if (description.contains('cloud')) return Icons.cloud;
    if (description.contains('rain')) return Icons.grain;
    if (description.contains('sun') || description.contains('clear')){
      return Icons.wb_sunny;
    }
    if (description.contains('storm') || description.contains('thunder')){
      return Icons.flash_on;
    }
    if (description.contains('snow')) return Icons.ac_unit;
    return Icons.wb_cloudy;
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      // Remove default background
      appBar: AppBar(
        title: const Text('Weather App'),
        backgroundColor: Colors.transparent,
        elevation: 0,
      ),
      body: Container(
        decoration: BoxDecoration(
          // Gradient background for the body
          gradient: LinearGradient(
            colors: [Colors.blue.shade600, Colors.lightBlue.shade200],
            begin: Alignment.topCenter,
            end: Alignment.bottomCenter,
          ),
        ),
        child: SafeArea(
          child: Padding(
            padding: const EdgeInsets.all(16.0),
            child: Column(
              children: [
                // Search TextField
                Container(
                  decoration: BoxDecoration(
                    color: Colors.white.withValues(alpha: 0.3),
                    borderRadius: BorderRadius.circular(12),
                  ),
                  child: TextField(
                    controller: _controller,
                    style: TextStyle(color: Colors.white),
                    decoration: InputDecoration(
                      hintText: 'Enter city',
                      hintStyle: TextStyle(color: Colors.white70),
                      border: InputBorder.none,
                      contentPadding: EdgeInsets.symmetric(horizontal: 16),
                      suffixIcon: IconButton(
                        icon: Icon(Icons.search, color: Colors.white),
                        onPressed: () {
                          Provider.of<WeatherAppService>(context, listen: false)
                              .fetchWeather(_controller.text);
                        },
                      ),
                    ),
                  ),
                ),
                SizedBox(height: 20),
                // Weather Data
                Expanded(
                  child: Consumer<WeatherAppService>(
                    builder: (context, service, child) {
                      if (service.isLoading) {
                        return Center(
                            child: CircularProgressIndicator(
                          color: Colors.white,
                        ));
                      } else if (service.weather == null) {
                        return Center(
                          child: Text(
                            'No data',
                            style: TextStyle(fontSize: 18, color: Colors.white),
                          ),
                        );
                      } else {
                        final weather = service.weather!;
                        return SingleChildScrollView(
                          child: Column(
                            children: [
                              // Main card with gradient and icon
                              Container(
                                decoration: BoxDecoration(
                                  gradient: LinearGradient(
                                    colors: [
                                      Colors.orange.shade400,
                                      Colors.orange.shade200
                                    ],
                                    begin: Alignment.topLeft,
                                    end: Alignment.bottomRight,
                                  ),
                                  borderRadius: BorderRadius.circular(20),
                                  boxShadow: [
                                    BoxShadow(
                                        color: Colors.black26,
                                        blurRadius: 8,
                                        offset: Offset(0, 4))
                                  ],
                                ),
                                padding: const EdgeInsets.all(24),
                                child: Column(
                                  children: [
                                    Icon(
                                      getWeatherIcon(weather.description),
                                      size: 80,
                                      color: Colors.yellow.shade600,
                                    ),
                                    SizedBox(height: 16),
                                    Text(
                                      weather.cityName,
                                      style: TextStyle(
                                          fontSize: 28,
                                          fontWeight: FontWeight.bold,
                                          color: Colors.white),
                                    ),
                                    SizedBox(height: 10),
                                    Text(
                                      '${weather.temperature}°C',
                                      style: TextStyle(
                                          fontSize: 24, color: Colors.white),
                                    ),
                                    SizedBox(height: 8),
                                    Text(
                                      weather.description,
                                      style: TextStyle(
                                          fontSize: 18,
                                          color: Colors.white70),
                                    ),
                                  ],
                                ),
                              ),
                              SizedBox(height: 20),
                              // Smaller cards
                              Wrap(
                                spacing: 16,
                                runSpacing: 16,
                                children: [
                                  _InfoCard(
                                    title: 'Humidity',
                                    value: '${weather.humidity}%',
                                    color: Colors.green.shade400,
                                    icon: Icons.water_drop,
                                  ),
                                  _InfoCard(
                                    title: 'Wind',
                                    value: '${weather.windSpeed} m/s',
                                    color: Colors.purple.shade400,
                                    icon: Icons.air,
                                  ),
                                  _InfoCard(
                                    title: 'Feels Like',
                                    value:
                                        '${(weather.temperature + 2).toStringAsFixed(1)}°C',
                                    color: Colors.red.shade400,
                                    icon: Icons.thermostat,
                                  ),
                                ],
                              ),
                            ],
                          ),
                        );
                      }
                    },
                  ),
                ),
              ],
            ),
          ),
        ),
      ),
    );
  }
}

// Reusable info card
class _InfoCard extends StatelessWidget {
  final String title;
  final String value;
  final Color color;
  final IconData icon;

  const _InfoCard(
      {required this.title,
      required this.value,
      required this.color,
      required this.icon});

  @override
  Widget build(BuildContext context) {
    return Container(
      width: 110,
      decoration: BoxDecoration(
        color: color,
        borderRadius: BorderRadius.circular(15),
        boxShadow: [
          BoxShadow(
              color: color.withValues(alpha: 0.5), blurRadius: 6, offset: Offset(0, 3))
        ],
      ),
      padding: const EdgeInsets.symmetric(vertical: 16),
      child: Column(
        mainAxisSize: MainAxisSize.min,
        children: [
          Icon(icon, size: 32, color: Colors.white),
          SizedBox(height: 8),
          Text(
            title,
            style: TextStyle(fontWeight: FontWeight.bold, color: Colors.white),
          ),
          SizedBox(height: 4),
          Text(
            value,
            style: TextStyle(fontSize: 16, color: Colors.white),
          ),
        ],
      ),
    );
  }
}
