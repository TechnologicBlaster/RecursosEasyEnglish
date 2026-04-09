// utils/screen_protection_mixin.dart
import 'package:flutter/material.dart';
import 'package:secure_screen_wrapper/secure_screen_wrapper.dart';

// Mixin que funciona en TODAS las plataformas
mixin ScreenProtectionMixin<T extends StatefulWidget> on State<T> {
  bool _protectionEnabled = true;

  @override
  void initState() {
    super.initState();
    _protectionEnabled = true;
    debugPrint('🔒 [PROTECCIÓN] Activada para ${widget.runtimeType}');
  }

  @override
  void dispose() {
    _protectionEnabled = false;
    debugPrint('🔓 [PROTECCIÓN] Desactivada para ${widget.runtimeType}');
    super.dispose();
  }

  // Getter para verificar estado
  bool get isScreenProtected => _protectionEnabled;

  // Método para construir el scaffold protegido
  Widget buildProtectedScaffold({
    required PreferredSizeWidget? appBar,
    required Widget body,
    Color? backgroundColor,
    FloatingActionButton? floatingActionButton,
    bool showSecurityIndicator = false, // Por defecto no muestra el indicador
  }) {
    return SecureScreenWrapper(
      enabled: _protectionEnabled,
      child: Scaffold(
        appBar: _buildSecureAppBar(appBar, showSecurityIndicator),
        backgroundColor: backgroundColor,
        body: body,
        floatingActionButton: floatingActionButton,
      ),
    );
  }

  // AppBar sin indicador visual (limpio)
  PreferredSizeWidget? _buildSecureAppBar(
    PreferredSizeWidget? originalAppBar,
    bool showIndicator,
  ) {
    if (originalAppBar == null) return null;

    // Si es un AppBar personalizado, lo envolvemos
    if (originalAppBar is AppBar) {
      final appBar = originalAppBar;

      return AppBar(
        title: appBar.title,
        backgroundColor: appBar.backgroundColor,
        elevation: appBar.elevation,
        centerTitle: appBar.centerTitle,
        leading: appBar.leading,
        actions: appBar.actions, // Solo pasamos las acciones originales
      );
    }

    return originalAppBar;
  }
}