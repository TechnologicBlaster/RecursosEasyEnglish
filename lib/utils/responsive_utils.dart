import 'package:flutter/material.dart';
import 'size_config.dart';

extension ResponsiveUtils on BuildContext {
  // Inicializar SizeConfig
  void initSizeConfig() {
    SizeConfig().init(this);
  }
  
  // Tamaños de pantalla
  bool get isMobile => SizeConfig.isMobile;
  bool get isTablet => SizeConfig.isTablet;
  bool get isDesktop => SizeConfig.isDesktop;
  bool get isLargeTablet => SizeConfig.isLargeTablet;
  
  // Dimensiones
  double get width => SizeConfig.screenWidth ?? MediaQuery.of(this).size.width;
  double get height => SizeConfig.screenHeight ?? MediaQuery.of(this).size.height;
  
  // Obtener ancho responsivo por porcentaje
  double w(double percentage) => SizeConfig.getWidth(percentage);
  
  // Obtener alto responsivo por porcentaje
  double h(double percentage) => SizeConfig.getHeight(percentage);
  
  // Tamaños escalados
  double get scaledText => SizeConfig.textScaleFactor ?? 1.0;
  double get scaledButton => SizeConfig.buttonScaleFactor ?? 1.0;
  double get scaledIcon => SizeConfig.iconScaleFactor ?? 1.0;
  double get scaledSpacing => SizeConfig.spacingScaleFactor ?? 1.0;
  
  // Métodos para obtener tamaños escalados específicos
  double st(double size) => SizeConfig.getScaledText(size);
  double sb(double size) => SizeConfig.getScaledButton(size);
  double si(double size) => SizeConfig.getScaledIcon(size);
  double ss(double size) => SizeConfig.getScaledSpacing(size);
  
  // Padding responsivo (porcentajes)
  EdgeInsets padding({
    double all = 0,
    double horizontal = 0,
    double vertical = 0,
    double left = 0,
    double top = 0,
    double right = 0,
    double bottom = 0,
  }) {
    if (all > 0) {
      return EdgeInsets.all(w(all));
    }
    return EdgeInsets.only(
      left: w(left),
      top: h(top),
      right: w(right),
      bottom: h(bottom),
    );
  }
  
  // Margin responsivo (porcentajes)
  EdgeInsets margin({
    double all = 0,
    double horizontal = 0,
    double vertical = 0,
    double left = 0,
    double top = 0,
    double right = 0,
    double bottom = 0,
  }) {
    if (all > 0) {
      return EdgeInsets.all(w(all));
    }
    return EdgeInsets.only(
      left: w(left),
      top: h(top),
      right: w(right),
      bottom: h(bottom),
    );
  }
  
  // Número de columnas para grids
  int gridCount({
    int mobile = 2,
    int tablet = 3,
    int desktop = 4,
  }) => SizeConfig.getResponsiveGridCount(
    mobile: mobile,
    tablet: tablet,
    desktop: desktop,
  );
  
  // Obtener tamaño de fuente responsivo (versión simplificada)
  double fontSize({
    double mobile = 14,
    double tablet = 16,
    double desktop = 18,
  }) {
    if (isMobile) return st(mobile);
    if (isTablet) return st(tablet);
    return st(desktop);
  }
}