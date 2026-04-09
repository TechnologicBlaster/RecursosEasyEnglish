import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import 'package:auto_size_text/auto_size_text.dart'; // Añade esta dependencia
import 'pages/lessons_page.dart';
import 'pages/games_page.dart';
import 'pages/quiz_page.dart';
import 'pages/about_page.dart';
import 'pages/materials_page.dart';
import 'utils/english_data.dart';
import 'providers/theme_provider.dart';
import 'utils/responsive_utils.dart';
import 'themes/app_themes.dart';
import 'utils/size_config.dart';
import 'utils/screen_protection_mixin.dart';

class HomeScreen extends StatefulWidget {
  const HomeScreen({super.key});

  @override
  State<HomeScreen> createState() => _HomeScreenState();
}

class _HomeScreenState extends State<HomeScreen> with TickerProviderStateMixin, ScreenProtectionMixin {
  late final Map<String, AnimationController> _buttonControllers;
  late final Map<String, Animation<double>> _buttonAnimations;

  final List<Color> bookBaseColors = const [
    AppThemes.azul,
    AppThemes.dorado,
    AppThemes.rojo,
    Color(0xFF6A1B9A),
    Color(0xFFC2185B),
  ];

  @override
  void initState() {
    super.initState();

    _buttonControllers = {};
    _buttonAnimations = {};

    final buttonIds = ['materials', 'exams', 'games', 'quizes', 'about'];

    for (var id in buttonIds) {
      _buttonControllers[id] = AnimationController(
        vsync: this,
        duration: const Duration(milliseconds: 200),
        lowerBound: 0.95,
        upperBound: 1.0,
      )..value = 1.0;

      _buttonAnimations[id] = CurvedAnimation(
        parent: _buttonControllers[id]!,
        curve: Curves.easeInOut,
      );
    }
  }

  @override
  void dispose() {
    for (var controller in _buttonControllers.values) {
      controller.dispose();
    }
    super.dispose();
  }

  void _onButtonTap(String buttonId, VoidCallback onPressed) {
    _buttonControllers[buttonId]?.forward().then((_) {
      _buttonControllers[buttonId]?.reverse();
    });

    Future.delayed(const Duration(milliseconds: 100), () {
      onPressed();
    });
  }

