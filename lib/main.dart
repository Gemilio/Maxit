import 'package:flutter/material.dart';
import 'screens/main_screen.dart';

void main() {
  runApp(const MaxitApp());
}

class MaxitApp extends StatelessWidget {
  const MaxitApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      title: 'Maxit',
      debugShowCheckedModeBanner: false,
      theme: ThemeData.dark().copyWith(
        scaffoldBackgroundColor: const Color(0xFF0D0D0D),
      ),
      home: const MainScreen(),
    );
  }
}
