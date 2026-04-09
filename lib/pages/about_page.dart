import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import 'package:url_launcher/url_launcher.dart';
import '../providers/theme_provider.dart';
import '../themes/app_themes.dart';
import '../utils/responsive_utils.dart';
import '../utils/size_config.dart';
import '../home_screen.dart';

class AboutPage extends StatelessWidget {
  const AboutPage({super.key});

  // Funciones mejoradas para lanzar URLs con mejor manejo de errores
  Future<void> _launchEmail(BuildContext context) async {
    try {
      final Uri emailUri = Uri(
        scheme: 'mailto',
        path: 'inglesen20semanas@gmail.com',
        query: 'subject=Soporte%20Inglés%20en%2020%20Semanas&body=Hola,%20necesito%20ayuda%20con...',
      );
      
      if (await canLaunchUrl(emailUri)) {
        await launchUrl(emailUri, mode: LaunchMode.externalApplication);
      } else {
        // Si no puede abrir el correo, mostrar diálogo
        if (context.mounted) {
          ScaffoldMessenger.of(context).showSnackBar(
            const SnackBar(content: Text('No se puede abrir el cliente de correo')),
          );
        }
      }
    } catch (e) {
      debugPrint('Error al abrir email: $e');
      if (context.mounted) {
        ScaffoldMessenger.of(context).showSnackBar(
          SnackBar(content: Text('Error al abrir correo: $e')),
        );
      }
    }
  }

  Future<void> _launchWebsite(BuildContext context) async {
    try {
      final Uri websiteUri = Uri.parse('https://ignles20.ct.ws');
      
      if (await canLaunchUrl(websiteUri)) {
        await launchUrl(websiteUri, mode: LaunchMode.externalApplication);
      } else {
        if (context.mounted) {
          ScaffoldMessenger.of(context).showSnackBar(
            const SnackBar(content: Text('No se puede abrir el sitio web')),
          );
        }
      }
    } catch (e) {
      debugPrint('Error al abrir sitio web: $e');
      if (context.mounted) {
        ScaffoldMessenger.of(context).showSnackBar(
          SnackBar(content: Text('Error al abrir sitio web: $e')),
        );
      }
    }
  }

  Future<void> _launchWhatsApp(BuildContext context) async {
    try {
      // Formatear número para WhatsApp (eliminar espacios y caracteres especiales)
      final String phoneNumber = '525585055361'; // 52 (México) + 5585055361
      final Uri whatsappUri = Uri.parse('https://wa.me/$phoneNumber?text=Hola,%20necesito%20información%20sobre%20Inglés%20en%2020%20Semanas');
      
      if (await canLaunchUrl(whatsappUri)) {
        await launchUrl(whatsappUri, mode: LaunchMode.externalApplication);
      } else {
        // Si no tiene WhatsApp instalado, intentar abrir en navegador web
        final Uri webWhatsapp = Uri.parse('https://web.whatsapp.com/send?phone=$phoneNumber');
        if (await canLaunchUrl(webWhatsapp)) {
          await launchUrl(webWhatsapp, mode: LaunchMode.externalApplication);
        } else {
          if (context.mounted) {
            ScaffoldMessenger.of(context).showSnackBar(
              const SnackBar(content: Text('No se puede abrir WhatsApp. Por favor instala WhatsApp o abre el enlace en el navegador.')),
            );
          }
        }
      }
    } catch (e) {
      debugPrint('Error al abrir WhatsApp: $e');
      if (context.mounted) {
        ScaffoldMessenger.of(context).showSnackBar(
          SnackBar(content: Text('Error al abrir WhatsApp: $e')),
        );
      }
    }
  }

