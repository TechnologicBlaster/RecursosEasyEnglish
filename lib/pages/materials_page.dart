import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:provider/provider.dart';
import '../services/pdf_service.dart';
import '../widgets/pdf_viewer.dart';
import '../providers/theme_provider.dart';
import '../themes/app_themes.dart';
import '../utils/responsive_utils.dart';
import '../utils/size_config.dart';

class MaterialsPage extends StatelessWidget {
  const MaterialsPage({super.key});

  // Lista de 12 libros en formato PDF (colores se adaptarán al tema)
  final List<Map<String, dynamic>> books = const [
    {
      'id': 1,
      'title': 'Blue & White English System Level 1',
      'author': 'Alexis Martinez Perez',
      'pages': 36,
      'cover': '📘',
      'color': 0xFF1976D2,
      'pdfUrl': 'assets/pdfs/prueba.pdf',
      'year': 2023,
    },
    {
      'id': 2,
      'title': 'Blue & White English System Level 2',
      'author': 'Alexis Martinez Perez',
      'pages': 36,
      'cover': '📗',
      'color': 0xFF2E7D32,
      'pdfUrl': 'assets/pdfs/prueba.pdf',
      'year': 2022,
    },
    {
      'id': 3,
      'title': 'Blue & White English System Level 3',
      'author': 'Alexis Martinez Perez',
      'pages': 36,
      'cover': '📕',
      'color': 0xFFC2185B,
      'pdfUrl': 'assets/pdfs/prueba.pdf',
      'year': 2024,
    },
    {
      'id': 4,
      'title': 'Blue & White English System Level 4',
      'author': 'Alexis Martinez Perez',
      'pages': 36,
      'cover': '📙',
      'color': 0xFFFF6F00,
      'pdfUrl': 'assets/pdfs/prueba.pdf',
      'year': 2023,
    },
    {
      'id': 5,
      'title': 'Blue & White English System Level 5',
      'author': 'Alexis Martinez Perez',
      'pages': 44,
      'cover': '📒',
      'color': 0xFF7B1FA2,
      'pdfUrl': 'assets/pdfs/prueba.pdf',
      'year': 2022,
    },
    {
      'id': 6,
      'title': 'Blue & White English System Level 6',
      'author': 'Alexis Martinez Perez',
      'pages': 40,
      'cover': '📓',
      'color': 0xFF0097A7,
      'pdfUrl': 'assets/pdfs/prueba.pdf',
      'year': 2024,
    },
    {
      'id': 7,
      'title': 'Blue & White English System Level 7',
      'author': 'Alexis Martinez Perez',
      'pages': 48,
      'cover': '🌍',
      'color': 0xFFE64A19,
      'pdfUrl': 'assets/pdfs/prueba.pdf',
      'year': 2023,
    },
    {
      'id': 8,
      'title': 'Blue & White English System Level 8',
      'author': 'Alexis Martinez Perez',
      'pages': 36,
      'cover': '📐',
      'color': 0xFF8D6E63,
      'pdfUrl': 'assets/pdfs/prueba.pdf',
      'year': 2022,
    },
    {
      'id': 9,
      'title': 'Blue & White English System Level 9',
      'author': 'Alexis Martinez Perez',
      'pages': 36,
      'cover': '💬',
      'color': 0xFF4A148C,
      'pdfUrl': 'assets/pdfs/prueba.pdf',
      'year': 2024,
    },
    {
      'id': 10,
      'title': 'Blue & White English System Level 10',
      'author': 'Alexis Martinez Perez',
      'pages': 36,
      'cover': '🧸',
      'color': 0xFFF06292,
      'pdfUrl': 'assets/pdfs/prueba.pdf',
      'year': 2023,
    },
    {
      'id': 11,
      'title': 'Blue & White English System Level 11',
      'author': 'Alexis Martinez Perez',
      'pages': 36,
      'cover': '💻',
      'color': 0xFF37474F,
      'pdfUrl': 'assets/pdfs/prueba.pdf',
      'year': 2023,
    },
    {
      'id': 12,
      'title': 'Blue & White English System Level 12',
      'author': 'Alexis Martinez Perez',
      'pages': 36,
      'cover': '📜',
      'color': 0xFF795548,
      'pdfUrl': 'assets/pdfs/prueba.pdf',
      'year': 2022,
    },
  ];

