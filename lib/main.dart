
import 'package:flutter/material.dart';
import 'app_colors.dart';
import 'screens/login_screen.dart';

void main() {
  runApp(const CrownApp());
}

class CrownApp extends StatelessWidget {
  const CrownApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      debugShowCheckedModeBanner: false,
      title: 'Crown App',
      theme: ThemeData(
        useMaterial3: true,
        colorScheme: ColorScheme.fromSeed(
          seedColor: crownPurple,
        ),
        scaffoldBackgroundColor: crownLilac,
      ),
      home: const LoginScreen(),
    );
  }
}
