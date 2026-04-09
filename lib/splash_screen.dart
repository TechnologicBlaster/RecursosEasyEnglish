import 'package:flutter/material.dart';
import 'home_screen.dart';

class SplashScreen extends StatefulWidget {
  const SplashScreen({super.key});

  @override
  State<SplashScreen> createState() => _SplashScreenState();
}

class _SplashScreenState extends State<SplashScreen> with SingleTickerProviderStateMixin {
  late AnimationController _controller;
  late Animation<double> _fadeAnimation;
  late Animation<double> _scaleAnimation;
  late Animation<double> _exitFadeAnimation;
  late Animation<double> _exitScaleAnimation;
  late Animation<Offset> _slideAnimation;

  static const Color azulCielo = Color(0xFF87CEEB);
  static const Color azulClaro = Color(0xFFB0E0E6);
  static const Color azulOscuro = Color(0xFF4682B4);

  @override
  void initState() {
    super.initState();
    
    _controller = AnimationController(
      vsync: this,
      duration: const Duration(seconds: 3),
    );
    
    // Animaciones de entrada
    _fadeAnimation = Tween<double>(begin: 0.0, end: 1.0).animate(
      CurvedAnimation(
        parent: _controller,
        curve: const Interval(0.0, 0.6, curve: Curves.easeIn),
      ),
    );
    
    _scaleAnimation = Tween<double>(begin: 0.5, end: 1.0).animate(
      CurvedAnimation(
        parent: _controller,
        curve: const Interval(0.0, 0.6, curve: Curves.easeOutBack),
      ),
    );
    
    // Animaciones de salida
    _exitFadeAnimation = Tween<double>(begin: 1.0, end: 0.0).animate(
      CurvedAnimation(
        parent: _controller,
        curve: const Interval(0.7, 1.0, curve: Curves.easeOut),
      ),
    );
    
    _exitScaleAnimation = Tween<double>(begin: 1.0, end: 1.5).animate(
      CurvedAnimation(
        parent: _controller,
        curve: const Interval(0.7, 1.0, curve: Curves.easeIn),
      ),
    );
    
    _slideAnimation = Tween<Offset>(
      begin: Offset.zero,
      end: const Offset(0.0, -0.5),
    ).animate(
      CurvedAnimation(
        parent: _controller,
        curve: const Interval(0.7, 1.0, curve: Curves.easeInOut),
      ),
    );
    
    _controller.forward();
    
    Future.delayed(const Duration(seconds: 3), () {
      Navigator.of(context).pushReplacement(
        MaterialPageRoute(builder: (_) => const HomeScreen()),
      );
    });
  }