  @override
  Widget build(BuildContext context) {
    // Inicializar SizeConfig
    SizeConfig().init(context);
    
    final isDark = Theme.of(context).brightness == Brightness.dark;
    final themeProvider = Provider.of<ThemeProvider>(context);
    final textColor = AppThemes.getTextColor(context);
    final azulColor = AppThemes.getAccentColor(context, AppThemes.azul);
    final verdeColor = AppThemes.getAccentColor(context, const Color(0xFF2E7D32));

    return Scaffold(
      backgroundColor: isDark ? const Color(0xFF121212) : Colors.white,
      appBar: AppBar(
        title: Text(
          'Digital Library',
          style: TextStyle(
            fontWeight: FontWeight.bold,
            color: textColor,
            fontSize: context.st(20),
          ),
        ),
        backgroundColor: isDark ? const Color(0xFF1E1E1E) : Colors.white,
        foregroundColor: textColor,
        elevation: 2,
        centerTitle: true,
        actions: [
          IconButton(
            icon: Icon(
              themeProvider.isDarkMode ? Icons.dark_mode : Icons.light_mode,
              color: textColor,
              size: context.si(24),
            ),
            onPressed: () => themeProvider.toggleTheme(),
            tooltip: 'Cambiar tema',
          ),
          SizedBox(width: context.w(1)),
        ],
        bottom: PreferredSize(
          preferredSize: Size.fromHeight(context.sb(1)),
          child: Container(
            color: verdeColor.withOpacity(0.3),
            height: context.sb(2),
          ),
        ),
      ),
      body: Column(
        children: [
          // Header con estadísticas
          Container(
            padding: context.padding(all: 4),
            decoration: BoxDecoration(
              color: isDark ? const Color(0xFF2C2C2C) : Colors.white,
              boxShadow: [
                BoxShadow(
                  color: isDark ? Colors.black26 : Colors.grey.withOpacity(0.1),
                  blurRadius: context.sb(4),
                  offset: const Offset(0, 2),
                ),
              ],
            ),
            child: Row(
              mainAxisAlignment: MainAxisAlignment.spaceEvenly,
              children: [
                _buildStatItem(
                  context,
                  '📚',
                  '${books.length}',
                  'Total Books',
                ),
                _buildStatItem(
                  context,
                  '👥',
                  '1',
                  'Authors',
                ),
                _buildStatItem(
                  context,
                  '📄',
                  '${books.fold(0, (sum, book) => sum + (book['pages'] as int))}',
                  'Total Pages',
                ),
              ],
            ),
          ),

          // Lista de libros
          Expanded(
            child: ListView.builder(
              padding: context.padding(all: 4),
              itemCount: books.length,
              itemBuilder: (context, index) {
                final book = books[index];
                return _buildBookCard(context, book);
              },
            ),
          ),
        ],
      ),
    );
  }

  Widget _buildStatItem(BuildContext context, String emoji, String value, String label) {
    final isDark = Theme.of(context).brightness == Brightness.dark;
    final textColor = AppThemes.getTextColor(context);
    
    return Column(
      children: [
        Text(
          emoji,
          style: TextStyle(
            fontSize: context.fontSize(mobile: 18, tablet: 19, desktop: 20),
          ),
        ),
        SizedBox(height: context.h(0.4)),
        Text(
          value,
          style: TextStyle(
            fontSize: context.fontSize(mobile: 14, tablet: 15, desktop: 16),
            fontWeight: FontWeight.bold,
            color: textColor,
          ),
        ),
        Text(
          label,
          style: TextStyle(
            fontSize: context.fontSize(mobile: 9, tablet: 9.5, desktop: 10),
            color: isDark ? Colors.grey[400] : Colors.grey[600],
          ),
        ),
      ],
    );
  }