  void _showBookSelection(BuildContext context) {
    final isDark = Theme.of(context).brightness == Brightness.dark;

    showDialog(
      context: context,
      builder: (context) => AlertDialog(
        backgroundColor: Theme.of(context).dialogBackgroundColor,
        title: Text(
          'Select a Book',
          style: TextStyle(
            color: AppThemes.getTextColor(context),
            fontWeight: FontWeight.bold,
            fontSize: context.st(20),
          ),
        ),
        content: SizedBox(
          width: double.maxFinite,
          child: ListView.builder(
            shrinkWrap: true,
            itemCount: EnglishData.bookLessons.length,
            itemBuilder: (context, index) {
              final book = EnglishData.bookLessons[index];
              final baseColor = bookBaseColors[index % bookBaseColors.length];
              final bookColor = AppThemes.getAccentColor(context, baseColor);

              return Card(
                margin: EdgeInsets.only(bottom: context.h(0.8)),
                elevation: 1,
                color: isDark ? const Color(0xFF2C2C2C) : Colors.white,
                shape: RoundedRectangleBorder(
                  borderRadius: BorderRadius.circular(context.sb(12)),
                  side: BorderSide(
                    color: bookColor.withOpacity(0.3),
                    width: context.sb(1),
                  ),
                ),
                child: ListTile(
                  leading: Container(
                    width: context.sb(60),
                    height: context.sb(60),
                    decoration: BoxDecoration(
                      color: bookColor.withOpacity(0.1),
                      borderRadius: BorderRadius.circular(context.sb(12)),
                      border: Border.all(
                        color: bookColor.withOpacity(0.3),
                        width: context.sb(1),
                      ),
                    ),
                    child: Center(
                      child: Text(
                        book['icon'] as String,
                        style: TextStyle(fontSize: context.st(28)),
                      ),
                    ),
                  ),
                  title: Text(
                    book['title'] as String,
                    style: TextStyle(
                      fontWeight: FontWeight.bold,
                      color: AppThemes.getTextColor(context),
                      fontSize: context.st(16),
                    ),
                  ),
                  subtitle: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      SizedBox(height: context.h(0.4)),
                      Text(
                        book['description'] as String,
                        style: TextStyle(
                          color: AppThemes.getSecondaryTextColor(context).withOpacity(0.8),
                          fontSize: context.st(12),
                        ),
                      ),
                      SizedBox(height: context.h(0.8)),
                      Row(
                        children: [
                          Icon(
                            Icons.menu_book,
                            color: bookColor,
                            size: context.si(14),
                          ),
                          SizedBox(width: context.w(0.5)),
                          Text(
                            '${(book['exercises'] as List).length} exercises',
                            style: TextStyle(
                              color: bookColor,
                              fontSize: context.st(11),
                              fontWeight: FontWeight.bold,
                            ),
                          ),
                        ],
                      ),
                    ],
                  ),
                  trailing: Icon(
                    Icons.arrow_forward_ios,
                    color: bookColor.withOpacity(0.7),
                    size: context.si(16),
                  ),
                  onTap: () {
                    Navigator.pop(context);
                    Navigator.push(
                      context,
                      MaterialPageRoute(
                        builder: (context) => LessonsPage(
                          initialBookId: book['id'] as int,
                        ),
                      ),
                    );
                  },
                ),
              );
            },
          ),
        ),
        actions: [
          TextButton(
            onPressed: () => Navigator.pop(context),
            child: Text(
              'Cancel',
              style: TextStyle(
                color: AppThemes.getAccentColor(context, AppThemes.rojo),
                fontSize: context.st(16),
              ),
            ),
          ),
        ],
      ),
    );
  }

  void _showCategorySelection(BuildContext context) {
    final isDark = Theme.of(context).brightness == Brightness.dark;

    showDialog(
      context: context,
      builder: (context) => AlertDialog(
        backgroundColor: Theme.of(context).dialogBackgroundColor,
        title: Text(
          'Select Category',
          style: TextStyle(
            color: AppThemes.getTextColor(context),
            fontWeight: FontWeight.bold,
            fontSize: context.st(20),
          ),
        ),
        content: SizedBox(
          width: double.maxFinite,
          child: ListView.builder(
            shrinkWrap: true,
            itemCount: QuizSystem.getAllCategories().length,
            itemBuilder: (context, index) {
              final category = QuizSystem.getAllCategories()[index];
              final doradoColor = AppThemes.getAccentColor(context, AppThemes.dorado);

              return Card(
                margin: EdgeInsets.only(bottom: context.h(0.8)),
                elevation: 1,
                color: isDark ? const Color(0xFF2C2C2C) : Colors.white,
                shape: RoundedRectangleBorder(
                  borderRadius: BorderRadius.circular(context.sb(12)),
                  side: BorderSide(
                    color: doradoColor.withOpacity(0.3),
                    width: context.sb(1),
                  ),
                ),
                child: ListTile(
                  leading: Container(
                    width: context.sb(50),
                    height: context.sb(50),
                    decoration: BoxDecoration(
                      color: doradoColor.withOpacity(0.1),
                      borderRadius: BorderRadius.circular(context.sb(10)),
                    ),
                    child: Center(
                      child: Icon(
                        _getCategoryIcon(category),
                        color: doradoColor,
                        size: context.si(24),
                      ),
                    ),
                  ),
                  title: Text(
                    category,
                    style: TextStyle(
                      fontWeight: FontWeight.w500,
                      color: AppThemes.getTextColor(context),
                      fontSize: context.st(16),
                    ),
                  ),
                  trailing: Icon(
                    Icons.arrow_forward_ios,
                    color: doradoColor.withOpacity(0.7),
                    size: context.si(14),
                  ),
                  onTap: () {
                    Navigator.pop(context);
                    Navigator.push(
                      context,
                      MaterialPageRoute(
                        builder: (context) => QuizPage(
                          quizType: 'category',
                          category: category,
                          difficulty: 'beginner',
                        ),
                      ),
                    );
                  },
                ),
              );
            },
          ),
        ),
        actions: [
          TextButton(
            onPressed: () => Navigator.pop(context),
            child: Text(
              'Cancel',
              style: TextStyle(
                color: AppThemes.getAccentColor(context, AppThemes.rojo),
                fontSize: context.st(16),
              ),
            ),
          ),
        ],
      ),
    );
  }

  Widget _buildQuizOptionButton({
    required BuildContext context,
    required String title,
    required String description,
    required IconData icon,
    String? quizType,
    String? difficulty,
    VoidCallback? onPressed,
  }) {
    final isDark = Theme.of(context).brightness == Brightness.dark;
    final doradoColor = AppThemes.getAccentColor(context, AppThemes.dorado);

    return Container(
      width: double.infinity,
      height: context.sb(70),
      margin: EdgeInsets.symmetric(
        horizontal: context.w(2),
        vertical: context.h(0.5),
      ),
      child: ElevatedButton(
        onPressed: onPressed ?? () {
          Navigator.push(
            context,
            MaterialPageRoute(
              builder: (context) => QuizPage(
                quizType: quizType ?? 'random',
                difficulty: difficulty ?? 'beginner',
              ),
            ),
          );
        },
        style: ElevatedButton.styleFrom(
          backgroundColor: isDark ? const Color(0xFF2C2C2C) : Colors.white,
          foregroundColor: doradoColor,
          elevation: 2,
          shadowColor: doradoColor.withOpacity(0.2),
          side: BorderSide(
            color: doradoColor.withOpacity(0.3),
            width: context.sb(1),
          ),
          shape: RoundedRectangleBorder(
            borderRadius: BorderRadius.circular(context.sb(12)),
          ),
          padding: EdgeInsets.symmetric(
            horizontal: context.w(2),
            vertical: context.h(0.8),
          ),
        ),
        child: Row(
          children: [
            Container(
              width: context.sb(45),
              height: context.sb(45),
              decoration: BoxDecoration(
                color: doradoColor.withOpacity(0.1),
                borderRadius: BorderRadius.circular(context.sb(10)),
              ),
              child: Icon(icon, size: context.si(24), color: doradoColor),
            ),
            SizedBox(width: context.w(1.5)),
            Expanded(
              child: Column(
                mainAxisAlignment: MainAxisAlignment.center,
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Text(
                    title,
                    style: TextStyle(
                      fontSize: context.st(14),
                      fontWeight: FontWeight.bold,
                      color: doradoColor,
                    ),
                    maxLines: 1,
                    overflow: TextOverflow.ellipsis,
                  ),
                  SizedBox(height: context.h(0.2)),
                  Text(
                    description,
                    style: TextStyle(
                      fontSize: context.st(11),
                      color: AppThemes.getSecondaryTextColor(context),
                    ),
                    maxLines: 1,
                    overflow: TextOverflow.ellipsis,
                  ),
                ],
              ),
            ),
            Icon(
              Icons.arrow_forward_ios,
              color: doradoColor.withOpacity(0.7),
              size: context.si(16),
            ),
          ],
        ),
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
    SizeConfig().init(context);

    final themeProvider = Provider.of<ThemeProvider>(context);
    final isDark = Theme.of(context).brightness == Brightness.dark;
    final textColor = AppThemes.getTextColor(context);
    final secondaryTextColor = AppThemes.getSecondaryTextColor(context);
    final doradoColor = AppThemes.getAccentColor(context, AppThemes.dorado);
    final azulColor = AppThemes.getAccentColor(context, AppThemes.azul);
    final rojoColor = AppThemes.getAccentColor(context, AppThemes.rojo);

    return buildProtectedScaffold(
      appBar: AppBar(
        elevation: 0,
        backgroundColor: Colors.transparent,
        foregroundColor: textColor,
        title: AutoSizeText(
          'Ingles en 20 semanas',
          style: TextStyle(
            fontSize: context.st(20),
            fontWeight: FontWeight.bold,
            color: textColor,
          ),
          maxLines: 1,
          minFontSize: 14,
          overflowReplacement: Text('Ingles en 20s'),
        ),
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
      ),
      body: SafeArea(
        child: Center(
          child: SingleChildScrollView(
            padding: EdgeInsets.symmetric(
              horizontal: context.w(4),
              vertical: context.h(2),
            ),
            child: Column(
              mainAxisAlignment: MainAxisAlignment.center,
              children: [
                // Logo y Nombre de la App - LOGO MÁS GRANDE (sin cambiar estructura)
                Column(
                  children: [
                    Container(
                      width: context.w(context.isMobile ? 40 : (context.isTablet ? 35 : 30)), // Aumentado de 30/25/20 a 40/35/30
                      height: context.w(context.isMobile ? 40 : (context.isTablet ? 35 : 30)), // Aumentado de 30/25/20 a 40/35/30
                      child: Stack(
                        alignment: Alignment.center,
                        children: [
                          if (isDark)
                            Container(
                              width: double.infinity,
                              height: double.infinity,
                              decoration: BoxDecoration(
                                shape: BoxShape.circle,
                                boxShadow: [
                                  BoxShadow(
                                    color: Colors.white.withOpacity(0.3),
                                    blurRadius: context.w(8),
                                    spreadRadius: context.w(4),
                                  ),
                                  BoxShadow(
                                    color: Colors.white.withOpacity(0.2),
                                    blurRadius: context.w(12),
                                    spreadRadius: context.w(6),
                                  ),
                                ],
                              ),
                            ),
                          Center(
                            child: Image.asset(
                              'assets/images/descarga.png',
                              width: context.w(context.isMobile ? 35 : (context.isTablet ? 30 : 25)), // Aumentado de 25/22/18 a 35/30/25
                              height: context.w(context.isMobile ? 35 : (context.isTablet ? 30 : 25)), // Aumentado de 25/22/18 a 35/30/25
                              fit: BoxFit.contain,
                              errorBuilder: (context, error, stackTrace) {
                                return Container(
                                  width: context.w(context.isMobile ? 35 : (context.isTablet ? 30 : 25)),
                                  height: context.w(context.isMobile ? 35 : (context.isTablet ? 30 : 25)),
                                  decoration: BoxDecoration(
                                    shape: BoxShape.circle,
                                    color: doradoColor.withOpacity(0.1),
                                    boxShadow: isDark ? [
                                      BoxShadow(
                                        color: Colors.white.withOpacity(0.3),
                                        blurRadius: context.w(6),
                                        spreadRadius: context.w(3),
                                      ),
                                    ] : null,
                                  ),
                                  child: Icon(
                                    Icons.translate,
                                    size: context.si(60),
                                    color: azulColor,
                                  ),
                                );
                              },
                            ),
                          ),
                        ],
                      ),
                    ),
                    
                    SizedBox(height: context.h(2)),
                    
                    AutoSizeText(
                      'Ingles en 20 Semanas',
                      style: TextStyle(
                        fontSize: context.fontSize(mobile: 32, tablet: 34, desktop: 36),
                        fontWeight: FontWeight.bold,
                        color: textColor,
                        letterSpacing: 1.5,
                      ),
                      maxLines: 1,
                      minFontSize: 20,
                      overflowReplacement: Text(
                        'Ingles 20 Semanas',
                        style: TextStyle(
                          fontSize: context.fontSize(mobile: 32, tablet: 34, desktop: 36),
                          fontWeight: FontWeight.bold,
                          color: textColor,
                        ),
                      ),
                    ),
                    
                    SizedBox(height: context.h(0.5)),
                    
                    Text(
                      'Learn English the Easy Way',
                      style: TextStyle(
                        fontSize: context.fontSize(mobile: 14, tablet: 15, desktop: 16),
                        color: secondaryTextColor,
                        fontStyle: FontStyle.italic,
                      ),
                    ),
                  ],
                ),
                
                SizedBox(height: context.h(3)),
                
                Text(
                  'Start Your English Journey',
                  style: TextStyle(
                    fontSize: context.fontSize(mobile: 18, tablet: 19, desktop: 20),
                    fontWeight: FontWeight.w600,
                    color: textColor,
                  ),
                ),
                
                SizedBox(height: context.h(2.5)),
                
                // 1. MATERIALS - Azul
                ScaleTransition(
                  scale: _buttonAnimations['materials']!,
                  child: _buildResponsiveMenuButton(
                    buttonId: 'materials',
                    title: 'Materials',
                    subtitle: 'PDFs & resources',
                    icon: Icons.folder_special,
                    color: azulColor,
                    onPressed: () {
                      Navigator.push(
                        context,
                        MaterialPageRoute(builder: (context) => const MaterialsPage()),
                      );
                    },
                  ),
                ),
                
                SizedBox(height: context.h(1.2)),
                
                // 2. EXAMS - Rojo
                ScaleTransition(
                  scale: _buttonAnimations['exams']!,
                  child: _buildResponsiveMenuButton(
                    buttonId: 'exams',
                    title: 'Exams',
                    subtitle: 'Test your knowledge with structured exams',
                    icon: Icons.assignment_turned_in,
                    color: rojoColor,
                    onPressed: () {
                      _showBookSelection(context);
                    },
                  ),
                ),
                
                SizedBox(height: context.h(1.2)),
                
                // 3. GAMES - Rojo
                ScaleTransition(
                  scale: _buttonAnimations['games']!,
                  child: _buildResponsiveMenuButton(
                    buttonId: 'games',
                    title: 'Games',
                    subtitle: 'Learn while having fun',
                    icon: Icons.videogame_asset,
                    color: rojoColor,
                    onPressed: () {
                      Navigator.push(
                        context,
                        MaterialPageRoute(builder: (context) => const GamesPage()),
                      );
                    },
                  ),
                ),
                
                SizedBox(height: context.h(1.2)),
                
                // 4. QUIZES - Dorado
                ScaleTransition(
                  scale: _buttonAnimations['quizes']!,
                  child: _buildResponsiveMenuButton(
                    buttonId: 'quizes',
                    title: 'Quizes',
                    subtitle: 'Test your knowledge',
                    icon: Icons.quiz,
                    color: doradoColor,
                    onPressed: () {
                      Navigator.push(
                        context,
                        MaterialPageRoute(
                          builder: (context) => const QuizPage(
                            difficulty: 'beginner',
                          ),
                        ),
                      );
                    },
                  ),
                ),
                
                SizedBox(height: context.h(1.2)),
                
                // Botón expandible para más opciones de quiz
                Container(
                  margin: EdgeInsets.symmetric(horizontal: context.w(4)),
                  decoration: BoxDecoration(
                    borderRadius: BorderRadius.circular(context.sb(15)),
                    border: Border.all(
                      color: doradoColor.withOpacity(0.3),
                      width: context.sb(1.5),
                    ),
                  ),
                  child: ClipRRect(
                    borderRadius: BorderRadius.circular(context.sb(15)),
                    child: Theme(
                      data: Theme.of(context).copyWith(
                        dividerColor: Colors.transparent,
                      ),
                      child: ExpansionTile(
                        tilePadding: EdgeInsets.symmetric(
                          horizontal: context.w(4),
                          vertical: context.h(0.5),
                        ),
                        title: Text(
                          'More Quiz Options',
                          style: TextStyle(
                            fontSize: context.st(16),
                            fontWeight: FontWeight.bold,
                            color: doradoColor,
                          ),
                        ),
                        leading: Icon(
                          Icons.quiz, 
                          color: doradoColor, 
                          size: context.si(28),
                        ),
                        backgroundColor: isDark ? const Color(0xFF2C2C2C) : Colors.white,
                        collapsedBackgroundColor: isDark ? const Color(0xFF2C2C2C) : Colors.white,
                        children: [
                          Padding(
                            padding: EdgeInsets.only(bottom: context.h(0.5)),
                            child: _buildQuizOptionButton(
                              context: context,
                              title: 'Daily Challenge',
                              description: 'Unique quiz every day',
                              icon: Icons.calendar_today,
                              quizType: 'daily',
                              difficulty: 'beginner',
                            ),
                          ),
                          _buildQuizOptionButton(
                            context: context,
                            title: 'Category Practice',
                            description: 'Focus on specific topics',
                            icon: Icons.category,
                            onPressed: () {
                              _showCategorySelection(context);
                            },
                          ),
                          _buildQuizOptionButton(
                            context: context,
                            title: 'Full Test',
                            description: '20 comprehensive questions',
                            icon: Icons.assignment,
                            quizType: 'full',
                            difficulty: 'beginner',
                          ),
                          Padding(
                            padding: EdgeInsets.only(top: context.h(0.5)),
                            child: _buildQuizOptionButton(
                              context: context,
                              title: 'Progressive Level',
                              description: 'Gradually increasing difficulty',
                              icon: Icons.timeline,
                              quizType: 'progressive',
                            ),
                          ),
                        ],
                      ),
                    ),
                  ),
                ),
                
                SizedBox(height: context.h(1.2)),
                
                // 5. ABOUT - Azul
                ScaleTransition(
                  scale: _buttonAnimations['about']!,
                  child: _buildResponsiveMenuButton(
                    buttonId: 'about',
                    title: 'About',
                    subtitle: 'About Ingles en 20 Semanas',
                    icon: Icons.info,
                    color: azulColor,
                    onPressed: () {
                      Navigator.push(
                        context,
                        MaterialPageRoute(builder: (context) => const AboutPage()),
                      );
                    },
                  ),
                ),
                
                SizedBox(height: context.h(3)),
                
                // Welcome Message - MEJORADO: Se ajusta automáticamente
                Container(
                  width: double.infinity,
                  margin: EdgeInsets.symmetric(horizontal: context.w(4)),
                  padding: EdgeInsets.all(context.w(4)),
                  decoration: BoxDecoration(
                    color: doradoColor.withOpacity(0.1),
                    borderRadius: BorderRadius.circular(context.sb(15)),
                    border: Border.all(
                      color: doradoColor.withOpacity(0.3),
                      width: context.sb(1.5),
                    ),
                  ),
                  child: Column(
                    mainAxisSize: MainAxisSize.min,
                    children: [
                      AutoSizeText(
                        '🎯 Why Choose Ingles en 20 Semanas?',
                        style: TextStyle(
                          fontSize: context.fontSize(mobile: 16, tablet: 17, desktop: 18),
                          fontWeight: FontWeight.bold,
                          color: textColor,
                        ),
                        textAlign: TextAlign.center,
                        maxLines: 2,
                        minFontSize: 14,
                      ),
                      SizedBox(height: context.h(1)),
                      AutoSizeText(
                        'Simple, fun, and effective English learning for beginners.',
                        textAlign: TextAlign.center,
                        style: TextStyle(
                          fontSize: context.fontSize(mobile: 13, tablet: 14, desktop: 15),
                          color: secondaryTextColor,
                          height: 1.4,
                        ),
                        maxLines: 3,
                        minFontSize: 11,
                      ),
                    ],
                  ),
                ),
                
                SizedBox(height: context.h(3)),
                
                // Footer - MEJORADO: Texto adaptable y responsive
                Column(
                  mainAxisSize: MainAxisSize.min,
                  children: [
                    Divider(
                      height: context.h(2),
                      thickness: context.sb(1),
                      indent: context.w(10),
                      endIndent: context.w(10),
                      color: doradoColor.withOpacity(0.3),
                    ),
                    SizedBox(height: context.h(1)),
                    AutoSizeText(
                      'Ingles en 20 Semanas v1.0.0 | Beginner Level',
                      style: TextStyle(
                        fontSize: context.fontSize(mobile: 12, tablet: 13, desktop: 14),
                        color: secondaryTextColor.withOpacity(0.7),
                      ),
                      maxLines: 2,
                      minFontSize: 10,
                      textAlign: TextAlign.center,
                      overflowReplacement: Column(
                        mainAxisSize: MainAxisSize.min,
                        children: [
                          Text(
                            'Ingles en 20 Semanas v1.0.0',
                            style: TextStyle(
                              fontSize: context.fontSize(mobile: 11, tablet: 12, desktop: 13),
                              color: secondaryTextColor.withOpacity(0.7),
                            ),
                            textAlign: TextAlign.center,
                          ),
                          Text(
                            'Beginner Level',
                            style: TextStyle(
                              fontSize: context.fontSize(mobile: 10, tablet: 11, desktop: 12),
                              color: secondaryTextColor.withOpacity(0.7),
                            ),
                            textAlign: TextAlign.center,
                          ),
                        ],
                      ),
                    ),
                    SizedBox(height: context.h(0.5)),
                    if (isScreenProtected)
                      Padding(
                        padding: EdgeInsets.only(top: context.h(1), bottom: context.h(1)),
                        child: Row(
                          mainAxisAlignment: MainAxisAlignment.center,
                          children: [
                            Icon(
                              Icons.security,
                              size: context.si(12),
                              color: Colors.green,
                            ),
                            SizedBox(width: context.w(0.5)),
                            Text(
                              'Protegido contra capturas',
                              style: TextStyle(
                                fontSize: context.st(10),
                                color: Colors.green,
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
        ),
      ),
      showSecurityIndicator: true,
    );
  }

  Widget _buildResponsiveMenuButton({
    required String buttonId,
    required String title,
    required String subtitle,
    required IconData icon,
    required Color color,
    required VoidCallback onPressed,
  }) {
    final isDark = Theme.of(context).brightness == Brightness.dark;
    final red = color.red;
    final green = color.green;
    final blue = color.blue;
    
    return Container(
      width: double.infinity,
      height: context.sb(context.isMobile ? 75 : (context.isTablet ? 80 : 85)),
      margin: EdgeInsets.symmetric(horizontal: context.w(4)),
      child: ElevatedButton(
        onPressed: () => _onButtonTap(buttonId, onPressed),
        style: ElevatedButton.styleFrom(
          backgroundColor: isDark ? const Color(0xFF2C2C2C) : Colors.white,
          foregroundColor: color,
          elevation: 3,
          shadowColor: Color.fromRGBO(red, green, blue, 0.2),
          side: BorderSide(
            color: Color.fromRGBO(red, green, blue, 0.3),
            width: context.sb(1.5),
          ),
          shape: RoundedRectangleBorder(
            borderRadius: BorderRadius.circular(context.sb(15)),
          ),
          padding: EdgeInsets.symmetric(
            horizontal: context.w(3),
            vertical: context.h(0.8),
          ),
        ),
        child: Row(
          children: [
            Container(
              width: context.sb(context.isMobile ? 45 : (context.isTablet ? 50 : 55)),
              height: context.sb(context.isMobile ? 45 : (context.isTablet ? 50 : 55)),
              decoration: BoxDecoration(
                color: Color.fromRGBO(red, green, blue, 0.1),
                borderRadius: BorderRadius.circular(context.sb(12)),
                border: Border.all(
                  color: Color.fromRGBO(red, green, blue, 0.2),
                  width: context.sb(1.2),
                ),
              ),
              child: Icon(
                icon, 
                size: context.si(context.isMobile ? 24 : (context.isTablet ? 26 : 28)),
                color: color,
              ),
            ),
            
            SizedBox(width: context.w(2)),
            
            Expanded(
              child: Column(
                mainAxisAlignment: MainAxisAlignment.center,
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Text(
                    title,
                    style: TextStyle(
                      fontSize: context.fontSize(mobile: 16, tablet: 17, desktop: 18),
                      fontWeight: FontWeight.bold,
                      color: color,
                    ),
                    maxLines: 1,
                    overflow: TextOverflow.ellipsis,
                  ),
                  SizedBox(height: context.h(0.2)),
                  Text(
                    subtitle,
                    style: TextStyle(
                      fontSize: context.fontSize(mobile: 11, tablet: 12, desktop: 13),
                      color: AppThemes.getSecondaryTextColor(context),
                    ),
                    maxLines: 1,
                    overflow: TextOverflow.ellipsis,
                  ),
                ],
              ),
            ),
            
            Container(
              padding: EdgeInsets.all(context.sb(context.isMobile ? 5 : (context.isTablet ? 6 : 7))),
              decoration: BoxDecoration(
                color: Color.fromRGBO(red, green, blue, 0.1),
                borderRadius: BorderRadius.circular(context.sb(8)),
                border: Border.all(
                  color: Color.fromRGBO(red, green, blue, 0.2),
                  width: context.sb(1.2),
                ),
              ),
              child: Icon(
                Icons.arrow_forward_ios,
                color: color.withOpacity(0.7),
                size: context.si(context.isMobile ? 14 : (context.isTablet ? 15 : 16)),
              ),
            ),
          ],
        ),
      ),
    );
  }

  IconData _getCategoryIcon(String category) {
    switch (category) {
      case 'Greetings': return Icons.waving_hand;
      case 'Numbers': return Icons.numbers;
      case 'Colors': return Icons.palette;
      case 'Family': return Icons.family_restroom;
      case 'Animals': return Icons.pets;
      case 'House': return Icons.home;
      case 'Food': return Icons.fastfood;
      case 'Grammar': return Icons.g_translate;
      case 'Travel': return Icons.flight;
      case 'Business': return Icons.business;
      case 'Shopping': return Icons.shopping_cart;
      case 'Restaurant': return Icons.restaurant;
      case 'Daily Life': return Icons.wb_sunny;
      default: return Icons.category;
    }
  }
}