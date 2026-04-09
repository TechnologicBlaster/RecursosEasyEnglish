import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import 'package:shared_preferences/shared_preferences.dart';
import 'splash_screen.dart';
import 'providers/theme_provider.dart';
import 'themes/app_themes.dart';
import 'utils/size_config.dart';

void main() async {
  WidgetsFlutterBinding.ensureInitialized();
  await SharedPreferences.getInstance();
  runApp(
    ChangeNotifierProvider(
      create: (_) => ThemeProvider(),
      child: const MyApp(),
    ),
  );
}

class MyApp extends StatelessWidget {
  const MyApp({super.key});

  @override
  Widget build(BuildContext context) {
    // Inicializar SizeConfig
    SizeConfig().init(context);
    
    return Consumer<ThemeProvider>(
      builder: (context, themeProvider, child) {
        return MaterialApp(
          title: 'Ingles en 20 Semanas',
          debugShowCheckedModeBanner: false,
          
          // Temas claro y oscuro
          theme: AppThemes.lightTheme,
          darkTheme: AppThemes.darkTheme,
          themeMode: themeProvider.themeMode,
          
          // Pantalla de inicio
          home: Builder(
            builder: (context) {
              // Reinicializar SizeConfig cuando cambie el contexto
              WidgetsBinding.instance.addPostFrameCallback((_) {
                SizeConfig().init(context);
              });
              return const SplashScreen();
            },
          ),
        );
      },
    );
  }
}