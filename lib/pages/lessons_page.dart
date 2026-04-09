import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import '../home_screen.dart';
import '../utils/english_data.dart';
import 'quiz_page.dart';
import 'materials_page.dart';
import '../providers/theme_provider.dart';
import '../themes/app_themes.dart';
import '../utils/responsive_utils.dart';
import '../utils/size_config.dart';

class LessonsPage extends StatefulWidget {
  final int? initialBookId;
  
  const LessonsPage({super.key, this.initialBookId});

  @override
  State<LessonsPage> createState() => _LessonsPageState();
}

class _LessonsPageState extends State<LessonsPage> with TickerProviderStateMixin {
  // Variables de estado
  int _selectedBookIndex = 0;
  int _currentExerciseIndex = 0;
  int _selectedAnswer = -1;
  bool _examFinished = false;
  int _score = 0;
  List<int> _userAnswers = [];
  Map<int, String> _openEndedAnswers = {};
  final TextEditingController _openEndedController = TextEditingController();
  
  late AnimationController _animationController;
  
  final List<Color> _bookBaseColors = const [
    AppThemes.azul,
    AppThemes.dorado,
    AppThemes.rojo,
    Color(0xFF2E7D32),
    Color(0xFF6A1B9A),
    Color(0xFFC2185B),
  ];

  List<Map<String, dynamic>> get currentBookExercises {
    return EnglishData.bookLessons[_selectedBookIndex]['exercises'] as List<Map<String, dynamic>>;
  }

  @override
  void initState() {
    super.initState();
    _animationController = AnimationController(
      vsync: this,
      duration: const Duration(milliseconds: 300),
    );
    if (widget.initialBookId != null) {
      _selectedBookIndex = EnglishData.bookLessons.indexWhere(
        (book) => book['id'] == widget.initialBookId
      );
      if (_selectedBookIndex == -1) _selectedBookIndex = 0;
    }
    _initializeExam();
  }

  @override
  void dispose() {
    _openEndedController.dispose();
    _animationController.dispose();
    super.dispose();
  }

  void _initializeExam() {
    setState(() {
      _userAnswers = List.filled(currentBookExercises.length, -1);
      _openEndedAnswers = {};
      _examFinished = false;
      _score = 0;
      _currentExerciseIndex = 0;
      _selectedAnswer = -1;
      _openEndedController.clear();
    });
  }

  Map<String, dynamic> _calculateExamResults() {
    int totalQuestions = currentBookExercises.length;
    int correctAnswers = 0;
    
    for (int i = 0; i < totalQuestions; i++) {
      final exercise = currentBookExercises[i];
      
      if (exercise['type'] == 'open_ended') {
        String? userAnswer = _openEndedAnswers[i];
        String correctAnswer = exercise['correctAnswer'] as String;
        
        if (userAnswer != null && 
            userAnswer.trim().toLowerCase() == correctAnswer.trim().toLowerCase()) {
          correctAnswers++;
        }
      } else {
        if (_userAnswers[i] == exercise['correct']) {
          correctAnswers++;
        }
      }
    }
    
    int wrongAnswers = totalQuestions - correctAnswers;
    double percentage = (correctAnswers / totalQuestions) * 100;
    double grade = (percentage / 10);
    if (grade < 1) grade = 1;
    if (grade > 10) grade = 10;
    grade = double.parse(grade.toStringAsFixed(1));
    
    String message;
    if (grade <= 2) {
      message = 'Ni siquiera lo estás intentando';
    } else if (grade <= 4) {
      message = 'Reprobado';
    } else if (grade <= 6) {
      message = 'No está tan mal, pero te falta por mejorar';
    } else if (grade <= 8) {
      message = 'Bien';
    } else if (grade == 9) {
      message = 'Excelente';
    } else {
      message = '¡Perfecto!';
    }
    
    bool passed = percentage >= 70;
    _score = correctAnswers * 10;
    
    return {
      'totalQuestions': totalQuestions,
      'correctAnswers': correctAnswers,
      'wrongAnswers': wrongAnswers,
      'percentage': percentage,
      'grade': grade,
      'message': message,
      'passed': passed,
    };
  }

  void _selectAnswer(int selectedIndex) {
    if (_examFinished) return;
    
    setState(() {
      _selectedAnswer = selectedIndex;
      _userAnswers[_currentExerciseIndex] = selectedIndex;
    });
  }

  void _saveOpenEndedAnswer(String answer) {
    if (_examFinished) return;
    
    setState(() {
      if (answer.trim().isNotEmpty) {
        _openEndedAnswers[_currentExerciseIndex] = answer.trim();
      } else {
        _openEndedAnswers.remove(_currentExerciseIndex);
      }
    });
  }

  void _nextExercise() {
    if (_currentExerciseIndex < currentBookExercises.length - 1) {
      setState(() {
        _currentExerciseIndex++;
        _loadCurrentQuestionAnswer();
      });
    }
  }

  void _previousExercise() {
    if (_currentExerciseIndex > 0) {
      setState(() {
        _currentExerciseIndex--;
        _loadCurrentQuestionAnswer();
      });
    }
  }

  void _loadCurrentQuestionAnswer() {
    final exercise = currentBookExercises[_currentExerciseIndex];
    
    if (exercise['type'] == 'open_ended') {
      String? savedAnswer = _openEndedAnswers[_currentExerciseIndex];
      _openEndedController.text = savedAnswer ?? '';
      _selectedAnswer = -1;
    } else {
      _selectedAnswer = _userAnswers[_currentExerciseIndex];
      _openEndedController.clear();
    }
  }

  void _jumpToQuestion(int index) {
    setState(() {
      _currentExerciseIndex = index;
      _loadCurrentQuestionAnswer();
    });
  }

  int _getPendingQuestionsCount() {
    int pending = 0;
    for (int i = 0; i < currentBookExercises.length; i++) {
      final exercise = currentBookExercises[i];
      
      if (exercise['type'] == 'open_ended') {
        if (!_openEndedAnswers.containsKey(i) || _openEndedAnswers[i]!.isEmpty) {
          pending++;
        }
      } else {
        if (_userAnswers[i] == -1) {
          pending++;
        }
      }
    }
    return pending;
  }