  Widget _buildBookCard(BuildContext context, Map<String, dynamic> book) {
    final isDark = Theme.of(context).brightness == Brightness.dark;
    final textColor = AppThemes.getTextColor(context);
    final secondaryTextColor = AppThemes.getSecondaryTextColor(context);
    final azulColor = AppThemes.getAccentColor(context, AppThemes.azul);
    final verdeColor = AppThemes.getAccentColor(context, const Color(0xFF2E7D32));
    
    final baseColor = Color(book['color'] as int);
    // Adaptar el color para modo oscuro (hacerlo más brillante)
    final bookColor = isDark 
        ? Color.fromARGB(
            255,
            (baseColor.red * 1.3).clamp(0, 255).toInt(),
            (baseColor.green * 1.3).clamp(0, 255).toInt(),
            (baseColor.blue * 1.3).clamp(0, 255).toInt(),
          )
        : baseColor;
    
    return Container(
      margin: EdgeInsets.only(bottom: context.h(2)),
      decoration: BoxDecoration(
        color: isDark ? const Color(0xFF2C2C2C) : Colors.white,
        borderRadius: BorderRadius.circular(context.sb(20)),
        boxShadow: [
          BoxShadow(
            color: bookColor.withOpacity(isDark ? 0.2 : 0.15),
            blurRadius: context.sb(10),
            offset: const Offset(0, 4),
          ),
        ],
        border: Border.all(
          color: bookColor.withOpacity(isDark ? 0.3 : 0.2),
          width: context.sb(1),
        ),
      ),
      child: Material(
        color: Colors.transparent,
        child: InkWell(
          onTap: () => _openPdfViewer(context, book, bookColor),
          borderRadius: BorderRadius.circular(context.sb(20)),
          child: Padding(
            padding: context.padding(all: 4),
            child: Row(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                // Cover del libro
                Container(
                  width: context.sb(context.isMobile ? 70 : (context.isTablet ? 75 : 80)),
                  height: context.sb(context.isMobile ? 90 : (context.isTablet ? 95 : 100)),
                  decoration: BoxDecoration(
                    gradient: LinearGradient(
                      begin: Alignment.topLeft,
                      end: Alignment.bottomRight,
                      colors: [
                        bookColor,
                        bookColor.withOpacity(0.7),
                      ],
                    ),
                    borderRadius: BorderRadius.circular(context.sb(12)),
                    boxShadow: [
                      BoxShadow(
                        color: bookColor.withOpacity(isDark ? 0.4 : 0.3),
                        blurRadius: context.sb(8),
                        offset: const Offset(2, 2),
                      ),
                    ],
                  ),
                  child: Center(
                    child: Text(
                      book['cover'] as String,
                      style: TextStyle(
                        fontSize: context.fontSize(mobile: 32, tablet: 36, desktop: 40),
                      ),
                    ),
                  ),
                ),
                
                SizedBox(width: context.w(2)),
                
                // Información del libro
                Expanded(
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Text(
                        book['title'] as String,
                        style: TextStyle(
                          fontSize: context.fontSize(mobile: 16, tablet: 17, desktop: 18),
                          fontWeight: FontWeight.bold,
                          color: textColor,
                        ),
                      ),
                      
                      SizedBox(height: context.h(0.5)),
                      
                      Row(
                        children: [
                          Icon(
                            Icons.person_outline,
                            size: context.si(14),
                            color: isDark ? Colors.grey[400] : Colors.grey[600],
                          ),
                          SizedBox(width: context.w(0.5)),
                          Text(
                            book['author'] as String,
                            style: TextStyle(
                              fontSize: context.fontSize(mobile: 11, tablet: 11.5, desktop: 12),
                              color: isDark ? Colors.grey[400] : Colors.grey[600],
                            ),
                          ),
                          SizedBox(width: context.w(2)),
                          Icon(
                            Icons.calendar_today_outlined,
                            size: context.si(12),
                            color: isDark ? Colors.grey[400] : Colors.grey[600],
                          ),
                          SizedBox(width: context.w(0.5)),
                          Text(
                            '${book['year']}',
                            style: TextStyle(
                              fontSize: context.fontSize(mobile: 11, tablet: 11.5, desktop: 12),
                              color: isDark ? Colors.grey[400] : Colors.grey[600],
                            ),
                          ),
                        ],
                      ),
                      
                      SizedBox(height: context.h(1)),
                      
                      Row(
                        children: [
                          Icon(
                            Icons.menu_book_outlined,
                            size: context.si(16),
                            color: bookColor,
                          ),
                          SizedBox(width: context.w(0.5)),
                          Text(
                            '${book['pages']} pages',
                            style: TextStyle(
                              fontSize: context.fontSize(mobile: 11, tablet: 11.5, desktop: 12),
                              color: bookColor,
                              fontWeight: FontWeight.w600,
                            ),
                          ),
                          SizedBox(width: context.w(2)),
                          Container(
                            padding: EdgeInsets.symmetric(
                              horizontal: context.w(1),
                              vertical: context.h(0.2),
                            ),
                            decoration: BoxDecoration(
                              color: verdeColor.withOpacity(isDark ? 0.2 : 0.1),
                              borderRadius: BorderRadius.circular(context.sb(8)),
                            ),
                            child: Row(
                              children: [
                                Icon(
                                  Icons.remove_red_eye_outlined,
                                  size: context.si(12),
                                  color: verdeColor,
                                ),
                                SizedBox(width: context.w(0.5)),
                                Text(
                                  'Read Only',
                                  style: TextStyle(
                                    fontSize: context.fontSize(mobile: 9, tablet: 9.5, desktop: 10),
                                    color: verdeColor,
                                    fontWeight: FontWeight.bold,
                                  ),
                                ),
                              ],
                            ),
                          ),
                        ],
                      ),
                    ],
                  ),
                ),
                
                // Indicador de lectura
                Container(
                  width: context.sb(30),
                  height: context.sb(30),
                  decoration: BoxDecoration(
                    color: bookColor.withOpacity(isDark ? 0.2 : 0.1),
                    shape: BoxShape.circle,
                  ),
                  child: Icon(
                    Icons.chevron_right,
                    color: bookColor,
                    size: context.si(20),
                  ),
                ),
              ],
            ),
          ),
        ),
      ),
    );
  }

  void _openPdfViewer(BuildContext context, Map<String, dynamic> book, Color bookColor) async {
    final isDark = Theme.of(context).brightness == Brightness.dark;
    final textColor = AppThemes.getTextColor(context);
    
    if (!context.mounted) return;
    
    // Mostrar diálogo de carga
    showDialog(
      context: context,
      barrierDismissible: false,
      builder: (BuildContext context) {
        return Dialog(
          backgroundColor: Colors.transparent,
          elevation: 0,
          child: Container(
            padding: context.padding(all: 4),
            decoration: BoxDecoration(
              color: isDark ? const Color(0xFF2C2C2C) : Colors.white,
              borderRadius: BorderRadius.circular(context.sb(20)),
            ),
            child: Column(
              mainAxisSize: MainAxisSize.min,
              children: [
                CircularProgressIndicator(
                  valueColor: AlwaysStoppedAnimation<Color>(bookColor),
                ),
                SizedBox(height: context.h(2)),
                Text(
                  'Preparando PDF...',
                  style: TextStyle(
                    color: textColor,
                    fontSize: context.fontSize(mobile: 14, tablet: 15, desktop: 16),
                    fontWeight: FontWeight.w500,
                  ),
                ),
                SizedBox(height: context.h(1)),
                Text(
                  book['title'] as String,
                  style: TextStyle(
                    color: bookColor,
                    fontSize: context.fontSize(mobile: 12, tablet: 13, desktop: 14),
                  ),
                  textAlign: TextAlign.center,
                ),
              ],
            ),
          ),
        );
      },
    );

    try {
      final pdfPath = await PdfService.getPdfPath(book['pdfUrl'] as String);
      
      if (context.mounted) {
        Navigator.pop(context);
        await Future.delayed(const Duration(milliseconds: 100));
        
        if (!context.mounted) return;
        
        Navigator.push(
          context,
          MaterialPageRoute(
            builder: (context) => PdfViewerScreen(
              pdfPath: pdfPath,
              title: book['title'] as String,
              author: book['author'] as String,
              cover: book['cover'] as String,
              color: bookColor,
            ),
          ),
        );
      }
    } catch (e) {
      if (context.mounted) {
        Navigator.pop(context);
        
        ScaffoldMessenger.of(context).showSnackBar(
          SnackBar(
            content: Row(
              children: [
                const Icon(Icons.error_outline, color: Colors.white, size: 20),
                SizedBox(width: context.w(2)),
                Expanded(
                  child: Text(
                    'Error: ${e.toString().replaceAll('Exception: ', '')}',
                    style: TextStyle(fontSize: context.st(14)),
                  ),
                ),
              ],
            ),
            backgroundColor: Colors.red,
            behavior: SnackBarBehavior.floating,
            duration: const Duration(seconds: 4),
            shape: RoundedRectangleBorder(
              borderRadius: BorderRadius.circular(context.sb(10)),
            ),
          ),
        );
      }
    }
  }
}