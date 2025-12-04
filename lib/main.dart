import 'package:flutter/material.dart';
import 'screens/splash_screen.dart';
import 'screens/login_page.dart';
import 'screens/home_reader.dart';
import 'screens/home_admin.dart';

void main() {
  runApp(const BisNewsApp());
}

class BisNewsApp extends StatelessWidget {
  const BisNewsApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      debugShowCheckedModeBanner: false,
      title: 'BisNews',
      initialRoute: '/',
      routes: {
        '/': (context) => const SplashScreen(),
        '/login': (context) => const LoginPage(),
        '/reader': (context) => const HomeReader(),
        '/admin': (context) => const HomeAdmin(),
      },
    );
  }
}