  @override
  Widget build(BuildContext context) {
    // Inicializar SizeConfig
    SizeConfig().init(context);
    
    final isDark = Theme.of(context).brightness == Brightness.dark;
    final themeProvider = Provider.of<ThemeProvider>(context);
    final textColor = AppThemes.getTextColor(context);
    final secondaryTextColor = AppThemes.getSecondaryTextColor(context);
    final azulColor = AppThemes.getAccentColor(context, AppThemes.azul);
    final doradoColor = AppThemes.getAccentColor(context, AppThemes.dorado);
    final rojoColor = AppThemes.getAccentColor(context, AppThemes.rojo);

    // Calcular tamaños responsivos basados en el ancho de la pantalla
    final screenWidth = MediaQuery.of(context).size.width;
    final screenHeight = MediaQuery.of(context).size.height;
    final isSmallScreen = screenWidth < 360;
    final isMediumScreen = screenWidth >= 360 && screenWidth < 600;
    final isLargeScreen = screenWidth >= 600;
    final isMobile = screenWidth < 600;

    return Scaffold(
      backgroundColor: isDark ? const Color(0xFF121212) : Colors.white,
      appBar: AppBar(
        title: Text(
          'Acerca de Inglés en 20 Semanas',
          style: TextStyle(
            color: textColor,
            fontWeight: FontWeight.bold,
            fontSize: isSmallScreen ? 16 : (isMediumScreen ? 18 : 20),
          ),
        ),
        backgroundColor: Colors.transparent,
        elevation: 0,
        leading: IconButton(
          icon: Icon(Icons.arrow_back, color: textColor, size: isSmallScreen ? 20 : 24),
          onPressed: () => Navigator.pop(context),
        ),
        actions: [
          Consumer<ThemeProvider>(
            builder: (context, themeProvider, child) {
              return IconButton(
                icon: Icon(
                  themeProvider.isDarkMode ? Icons.dark_mode : Icons.light_mode,
                  color: textColor,
                  size: isSmallScreen ? 20 : 24,
                ),
                onPressed: () => themeProvider.toggleTheme(),
                tooltip: 'Cambiar tema',
              );
            },
          ),
          SizedBox(width: screenWidth * 0.02),
        ],
      ),
      body: Container(
        color: isDark ? const Color(0xFF121212) : Colors.white,
        child: LayoutBuilder(
          builder: (context, constraints) {
            return SingleChildScrollView(
              child: ConstrainedBox(
                constraints: BoxConstraints(minHeight: constraints.maxHeight),
                child: IntrinsicHeight(
                  child: Padding(
                    padding: EdgeInsets.symmetric(
                      horizontal: screenWidth * 0.05,
                      vertical: screenHeight * 0.02,
                    ),
                    child: Column(
                      children: [
                        // App Logo and Name
                        Center(
                          child: Column(
                            children: [
                              // Logo - Responsivo con Brillo en Tema Oscuro
                              Container(
                                width: screenWidth * 0.35,
                                height: screenWidth * 0.35,
                                constraints: BoxConstraints(
                                  maxWidth: isLargeScreen ? 200 : 150,
                                  maxHeight: isLargeScreen ? 200 : 150,
                                ),
                                // Efecto de brillo/glow alrededor del logo en modo oscuro
                                decoration: isDark
                                    ? BoxDecoration(
                                        shape: BoxShape.circle,
                                        boxShadow: [
                                          BoxShadow(
                                            color: doradoColor.withOpacity(0.4),
                                            blurRadius: 20,
                                            spreadRadius: 5,
                                          ),
                                        ],
                                      )
                                    : null,
                                child: ColorFiltered(
                                  // Aplicar filtro de brillo en modo oscuro
                                  colorFilter: isDark
                                      ? const ColorFilter.matrix([
                                          // Matriz que aumenta la luminosidad de la imagen
                                          1.5, 0, 0, 0, 50,  // Red + Brillo
                                          0, 1.5, 0, 0, 50,  // Green + Brillo
                                          0, 0, 1.5, 0, 50,  // Blue + Brillo
                                          0, 0, 0, 1, 0,     // Alpha
                                        ])
                                      : const ColorFilter.mode(Colors.transparent, BlendMode.srcATop),
                                  child: Image.asset(
                                    'assets/images/descarga.png',
                                    fit: BoxFit.contain,
                                    errorBuilder: (context, error, stackTrace) {
                                      return Icon(
                                        Icons.translate,
                                        size: screenWidth * 0.15,
                                        color: azulColor,
                                      );
                                    },
                                  ),
                                ),
                              ),
                              SizedBox(height: screenHeight * 0.02),
                              Text(
                                'Inglés en\n20 Semanas',
                                textAlign: TextAlign.center,
                                style: TextStyle(
                                  fontSize: isSmallScreen ? 24 : (isMediumScreen ? 28 : 32),
                                  fontWeight: FontWeight.bold,
                                  color: textColor,
                                  letterSpacing: 1.5,
                                  height: 1.2,
                                ),
                              ),
                              SizedBox(height: screenHeight * 0.01),
                              Text(
                                'Version 1.0.0',
                                textAlign: TextAlign.center,
                                style: TextStyle(
                                  fontSize: isSmallScreen ? 11 : (isMediumScreen ? 12 : 13),
                                  color: secondaryTextColor.withOpacity(0.7),
                                ),
                              ),
                              SizedBox(height: screenHeight * 0.01),
                              Text(
                                'Learn English the Easy Way',
                                textAlign: TextAlign.center,
                                style: TextStyle(
                                  fontSize: isSmallScreen ? 13 : (isMediumScreen ? 14 : 15),
                                  color: doradoColor,
                                  fontStyle: FontStyle.italic,
                                  fontWeight: FontWeight.w500,
                                ),
                              ),
                            ],
                          ),
                        ),
                        
                        SizedBox(height: screenHeight * 0.03),
                        
                        // App Description
                        Card(
                          elevation: 3,
                          color: isDark ? const Color(0xFF2C2C2C) : Colors.white,
                          shape: RoundedRectangleBorder(
                            borderRadius: BorderRadius.circular(15),
                            side: BorderSide(
                              color: doradoColor.withOpacity(0.3),
                              width: 1,
                            ),
                          ),
                          child: Padding(
                            padding: EdgeInsets.all(screenWidth * 0.04),
                            child: Column(
                              crossAxisAlignment: CrossAxisAlignment.start,
                              children: [
                                Text(
                                  '📖 Acerca de Inglés en 20 Semanas',
                                  style: TextStyle(
                                    fontSize: isSmallScreen ? 16 : (isMediumScreen ? 18 : 20),
                                    fontWeight: FontWeight.bold,
                                    color: textColor,
                                  ),
                                ),
                                SizedBox(height: screenHeight * 0.015),
                                Text(
                                  'Inglés en 20 Semanas está diseñado para hacer que aprender inglés sea simple, '
                                  'divertido y efectivo para principiantes. Nuestro enfoque paso a paso te ayuda a '
                                  'ganar confianza y hablar inglés desde tu primera lección.',
                                  style: TextStyle(
                                    fontSize: isSmallScreen ? 12 : (isMediumScreen ? 13 : 14),
                                    height: 1.5,
                                    color: secondaryTextColor,
                                  ),
                                ),
                                SizedBox(height: screenHeight * 0.02),
                                Text(
                                  'Perfecto para:',
                                  style: TextStyle(
                                    fontWeight: FontWeight.bold,
                                    fontSize: isSmallScreen ? 13 : (isMediumScreen ? 14 : 15),
                                    color: textColor,
                                  ),
                                ),
                                SizedBox(height: screenHeight * 0.01),
                                _buildFeatureItem(context, 'Principiantes completos', doradoColor, secondaryTextColor, screenWidth),
                                _buildFeatureItem(context, 'Auto-aprendizaje', doradoColor, secondaryTextColor, screenWidth),
                                _buildFeatureItem(context, 'Estudiantes preparando exámenes', doradoColor, secondaryTextColor, screenWidth),
                                _buildFeatureItem(context, 'Cualquier persona que quiera mejorar su inglés', doradoColor, secondaryTextColor, screenWidth),
                              ],
                            ),
                          ),
                        ),
                        
                        SizedBox(height: screenHeight * 0.02),
                        
                        // Features
                        Card(
                          elevation: 3,
                          color: isDark ? const Color(0xFF2C2C2C) : Colors.white,
                          shape: RoundedRectangleBorder(
                            borderRadius: BorderRadius.circular(15),
                            side: BorderSide(
                              color: doradoColor.withOpacity(0.3),
                              width: 1,
                            ),
                          ),
                          child: Padding(
                            padding: EdgeInsets.all(screenWidth * 0.04),
                            child: Column(
                              crossAxisAlignment: CrossAxisAlignment.start,
                              children: [
                                Text(
                                  '🌟 Características de Inglés en 20 Semanas',
                                  style: TextStyle(
                                    fontSize: isSmallScreen ? 16 : (isMediumScreen ? 18 : 20),
                                    fontWeight: FontWeight.bold,
                                    color: textColor,
                                  ),
                                ),
                                SizedBox(height: screenHeight * 0.015),
                                _buildFeatureCard(
                                  context,
                                  'Materiales',
                                  'PDFs, audios, videos y recursos de aprendizaje',
                                  Icons.folder_special,
                                  azulColor,
                                  secondaryTextColor,
                                  screenWidth,
                                  screenHeight,
                                  isDark,
                                ),
                                _buildFeatureCard(
                                  context,
                                  'Exámenes',
                                  'Ejercicios estructurados para evaluar tu conocimiento',
                                  Icons.assignment_turned_in,
                                  rojoColor,
                                  secondaryTextColor,
                                  screenWidth,
                                  screenHeight,
                                  isDark,
                                ),
                                _buildFeatureCard(
                                  context,
                                  'Juegos',
                                  'Aprende mientras te diviertes con juegos interactivos',
                                  Icons.videogame_asset,
                                  rojoColor,
                                  secondaryTextColor,
                                  screenWidth,
                                  screenHeight,
                                  isDark,
                                ),
                                _buildFeatureCard(
                                  context,
                                  'Quizzes',
                                  'Sistema inteligente de quizzes con preguntas diferentes cada vez',
                                  Icons.quiz,
                                  doradoColor,
                                  secondaryTextColor,
                                  screenWidth,
                                  screenHeight,
                                  isDark,
                                ),
                              ],
                            ),
                          ),
                        ),
                        
                        SizedBox(height: screenHeight * 0.02),
                        
                        // Learning Method
                        Card(
                          elevation: 3,
                          color: isDark ? const Color(0xFF2C2C2C) : Colors.white,
                          shape: RoundedRectangleBorder(
                            borderRadius: BorderRadius.circular(15),
                            side: BorderSide(
                              color: doradoColor.withOpacity(0.3),
                              width: 1,
                            ),
                          ),
                          child: Padding(
                            padding: EdgeInsets.all(screenWidth * 0.04),
                            child: Column(
                              crossAxisAlignment: CrossAxisAlignment.start,
                              children: [
                                Text(
                                  '🎯 El Método de Inglés en 20 Semanas',
                                  style: TextStyle(
                                    fontSize: isSmallScreen ? 16 : (isMediumScreen ? 18 : 20),
                                    fontWeight: FontWeight.bold,
                                    color: textColor,
                                  ),
                                ),
                                SizedBox(height: screenHeight * 0.015),
                                Text(
                                  'Nuestro método probado combina:',
                                  style: TextStyle(
                                    fontSize: isSmallScreen ? 12 : (isMediumScreen ? 13 : 14),
                                    color: secondaryTextColor,
                                  ),
                                ),
                                SizedBox(height: screenHeight * 0.01),
                                _buildMethodItem(context, 'Aprende con lecciones estructuradas', doradoColor, secondaryTextColor, screenWidth),
                                _buildMethodItem(context, 'Practica con ejercicios interactivos', doradoColor, secondaryTextColor, screenWidth),
                                _buildMethodItem(context, 'Repasa con quizzes y juegos', doradoColor, secondaryTextColor, screenWidth),
                                _buildMethodItem(context, 'Sigue tu progreso', doradoColor, secondaryTextColor, screenWidth),
                                _buildMethodItem(context, 'Desarrolla habilidades de conversación real', doradoColor, secondaryTextColor, screenWidth),
                              ],
                            ),
                          ),
                        ),
                        
                        SizedBox(height: screenHeight * 0.02),
                        
                        // Contact/Support
                        Card(
                          elevation: 3,
                          color: isDark ? const Color(0xFF2C2C2C) : Colors.white,
                          shape: RoundedRectangleBorder(
                            borderRadius: BorderRadius.circular(15),
                            side: BorderSide(
                              color: doradoColor.withOpacity(0.3),
                              width: 1,
                            ),
                          ),
                          child: Padding(
                            padding: EdgeInsets.all(screenWidth * 0.04),
                            child: Column(
                              crossAxisAlignment: CrossAxisAlignment.start,
                              children: [
                                Text(
                                  '📧 Contacto y Soporte',
                                  style: TextStyle(
                                    fontSize: isSmallScreen ? 16 : (isMediumScreen ? 18 : 20),
                                    fontWeight: FontWeight.bold,
                                    color: textColor,
                                  ),
                                ),
                                SizedBox(height: screenHeight * 0.015),
                                Text(
                                  "¡Estamos aquí para ayudarte a aprender! Contáctanos para soporte:",
                                  style: TextStyle(
                                    fontSize: isSmallScreen ? 11 : (isMediumScreen ? 12 : 13),
                                    color: secondaryTextColor,
                                  ),
                                ),
                                SizedBox(height: screenHeight * 0.015),
                                _buildContactItem(
                                  context,
                                  Icons.email,
                                  'Correo Electrónico',
                                  'inglesen20semanas@gmail.com',
                                  azulColor,
                                  doradoColor,
                                  secondaryTextColor,
                                  screenWidth,
                                  screenHeight,
                                  isDark,
                                  onTap: () => _launchEmail(context),
                                ),
                                _buildContactItem(
                                  context,
                                  Icons.language,
                                  'Sitio Web',
                                  'https://inglesen20semanas.com.mx/',
                                  azulColor,
                                  doradoColor,
                                  secondaryTextColor,
                                  screenWidth,
                                  screenHeight,
                                  isDark,
                                  onTap: () => _launchWebsite(context),
                                ),
                                _buildContactItem(
                                  context,
                                  Icons.chat,
                                  'WhatsApp',
                                  '55 85 05 53 61',
                                  Colors.green,
                                  doradoColor,
                                  secondaryTextColor,
                                  screenWidth,
                                  screenHeight,
                                  isDark,
                                  onTap: () => _launchWhatsApp(context),
                                ),
                              ],
                            ),
                          ),
                        ),
                        
                        SizedBox(height: screenHeight * 0.03),
                        
                        // Back to Home Button
                        SizedBox(
                          width: isMobile ? double.infinity : screenWidth * 0.4,
                          child: ElevatedButton.icon(
                            onPressed: () {
                              Navigator.pushAndRemoveUntil(
                                context,
                                MaterialPageRoute(builder: (context) => const HomeScreen()),
                                (route) => false,
                              );
                            },
                            icon: Icon(Icons.home, size: isSmallScreen ? 16 : 20),
                            label: Text(
                              'Volver a Inglés en 20 Semanas',
                              style: TextStyle(
                                fontSize: isSmallScreen ? 12 : (isMediumScreen ? 13 : 14),
                              ),
                            ),
                            style: ElevatedButton.styleFrom(
                              backgroundColor: azulColor,
                              foregroundColor: Colors.white,
                              padding: EdgeInsets.symmetric(
                                horizontal: screenWidth * 0.04,
                                vertical: screenHeight * 0.015,
                              ),
                              shape: RoundedRectangleBorder(
                                borderRadius: BorderRadius.circular(12),
                                side: BorderSide(color: doradoColor, width: 1),
                              ),
                            ),
                          ),
                        ),
                        
                        SizedBox(height: screenHeight * 0.02),
                        
                        // Footer
                        Column(
                          children: [
                            Divider(color: doradoColor.withOpacity(0.3), thickness: 1),
                            SizedBox(height: screenHeight * 0.01),
                            Text(
                              '© 2026 Inglés en 20 Semanas. Todos los derechos reservados.',
                              textAlign: TextAlign.center,
                              style: TextStyle(
                                fontSize: isSmallScreen ? 9 : (isMediumScreen ? 10 : 11),
                                color: secondaryTextColor.withOpacity(0.7),
                              ),
                            ),
                            SizedBox(height: screenHeight * 0.005),
                            Text(
                              'Hecho con Flutter',
                              textAlign: TextAlign.center,
                              style: TextStyle(
                                fontSize: isSmallScreen ? 9 : (isMediumScreen ? 10 : 11),
                                color: secondaryTextColor.withOpacity(0.7),
                              ),
                            ),
                            SizedBox(height: screenHeight * 0.005),
                            Text(
                              '¡Aprende inglés de la manera fácil!',
                              textAlign: TextAlign.center,
                              style: TextStyle(
                                fontSize: isSmallScreen ? 9 : (isMediumScreen ? 10 : 11),
                                color: doradoColor,
                                fontWeight: FontWeight.bold,
                              ),
                            ),
                          ],
                        ),
                      ],
                    ),
                  ),
                ),
              ),
            );
          },
        ),
      ),
    );
  }

