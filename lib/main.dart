import 'package:flutter/material.dart';
import 'pages/home_page.dart';

void main() {
  runApp(const CloudMapsApp());
}

class CloudMapsApp extends StatelessWidget {
  const CloudMapsApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      title: 'CloudMaps',
      debugShowCheckedModeBanner: false,
      theme: ThemeData(
        colorScheme: ColorScheme.fromSeed(
          seedColor: const Color(0xFF4285F4),
          brightness: Brightness.light,
        ),
        useMaterial3: true,
        fontFamily: 'Roboto',
      ),
      home: const HomePage(),
    );
  }
}