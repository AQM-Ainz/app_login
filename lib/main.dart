// lib/main.dart
import 'package:flutter/material.dart';
import 'src/features/auth/presentation/screens/login_screen.dart';

void main() {
  runApp(const MyApp());
}

class MyApp extends StatelessWidget {
  const MyApp({super.key});

  @override
  Widget build(BuildContext context) {
    const primaryColor = Color(0xFFBDB2FF); // Un lila claro para el acento
    const darkBackgroundColor = Color(0xFF121212); // Un fondo oscuro profundo
    const surfaceColor = Color(0xFF1E1E1E); // Un gris oscuro para superficies

    return MaterialApp(
      debugShowCheckedModeBanner: false,
      // Solución Desafío 4: Theming centralizado
      theme: ThemeData(
        brightness: Brightness.dark,
        scaffoldBackgroundColor: darkBackgroundColor,
        colorScheme: const ColorScheme.dark(
          primary: primaryColor,
          background: darkBackgroundColor,
          surface: surfaceColor,
          onPrimary: Colors.black,
          onBackground: Colors.white,
          onSurface: Colors.white,
        ),
        appBarTheme: const AppBarTheme(
          backgroundColor: primaryColor,
          foregroundColor: Colors.black,
          centerTitle: true,
          elevation: 0,
        ),
        inputDecorationTheme: InputDecorationTheme(
          filled: true,
          fillColor: surfaceColor,
          floatingLabelStyle: const TextStyle(color: primaryColor),
          border: OutlineInputBorder(
            borderRadius: BorderRadius.circular(30.0),
            borderSide: BorderSide.none,
          ),
          focusedBorder: OutlineInputBorder(
            borderRadius: BorderRadius.circular(30.0),
            borderSide: const BorderSide(color: primaryColor, width: 2),
          ),
        ),
        elevatedButtonTheme: ElevatedButtonThemeData(
          style: ElevatedButton.styleFrom(
            shape: const StadiumBorder(),
            backgroundColor: const Color(0xFF333333),
            foregroundColor: Colors.white70,
            minimumSize: const Size(double.infinity, 56),
            textStyle: const TextStyle(fontSize: 16, fontWeight: FontWeight.bold),
          ),
        ),
        checkboxTheme: CheckboxThemeData(
           side: const BorderSide(color: Colors.white54),
           checkColor: MaterialStateProperty.all(Colors.black),
           fillColor: MaterialStateProperty.all(primaryColor)
        )
      ),
      home: const LoginScreen(),
    );
  }
}