  Widget _buildFeatureItem(BuildContext context, String text, Color doradoColor, Color secondaryTextColor, double screenWidth) {
    return Padding(
      padding: EdgeInsets.only(bottom: screenWidth * 0.02),
      child: Row(
        children: [
          Icon(Icons.check_circle, color: doradoColor, size: screenWidth * 0.04),
          SizedBox(width: screenWidth * 0.02),
          Expanded(
            child: Text(
              text,
              style: TextStyle(
                fontSize: screenWidth * 0.035,
                color: secondaryTextColor,
              ),
            ),
          ),
        ],
      ),
    );
  }

  Widget _buildMethodItem(BuildContext context, String text, Color doradoColor, Color secondaryTextColor, double screenWidth) {
    return Padding(
      padding: EdgeInsets.only(bottom: screenWidth * 0.02),
      child: Row(
        children: [
          Icon(Icons.arrow_forward, color: doradoColor, size: screenWidth * 0.035),
          SizedBox(width: screenWidth * 0.02),
          Expanded(
            child: Text(
              text,
              style: TextStyle(
                fontSize: screenWidth * 0.035,
                color: secondaryTextColor,
              ),
            ),
          ),
        ],
      ),
    );
  }

  Widget _buildFeatureCard(
    BuildContext context,
    String title,
    String description,
    IconData icon,
    Color color,
    Color secondaryTextColor,
    double screenWidth,
    double screenHeight,
    bool isDark,
  ) {
    return Container(
      margin: EdgeInsets.only(bottom: screenHeight * 0.015),
      padding: EdgeInsets.all(screenWidth * 0.03),
      decoration: BoxDecoration(
        color: isDark ? const Color(0xFF1E1E1E) : color.withOpacity(0.05),
        borderRadius: BorderRadius.circular(10),
        border: Border.all(
          color: color.withOpacity(0.3),
          width: 1,
        ),
      ),
      child: Row(
        children: [
          Container(
            padding: EdgeInsets.all(screenWidth * 0.02),
            decoration: BoxDecoration(
              color: color.withOpacity(0.1),
              borderRadius: BorderRadius.circular(10),
            ),
            child: Icon(icon, color: color, size: screenWidth * 0.07),
          ),
          SizedBox(width: screenWidth * 0.03),
          Expanded(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(
                  title,
                  style: TextStyle(
                    fontSize: screenWidth * 0.04,
                    fontWeight: FontWeight.bold,
                    color: color,
                  ),
                ),
                SizedBox(height: screenHeight * 0.005),
                Text(
                  description,
                  style: TextStyle(
                    fontSize: screenWidth * 0.032,
                    color: secondaryTextColor,
                  ),
                ),
              ],
            ),
          ),
        ],
      ),
    );
  }

  Widget _buildContactItem(
    BuildContext context,
    IconData icon,
    String title,
    String value,
    Color color,
    Color doradoColor,
    Color secondaryTextColor,
    double screenWidth,
    double screenHeight,
    bool isDark, {
    required VoidCallback onTap,
  }) {
    return GestureDetector(
      onTap: onTap,
      child: Container(
        margin: EdgeInsets.only(bottom: screenHeight * 0.012),
        padding: EdgeInsets.all(screenWidth * 0.02),
        decoration: BoxDecoration(
          color: isDark ? const Color(0xFF1E1E1E) : Colors.white,
          borderRadius: BorderRadius.circular(8),
          border: Border.all(color: doradoColor.withOpacity(0.2), width: 1),
        ),
        child: Row(
          children: [
            Container(
              padding: EdgeInsets.all(screenWidth * 0.015),
              decoration: BoxDecoration(
                color: color.withOpacity(0.1),
                borderRadius: BorderRadius.circular(8),
              ),
              child: Icon(icon, color: color, size: screenWidth * 0.045),
            ),
            SizedBox(width: screenWidth * 0.03),
            Expanded(
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Text(
                    title,
                    style: TextStyle(
                      fontSize: screenWidth * 0.035,
                      fontWeight: FontWeight.bold,
                      color: secondaryTextColor,
                    ),
                  ),
                  Text(
                    value,
                    style: TextStyle(
                      fontSize: screenWidth * 0.032,
                      color: doradoColor,
                      decoration: TextDecoration.underline,
                    ),
                  ),
                ],
              ),
            ),
            Icon(
              Icons.chevron_right,
              size: screenWidth * 0.05,
              color: doradoColor,
            ),
          ],
        ),
      ),
    );
  }
}