  void _submitExam() {
    int pending = _getPendingQuestionsCount();
    
    if (pending > 0) {
      ScaffoldMessenger.of(context).showSnackBar(
        SnackBar(
          content: Row(
            children: [
              Icon(Icons.warning, color: Colors.white, size: context.si(20)),
              SizedBox(width: context.w(1)),
              Text(
                'Debes responder todas las preguntas ($pending pendientes)',
                style: TextStyle(fontSize: context.st(14)),
              ),
            ],
          ),
          backgroundColor: Colors.orange[700],
          duration: const Duration(seconds: 3),
          behavior: SnackBarBehavior.floating,
          shape: RoundedRectangleBorder(
            borderRadius: BorderRadius.circular(context.sb(10)),
          ),
        ),
      );
      return;
    }
    
    setState(() {
      _examFinished = true;
    });
    
    _showExamResultsDialog();
  }

  void _showExamResultsDialog() {
    final results = _calculateExamResults();
    final currentBook = EnglishData.bookLessons[_selectedBookIndex];
    final isDark = Theme.of(context).brightness == Brightness.dark;
    final textColor = AppThemes.getTextColor(context);
    final secondaryTextColor = AppThemes.getSecondaryTextColor(context);
    final bookBaseColor = _bookBaseColors[_selectedBookIndex % _bookBaseColors.length];
    final bookColor = AppThemes.getAccentColor(context, bookBaseColor);
    
    showDialog(
      context: context,
      barrierDismissible: false,
      builder: (context) => AlertDialog(
        backgroundColor: isDark ? const Color(0xFF2C2C2C) : Colors.white,
        title: Row(
          mainAxisAlignment: MainAxisAlignment.spaceBetween,
          children: [
            Expanded(
              child: Text(
                results['passed'] ? '🎉 ¡Examen Aprobado!' : '📝 Resultados del Examen',
                style: TextStyle(
                  color: results['passed'] ? Colors.green : bookColor,
                  fontWeight: FontWeight.bold,
                  fontSize: context.fontSize(mobile: 16, tablet: 17, desktop: 18),
                ),
              ),
            ),
            IconButton(
              icon: Icon(Icons.close, size: context.si(20)),
              onPressed: () => Navigator.pop(context),
              tooltip: 'Ver preguntas',
              color: isDark ? Colors.grey[400] : Colors.grey[700],
            ),
          ],
        ),
        content: SingleChildScrollView(
          child: Column(
            mainAxisSize: MainAxisSize.min,
            children: [
              Stack(
                alignment: Alignment.center,
                children: [
                  Container(
                    width: context.sb(120),
                    height: context.sb(120),
                    decoration: BoxDecoration(
                      shape: BoxShape.circle,
                      color: (results['passed'] 
                          ? Colors.green 
                          : bookColor).withOpacity(isDark ? 0.2 : 0.1),
                      border: Border.all(
                        color: results['passed'] ? Colors.green : bookColor,
                        width: context.sb(4),
                      ),
                    ),
                  ),
                  Column(
                    mainAxisSize: MainAxisSize.min,
                    children: [
                      Text(
                        '${results['grade'].toStringAsFixed(1)}',
                        style: TextStyle(
                          fontSize: context.fontSize(mobile: 36, tablet: 38, desktop: 40),
                          fontWeight: FontWeight.bold,
                          color: results['passed'] ? Colors.green : bookColor,
                        ),
                      ),
                      Text(
                        '/ 10',
                        style: TextStyle(
                          fontSize: context.fontSize(mobile: 14, tablet: 15, desktop: 16),
                          color: isDark ? Colors.grey[400] : Colors.grey[600],
                        ),
                      ),
                    ],
                  ),
                ],
              ),
              
              SizedBox(height: context.h(2)),
              
              Text(
                currentBook['title'] as String,
                style: TextStyle(
                  fontSize: context.fontSize(mobile: 16, tablet: 17, desktop: 18),
                  fontWeight: FontWeight.bold,
                  color: textColor,
                ),
              ),
              
              SizedBox(height: context.h(1.5)),
              
              Row(
                mainAxisAlignment: MainAxisAlignment.spaceEvenly,
                children: [
                  _buildResultStat(context, 'Correctas', '${results['correctAnswers']}', bookColor),
                  _buildResultStat(context, 'Incorrectas', '${results['wrongAnswers']}', bookColor),
                  _buildResultStat(context, 'Total', '${results['totalQuestions']}', bookColor),
                ],
              ),
              
              SizedBox(height: context.h(2)),
              
              Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Row(
                    mainAxisAlignment: MainAxisAlignment.spaceBetween,
                    children: [
                      Text(
                        'Puntuación:',
                        style: TextStyle(
                          color: isDark ? Colors.grey[400] : Colors.grey[600],
                          fontSize: context.st(14),
                        ),
                      ),
                      Text(
                        '${results['percentage'].toStringAsFixed(1)}%',
                        style: TextStyle(
                          fontWeight: FontWeight.bold,
                          color: results['percentage'] >= 70 ? Colors.green : bookColor,
                          fontSize: context.st(16),
                        ),
                      ),
                    ],
                  ),
                  SizedBox(height: context.h(0.8)),
                  LinearProgressIndicator(
                    value: results['percentage'] / 100,
                    backgroundColor: isDark ? Colors.grey[800] : Colors.grey[300],
                    color: results['percentage'] >= 70 ? Colors.green : bookColor,
                    minHeight: context.sb(12),
                    borderRadius: BorderRadius.circular(context.sb(6)),
                  ),
                ],
              ),
              
              SizedBox(height: context.h(2)),
              
              Container(
                width: double.infinity,
                padding: context.padding(all: 3),
                decoration: BoxDecoration(
                  color: (results['passed'] ? Colors.green : bookColor).withOpacity(isDark ? 0.2 : 0.05),
                  borderRadius: BorderRadius.circular(context.sb(12)),
                  border: Border.all(
                    color: (results['passed'] ? Colors.green : bookColor).withOpacity(isDark ? 0.3 : 0.3),
                    width: context.sb(1),
                  ),
                ),
                child: Column(
                  children: [
                    Icon(
                      results['passed'] ? Icons.emoji_events : Icons.rocket_launch,
                      color: results['passed'] ? Colors.green : bookColor,
                      size: context.si(32),
                    ),
                    SizedBox(height: context.h(0.8)),
                    Text(
                      results['message'],
                      style: TextStyle(
                        fontSize: context.fontSize(mobile: 16, tablet: 17, desktop: 18),
                        fontWeight: FontWeight.bold,
                        color: results['passed'] ? Colors.green : bookColor,
                      ),
                      textAlign: TextAlign.center,
                    ),
                  ],
                ),
              ),
              
              if (!results['passed']) ...[
                SizedBox(height: context.h(1.5)),
                Text(
                  'Sigue practicando para mejorar tu calificación.',
                  style: TextStyle(
                    fontSize: context.fontSize(mobile: 12, tablet: 13, desktop: 14),
                    color: secondaryTextColor,
                  ),
                  textAlign: TextAlign.center,
                ),
              ],
            ],
          ),
        ),
        actions: [
          TextButton(
            onPressed: () {
              Navigator.pop(context);
              _resetExam();
            },
            child: Text(
              'Reintentar Examen',
              style: TextStyle(
                color: bookColor,
                fontSize: context.st(14),
              ),
            ),
          ),
          ElevatedButton(
            onPressed: () {
              Navigator.pop(context);
              Navigator.pushAndRemoveUntil(
                context,
                MaterialPageRoute(builder: (context) => const HomeScreen()),
                (route) => false,
              );
            },
            style: ElevatedButton.styleFrom(
              backgroundColor: Colors.blue,
              foregroundColor: Colors.white,
              shape: RoundedRectangleBorder(
                borderRadius: BorderRadius.circular(context.sb(12)),
              ),
            ),
            child: Text(
              'Menú Principal',
              style: TextStyle(fontSize: context.st(14)),
            ),
          ),
          ElevatedButton(
            onPressed: () {
              Navigator.pop(context);
              if (_selectedBookIndex < EnglishData.bookLessons.length - 1) {
                setState(() {
                  _selectedBookIndex++;
                  _initializeExam();
                });
              } else {
                Navigator.pop(context);
              }
            },
            style: ElevatedButton.styleFrom(
              backgroundColor: results['passed'] ? Colors.green : bookColor,
              foregroundColor: Colors.white,
              shape: RoundedRectangleBorder(
                borderRadius: BorderRadius.circular(context.sb(12)),
              ),
            ),
            child: Text(
              _selectedBookIndex < EnglishData.bookLessons.length - 1
                  ? 'Siguiente Libro →'
                  : 'Finalizar',
              style: TextStyle(fontSize: context.st(14)),
            ),
          ),
        ],
      ),
    );
  }

  Widget _buildResultStat(BuildContext context, String label, String value, Color color) {
    final isDark = Theme.of(context).brightness == Brightness.dark;
    
    return Column(
      children: [
        Text(
          label,
          style: TextStyle(
            fontSize: context.fontSize(mobile: 11, tablet: 11.5, desktop: 12),
            color: isDark ? Colors.grey[400] : Colors.grey,
          ),
        ),
        SizedBox(height: context.h(0.5)),
        Text(
          value,
          style: TextStyle(
            fontSize: context.fontSize(mobile: 18, tablet: 19, desktop: 20),
            fontWeight: FontWeight.bold,
            color: color,
          ),
        ),
      ],
    );
  }

  void _resetExam() {
    setState(() {
      _initializeExam();
    });
  }

  void _showBookSelectionDialog(BuildContext context) {
    final isDark = Theme.of(context).brightness == Brightness.dark;
    final textColor = AppThemes.getTextColor(context);
    
    showDialog(
      context: context,
      builder: (context) => AlertDialog(
        backgroundColor: isDark ? const Color(0xFF2C2C2C) : Colors.white,
        title: Text(
          'Select a Book',
          style: TextStyle(
            color: textColor,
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
              final bookBaseColor = _bookBaseColors[index % _bookBaseColors.length];
              final bookColor = AppThemes.getAccentColor(context, bookBaseColor);
              
              return Card(
                margin: EdgeInsets.only(bottom: context.h(0.8)),
                elevation: 1,
                color: isDark ? const Color(0xFF1E1E1E) : Colors.white,
                shape: RoundedRectangleBorder(
                  borderRadius: BorderRadius.circular(context.sb(12)),
                  side: BorderSide(
                    color: bookColor.withOpacity(0.3),
                    width: context.sb(1),
                  ),
                ),
                child: ListTile(
                  leading: Container(
                    width: context.sb(50),
                    height: context.sb(50),
                    decoration: BoxDecoration(
                      color: bookColor.withOpacity(0.1),
                      borderRadius: BorderRadius.circular(context.sb(12)),
                    ),
                    child: Center(
                      child: Text(
                        book['icon'] as String,
                        style: TextStyle(fontSize: context.st(24)),
                      ),
                    ),
                  ),
                  title: Text(
                    book['title'] as String,
                    style: TextStyle(
                      fontWeight: _selectedBookIndex == index ? FontWeight.bold : FontWeight.normal,
                      color: _selectedBookIndex == index ? bookColor : textColor,
                      fontSize: context.st(14),
                    ),
                  ),
                  subtitle: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Text(
                        book['description'] as String,
                        style: TextStyle(
                          color: isDark ? Colors.grey[400] : Colors.grey[600],
                          fontSize: context.st(12),
                        ),
                      ),
                      if (book['type'] == 'exam')
                        Container(
                          margin: EdgeInsets.only(top: context.h(0.4)),
                          padding: EdgeInsets.symmetric(
                            horizontal: context.w(1),
                            vertical: context.h(0.2),
                          ),
                          decoration: BoxDecoration(
                            color: bookColor.withOpacity(0.1),
                            borderRadius: BorderRadius.circular(context.sb(8)),
                          ),
                          child: Text(
                            '📝 Examen • ${book['totalQuestions']} preguntas',
                            style: TextStyle(
                              color: bookColor,
                              fontSize: context.st(10),
                              fontWeight: FontWeight.bold,
                            ),
                          ),
                        ),
                    ],
                  ),
                  selected: _selectedBookIndex == index,
                  selectedTileColor: bookColor.withOpacity(isDark ? 0.2 : 0.1),
                  onTap: () {
                    setState(() {
                      _selectedBookIndex = index;
                      _initializeExam();
                    });
                    Navigator.pop(context);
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

  @override
  Widget build(BuildContext context) {
    // Inicializar SizeConfig
    SizeConfig().init(context);
    
    final isDark = Theme.of(context).brightness == Brightness.dark;
    final themeProvider = Provider.of<ThemeProvider>(context);
    final textColor = AppThemes.getTextColor(context);
    final secondaryTextColor = AppThemes.getSecondaryTextColor(context);
    
    final currentBook = EnglishData.bookLessons[_selectedBookIndex];
    final currentExercise = currentBookExercises[_currentExerciseIndex];
    final bookBaseColor = _bookBaseColors[_selectedBookIndex % _bookBaseColors.length];
    final bookColor = AppThemes.getAccentColor(context, bookBaseColor);
    
    bool isExam = currentBook['type'] == 'exam';
    int pendingQuestions = _getPendingQuestionsCount();
    
    return Scaffold(
      backgroundColor: isDark ? const Color(0xFF121212) : const Color(0xFFF5F5F5),
      appBar: AppBar(
        title: Row(
          children: [
            Text(
              currentBook['icon'] as String,
              style: TextStyle(fontSize: context.st(24)),
            ),
            SizedBox(width: context.w(1)),
            Expanded(
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Text(
                    currentBook['title'] as String,
                    style: TextStyle(
                      fontSize: context.fontSize(mobile: 14, tablet: 15, desktop: 16),
                      fontWeight: FontWeight.bold,
                      color: Colors.white,
                    ),
                  ),
                  if (isExam && !_examFinished)
                    Text(
                      '$pendingQuestions/${currentBookExercises.length} pendientes',
                      style: TextStyle(
                        fontSize: context.fontSize(mobile: 9, tablet: 9.5, desktop: 10),
                        color: Colors.white70,
                      ),
                    ),
                  if (_examFinished)
                    Text(
                      'Examen finalizado',
                      style: TextStyle(
                        fontSize: context.st(10),
                        color: Colors.white70,
                      ),
                    ),
                ],
              ),
            ),
          ],
        ),
        backgroundColor: bookColor,
        foregroundColor: Colors.white,
        leading: IconButton(
          icon: Icon(Icons.arrow_back, size: context.si(24)),
          onPressed: () => Navigator.pop(context),
        ),
        actions: [
          IconButton(
            icon: Icon(
              themeProvider.isDarkMode ? Icons.dark_mode : Icons.light_mode,
              color: Colors.white,
              size: context.si(24),
            ),
            onPressed: () => themeProvider.toggleTheme(),
            tooltip: 'Cambiar tema',
          ),
          IconButton(
            icon: Icon(Icons.menu_book, size: context.si(24)),
            onPressed: () => _showBookSelectionDialog(context),
            tooltip: 'Change Book',
          ),
          if (_examFinished)
            Container(
              margin: EdgeInsets.symmetric(horizontal: context.w(1)),
              padding: EdgeInsets.symmetric(
                horizontal: context.w(2),
                vertical: context.h(0.6),
              ),
              decoration: BoxDecoration(
                color: const Color(0x33FFFFFF),
                borderRadius: BorderRadius.circular(context.sb(20)),
              ),
              child: Row(
                children: [
                  Icon(Icons.stars, color: Colors.white, size: context.si(16)),
                  SizedBox(width: context.w(0.5)),
                  Text(
                    '$_score',
                    style: TextStyle(
                      color: Colors.white,
                      fontWeight: FontWeight.bold,
                      fontSize: context.st(14),
                    ),
                  ),
                ],
              ),
            ),
        ],
      ),
      body: Column(
        children: [
          Container(
            color: isDark ? const Color(0xFF1E1E1E) : Colors.white,
            padding: context.padding(all: 3),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Row(
                  mainAxisAlignment: MainAxisAlignment.spaceBetween,
                  children: [
                    Expanded(
                      child: Text(
                        currentBook['description'] as String,
                        style: TextStyle(
                          color: isDark ? Colors.grey[400] : Colors.grey[600],
                          fontSize: context.fontSize(mobile: 11, tablet: 11.5, desktop: 12),
                        ),
                        maxLines: 1,
                        overflow: TextOverflow.ellipsis,
                      ),
                    ),
                    Container(
                      padding: EdgeInsets.symmetric(
                        horizontal: context.w(2),
                        vertical: context.h(0.4),
                      ),
                      decoration: BoxDecoration(
                        color: bookColor.withOpacity(isDark ? 0.2 : 0.1),
                        borderRadius: BorderRadius.circular(context.sb(12)),
                      ),
                      child: Text(
                        isExam ? 'Examen' : 'Book ${currentBook['id']}',
                        style: TextStyle(
                          color: bookColor,
                          fontWeight: FontWeight.bold,
                          fontSize: context.fontSize(mobile: 11, tablet: 11.5, desktop: 12),
                        ),
                      ),
                    ),
                  ],
                ),
                SizedBox(height: context.h(1)),
                Row(
                  children: [
                    Text(
                      'Pregunta ${_currentExerciseIndex + 1}/${currentBookExercises.length}',
                      style: TextStyle(
                        fontWeight: FontWeight.bold,
                        color: bookColor,
                        fontSize: context.fontSize(mobile: 13, tablet: 13.5, desktop: 14),
                      ),
                    ),
                    SizedBox(width: context.w(1.5)),
                    Expanded(
                      child: LinearProgressIndicator(
                        value: (_currentExerciseIndex + 1) / currentBookExercises.length,
                        backgroundColor: isDark ? Colors.grey[800] : const Color(0xFFE0E0E0),
                        color: bookColor,
                        minHeight: context.sb(6),
                        borderRadius: BorderRadius.circular(context.sb(3)),
                      ),
                    ),
                  ],
                ),
                if (isExam && !_examFinished) ...[
                  SizedBox(height: context.h(0.8)),
                  SizedBox(
                    height: context.sb(40),
                    child: ListView.builder(
                      scrollDirection: Axis.horizontal,
                      itemCount: currentBookExercises.length,
                      itemBuilder: (context, index) {
                        final exercise = currentBookExercises[index];
                        bool isAnswered = exercise['type'] == 'open_ended'
                            ? _openEndedAnswers.containsKey(index)
                            : _userAnswers[index] != -1;
                        bool isCurrent = index == _currentExerciseIndex;
                        
                        return GestureDetector(
                          onTap: () => _jumpToQuestion(index),
                          child: Container(
                            width: context.sb(36),
                            height: context.sb(36),
                            margin: EdgeInsets.only(right: context.w(0.6)),
                            decoration: BoxDecoration(
                              shape: BoxShape.circle,
                              color: isCurrent
                                  ? bookColor
                                  : isAnswered
                                      ? Colors.green
                                      : (isDark ? Colors.grey[700] : Colors.grey[300]),
                              border: Border.all(
                                color: isCurrent ? Colors.white : Colors.transparent,
                                width: context.sb(2),
                              ),
                            ),
                            child: Center(
                              child: Text(
                                '${index + 1}',
                                style: TextStyle(
                                  color: isCurrent || isAnswered ? Colors.white : 
                                         (isDark ? Colors.white70 : Colors.black),
                                  fontWeight: FontWeight.bold,
                                  fontSize: context.fontSize(mobile: 11, tablet: 11.5, desktop: 12),
                                ),
                              ),
                            ),
                          ),
                        );
                      },
                    ),
                  ),
                ],
              ],
            ),
          ),
          
          Divider(height: context.sb(1), color: isDark ? Colors.grey[800] : Colors.grey[300]),
          
          Expanded(
            child: SingleChildScrollView(
              padding: context.padding(all: 4),
              child: Column(
                children: [
                  if (currentExercise['section'] != null)
                    Container(
                      padding: EdgeInsets.symmetric(
                        horizontal: context.w(3),
                        vertical: context.h(0.8),
                      ),
                      decoration: BoxDecoration(
                        color: bookColor.withOpacity(isDark ? 0.2 : 0.1),
                        borderRadius: BorderRadius.circular(context.sb(20)),
                      ),
                      child: Row(
                        mainAxisSize: MainAxisSize.min,
                        children: [
                          Icon(
                            _getCategoryIcon(currentExercise['section'] as String),
                            color: bookColor,
                            size: context.fontSize(mobile: 16, tablet: 17, desktop: 18),
                          ),
                          SizedBox(width: context.w(1)),
                          Text(
                            currentExercise['section'] as String,
                            style: TextStyle(
                              color: bookColor,
                              fontWeight: FontWeight.bold,
                              fontSize: context.fontSize(mobile: 13, tablet: 13.5, desktop: 14),
                            ),
                          ),
                        ],
                      ),
                    ),
                  
                  SizedBox(height: context.h(2.5)),
                  
                  Card(
                    elevation: 4,
                    color: isDark ? const Color(0xFF2C2C2C) : Colors.white,
                    shape: RoundedRectangleBorder(
                      borderRadius: BorderRadius.circular(context.sb(20)),
                    ),
                    child: Padding(
                      padding: context.padding(all: 5),
                      child: Column(
                        children: [
                          Row(
                            mainAxisAlignment: MainAxisAlignment.center,
                            children: List.generate(3, (index) {
                              return Icon(
                                Icons.star,
                                color: index < (currentExercise['difficulty'] as int? ?? 1)
                                    ? bookColor
                                    : (isDark ? Colors.grey[700] : Colors.grey[300]),
                                size: context.fontSize(mobile: 20, tablet: 22, desktop: 24),
                              );
                            }),
                          ),
                          
                          SizedBox(height: context.h(2)),
                          
                          Text(
                            currentExercise['question'] as String,
                            style: TextStyle(
                              fontSize: context.fontSize(mobile: 18, tablet: 20, desktop: 22),
                              fontWeight: FontWeight.bold,
                              color: textColor,
                            ),
                            textAlign: TextAlign.center,
                          ),
                          
                          SizedBox(height: context.h(1)),
                          
                          if (isExam && currentExercise['section'] != null)
                            Chip(
                              label: Text(
                                currentExercise['section'] as String,
                                style: TextStyle(
                                  fontSize: context.fontSize(mobile: 11, tablet: 11.5, desktop: 12),
                                ),
                              ),
                              backgroundColor: isDark ? Colors.grey[800] : const Color(0xFFE0E0E0),
                              labelStyle: TextStyle(color: bookColor),
                            ),
                            
                          if (currentExercise['type'] == 'open_ended')
                            Container(
                              margin: EdgeInsets.only(top: context.h(0.8)),
                              padding: EdgeInsets.symmetric(
                                horizontal: context.w(2),
                                vertical: context.h(0.4),
                              ),
                              decoration: BoxDecoration(
                                color: Colors.amber.withOpacity(isDark ? 0.2 : 0.1),
                                borderRadius: BorderRadius.circular(context.sb(12)),
                              ),
                              child: Text(
                                'Pregunta Abierta',
                                style: TextStyle(
                                  color: Colors.amber,
                                  fontSize: context.st(12),
                                  fontWeight: FontWeight.bold,
                                ),
                              ),
                            ),
                        ],
                      ),
                    ),
                  ),
                  
                  SizedBox(height: context.h(2.5)),
                  
                  if (currentExercise['type'] == 'open_ended') ...[
                    Container(
                      padding: context.padding(all: 4),
                      decoration: BoxDecoration(
                        color: isDark ? const Color(0xFF2C2C2C) : Colors.white,
                        borderRadius: BorderRadius.circular(context.sb(12)),
                        border: Border.all(
                          color: isDark ? Colors.grey[700]! : Colors.grey.shade300,
                          width: context.sb(1),
                        ),
                      ),
                      child: Column(
                        crossAxisAlignment: CrossAxisAlignment.start,
                        children: [
                          Text(
                            'Tu respuesta:',
                            style: TextStyle(
                              fontWeight: FontWeight.bold,
                              fontSize: context.fontSize(mobile: 13, tablet: 13.5, desktop: 14),
                              color: textColor,
                            ),
                          ),
                          SizedBox(height: context.h(0.8)),
                          TextField(
                            controller: _openEndedController,
                            decoration: InputDecoration(
                              hintText: 'Escribe tu respuesta aquí...',
                              hintStyle: TextStyle(
                                color: isDark ? Colors.grey[500] : Colors.grey[600],
                                fontSize: context.st(14),
                              ),
                              border: OutlineInputBorder(
                                borderRadius: BorderRadius.circular(context.sb(12)),
                              ),
                              filled: true,
                              fillColor: isDark ? Colors.grey[800] : Colors.grey.shade50,
                              contentPadding: context.padding(all: 3),
                            ),
                            maxLines: 3,
                            enabled: !_examFinished,
                            onChanged: _saveOpenEndedAnswer,
                            style: TextStyle(
                              color: textColor,
                              fontSize: context.st(14),
                            ),
                          ),
                          if (!_examFinished && _openEndedController.text.isEmpty)
                            Padding(
                              padding: EdgeInsets.only(top: context.h(0.8)),
                              child: Text(
                                '✗ No respondida',
                                style: TextStyle(
                                  color: Colors.orange[700],
                                  fontSize: context.fontSize(mobile: 11, tablet: 11.5, desktop: 12),
                                  fontWeight: FontWeight.bold,
                                ),
                              ),
                            ),
                          if (!_examFinished && _openEndedController.text.isNotEmpty)
                            Padding(
                              padding: EdgeInsets.only(top: context.h(0.8)),
                              child: Text(
                                '✓ Respuesta guardada',
                                style: TextStyle(
                                  color: Colors.green,
                                  fontSize: context.fontSize(mobile: 11, tablet: 11.5, desktop: 12),
                                  fontWeight: FontWeight.bold,
                                ),
                              ),
                            ),
                          if (_examFinished)
                            Padding(
                              padding: EdgeInsets.only(top: context.h(1.5)),
                              child: Container(
                                padding: context.padding(all: 2),
                                decoration: BoxDecoration(
                                  color: (_openEndedAnswers[_currentExerciseIndex]?.trim().toLowerCase() == 
                                         (currentExercise['correctAnswer'] as String).trim().toLowerCase())
                                      ? Colors.green.withOpacity(isDark ? 0.2 : 0.1)
                                      : AppThemes.rojo.withOpacity(isDark ? 0.2 : 0.1),
                                  borderRadius: BorderRadius.circular(context.sb(8)),
                                ),
                                child: Column(
                                  crossAxisAlignment: CrossAxisAlignment.start,
                                  children: [
                                    Text(
                                      'Tu respuesta: ${_openEndedAnswers[_currentExerciseIndex] ?? "No respondida"}',
                                      style: TextStyle(
                                        color: (_openEndedAnswers[_currentExerciseIndex]?.trim().toLowerCase() == 
                                               (currentExercise['correctAnswer'] as String).trim().toLowerCase())
                                            ? Colors.green
                                            : AppThemes.rojo,
                                        fontWeight: FontWeight.bold,
                                        fontSize: context.st(14),
                                      ),
                                    ),
                                    SizedBox(height: context.h(0.8)),
                                    Text(
                                      'Respuesta correcta: ${currentExercise['correctAnswer']}',
                                      style: TextStyle(
                                        color: Colors.green,
                                        fontWeight: FontWeight.bold,
                                        fontSize: context.st(14),
                                      ),
                                    ),
                                  ],
                                ),
                              ),
                            ),
                        ],
                      ),
                    ),
                  ] else ...[
                    ...List.generate(
                      (currentExercise['options'] as List).length,
                      (index) {
                        final option = currentExercise['options'][index] as String;
                        final isSelected = _selectedAnswer == index;
                        
                        bool isCorrect = false;
                        bool showResult = _examFinished;
                        
                        if (showResult) {
                          isCorrect = index == currentExercise['correct'];
                        }
                        
                        return Container(
                          margin: EdgeInsets.only(bottom: context.h(1.2)),
                          child: ElevatedButton(
                            onPressed: !_examFinished ? () => _selectAnswer(index) : null,
                            style: ElevatedButton.styleFrom(
                              backgroundColor: _getOptionColor(
                                context,
                                isSelected, 
                                showResult ? isCorrect : false, 
                                showResult,
                                isSelected && showResult && !isCorrect
                              ),
                              foregroundColor: _getOptionTextColor(
                                context,
                                isSelected, 
                                showResult ? isCorrect : false,
                                showResult
                              ),
                              minimumSize: Size(double.infinity, context.sb(60)),
                              shape: RoundedRectangleBorder(
                                borderRadius: BorderRadius.circular(context.sb(12)),
                                side: BorderSide(
                                  color: _getOptionBorderColor(
                                    context,
                                    isSelected, 
                                    showResult ? isCorrect : false, 
                                    bookColor,
                                    showResult
                                  ),
                                  width: context.sb(2),
                                ),
                              ),
                            ),
                            child: Row(
                              children: [
                                Container(
                                  width: context.sb(36),
                                  height: context.sb(36),
                                  decoration: BoxDecoration(
                                    shape: BoxShape.circle,
                                    color: _getOptionCircleColor(
                                      context,
                                      isSelected, 
                                      showResult ? isCorrect : false, 
                                      bookColor,
                                      showResult
                                    ),
                                  ),
                                  child: Center(
                                    child: Text(
                                      String.fromCharCode(65 + index),
                                      style: TextStyle(
                                        color: _getOptionCircleTextColor(
                                          context,
                                          isSelected, 
                                          showResult ? isCorrect : false,
                                          showResult
                                        ),
                                        fontWeight: FontWeight.bold,
                                        fontSize: context.fontSize(mobile: 14, tablet: 15, desktop: 16),
                                      ),
                                    ),
                                  ),
                                ),
                                SizedBox(width: context.w(2)),
                                Expanded(
                                  child: Text(
                                    option,
                                    style: TextStyle(
                                      fontSize: context.fontSize(mobile: 14, tablet: 15, desktop: 16),
                                      fontWeight: isSelected ? FontWeight.bold : FontWeight.normal,
                                      color: textColor,
                                    ),
                                  ),
                                ),
                                if (showResult && isCorrect)
                                  Icon(Icons.check_circle, color: Colors.green, size: context.si(24)),
                                if (showResult && isSelected && !isCorrect)
                                  Icon(Icons.cancel, color: AppThemes.rojo, size: context.si(24)),
                              ],
                            ),
                          ),
                        );
                      },
                    ),
                  ],
                  
                  SizedBox(height: context.h(2.5)),
                  
                  if (!_examFinished) ...[
                    Row(
                      children: [
                        Expanded(
                          child: ElevatedButton.icon(
                            onPressed: _previousExercise,
                            icon: Icon(Icons.arrow_back, size: context.si(20)),
                            label: Text(
                              'Anterior',
                              style: TextStyle(
                                fontSize: context.fontSize(mobile: 13, tablet: 14, desktop: 15),
                              ),
                            ),
                            style: ElevatedButton.styleFrom(
                              backgroundColor: isDark ? Colors.grey[800] : Colors.grey[300],
                              foregroundColor: textColor,
                              padding: EdgeInsets.symmetric(vertical: context.h(1.5)),
                              shape: RoundedRectangleBorder(
                                borderRadius: BorderRadius.circular(context.sb(12)),
                              ),
                            ),
                          ),
                        ),
                        SizedBox(width: context.w(2)),
                        Expanded(
                          child: ElevatedButton.icon(
                            onPressed: _nextExercise,
                            icon: Icon(Icons.navigate_next, size: context.si(20)),
                            label: Text(
                              'Siguiente',
                              style: TextStyle(
                                fontSize: context.fontSize(mobile: 13, tablet: 14, desktop: 15),
                              ),
                            ),
                            style: ElevatedButton.styleFrom(
                              backgroundColor: bookColor,
                              foregroundColor: Colors.white,
                              padding: EdgeInsets.symmetric(vertical: context.h(1.5)),
                              shape: RoundedRectangleBorder(
                                borderRadius: BorderRadius.circular(context.sb(12)),
                              ),
                            ),
                          ),
                        ),
                      ],
                    ),
                    
                    SizedBox(height: context.h(1.5)),
                    
                    SizedBox(
                      width: double.infinity,
                      child: ElevatedButton.icon(
                        onPressed: _submitExam,
                        icon: Icon(Icons.send, size: context.si(20)),
                        label: Text(
                          'Enviar Respuestas',
                          style: TextStyle(
                            fontSize: context.fontSize(mobile: 16, tablet: 17, desktop: 18),
                            fontWeight: FontWeight.bold,
                          ),
                        ),
                        style: ElevatedButton.styleFrom(
                          backgroundColor: Colors.green,
                          foregroundColor: Colors.white,
                          padding: EdgeInsets.symmetric(vertical: context.h(1.5)),
                          shape: RoundedRectangleBorder(
                            borderRadius: BorderRadius.circular(context.sb(12)),
                          ),
                          elevation: 4,
                        ),
                      ),
                    ),
                  ] else ...[
                    Container(
                      margin: EdgeInsets.only(bottom: context.h(1.5)),
                      padding: context.padding(all: 1),
                      decoration: BoxDecoration(
                        color: isDark ? const Color(0xFF1E1E1E) : Colors.grey[100],
                        borderRadius: BorderRadius.circular(context.sb(12)),
                      ),
                      child: Row(
                        children: [
                          Expanded(
                            child: TextButton.icon(
                              onPressed: _previousExercise,
                              icon: Icon(Icons.arrow_back, size: context.si(20)),
                              label: Text(
                                'Anterior',
                                style: TextStyle(
                                  fontSize: context.fontSize(mobile: 13, tablet: 14, desktop: 15),
                                ),
                              ),
                              style: TextButton.styleFrom(
                                foregroundColor: bookColor,
                              ),
                            ),
                          ),
                          Container(
                            padding: EdgeInsets.symmetric(
                              horizontal: context.w(2),
                              vertical: context.h(0.4),
                            ),
                            decoration: BoxDecoration(
                              color: bookColor.withOpacity(isDark ? 0.2 : 0.1),
                              borderRadius: BorderRadius.circular(context.sb(20)),
                            ),
                            child: Text(
                              '${_currentExerciseIndex + 1}/${currentBookExercises.length}',
                              style: TextStyle(
                                fontWeight: FontWeight.bold,
                                color: bookColor,
                                fontSize: context.fontSize(mobile: 13, tablet: 13.5, desktop: 14),
                              ),
                            ),
                          ),
                          Expanded(
                            child: TextButton.icon(
                              onPressed: _nextExercise,
                              icon: Icon(Icons.navigate_next, size: context.si(20)),
                              label: Text(
                                'Siguiente',
                                style: TextStyle(
                                  fontSize: context.fontSize(mobile: 13, tablet: 14, desktop: 15),
                                ),
                              ),
                              style: TextButton.styleFrom(
                                foregroundColor: bookColor,
                              ),
                            ),
                          ),
                        ],
                      ),
                    ),
                    
                    Row(
                      children: [
                        Expanded(
                          child: ElevatedButton.icon(
                            onPressed: _showExamResultsDialog,
                            icon: Icon(Icons.visibility, size: context.si(20)),
                            label: Text(
                              'Ver Resultados',
                              style: TextStyle(
                                fontSize: context.fontSize(mobile: 13, tablet: 14, desktop: 15),
                              ),
                            ),
                            style: ElevatedButton.styleFrom(
                              backgroundColor: bookColor,
                              foregroundColor: Colors.white,
                              padding: EdgeInsets.symmetric(vertical: context.h(1.5)),
                              shape: RoundedRectangleBorder(
                                borderRadius: BorderRadius.circular(context.sb(12)),
                              ),
                            ),
                          ),
                        ),
                        SizedBox(width: context.w(2)),
                        Expanded(
                          child: OutlinedButton.icon(
                            onPressed: _resetExam,
                            icon: Icon(Icons.refresh, size: context.si(20)),
                            label: Text(
                              'Reintentar',
                              style: TextStyle(
                                fontSize: context.fontSize(mobile: 13, tablet: 14, desktop: 15),
                              ),
                            ),
                            style: OutlinedButton.styleFrom(
                              foregroundColor: bookColor,
                              side: BorderSide(color: bookColor, width: context.sb(1)),
                              padding: EdgeInsets.symmetric(vertical: context.h(1.5)),
                              shape: RoundedRectangleBorder(
                                borderRadius: BorderRadius.circular(context.sb(12)),
                              ),
                            ),
                          ),
                        ),
                      ],
                    ),
                  ],
                ],
              ),
            ),
          ),
        ],
      ),
      bottomNavigationBar: Container(
        padding: context.padding(all: 3),
        decoration: BoxDecoration(
          color: isDark ? const Color(0xFF1E1E1E) : Colors.white,
          boxShadow: [
            BoxShadow(
              color: isDark ? Colors.black26 : Colors.grey.withOpacity(0.1),
              blurRadius: context.sb(10),
              offset: const Offset(0, -5),
            ),
          ],
        ),
        child: Row(
          mainAxisAlignment: MainAxisAlignment.spaceEvenly,
          children: [
            _buildNavButton(
              context,
              icon: Icons.home,
              label: 'Home',
              onTap: () {
                Navigator.pushAndRemoveUntil(
                  context,
                  MaterialPageRoute(builder: (context) => const HomeScreen()),
                  (route) => false,
                );
              },
            ),
            _buildNavButton(
              context,
              icon: Icons.menu_book,
              label: 'Library',
              onTap: () {
                Navigator.push(
                  context,
                  MaterialPageRoute(builder: (context) => const MaterialsPage()),
                );
              },
            ),
            _buildNavButton(
              context,
              icon: Icons.quiz,
              label: 'Quiz',
              onTap: () {
                Navigator.push(
                  context,
                  MaterialPageRoute(builder: (context) => const QuizPage()),
                );
              },
            ),
          ],
        ),
      ),
    );
  }

  Widget _buildNavButton(
    BuildContext context, {
    required IconData icon,
    required String label,
    required VoidCallback onTap,
  }) {
    final isDark = Theme.of(context).brightness == Brightness.dark;
    final textColor = AppThemes.getTextColor(context);
    
    return GestureDetector(
      onTap: onTap,
      child: Column(
        mainAxisSize: MainAxisSize.min,
        children: [
          Icon(
            icon,
            color: textColor,
            size: context.fontSize(mobile: 22, tablet: 23, desktop: 24),
          ),
          SizedBox(height: context.h(0.4)),
          Text(
            label,
            style: TextStyle(
              color: textColor,
              fontSize: context.fontSize(mobile: 11, tablet: 11.5, desktop: 12),
              fontWeight: FontWeight.w500,
            ),
          ),
        ],
      ),
    );
  }

  IconData _getCategoryIcon(String category) {
    switch (category) {
      case 'Presentaciones': return Icons.person;
      case 'Edades y Números': return Icons.numbers;
      case 'Profesiones': return Icons.work;
      case 'Nacionalidades': return Icons.flag;
      case 'Presente Progresivo': return Icons.timeline;
      case 'Can y Will': return Icons.build;
      case 'Planes a Futuro': return Icons.calendar_today;
      case 'Hobbies': return Icons.sports_esports;
      default: return Icons.school;
    }
  }

  Color _getOptionColor(BuildContext context, bool isSelected, bool isCorrect, bool showResult, bool isWrong) {
    final isDark = Theme.of(context).brightness == Brightness.dark;
    
    if (!showResult) {
      return isSelected 
          ? (isDark ? const Color(0xFF1E3A5F) : const Color(0xFFE3F2FD))
          : (isDark ? const Color(0xFF2C2C2C) : Colors.white);
    } else {
      if (isCorrect) return isDark ? Colors.green.withOpacity(0.3) : const Color(0xFFE8F5E9);
      if (isWrong) return isDark ? AppThemes.rojo.withOpacity(0.3) : const Color(0xFFFFEBEE);
      return isDark ? const Color(0xFF2C2C2C) : Colors.white;
    }
  }

  Color _getOptionTextColor(BuildContext context, bool isSelected, bool isCorrect, bool showResult) {
    final textColor = AppThemes.getTextColor(context);
    
    if (!showResult) {
      return isSelected ? (textColor == AppThemes.azul ? Colors.blue : Colors.lightBlueAccent) : textColor;
    } else {
      if (isCorrect) return Colors.green;
      return textColor;
    }
  }

  Color _getOptionBorderColor(BuildContext context, bool isSelected, bool isCorrect, Color bookColor, bool showResult) {
    final isDark = Theme.of(context).brightness == Brightness.dark;
    
    if (!showResult) {
      return isSelected 
          ? (isDark ? Colors.lightBlueAccent : Colors.blue)
          : (isDark ? Colors.grey[700]! : Colors.grey.withOpacity(0.3));
    } else {
      if (isCorrect) return Colors.green;
      if (isSelected && !isCorrect) return AppThemes.rojo;
      return isDark ? Colors.grey[700]! : Colors.grey.withOpacity(0.3);
    }
  }

  Color _getOptionCircleColor(BuildContext context, bool isSelected, bool isCorrect, Color bookColor, bool showResult) {
    final isDark = Theme.of(context).brightness == Brightness.dark;
    
    if (!showResult) {
      return isSelected 
          ? (isDark ? Colors.lightBlueAccent : Colors.blue)
          : bookColor.withOpacity(isDark ? 0.2 : 0.1);
    } else {
      if (isCorrect) return Colors.green;
      if (isSelected && !isCorrect) return AppThemes.rojo;
      return bookColor.withOpacity(isDark ? 0.2 : 0.1);
    }
  }

  Color _getOptionCircleTextColor(BuildContext context, bool isSelected, bool isCorrect, bool showResult) {
    final isDark = Theme.of(context).brightness == Brightness.dark;
    
    if (!showResult) {
      return isSelected 
          ? Colors.white
          : (isDark ? Colors.white70 : Colors.grey[700]!);
    } else {
      if (isCorrect) return Colors.white;
      if (isSelected && !isCorrect) return Colors.white;
      return isDark ? Colors.white70 : Colors.grey[700]!;
    }
  }
}