import 'package:flutter/material.dart';
import 'package:flutter_application_1/login_screen.dart';

void main() {
  runApp(const MainApp());
}

class MainApp extends StatelessWidget {
  const MainApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      title: "Login",
      theme: ThemeData(
        scaffoldBackgroundColor: const Color.fromARGB(255, 240, 230, 230),
      ),
      home: const LoginScreen(),
    );
  }
}
