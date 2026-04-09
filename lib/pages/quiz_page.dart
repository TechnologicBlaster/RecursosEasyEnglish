import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import '../utils/english_data.dart';
import '../providers/theme_provider.dart';
import '../themes/app_themes.dart';
import '../utils/responsive_utils.dart';
import '../utils/size_config.dart';
import '../home_screen.dart';

class QuizPage extends StatefulWidget {
  final String quizType;
  final int? questionCount;
  final String? category;
  final String? difficulty;
  
  const QuizPage({
    super.key,
    this.quizType = 'random',
    this.questionCount = 10,
    this.category,
    this.difficulty,
  });

  @override
  State<QuizPage> createState() => _QuizPageState();
}

class _QuizPageState extends State<QuizPage> with TickerProviderStateMixin {
  int _selectedAnswer = -1;
  int _score = 0;
  int _currentQuestionIndex = 0;
  bool _showExplanation = false;
  List<Map<String, dynamic>> _questions = [];
  List<int> _userAnswers = [];
  List<bool> _isCorrect = [];
  DateTime? _quizStartTime;
  int _totalTimeSeconds = 0;
  String _quizMode = 'Random Quiz';
  String _selectedDifficulty = 'beginner';
  
  late AnimationController _timerController;
  
  final List<String> _quizModes = [
    'Random Quiz',
    'Daily Challenge',
    'Progressive Level',
    'Category Quiz',
    'Full Test (20 questions)',
  ];
  
  final List<String> _difficultyLevels = [
    'beginner',
    'intermediate',
    'advanced',
  ];
  
  final Map<String, String> _difficultyNames = {
    'beginner': 'Beginner ★☆☆',
    'intermediate': 'Intermediate ★★☆',
    'advanced': 'Advanced ★★★',
  };
  
  final Map<String, int> _difficultyStars = {
    'beginner': 1,
    'intermediate': 2,
    'advanced': 3,
  };

  @override
  void initState() {
    super.initState();
    _selectedDifficulty = widget.difficulty ?? 'beginner';
    _timerController = AnimationController(
      vsync: this,
      duration: const Duration(seconds: 1),
    )..repeat();
    _initializeQuiz();
  }

  @override
  void dispose() {
    _timerController.dispose();
    super.dispose();
  }

  void _initializeQuiz() {
    setState(() {
      _quizStartTime = DateTime.now();
      _questions = _generateQuizQuestions();
      _userAnswers = List.filled(_questions.length, -1);
      _isCorrect = List.filled(_questions.length, false);
      _currentQuestionIndex = 0;
      _score = 0;
      _selectedAnswer = -1;
      _showExplanation = false;
      _totalTimeSeconds = 0;
    });
  }

  List<Map<String, dynamic>> _generateQuizQuestions() {
    switch (widget.quizType) {
      case 'daily':
        _quizMode = 'Daily Challenge';
        return QuizSystem.generateDailyQuiz(
          difficulty: _selectedDifficulty,
        );
        
      case 'category' when widget.category != null:
        _quizMode = '${widget.category} Quiz';
        return QuizSystem.generateRandomQuiz(
          totalQuestions: widget.questionCount ?? 10,
          category: widget.category,
        );
        
      case 'progressive':
        _quizMode = 'Progressive Level';
        return QuizSystem.generateProgressiveQuiz(
          widget.questionCount ?? 10,
        );
        
      case 'full':
        _quizMode = 'Full Test';
        return QuizSystem.generateRandomQuiz(
          totalQuestions: 20,
        );
        
      default:
        _quizMode = _getRandomQuizModeName();
        return QuizSystem.generateRandomQuiz(
          totalQuestions: widget.questionCount ?? 10,
          difficulty: _selectedDifficulty,
        );
    }
  }

  String _getRandomQuizModeName() {
    switch (_selectedDifficulty) {
      case 'beginner': return 'Beginner Quiz ★☆☆';
      case 'intermediate': return 'Intermediate Quiz ★★☆';
      case 'advanced': return 'Advanced Quiz ★★★';
      default: return 'Random Quiz';
    }
  }

  void _changeDifficulty(String difficulty) {
    setState(() {
      _selectedDifficulty = difficulty;
    });
    
    if (widget.quizType == 'random' || widget.quizType == 'daily') {
      _initializeQuiz();
    }
    
    ScaffoldMessenger.of(context).showSnackBar(
      SnackBar(
        content: Row(
          children: [
            Icon(
              _getDifficultyIcon(difficulty),
              color: Colors.white,
              size: context.si(20),
            ),
            SizedBox(width: context.w(1)),
            Expanded(
              child: Text(
                _getDifficultyChangeMessage(difficulty),
                style: TextStyle(fontSize: context.st(14)),
              ),
            ),
          ],
        ),
        backgroundColor: _getDifficultyColor(difficulty),
        duration: const Duration(seconds: 2),
        behavior: SnackBarBehavior.floating,
        shape: RoundedRectangleBorder(
          borderRadius: BorderRadius.circular(context.sb(10)),
        ),
      ),
    );
  }

  Color _getDifficultyColor(String difficulty) {
    switch (difficulty) {
      case 'beginner': return Colors.green;
      case 'intermediate': return Colors.orange;
      case 'advanced': return AppThemes.rojo;
      default: return AppThemes.dorado;
    }
  }

  String _getDifficultyChangeMessage(String difficulty) {
    if (widget.quizType == 'category') {
      return 'Difficulty filter not applied to Category Quiz';
    } else if (widget.quizType == 'full') {
      return 'Difficulty filter not applied to Full Test';
    } else if (widget.quizType == 'progressive') {
      return 'Progressive mode uses automatic progression';
    } else {
      return 'Quiz updated to ${_difficultyNames[difficulty]}';
    }
  }

  void _checkAnswer(int selectedIndex) {
    setState(() {
      _selectedAnswer = selectedIndex;
      _showExplanation = true;
      _userAnswers[_currentQuestionIndex] = selectedIndex;
      
      final isCorrect = selectedIndex == _questions[_currentQuestionIndex]['correct'];
      _isCorrect[_currentQuestionIndex] = isCorrect;
      
      if (isCorrect) {
        int questionStars = _questions[_currentQuestionIndex]['level'] as int;
        int basePoints = _questions[_currentQuestionIndex]['points'] as int;
        int starMultiplier = _getStarMultiplier(questionStars);
        _score += basePoints * starMultiplier;
      }
    });
  }

