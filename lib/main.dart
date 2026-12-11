import 'package:flutter/material.dart';
import 'screens/login_screen.dart';
void main() {
  runApp(const MatriculaApp());
}
class MatriculaApp extends StatelessWidget {
  const MatriculaApp({super.key});
  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      title: 'Matrícula App',
      debugShowCheckedModeBanner: false,
      theme: ThemeData(
        colorScheme: ColorScheme.fromSeed(seedColor: Colors.blue),
        useMaterial3: true,
      ),
      home: const LoginScreen(),
    );
  }
}