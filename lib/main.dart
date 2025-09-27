import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import 'weather_app_service.dart';
import 'weather_app_ui.dart';

void main() {
  runApp(
    ChangeNotifierProvider(
      create: (_) => WeatherAppService(),
      child: const MyApp(),
    ),
  );
}

class MyApp extends StatelessWidget {
  const MyApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      home: WeatherAppUi(),
    );
  }
}
