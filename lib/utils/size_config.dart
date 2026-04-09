import 'package:flutter/material.dart';

class SizeConfig {
  static MediaQueryData? _mediaQueryData;
  static double? screenWidth;
  static double? screenHeight;
  static double? blockSizeHorizontal;
  static double? blockSizeVertical;
  static double? _safeAreaHorizontal;
  static double? _safeAreaVertical;
  static double? safeBlockHorizontal;
  static double? safeBlockVertical;
  
  // Factores de escala para diferentes elementos
  static double? textScaleFactor;
  static double? buttonScaleFactor;
  static double? iconScaleFactor;
  static double? spacingScaleFactor;
  
  // Puntos de quiebre para diferentes dispositivos
  static const double mobileBreakpoint = 600;
  static const double tabletBreakpoint = 900;
  static const double desktopBreakpoint = 1200;

  void init(BuildContext context) {
    _mediaQueryData = MediaQuery.of(context);
    screenWidth = _mediaQueryData!.size.width;
    screenHeight = _mediaQueryData!.size.height;
    
    // Bloques base para diseño responsive
    blockSizeHorizontal = screenWidth! / 100;
    blockSizeVertical = screenHeight! / 100;
    
    _safeAreaHorizontal = _mediaQueryData!.padding.left + _mediaQueryData!.padding.right;
    _safeAreaVertical = _mediaQueryData!.padding.top + _mediaQueryData!.padding.bottom;
    
    safeBlockHorizontal = (screenWidth! - _safeAreaHorizontal!) / 100;
    safeBlockVertical = (screenHeight! - _safeAreaVertical!) / 100;
    
    // Factores de escala basados en el tamaño de pantalla
    textScaleFactor = _getTextScaleFactor();
    buttonScaleFactor = _getButtonScaleFactor();
    iconScaleFactor = _getIconScaleFactor();
    spacingScaleFactor = _getSpacingScaleFactor();
  }
  
  // Determinar el tipo de dispositivo
  static bool get isMobile => screenWidth! < mobileBreakpoint;
  static bool get isTablet => screenWidth! >= mobileBreakpoint && screenWidth! < tabletBreakpoint;
  static bool get isDesktop => screenWidth! >= desktopBreakpoint;
  static bool get isLargeTablet => screenWidth! >= tabletBreakpoint && screenWidth! < desktopBreakpoint;
  
  // Obtener factor de escala para textos
  static double _getTextScaleFactor() {
    if (isMobile) return 1.0;
    if (isTablet) return 1.2;
    if (isDesktop) return 1.4;
    return 1.0;
  }
  
  // Obtener factor de escala para botones
  static double _getButtonScaleFactor() {
    if (isMobile) return 1.0;
    if (isTablet) return 1.15;
    if (isDesktop) return 1.3;
    return 1.0;
  }
  
  // Obtener factor de escala para íconos
  static double _getIconScaleFactor() {
    if (isMobile) return 1.0;
    if (isTablet) return 1.25;
    if (isDesktop) return 1.5;
    return 1.0;
  }
  
  // Obtener factor de escala para espaciados
  static double _getSpacingScaleFactor() {
    if (isMobile) return 1.0;
    if (isTablet) return 1.3;
    if (isDesktop) return 1.6;
    return 1.0;
  }
  
  // Métodos para obtener tamaños escalados
  static double getScaledText(double size) {
    return size * (textScaleFactor ?? 1.0);
  }
  
  static double getScaledButton(double size) {
    return size * (buttonScaleFactor ?? 1.0);
  }
  
  static double getScaledIcon(double size) {
    return size * (iconScaleFactor ?? 1.0);
  }
  
  static double getScaledSpacing(double size) {
    return size * (spacingScaleFactor ?? 1.0);
  }
  
  // Método para obtener el ancho responsivo basado en porcentaje de pantalla
  static double getWidth(double percentage) {
    return (screenWidth! * percentage) / 100;
  }
  
  // Método para obtener el alto responsivo basado en porcentaje de pantalla
  static double getHeight(double percentage) {
    return (screenHeight! * percentage) / 100;
  }
  
  // Método para obtener padding responsivo
  static EdgeInsets getResponsivePadding({
    double horizontal = 4,
    double vertical = 2,
  }) {
    return EdgeInsets.symmetric(
      horizontal: getWidth(horizontal),
      vertical: getHeight(vertical),
    );
  }
  
  // Método para obtener márgenes responsivos
  static EdgeInsets getResponsiveMargin({
    double horizontal = 2,
    double vertical = 1,
  }) {
    return EdgeInsets.symmetric(
      horizontal: getWidth(horizontal),
      vertical: getHeight(vertical),
    );
  }
  
  // Método para obtener el grid responsivo
  static int getResponsiveGridCount({
    int mobile = 2,
    int tablet = 3,
    int desktop = 4,
  }) {
    if (isMobile) return mobile;
    if (isTablet) return tablet;
    return desktop;
  }
}