import 'package:flutter/material.dart';
import 'home_screen.dart'; 

void main() {
  runApp(const TourismeApp());
}


const Color _primaryColor = Color(0xFF795548); 
const Color _secondaryColor = Color(0xFFBCAAA4); 
const Color _backgroundColor = Color(0xFFF5F5F5);

class TourismeApp extends StatelessWidget {
  const TourismeApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      title: 'Vodoun Sakpata Dohami',
      debugShowCheckedModeBanner: false,
      theme: ThemeData(
        // Couleurs de base douces
        primaryColor: _primaryColor,
        scaffoldBackgroundColor: _backgroundColor,
        
        // Thème de couleur principal
        colorScheme: ColorScheme.fromSeed(seedColor: _primaryColor).copyWith(
          primary: _primaryColor,
          secondary: _secondaryColor,
          background: _backgroundColor,
        ),
        
        // Thème de texte élégant
        textTheme: const TextTheme(
          displayLarge: TextStyle(color: _primaryColor, fontWeight: FontWeight.bold),
          titleLarge: TextStyle(color: _primaryColor, fontWeight: FontWeight.w600),
          bodyMedium: TextStyle(color: Colors.black87),
        ),
        
        // Style de l'AppBar
        appBarTheme: const AppBarTheme(
          color: _primaryColor,
          titleTextStyle: TextStyle(
            color: Colors.white,
            fontSize: 20,
            fontWeight: FontWeight.bold,
          ),
          iconTheme: IconThemeData(color: Colors.white),
        ),
        
        useMaterial3: true,
      ),
      home: const HomeScreen(),
    );
  }
}