  @override
  void dispose() {
    _controller.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: LayoutBuilder(
        builder: (context, constraints) {
          return AnimatedBuilder(
            animation: _controller,
            builder: (context, _) {
              double opacity;
              double scale;
              Offset slide;
              
              if (_controller.value <= 0.7) {
                opacity = _fadeAnimation.value;
                scale = _scaleAnimation.value;
                slide = Offset.zero;
              } else {
                opacity = _exitFadeAnimation.value;
                scale = _exitScaleAnimation.value;
                slide = _slideAnimation.value;
              }
              
              return Container(
                decoration: BoxDecoration(
                  gradient: LinearGradient(
                    begin: Alignment.topLeft,
                    end: Alignment.bottomRight,
                    colors: [azulCielo, azulClaro],
                  ),
                ),
                child: Center(
                  child: Opacity(
                    opacity: opacity,
                    child: Transform.scale(
                      scale: scale,
                      child: Transform.translate(
                        offset: slide * (constraints.maxHeight * 0.3),
                        child: SingleChildScrollView(
                          child: Column(
                            mainAxisAlignment: MainAxisAlignment.center,
                            crossAxisAlignment: CrossAxisAlignment.center,
                            children: [
                              // Logo
                              Container(
                                width: constraints.maxWidth * 0.4,
                                height: constraints.maxWidth * 0.4,
                                constraints: const BoxConstraints(
                                  maxWidth: 180,
                                  maxHeight: 180,
                                ),
                                decoration: BoxDecoration(
                                  borderRadius: BorderRadius.circular(30),
                                  boxShadow: [
                                    BoxShadow(
                                      color: Colors.black.withOpacity(0.1),
                                      blurRadius: 20,
                                      spreadRadius: 5,
                                    ),
                                  ],
                                ),
                                child: Image.asset(
                                  'assets/images/descarga.png',
                                  fit: BoxFit.contain,
                                  errorBuilder: (context, error, stackTrace) {
                                    return Container(
                                      decoration: BoxDecoration(
                                        color: Colors.white,
                                        borderRadius: BorderRadius.circular(30),
                                        boxShadow: [
                                          BoxShadow(
                                            color: Colors.black.withOpacity(0.2),
                                            blurRadius: 15,
                                            spreadRadius: 2,
                                          ),
                                        ],
                                      ),
                                      child: Icon(
                                        Icons.translate,
                                        size: constraints.maxWidth * 0.2,
                                        color: azulOscuro,
                                      ),
                                    );
                                  },
                                ),
                              ),
                              
                              SizedBox(height: constraints.maxHeight * 0.04),
                              
                              // Nombre de la app - Centrado y responsivo
                              Container(
                                padding: const EdgeInsets.symmetric(horizontal: 20),
                                child: Text(
                                  'Inglés en\n20 Semanas',
                                  textAlign: TextAlign.center,
                                  style: TextStyle(
                                    fontSize: constraints.maxWidth * 0.08,
                                    fontWeight: FontWeight.bold,
                                    color: azulOscuro,
                                    letterSpacing: 1.5,
                                    height: 1.2,
                                    shadows: [
                                      Shadow(
                                        color: Colors.white.withOpacity(0.5),
                                        offset: const Offset(1, 1),
                                        blurRadius: 2,
                                      ),
                                    ],
                                  ),
                                ),
                              ),
                              
                              SizedBox(height: constraints.maxHeight * 0.02),
                              
                              // Slogan
                              Text(
                                'Learn English the Easy Way',
                                textAlign: TextAlign.center,
                                style: TextStyle(
                                  fontSize: constraints.maxWidth * 0.04,
                                  color: azulOscuro.withOpacity(0.8),
                                  fontWeight: FontWeight.w500,
                                  letterSpacing: 0.5,
                                  shadows: [
                                    Shadow(
                                      color: Colors.white.withOpacity(0.3),
                                      offset: const Offset(1, 1),
                                      blurRadius: 1,
                                    ),
                                  ],
                                ),
                              ),
                              
                              SizedBox(height: constraints.maxHeight * 0.08),
                              
                              // Indicador de carga o despedida
                              if (_controller.value <= 0.7) ...[
                                CircularProgressIndicator(
                                  valueColor: AlwaysStoppedAnimation<Color>(azulOscuro),
                                  backgroundColor: Colors.white.withOpacity(0.3),
                                ),
                                SizedBox(height: constraints.maxHeight * 0.03),
                                Text(
                                  'Loading...',
                                  style: TextStyle(
                                    fontSize: constraints.maxWidth * 0.04,
                                    color: azulOscuro.withOpacity(0.7),
                                    fontWeight: FontWeight.w500,
                                  ),
                                ),
                              ] else ...[
                                Container(
                                  padding: EdgeInsets.all(constraints.maxWidth * 0.04),
                                  decoration: BoxDecoration(
                                    color: Colors.white.withOpacity(0.3),
                                    shape: BoxShape.circle,
                                  ),
                                  child: Icon(
                                    Icons.rocket_launch,
                                    size: constraints.maxWidth * 0.1,
                                    color: azulOscuro.withOpacity(_exitFadeAnimation.value),
                                  ),
                                ),
                                SizedBox(height: constraints.maxHeight * 0.02),
                                Text(
                                  'Ready!',
                                  style: TextStyle(
                                    fontSize: constraints.maxWidth * 0.06,
                                    color: azulOscuro.withOpacity(_exitFadeAnimation.value),
                                    fontWeight: FontWeight.bold,
                                  ),
                                ),
                              ],
                            ],
                          ),
                        ),
                      ),
                    ),
                  ),
                ),
              );
            },
          );
        },
      ),
    );
  }
}