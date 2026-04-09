import 'package:flutter/material.dart';

class AppThemes {
  // Colores base de tu app (se mantienen igual)
  static const Color azul = Color(0xFF112233);
  static const Color dorado = Color(0xFFD3BBA1);
  static const Color rojo = Color(0xFFC70808);
  
  // Versiones más claras para modo oscuro
  static const Color azulClaro = Color(0xFF4A6A8A); // Para texto en modo oscuro
  static const Color doradoClaro = Color(0xFFE8D5C0); // Versión más clara del dorado
  static const Color rojoClaro = Color(0xFFFF6B6B); // Rojo más claro para modo oscuro

  // Tema Claro
  static final lightTheme = ThemeData(
    brightness: Brightness.light,
    useMaterial3: true,
    
    // Colores principales
    primaryColor: azul,
    primaryColorLight: azul.withOpacity(0.7),
    primaryColorDark: const Color(0xFF0A1A2A),
    
    colorScheme: const ColorScheme.light(
      primary: azul,
      onPrimary: Colors.white,
      secondary: dorado,
      onSecondary: azul,
      error: rojo,
      onError: Colors.white,
      surface: Colors.white,
      onSurface: azul,
      background: Color(0xFFF5F5F5),
      onBackground: azul,
    ),
    
    // AppBar
    appBarTheme: const AppBarTheme(
      elevation: 0,
      centerTitle: true,
      backgroundColor: Colors.transparent,
      foregroundColor: azul,
      iconTheme: IconThemeData(color: azul),
      titleTextStyle: TextStyle(
        color: azul,
        fontSize: 20,
        fontWeight: FontWeight.bold,
        fontFamily: 'Roboto',
      ),
    ),
    
    // Cards
    cardTheme: CardTheme(
      elevation: 2,
      shape: RoundedRectangleBorder(
        borderRadius: BorderRadius.circular(12),
      ),
      color: Colors.white,
      shadowColor: azul.withOpacity(0.1),
    ),
    
    // Botones
    elevatedButtonTheme: ElevatedButtonThemeData(
      style: ElevatedButton.styleFrom(
        foregroundColor: Colors.white,
        backgroundColor: azul,
        elevation: 2,
        shape: RoundedRectangleBorder(
          borderRadius: BorderRadius.circular(8),
        ),
      ),
    ),
    
    // TextButton
    textButtonTheme: TextButtonThemeData(
      style: TextButton.styleFrom(
        foregroundColor: azul,
      ),
    ),
    
    // Diálogos
    dialogTheme: DialogTheme(
      shape: RoundedRectangleBorder(
        borderRadius: BorderRadius.circular(16),
      ),
      backgroundColor: Colors.white,
      titleTextStyle: const TextStyle(
        color: azul,
        fontSize: 20,
        fontWeight: FontWeight.bold,
        fontFamily: 'Roboto',
      ),
      contentTextStyle: const TextStyle(
        color: Colors.black87,
        fontSize: 16,
      ),
    ),
    
    // Text themes
    textTheme: const TextTheme(
      displayLarge: TextStyle(color: azul),
      displayMedium: TextStyle(color: azul),
      displaySmall: TextStyle(color: azul),
      headlineLarge: TextStyle(color: azul),
      headlineMedium: TextStyle(color: azul),
      headlineSmall: TextStyle(color: azul),
      titleLarge: TextStyle(color: azul, fontWeight: FontWeight.bold),
      titleMedium: TextStyle(color: azul),
      titleSmall: TextStyle(color: azul),
      bodyLarge: TextStyle(color: Colors.black87),
      bodyMedium: TextStyle(color: Colors.black87),
      bodySmall: TextStyle(color: Colors.grey),
    ),
    
    // Scaffold background
    scaffoldBackgroundColor: const Color(0xFFF5F5F5),
  );

