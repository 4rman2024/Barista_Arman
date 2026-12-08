import 'package:flutter/material.dart';
import 'home_screen.dart';

void main() => runApp(const BaristaApp());

class BaristaApp extends StatelessWidget {
  const BaristaApp({super.key});
  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      title: 'Barista Arman',
      debugShowCheckedModeBanner: false,
      theme: ThemeData(
        useMaterial3: true,
        brightness: Brightness.dark,
        colorScheme: ColorScheme.fromSeed(
          seedColor: const Color(0xFFD9A566),
          brightness: Brightness.dark,
        ),
        scaffoldBackgroundColor: const Color(0xFF1A1410),
      ),
      home: const HomeScreen(),
    );
  }
}
