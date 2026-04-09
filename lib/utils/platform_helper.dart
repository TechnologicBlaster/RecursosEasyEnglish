import 'package:universal_platform/universal_platform.dart';

/// Helper para detectar la plataforma actual de manera segura
/// Funciona en Android, iOS, Web, Linux, macOS y Windows
class PlatformHelper {
  static bool get isAndroid => UniversalPlatform.isAndroid;
  static bool get isIOS => UniversalPlatform.isIOS;
  static bool get isWeb => UniversalPlatform.isWeb;
  static bool get isLinux => UniversalPlatform.isLinux;
  static bool get isMacOS => UniversalPlatform.isMacOS;
  static bool get isWindows => UniversalPlatform.isWindows;
  static bool get isFuchsia => UniversalPlatform.isFuchsia;
  
  static bool get isMobile => isAndroid || isIOS;
  static bool get isDesktop => !isWeb && (isWindows || isLinux || isMacOS);
  
  /// Obtiene el nombre de la plataforma actual
  static String get platformName {
    if (isAndroid) return 'Android';
    if (isIOS) return 'iOS';
    if (isWeb) return 'Web';
    if (isLinux) return 'Linux';
    if (isMacOS) return 'macOS';
    if (isWindows) return 'Windows';
    if (isFuchsia) return 'Fuchsia';
    return 'Desconocido';
  }
}