  int _getStarMultiplier(int starLevel) {
    switch (starLevel) {
      case 1: return 1;
      case 2: return 2;
      case 3: return 3;
      default: return 1;
    }
  }

  void _showDifficultySelector(BuildContext context) {
    final isDark = Theme.of(context).brightness == Brightness.dark;
    bool isDifficultyLocked = widget.quizType == 'category' || 
                              widget.quizType == 'full' || 
                              widget.quizType == 'progressive';
    
    showDialog(
      context: context,
      builder: (context) => AlertDialog(
        backgroundColor: Theme.of(context).dialogBackgroundColor,
        title: Text(
          'Select Difficulty',
          style: TextStyle(
            color: AppThemes.getTextColor(context),
            fontWeight: FontWeight.bold,
            fontSize: context.st(20),
          ),
        ),
        content: Column(
          mainAxisSize: MainAxisSize.min,
          children: _difficultyLevels.map((difficulty) {
            int stars = _difficultyStars[difficulty]!;
            bool isSelected = _selectedDifficulty == difficulty;
            Color difficultyColor = _getDifficultyColor(difficulty);
            
            return RadioListTile<String>(
              title: Row(
                children: [
                  Icon(
                    _getDifficultyIcon(difficulty),
                    color: difficultyColor,
                    size: context.si(24),
                  ),
                  SizedBox(width: context.w(1)),
                  Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Text(
                        _difficultyNames[difficulty]!.split(' ')[0],
                        style: TextStyle(
                          color: isSelected ? difficultyColor : AppThemes.getTextColor(context),
                          fontWeight: isSelected ? FontWeight.bold : FontWeight.normal,
                          fontSize: context.st(16),
                        ),
                      ),
                      Row(
                        children: List.generate(3, (index) {
                          return Icon(
                            Icons.star,
                            size: context.si(16),
                            color: index < stars
                                ? difficultyColor
                                : (isDark ? Colors.grey[700] : Colors.grey[400]),
                          );
                        }),
                      ),
                    ],
                  ),
                  if (isDifficultyLocked && isSelected)
                    Padding(
                      padding: EdgeInsets.only(left: context.w(1)),
                      child: Icon(
                        Icons.lock,
                        size: context.si(16),
                        color: Colors.grey,
                      ),
                    ),
                ],
              ),
              value: difficulty,
              groupValue: _selectedDifficulty,
              onChanged: (value) {
                if (value != null) {
                  _changeDifficulty(value);
                }
                Navigator.pop(context);
              },
              activeColor: difficultyColor,
            );
          }).toList(),
        ),
        actions: [
          if (isDifficultyLocked)
            Padding(
              padding: context.padding(all: 1),
              child: Text(
                '⚠️ Difficulty is locked for ${_getQuizModeName()}',
                style: TextStyle(
                  fontSize: context.st(12),
                  color: isDark ? Colors.grey[400] : Colors.grey,
                  fontStyle: FontStyle.italic,
                ),
                textAlign: TextAlign.center,
              ),
            ),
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

  String _getQuizModeName() {
    switch (widget.quizType) {
      case 'category': return 'Category Quiz';
      case 'full': return 'Full Test';
      case 'progressive': return 'Progressive Mode';
      default: return 'this mode';
    }
  }

  IconData _getDifficultyIcon(String difficulty) {
    switch (difficulty) {
      case 'beginner': return Icons.eco;
      case 'intermediate': return Icons.auto_stories;
      case 'advanced': return Icons.whatshot;
      default: return Icons.school;
    }
  }

  void _nextQuestion() {
    setState(() {
      if (_currentQuestionIndex < _questions.length - 1) {
        _currentQuestionIndex++;
        _selectedAnswer = -1;
        _showExplanation = false;
      } else {
        _finishQuiz();
      }
    });
  }

  void _previousQuestion() {
    if (_currentQuestionIndex > 0) {
      setState(() {
        _currentQuestionIndex--;
        _selectedAnswer = _userAnswers[_currentQuestionIndex];
        _showExplanation = false;
      });
    }
  }

  void _jumpToQuestion(int index) {
    setState(() {
      _currentQuestionIndex = index;
      _selectedAnswer = _userAnswers[index];
      _showExplanation = false;
    });
  }

  void _finishQuiz() {
    if (_quizStartTime != null) {
      _totalTimeSeconds = DateTime.now().difference(_quizStartTime!).inSeconds;
    }
    _showResultsDialog();
  }

  void _showResultsDialog() {
    if (_quizStartTime != null) {
      _totalTimeSeconds = DateTime.now().difference(_quizStartTime!).inSeconds;
    }
    
    double accuracy = 0;
    int maxPossibleScore = 0;
    
    if (_questions.isNotEmpty) {
      for (var question in _questions) {
        int questionStars = question['level'] as int;
        int basePoints = question['points'] as int;
        maxPossibleScore += basePoints * _getStarMultiplier(questionStars);
      }
      accuracy = (_score / maxPossibleScore) * 100;
    }
    
    final timeString = _formatTime(_totalTimeSeconds);
    
    showDialog(
      context: context,
      barrierDismissible: false,
      builder: (context) => AlertDialog(
        backgroundColor: Theme.of(context).dialogBackgroundColor,
        title: Text(
          'Quiz Completed! 🎉',
          style: TextStyle(
            color: AppThemes.getTextColor(context),
            fontWeight: FontWeight.bold,
            fontSize: context.st(20),
          ),
        ),
        content: SingleChildScrollView(
          child: Column(
            mainAxisSize: MainAxisSize.min,
            children: [
              Container(
                padding: context.padding(all: 3),
                decoration: BoxDecoration(
                  color: _getDifficultyColor(_selectedDifficulty).withOpacity(0.1),
                  shape: BoxShape.circle,
                ),
                child: Icon(
                  _getDifficultyIcon(_selectedDifficulty),
                  size: context.si(60),
                  color: _getDifficultyColor(_selectedDifficulty),
                ),
              ),
              SizedBox(height: context.h(2)),
              
              Text(
                _quizMode,
                style: TextStyle(
                  fontSize: context.fontSize(mobile: 16, tablet: 17, desktop: 18),
                  fontWeight: FontWeight.bold,
                  color: AppThemes.getTextColor(context),
                ),
              ),
              
              SizedBox(height: context.h(0.5)),
              
              Container(
                padding: EdgeInsets.symmetric(
                  horizontal: context.w(2),
                  vertical: context.h(0.6),
                ),
                decoration: BoxDecoration(
                  color: _getDifficultyColor(_selectedDifficulty).withOpacity(0.2),
                  borderRadius: BorderRadius.circular(context.sb(20)),
                ),
                child: Text(
                  _getDifficultyInfo(),
                  style: TextStyle(
                    color: _getDifficultyColor(_selectedDifficulty),
                    fontWeight: FontWeight.bold,
                    fontSize: context.st(14),
                  ),
                ),
              ),
              
              SizedBox(height: context.h(1.5)),
              
              Row(
                mainAxisAlignment: MainAxisAlignment.spaceEvenly,
                children: [
                  _buildResultStat(context, 'Score', '$_score pts'),
                  _buildResultStat(context, 'Accuracy', '${accuracy.toStringAsFixed(1)}%'),
                  _buildResultStat(context, 'Time', timeString),
                ],
              ),
              
              SizedBox(height: context.h(2)),
              
              Text(
                _getPerformanceMessage(accuracy),
                textAlign: TextAlign.center,
                style: TextStyle(
                  fontSize: context.fontSize(mobile: 14, tablet: 15, desktop: 16),
                  color: AppThemes.getSecondaryTextColor(context),
                ),
              ),
              
              SizedBox(height: context.h(2)),
              
              _buildAnswerDistribution(context),
              
              SizedBox(height: context.h(2)),
              
              _buildCategoryBreakdown(context),
              
              SizedBox(height: context.h(2)),
              
              _buildStarDistribution(context),
            ],
          ),
        ),
        actions: [
          TextButton(
            onPressed: () {
              Navigator.pop(context);
              _initializeQuiz();
            },
            child: Text(
              'New Quiz',
              style: TextStyle(
                color: AppThemes.getAccentColor(context, AppThemes.dorado),
                fontSize: context.st(16),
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
              backgroundColor: AppThemes.getAccentColor(context, AppThemes.dorado),
              foregroundColor: AppThemes.azul,
              shape: RoundedRectangleBorder(
                borderRadius: BorderRadius.circular(context.sb(12)),
              ),
            ),
            child: Text(
              'Back to Home',
              style: TextStyle(fontSize: context.st(16)),
            ),
          ),
        ],
      ),
    );
  }

  Widget _buildResultStat(BuildContext context, String label, String value) {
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
            fontSize: context.fontSize(mobile: 16, tablet: 17, desktop: 18),
            fontWeight: FontWeight.bold,
            color: AppThemes.getAccentColor(context, AppThemes.dorado),
          ),
        ),
      ],
    );
  }

  String _getDifficultyInfo() {
    if (widget.quizType == 'progressive') {
      if (_questions.isEmpty) return 'Progressive';
      int minStar = 3, maxStar = 1;
      for (var q in _questions) {
        int star = q['level'] as int;
        if (star < minStar) minStar = star;
        if (star > maxStar) maxStar = star;
      }
      return 'Progressive ${minStar}★ → ${maxStar}★';
    } else if (widget.quizType == 'category' || widget.quizType == 'full') {
      return 'Mixed Levels';
    } else {
      return _difficultyNames[_selectedDifficulty]!;
    }
  }

  Widget _buildStarDistribution(BuildContext context) {
    if (_questions.isEmpty) return const SizedBox();
    
    final isDark = Theme.of(context).brightness == Brightness.dark;
    
    Map<int, int> starCount = {1: 0, 2: 0, 3: 0};
    Map<int, int> starCorrect = {1: 0, 2: 0, 3: 0};
    
    for (var i = 0; i < _questions.length; i++) {
      int stars = _questions[i]['level'] as int;
      starCount[stars] = (starCount[stars] ?? 0) + 1;
      if (_isCorrect[i]) {
        starCorrect[stars] = (starCorrect[stars] ?? 0) + 1;
      }
    }
    
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Text(
          'By Difficulty:',
          style: TextStyle(
            fontWeight: FontWeight.bold,
            fontSize: context.fontSize(mobile: 14, tablet: 15, desktop: 16),
            color: AppThemes.getTextColor(context),
          ),
        ),
        SizedBox(height: context.h(1)),
        ...starCount.entries.map((entry) {
          if (entry.value == 0) return const SizedBox();
          
          int stars = entry.key;
          int total = entry.value;
          int correct = starCorrect[stars] ?? 0;
          Color starColor = _getDifficultyColorsByStars(stars);
          
          return Padding(
            padding: EdgeInsets.only(bottom: context.h(0.8)),
            child: Row(
              children: [
                Row(
                  children: List.generate(3, (index) {
                    return Icon(
                      Icons.star,
                      size: context.si(16),
                      color: index < stars
                          ? starColor
                          : (isDark ? Colors.grey[700] : Colors.grey[400]),
                    );
                  }),
                ),
                SizedBox(width: context.w(1)),
                Expanded(
                  child: Text(
                    '$correct/$total correct',
                    style: TextStyle(
                      color: AppThemes.getSecondaryTextColor(context),
                      fontSize: context.st(14),
                    ),
                  ),
                ),
                Text(
                  '${((correct / total) * 100).toStringAsFixed(0)}%',
                  style: TextStyle(
                    color: correct == total ? Colors.green : 
                           AppThemes.getAccentColor(context, AppThemes.dorado),
                    fontWeight: FontWeight.bold,
                    fontSize: context.st(14),
                  ),
                ),
              ],
            ),
          );
        }),
      ],
    );
  }

  Widget _buildAnswerDistribution(BuildContext context) {
    final correctCount = _isCorrect.where((c) => c).length;
    final incorrectCount = _questions.length - correctCount;
    
    return Column(
      children: [
        Text(
          'Answer Distribution',
          style: TextStyle(
            fontWeight: FontWeight.bold,
            fontSize: context.fontSize(mobile: 14, tablet: 15, desktop: 16),
            color: AppThemes.getTextColor(context),
          ),
        ),
        SizedBox(height: context.h(1)),
        Row(
          children: [
            Expanded(
              flex: correctCount,
              child: Container(
                height: context.sb(20),
                decoration: BoxDecoration(
                  color: Colors.green,
                  borderRadius: BorderRadius.only(
                    topLeft: Radius.circular(context.sb(10)),
                    bottomLeft: Radius.circular(context.sb(10)),
                  ),
                ),
                child: Center(
                  child: Text(
                    '$correctCount correct',
                    style: TextStyle(
                      color: Colors.white,
                      fontSize: context.st(12),
                      fontWeight: FontWeight.bold,
                    ),
                  ),
                ),
              ),
            ),
            Expanded(
              flex: incorrectCount,
              child: Container(
                height: context.sb(20),
                decoration: BoxDecoration(
                  color: AppThemes.getAccentColor(context, AppThemes.rojo),
                  borderRadius: BorderRadius.only(
                    topRight: Radius.circular(context.sb(10)),
                    bottomRight: Radius.circular(context.sb(10)),
                  ),
                ),
                child: Center(
                  child: Text(
                    '$incorrectCount incorrect',
                    style: TextStyle(
                      color: Colors.white,
                      fontSize: context.st(12),
                      fontWeight: FontWeight.bold,
                    ),
                  ),
                ),
              ),
            ),
          ],
        ),
      ],
    );
  }

  Widget _buildCategoryBreakdown(BuildContext context) {
    final categoryCount = <String, int>{};
    final categoryCorrect = <String, int>{};
    
    for (var i = 0; i < _questions.length; i++) {
      final category = _questions[i]['category'] as String;
      categoryCount[category] = (categoryCount[category] ?? 0) + 1;
      if (_isCorrect[i]) {
        categoryCorrect[category] = (categoryCorrect[category] ?? 0) + 1;
      }
    }
    
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Text(
          'By Category:',
          style: TextStyle(
            fontWeight: FontWeight.bold,
            fontSize: context.fontSize(mobile: 14, tablet: 15, desktop: 16),
            color: AppThemes.getTextColor(context),
          ),
        ),
        SizedBox(height: context.h(1)),
        ...categoryCount.entries.map((entry) {
          final category = entry.key;
          final total = entry.value;
          final correct = categoryCorrect[category] ?? 0;
          
          return Padding(
            padding: EdgeInsets.only(bottom: context.h(0.8)),
            child: Row(
              children: [
                Expanded(
                  child: Text(
                    category,
                    style: TextStyle(
                      color: AppThemes.getSecondaryTextColor(context),
                      fontSize: context.st(14),
                    ),
                  ),
                ),
                Text(
                  '$correct/$total',
                  style: TextStyle(
                    color: correct == total ? Colors.green : 
                           AppThemes.getAccentColor(context, AppThemes.dorado),
                    fontWeight: FontWeight.bold,
                    fontSize: context.st(14),
                  ),
                ),
              ],
            ),
          );
        }),
      ],
    );
  }

  String _getPerformanceMessage(double accuracy) {
    if (accuracy >= 90) return 'Outstanding! You\'re an English master! 🌟';
    if (accuracy >= 75) return 'Excellent work! Keep it up! 🎯';
    if (accuracy >= 60) return 'Good job! Practice makes perfect! 👍';
    if (accuracy >= 40) return 'Not bad! Keep learning! 💪';
    return 'Keep practicing! Try the lessons first! 📚';
  }

  String _formatTime(int seconds) {
    final minutes = seconds ~/ 60;
    final remainingSeconds = seconds % 60;
    return '${minutes.toString().padLeft(2, '0')}:${remainingSeconds.toString().padLeft(2, '0')}';
  }

  Color _getDifficultyColorsByStars(int stars) {
    switch (stars) {
      case 1: return Colors.green;
      case 2: return Colors.orange;
      case 3: return AppThemes.rojo;
      default: return Colors.grey;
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
    final doradoColor = AppThemes.getAccentColor(context, AppThemes.dorado);
    final azulColor = AppThemes.getAccentColor(context, AppThemes.azul);
    final rojoColor = AppThemes.getAccentColor(context, AppThemes.rojo);

    if (_questions.isEmpty) {
      return Scaffold(
        appBar: AppBar(
          title: Text(
            _quizMode,
            style: TextStyle(
              color: textColor,
              fontSize: context.st(18),
            ),
          ),
          backgroundColor: Colors.transparent,
          elevation: 0,
          foregroundColor: textColor,
          leading: IconButton(
            icon: Icon(Icons.arrow_back, color: textColor, size: context.si(24)),
            onPressed: () => Navigator.pop(context),
          ),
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
          ],
        ),
        body: Center(
          child: Column(
            mainAxisAlignment: MainAxisAlignment.center,
            children: [
              CircularProgressIndicator(
                valueColor: AlwaysStoppedAnimation<Color>(doradoColor),
              ),
              SizedBox(height: context.h(2)),
              Text(
                _getGeneratingMessage(),
                style: TextStyle(
                  color: textColor,
                  fontSize: context.fontSize(mobile: 14, tablet: 15, desktop: 16),
                ),
                textAlign: TextAlign.center,
              ),
              SizedBox(height: context.h(1)),
              _buildDifficultyIndicator(context),
            ],
          ),
        ),
      );
    }
    
    final currentQuestion = _questions[_currentQuestionIndex];
    int questionStars = currentQuestion['level'] as int;
    
    return Scaffold(
      appBar: AppBar(
        title: Text(
          _quizMode,
          style: TextStyle(
            color: textColor,
            fontSize: context.st(18),
          ),
        ),
        backgroundColor: Colors.transparent,
        elevation: 0,
        foregroundColor: textColor,
        leading: IconButton(
          icon: Icon(Icons.arrow_back, color: textColor, size: context.si(24)),
          onPressed: () => Navigator.pop(context),
        ),
        actions: [
          Padding(
            padding: EdgeInsets.all(context.sb(8)),
            child: GestureDetector(
              onTap: () => _showDifficultySelector(context),
              child: Container(
                padding: EdgeInsets.symmetric(
                  horizontal: context.w(2),
                  vertical: context.h(0.6),
                ),
                decoration: BoxDecoration(
                  color: _getDifficultyColor(_selectedDifficulty).withOpacity(0.2),
                  borderRadius: BorderRadius.circular(context.sb(20)),
                  border: Border.all(
                    color: _getDifficultyColor(_selectedDifficulty),
                    width: context.sb(1),
                  ),
                ),
                child: Row(
                  children: [
                    Icon(
                      _getDifficultyIcon(_selectedDifficulty),
                      color: _getDifficultyColor(_selectedDifficulty),
                      size: context.si(18),
                    ),
                    SizedBox(width: context.w(0.6)),
                    Text(
                      _getDifficultyShortName(),
                      style: TextStyle(
                        color: _getDifficultyColor(_selectedDifficulty),
                        fontWeight: FontWeight.bold,
                        fontSize: context.fontSize(mobile: 11, tablet: 11.5, desktop: 12),
                      ),
                    ),
                    SizedBox(width: context.w(0.4)),
                    Icon(
                      Icons.arrow_drop_down,
                      color: _getDifficultyColor(_selectedDifficulty),
                      size: context.si(18),
                    ),
                  ],
                ),
              ),
            ),
          ),
          
          Padding(
            padding: context.padding(all: 1),
            child: Column(
              mainAxisAlignment: MainAxisAlignment.center,
              children: [
                Icon(Icons.timer, size: context.si(16), color: textColor),
                SizedBox(height: context.h(0.2)),
                Text(
                  _formatTime(_totalTimeSeconds + 
                    DateTime.now().difference(_quizStartTime ?? DateTime.now()).inSeconds),
                  style: TextStyle(
                    fontSize: context.fontSize(mobile: 11, tablet: 11.5, desktop: 12),
                    color: textColor,
                  ),
                ),
              ],
            ),
          ),
          
          IconButton(
            icon: Icon(
              themeProvider.isDarkMode ? Icons.dark_mode : Icons.light_mode,
              color: textColor,
              size: context.si(24),
            ),
            onPressed: () => themeProvider.toggleTheme(),
            tooltip: 'Cambiar tema',
          ),
          
          PopupMenuButton<String>(
            onSelected: (mode) {
              Navigator.pushReplacement(
                context,
                MaterialPageRoute(
                  builder: (context) => QuizPage(
                    quizType: _getQuizTypeFromMode(mode),
                    category: mode.contains('Category') ? mode.split(' ')[0] : null,
                    difficulty: _selectedDifficulty,
                  ),
                ),
              );
            },
            iconColor: textColor,
            itemBuilder: (context) {
              return _quizModes.map((mode) {
                return PopupMenuItem(
                  value: mode,
                  child: Row(
                    children: [
                      Icon(
                        _getModeIcon(mode),
                        color: doradoColor,
                        size: context.si(20),
                      ),
                      SizedBox(width: context.w(1)),
                      Text(
                        mode,
                        style: TextStyle(
                          color: textColor,
                          fontSize: context.st(14),
                        ),
                      ),
                    ],
                  ),
                );
              }).toList();
            },
          ),
        ],
      ),
      body: Container(
        color: isDark ? const Color(0xFF121212) : const Color(0xFFF5F5F5),
        child: Column(
          children: [
            Container(
              color: isDark ? const Color(0xFF1E1E1E) : Colors.white,
              padding: context.padding(all: 3),
              child: Column(
                children: [
                  Row(
                    mainAxisAlignment: MainAxisAlignment.spaceBetween,
                    children: [
                      Row(
                        children: [
                          Icon(
                            _getDifficultyIcon(_selectedDifficulty),
                            color: _getDifficultyColor(_selectedDifficulty),
                            size: context.si(20),
                          ),
                          SizedBox(width: context.w(1)),
                          Column(
                            crossAxisAlignment: CrossAxisAlignment.start,
                            children: [
                              Text(
                                _getDifficultyTitle(),
                                style: TextStyle(
                                  color: _getDifficultyColor(_selectedDifficulty),
                                  fontWeight: FontWeight.bold,
                                  fontSize: context.fontSize(mobile: 13, tablet: 13.5, desktop: 14),
                                ),
                              ),
                              _buildCurrentDifficultyStars(context),
                            ],
                          ),
                        ],
                      ),
                      Chip(
                        label: Text(
                          '${_getStarMultiplier(questionStars)}x points',
                          style: TextStyle(
                            fontSize: context.fontSize(mobile: 11, tablet: 11.5, desktop: 12),
                          ),
                        ),
                        backgroundColor: doradoColor.withOpacity(0.2),
                        labelStyle: TextStyle(color: azulColor),
                      ),
                    ],
                  ),
                  
                  SizedBox(height: context.h(1)),
                  
                  LinearProgressIndicator(
                    value: (_currentQuestionIndex + 1) / _questions.length,
                    backgroundColor: doradoColor.withOpacity(0.2),
                    color: doradoColor,
                    minHeight: context.sb(8),
                  ),
                  
                  SizedBox(height: context.h(1)),
                  
                  SizedBox(
                    height: context.sb(40),
                    child: ListView.builder(
                      scrollDirection: Axis.horizontal,
                      itemCount: _questions.length,
                      itemBuilder: (context, index) {
                        final isCurrent = index == _currentQuestionIndex;
                        final isAnswered = _userAnswers[index] != -1;
                        final wasCorrect = isAnswered && _isCorrect[index];
                        final questionStarLevel = _questions[index]['level'] as int;
                        
                        return GestureDetector(
                          onTap: () => _jumpToQuestion(index),
                          child: Container(
                            width: context.sb(40),
                            height: context.sb(40),
                            margin: EdgeInsets.symmetric(horizontal: context.w(0.2)),
                            decoration: BoxDecoration(
                              color: isCurrent
                                  ? doradoColor
                                  : isAnswered
                                      ? (wasCorrect ? Colors.green : rojoColor)
                                      : _getDifficultyColorsByStars(questionStarLevel).withOpacity(0.2),
                              shape: BoxShape.circle,
                              border: Border.all(
                                color: isCurrent ? azulColor : Colors.transparent,
                                width: context.sb(2),
                              ),
                            ),
                            child: Center(
                              child: Text(
                                '${index + 1}',
                                style: TextStyle(
                                  color: isCurrent || isAnswered
                                      ? Colors.white
                                      : _getDifficultyColorsByStars(questionStarLevel),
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
                  
                  SizedBox(height: context.h(1)),
                  
                  Row(
                    mainAxisAlignment: MainAxisAlignment.spaceBetween,
                    children: [
                      Column(
                        crossAxisAlignment: CrossAxisAlignment.start,
                        children: [
                          Text(
                            'Question ${_currentQuestionIndex + 1}/${_questions.length}',
                            style: TextStyle(
                              fontSize: context.fontSize(mobile: 13, tablet: 13.5, desktop: 14),
                              fontWeight: FontWeight.bold,
                              color: textColor,
                            ),
                          ),
                          SizedBox(height: context.h(0.2)),
                          Row(
                            children: List.generate(3, (index) {
                              return Icon(
                                Icons.star,
                                size: context.si(12),
                                color: index < questionStars
                                    ? _getDifficultyColor(_selectedDifficulty)
                                    : (isDark ? Colors.grey[700] : Colors.grey[400]),
                              );
                            }),
                          ),
                        ],
                      ),
                      Text(
                        'Score: $_score',
                        style: TextStyle(
                          fontSize: context.fontSize(mobile: 13, tablet: 13.5, desktop: 14),
                          fontWeight: FontWeight.bold,
                          color: doradoColor,
                        ),
                      ),
                      Chip(
                        label: Text(
                          currentQuestion['category'] as String,
                          style: TextStyle(
                            fontSize: context.fontSize(mobile: 11, tablet: 11.5, desktop: 12),
                          ),
                        ),
                        backgroundColor: doradoColor.withOpacity(0.1),
                        labelStyle: TextStyle(color: textColor),
                      ),
                    ],
                  ),
                ],
              ),
            ),
            
            Expanded(
              child: SingleChildScrollView(
                padding: context.padding(all: 4),
                child: Column(
                  children: [
                    Card(
                      elevation: 4,
                      color: isDark ? const Color(0xFF2C2C2C) : Colors.white,
                      shape: RoundedRectangleBorder(
                        borderRadius: BorderRadius.circular(context.sb(15)),
                      ),
                      child: Padding(
                        padding: context.padding(all: 5),
                        child: Column(
                          children: [
                            Row(
                              mainAxisAlignment: MainAxisAlignment.spaceBetween,
                              children: [
                                Chip(
                                  label: Text(
                                    'Level ${currentQuestion['level']}',
                                    style: TextStyle(
                                      fontSize: context.fontSize(mobile: 11, tablet: 11.5, desktop: 12),
                                    ),
                                  ),
                                  backgroundColor: _getLevelColor(
                                    currentQuestion['level'] as int, 
                                    isDark,
                                  ),
                                ),
                                Chip(
                                  label: Text(
                                    '${currentQuestion['points'] * _getStarMultiplier(questionStars)} pts',
                                    style: TextStyle(
                                      fontSize: context.fontSize(mobile: 11, tablet: 11.5, desktop: 12),
                                    ),
                                  ),
                                  backgroundColor: doradoColor.withOpacity(0.2),
                                  labelStyle: TextStyle(color: textColor),
                                ),
                              ],
                            ),
                            
                            SizedBox(height: context.h(2)),
                            
                            Text(
                              currentQuestion['question'] as String,
                              style: TextStyle(
                                fontSize: context.fontSize(mobile: 18, tablet: 20, desktop: 22),
                                fontWeight: FontWeight.bold,
                                color: textColor,
                              ),
                              textAlign: TextAlign.center,
                            ),
                            
                            SizedBox(height: context.h(2)),
                            
                            Row(
                              mainAxisAlignment: MainAxisAlignment.center,
                              children: List.generate(3, (index) {
                                return Icon(
                                  Icons.star,
                                  color: index < questionStars
                                      ? _getDifficultyColor(_selectedDifficulty)
                                      : (isDark ? Colors.grey[700] : Colors.grey[300]),
                                  size: context.fontSize(mobile: 20, tablet: 22, desktop: 24),
                                );
                              }),
                            ),
                          ],
                        ),
                      ),
                    ),
                    
                    SizedBox(height: context.h(3)),
                    
                    ...List.generate(
                      (currentQuestion['options'] as List).length,
                      (index) {
                        final option = currentQuestion['options'][index] as String;
                        final isSelected = _selectedAnswer == index;
                        final isCorrect = index == currentQuestion['correct'];
                        
                        return Container(
                          margin: EdgeInsets.only(bottom: context.h(1.5)),
                          child: ElevatedButton(
                            onPressed: _selectedAnswer == -1
                                ? () => _checkAnswer(index)
                                : null,
                            style: ElevatedButton.styleFrom(
                              backgroundColor: _getOptionColor(
                                context,
                                isSelected, 
                                isCorrect,
                              ),
                              foregroundColor: _getOptionTextColor(
                                context,
                                isSelected, 
                                isCorrect,
                              ),
                              minimumSize: Size(double.infinity, context.sb(60)),
                              shape: RoundedRectangleBorder(
                                borderRadius: BorderRadius.circular(context.sb(12)),
                                side: BorderSide(
                                  color: _getOptionBorderColor(
                                    context,
                                    isSelected, 
                                    isCorrect,
                                  ),
                                  width: context.sb(2),
                                ),
                              ),
                            ),
                            child: Row(
                              children: [
                                Container(
                                  width: context.sb(30),
                                  height: context.sb(30),
                                  decoration: BoxDecoration(
                                    shape: BoxShape.circle,
                                    color: _getOptionCircleColor(
                                      context,
                                      isSelected, 
                                      isCorrect,
                                    ),
                                  ),
                                  child: Center(
                                    child: Text(
                                      String.fromCharCode(65 + index),
                                      style: TextStyle(
                                        color: _getOptionCircleTextColor(
                                          context,
                                          isSelected, 
                                          isCorrect,
                                        ),
                                        fontWeight: FontWeight.bold,
                                        fontSize: context.st(16),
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
                                if (_selectedAnswer != -1 && isCorrect)
                                  Icon(Icons.check_circle, color: Colors.green, size: context.si(28)),
                                if (_selectedAnswer != -1 && isSelected && !isCorrect)
                                  Icon(Icons.cancel, color: rojoColor, size: context.si(28)),
                              ],
                            ),
                          ),
                        );
                      },
                    ),
                    
                    SizedBox(height: context.h(2)),
                    
                    if (_showExplanation)
                      Card(
                        elevation: 2,
                        color: doradoColor.withOpacity(0.1),
                        shape: RoundedRectangleBorder(
                          borderRadius: BorderRadius.circular(context.sb(10)),
                        ),
                        child: Padding(
                          padding: context.padding(all: 4),
                          child: Column(
                            crossAxisAlignment: CrossAxisAlignment.start,
                            children: [
                              Row(
                                children: [
                                  Icon(Icons.lightbulb, color: doradoColor, size: context.si(20)),
                                  SizedBox(width: context.w(1)),
                                  Text(
                                    'Explanation:',
                                    style: TextStyle(
                                      fontWeight: FontWeight.bold,
                                      color: textColor,
                                      fontSize: context.fontSize(mobile: 14, tablet: 15, desktop: 16),
                                    ),
                                  ),
                                ],
                              ),
                              SizedBox(height: context.h(1)),
                              Text(
                                currentQuestion['explanation'] as String,
                                style: TextStyle(
                                  fontSize: context.fontSize(mobile: 13, tablet: 14, desktop: 15),
                                  color: secondaryTextColor,
                                ),
                              ),
                            ],
                          ),
                        ),
                      ),
                    
                    SizedBox(height: context.h(3)),
                    
                    Row(
                      children: [
                        Expanded(
                          child: ElevatedButton.icon(
                            onPressed: _previousQuestion,
                            icon: const Icon(Icons.arrow_back),
                            label: Text(
                              'Previous',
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
                            onPressed: _selectedAnswer != -1 ? _nextQuestion : null,
                            icon: Icon(
                              _currentQuestionIndex < _questions.length - 1
                                  ? Icons.navigate_next
                                  : Icons.flag,
                            ),
                            label: Text(
                              _currentQuestionIndex < _questions.length - 1
                                  ? 'Next'
                                  : 'Finish',
                              style: TextStyle(
                                fontSize: context.fontSize(mobile: 13, tablet: 14, desktop: 15),
                              ),
                            ),
                            style: ElevatedButton.styleFrom(
                              backgroundColor: doradoColor,
                              foregroundColor: azulColor,
                              padding: EdgeInsets.symmetric(vertical: context.h(1.5)),
                              shape: RoundedRectangleBorder(
                                borderRadius: BorderRadius.circular(context.sb(12)),
                              ),
                            ),
                          ),
                        ),
                      ],
                    ),
                    
                    SizedBox(height: context.h(2)),
                    
                    Card(
                      elevation: 2,
                      color: isDark ? const Color(0xFF2C2C2C) : Colors.white,
                      shape: RoundedRectangleBorder(
                        borderRadius: BorderRadius.circular(context.sb(10)),
                      ),
                      child: Padding(
                        padding: context.padding(all: 4),
                        child: Column(
                          children: [
                            Text(
                              'Quiz Information',
                              style: TextStyle(
                                fontWeight: FontWeight.bold,
                                fontSize: context.fontSize(mobile: 14, tablet: 15, desktop: 16),
                                color: textColor,
                              ),
                            ),
                            SizedBox(height: context.h(1)),
                            Row(
                              mainAxisAlignment: MainAxisAlignment.spaceAround,
                              children: [
                                _buildQuizInfoItem(
                                  context,
                                  'Questions',
                                  _questions.length.toString(),
                                ),
                                _buildQuizInfoItem(
                                  context,
                                  'Difficulty',
                                  _getDifficultyShortName(),
                                ),
                                _buildQuizInfoItem(
                                  context,
                                  'Categories',
                                  _getUniqueCategories().toString(),
                                ),
                              ],
                            ),
                          ],
                        ),
                      ),
                    ),
                    
                    SizedBox(height: context.h(2)),
                  ],
                ),
              ),
            ),
          ],
        ),
      ),
    );
  }

  Widget _buildQuizInfoItem(BuildContext context, String label, String value) {
    final textColor = AppThemes.getTextColor(context);
    
    return Column(
      children: [
        Text(
          label,
          style: TextStyle(
            fontSize: context.fontSize(mobile: 11, tablet: 11.5, desktop: 12),
            color: Colors.grey,
          ),
        ),
        SizedBox(height: context.h(0.5)),
        Text(
          value,
          style: TextStyle(
            fontSize: context.fontSize(mobile: 14, tablet: 15, desktop: 16),
            fontWeight: FontWeight.bold,
            color: textColor,
          ),
        ),
      ],
    );
  }

  String _getGeneratingMessage() {
    switch (widget.quizType) {
      case 'daily':
        return 'Generating Daily Challenge...';
      case 'category':
        return 'Generating ${widget.category ?? ''} Quiz...';
      case 'progressive':
        return 'Generating Progressive Quiz (1★ → 3★)...';
      case 'full':
        return 'Generating Full Test (Mixed Levels)...';
      default:
        return 'Generating ${_difficultyNames[_selectedDifficulty]} Quiz...';
    }
  }

  Widget _buildDifficultyIndicator(BuildContext context) {
    final isDark = Theme.of(context).brightness == Brightness.dark;
    
    if (widget.quizType == 'progressive') {
      return Row(
        mainAxisAlignment: MainAxisAlignment.center,
        children: [
          Icon(Icons.star, color: Colors.green, size: context.si(24)),
          Icon(Icons.arrow_forward, color: isDark ? Colors.grey[600] : Colors.grey, size: context.si(16)),
          Icon(Icons.star, color: Colors.orange, size: context.si(24)),
          Icon(Icons.arrow_forward, color: isDark ? Colors.grey[600] : Colors.grey, size: context.si(16)),
          Icon(Icons.star, color: AppThemes.rojo, size: context.si(24)),
        ],
      );
    } else if (widget.quizType == 'category' || widget.quizType == 'full') {
      return Text(
        'Mixed Difficulty Levels',
        style: TextStyle(
          color: isDark ? Colors.grey[400] : Colors.grey[600],
          fontSize: context.fontSize(mobile: 13, tablet: 14, desktop: 15),
        ),
      );
    } else {
      int stars = _difficultyStars[_selectedDifficulty]!;
      return Row(
        mainAxisAlignment: MainAxisAlignment.center,
        children: List.generate(3, (index) {
          return Icon(
            Icons.star,
            color: index < stars
                ? _getDifficultyColor(_selectedDifficulty)
                : (isDark ? Colors.grey[700] : Colors.grey[400]),
            size: context.si(24),
          );
        }),
      );
    }
  }

  String _getDifficultyTitle() {
    if (widget.quizType == 'progressive') {
      return 'Progressive';
    } else if (widget.quizType == 'category' || widget.quizType == 'full') {
      return 'Mixed Levels';
    } else {
      return _difficultyNames[_selectedDifficulty]!.split(' ')[0];
    }
  }

  Widget _buildCurrentDifficultyStars(BuildContext context) {
    final isDark = Theme.of(context).brightness == Brightness.dark;
    
    if (widget.quizType == 'progressive') {
      int currentStars = _questions[_currentQuestionIndex]['level'] as int;
      return Row(
        children: List.generate(3, (index) {
          return Icon(
            Icons.star,
            size: context.si(12),
            color: index < currentStars
                ? _getDifficultyColorsByStars(currentStars)
                : (isDark ? Colors.grey[700] : Colors.grey[400]),
          );
        }),
      );
    } else if (widget.quizType == 'category' || widget.quizType == 'full') {
      int currentStars = _questions[_currentQuestionIndex]['level'] as int;
      return Row(
        children: [
          Text(
            '${currentStars}★',
            style: TextStyle(
              color: _getDifficultyColorsByStars(currentStars),
              fontSize: context.fontSize(mobile: 11, tablet: 11.5, desktop: 12),
              fontWeight: FontWeight.bold,
            ),
          ),
        ],
      );
    } else {
      int stars = _difficultyStars[_selectedDifficulty]!;
      return Row(
        children: List.generate(3, (index) {
          return Icon(
            Icons.star,
            size: context.si(12),
            color: index < stars
                ? _getDifficultyColor(_selectedDifficulty)
                : (isDark ? Colors.grey[700] : Colors.grey[400]),
          );
        }),
      );
    }
  }

  String _getDifficultyShortName() {
    if (widget.quizType == 'progressive') {
      return 'Prog';
    } else if (widget.quizType == 'category' || widget.quizType == 'full') {
      return 'Mixed';
    } else {
      switch (_selectedDifficulty) {
        case 'beginner': return '1★';
        case 'intermediate': return '2★';
        case 'advanced': return '3★';
        default: return '1★';
      }
    }
  }

  Color _getLevelColor(int level, bool isDark) {
    switch (level) {
      case 1: return Colors.green.withOpacity(isDark ? 0.3 : 0.2);
      case 2: return Colors.orange.withOpacity(isDark ? 0.3 : 0.2);
      case 3: return AppThemes.rojo.withOpacity(isDark ? 0.3 : 0.2);
      default: return Colors.grey.withOpacity(isDark ? 0.3 : 0.2);
    }
  }

  Color _getOptionColor(BuildContext context, bool isSelected, bool isCorrect) {
    final isDark = Theme.of(context).brightness == Brightness.dark;
    
    if (_selectedAnswer == -1) return isDark ? const Color(0xFF2C2C2C) : Colors.white;
    if (isSelected && isCorrect) return Colors.green.withOpacity(isDark ? 0.3 : 0.1);
    if (isSelected && !isCorrect) return AppThemes.rojo.withOpacity(isDark ? 0.3 : 0.1);
    if (!isSelected && isCorrect) return Colors.green.withOpacity(isDark ? 0.3 : 0.1);
    return isDark ? const Color(0xFF2C2C2C) : Colors.white;
  }

  Color _getOptionTextColor(BuildContext context, bool isSelected, bool isCorrect) {
    final textColor = AppThemes.getTextColor(context);
    
    if (_selectedAnswer == -1) return textColor;
    if (isSelected && isCorrect) return Colors.green;
    if (isSelected && !isCorrect) return AppThemes.rojo;
    if (!isSelected && isCorrect) return Colors.green;
    return textColor;
  }

  Color _getOptionBorderColor(BuildContext context, bool isSelected, bool isCorrect) {
    final isDark = Theme.of(context).brightness == Brightness.dark;
    
    if (_selectedAnswer == -1) return isDark ? Colors.grey[700]! : Colors.grey.withOpacity(0.3);
    if (isSelected && isCorrect) return Colors.green;
    if (isSelected && !isCorrect) return AppThemes.rojo;
    if (!isSelected && isCorrect) return Colors.green;
    return isDark ? Colors.grey[700]! : Colors.grey.withOpacity(0.3);
  }

  Color _getOptionCircleColor(BuildContext context, bool isSelected, bool isCorrect) {
    final doradoColor = AppThemes.getAccentColor(context, AppThemes.dorado);
    
    if (_selectedAnswer == -1) return doradoColor.withOpacity(0.2);
    if (isSelected && isCorrect) return Colors.green;
    if (isSelected && !isCorrect) return AppThemes.rojo;
    if (!isSelected && isCorrect) return Colors.green;
    return doradoColor.withOpacity(0.2);
  }

  Color _getOptionCircleTextColor(BuildContext context, bool isSelected, bool isCorrect) {
    final doradoColor = AppThemes.getAccentColor(context, AppThemes.dorado);
    
    if (_selectedAnswer == -1) return doradoColor;
    if (isSelected && isCorrect) return Colors.white;
    if (isSelected && !isCorrect) return Colors.white;
    if (!isSelected && isCorrect) return Colors.white;
    return doradoColor;
  }

  int _getUniqueCategories() {
    final categories = _questions.map((q) => q['category'] as String).toSet();
    return categories.length;
  }

  IconData _getModeIcon(String mode) {
    switch (mode) {
      case 'Random Quiz': return Icons.shuffle;
      case 'Daily Challenge': return Icons.calendar_today;
      case 'Progressive Level': return Icons.timeline;
      case 'Category Quiz': return Icons.category;
      case 'Full Test (20 questions)': return Icons.assignment;
      default: return Icons.quiz;
    }
  }

  String _getQuizTypeFromMode(String mode) {
    switch (mode) {
      case 'Daily Challenge': return 'daily';
      case 'Progressive Level': return 'progressive';
      case 'Category Quiz': return 'category';
      case 'Full Test (20 questions)': return 'full';
      default: return 'random';
    }
  }
}