  // Tema Oscuro (mejorado)
  static final darkTheme = ThemeData(
    brightness: Brightness.dark,
    useMaterial3: true,
    
    // Colores principales (versión oscura mejorada)
    primaryColor: doradoClaro,
    primaryColorLight: doradoClaro.withOpacity(0.7),
    primaryColorDark: const Color(0xFF8B6B4C),
    
    colorScheme: const ColorScheme.dark(
      primary: doradoClaro,
      onPrimary: azul,
      secondary: azulClaro,
      onSecondary: Colors.white,
      error: rojoClaro,
      onError: Colors.black,
      surface: Color(0xFF1E1E1E),
      onSurface: Colors.white,
      background: Color(0xFF121212),
      onBackground: Colors.white,
    ),
    
    // AppBar
    appBarTheme: const AppBarTheme(
      elevation: 0,
      centerTitle: true,
      backgroundColor: Colors.transparent,
      foregroundColor: Colors.white,
      iconTheme: IconThemeData(color: Colors.white),
      titleTextStyle: TextStyle(
        color: Colors.white,
        fontSize: 20,
        fontWeight: FontWeight.bold,
        fontFamily: 'Roboto',
      ),
    ),
    
    // Cards
    cardTheme: CardTheme(
      elevation: 2,
      shape: RoundedRectangleBorder(
        borderRadius: BorderRadius.circular(12),
      ),
      color: const Color(0xFF2C2C2C),
      shadowColor: Colors.black54,
    ),
    
    // Botones
    elevatedButtonTheme: ElevatedButtonThemeData(
      style: ElevatedButton.styleFrom(
        foregroundColor: azul,
        backgroundColor: doradoClaro,
        elevation: 2,
        shape: RoundedRectangleBorder(
          borderRadius: BorderRadius.circular(8),
        ),
      ),
    ),
    
    // TextButton
    textButtonTheme: TextButtonThemeData(
      style: TextButton.styleFrom(
        foregroundColor: doradoClaro,
      ),
    ),
    
    // Diálogos
    dialogTheme: DialogTheme(
      shape: RoundedRectangleBorder(
        borderRadius: BorderRadius.circular(16),
      ),
      backgroundColor: const Color(0xFF2C2C2C),
      titleTextStyle: const TextStyle(
        color: Colors.white,
        fontSize: 20,
        fontWeight: FontWeight.bold,
        fontFamily: 'Roboto',
      ),
      contentTextStyle: const TextStyle(
        color: Colors.white70,
        fontSize: 16,
      ),
    ),
    
    // Text themes (ahora con texto blanco)
    textTheme: const TextTheme(
      displayLarge: TextStyle(color: Colors.white),
      displayMedium: TextStyle(color: Colors.white),
      displaySmall: TextStyle(color: Colors.white),
      headlineLarge: TextStyle(color: Colors.white),
      headlineMedium: TextStyle(color: Colors.white),
      headlineSmall: TextStyle(color: Colors.white),
      titleLarge: TextStyle(color: Colors.white, fontWeight: FontWeight.bold),
      titleMedium: TextStyle(color: Colors.white),
      titleSmall: TextStyle(color: Colors.white70),
      bodyLarge: TextStyle(color: Colors.white),
      bodyMedium: TextStyle(color: Colors.white70),
      bodySmall: TextStyle(color: Colors.grey),
    ),
    
    // Scaffold background
    scaffoldBackgroundColor: const Color(0xFF121212),
  );

  // ===== MÉTODOS DE UTILIDAD =====
  
  // Método para obtener color de texto según el tema
  static Color getTextColor(BuildContext context) {
    return Theme.of(context).brightness == Brightness.light ? azul : Colors.white;
  }

  // Método para obtener color secundario de texto según el tema
  static Color getSecondaryTextColor(BuildContext context) {
    return Theme.of(context).brightness == Brightness.light ? Colors.black87 : Colors.white70;
  }

  // Método para obtener color de fondo según el tema
  static Color getBackgroundColor(BuildContext context) {
    return Theme.of(context).brightness == Brightness.light 
        ? const Color(0xFFF5F5F5) 
        : const Color(0xFF121212);
  }

  // Método para obtener color de tarjetas según el tema
  static Color getCardColor(BuildContext context) {
    return Theme.of(context).brightness == Brightness.light 
        ? Colors.white 
        : const Color(0xFF2C2C2C);
  }

  // Método para obtener color de acento según el tema
  static Color getAccentColor(BuildContext context, Color originalColor) {
    if (Theme.of(context).brightness == Brightness.light) {
      return originalColor;
    }
    // En modo oscuro, devolver versiones más claras
    if (originalColor == azul) return azulClaro;
    if (originalColor == dorado) return doradoClaro;
    if (originalColor == rojo) return rojoClaro;
    return originalColor.withOpacity(0.9);
  }

  // Método para obtener color de borde según el tema
  static Color getBorderColor(BuildContext context) {
    return Theme.of(context).brightness == Brightness.light 
        ? Colors.grey[300]! 
        : Colors.grey[700]!;
  }

  // Método para obtener color de sombra según el tema
  static Color getShadowColor(BuildContext context) {
    return Theme.of(context).brightness == Brightness.light 
        ? Colors.grey.withOpacity(0.3) 
        : Colors.black54;
  }

  // Método para obtener color de divisor según el tema
  static Color getDividerColor(BuildContext context) {
    return Theme.of(context).brightness == Brightness.light 
        ? Colors.grey[300]! 
        : Colors.grey[800]!;
  }

  // Método para obtener color de éxito según el tema
  static Color getSuccessColor(BuildContext context) {
    return getAccentColor(context, const Color(0xFF2E7D32));
  }

  // Método para obtener color de error según el tema
  static Color getErrorColor(BuildContext context) {
    return getAccentColor(context, Colors.red);
  }

  // Método para obtener color de advertencia según el tema
  static Color getWarningColor(BuildContext context) {
    return getAccentColor(context, Colors.orange);
  }

  // Método para obtener color de información según el tema
  static Color getInfoColor(BuildContext context) {
    return getAccentColor(context, Colors.blue);
  }
}