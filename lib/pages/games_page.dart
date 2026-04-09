import 'dart:async';
import 'dart:math';
import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import '../utils/games_data.dart';
import '../providers/theme_provider.dart';
import '../themes/app_themes.dart';
import '../utils/responsive_utils.dart';
import '../utils/size_config.dart';

class GamesPage extends StatefulWidget {
  const GamesPage({super.key});

  @override
  State<GamesPage> createState() => _GamesPageState();
}

class _GamesPageState extends State<GamesPage> with TickerProviderStateMixin {
  // Colores base de la aplicación
  static const Color azulOscuro = Color(0xFF112233);
  static const Color azulClaro = Color(0xFF2C3E50);
  static const Color dorado = Color(0xFFD3BBA1);
  static const Color rojo = Color(0xFFC70808);
  
  int _currentGameIndex = 0;
  
  // Word Match Game Variables
  int _wordMatchScore = 0;
  int _currentWordMatch = 0;
  int? _selectedOption;
  bool _showResult = false;
  List<Map<String, dynamic>> _wordMatchQuestions = [];
  String _wordMatchDifficulty = 'All';
  int _wordMatchTimeLeft = 30;
  bool _wordMatchTimerActive = false;
  Timer? _wordMatchTimer;
  
  // Spelling Bee Variables
  List<String> _spellingLetters = [];
  String _spellingWord = '';
  String _spellingHint = '';
  List<String> _selectedSpellingLetters = [];
  int _spellingScore = 0;
  int _spellingAttempts = 0;
  List<Map<String, dynamic>> _spellingQuestions = [];
  String _spellingDifficulty = 'All';
  bool _spellingHintUsed = false;
  List<int> _availableLetterIndices = [];
  
  // Sentence Builder Variables
  List<String> _sentenceWords = [];
  List<String> _shuffledSentenceWords = [];
  String _sentenceHint = '';
  String _sentenceAnswer = '';
  List<String> _selectedSentenceWords = [];
  int _sentenceScore = 0;
  int _sentenceAttempts = 0;
  List<Map<String, dynamic>> _sentenceQuestions = [];
  String _sentenceDifficulty = 'All';
  int _sentenceStreak = 0;
  
  // Listening Practice Variables
  int _listeningScore = 0;
  int _currentListeningQuestion = 0;
  int? _selectedListeningOption;
  bool _showListeningResult = false;
  List<Map<String, dynamic>> _listeningQuestions = [];
  String _listeningDifficulty = 'All';
  
  // Game Statistics
  Map<String, int> _gameScores = {
    'WordMatch': 0,
    'Spelling': 0,
    'SentenceBuilder': 0,
    'Listening': 0,
  };
  
  Map<String, int> _gameAttempts = {
    'WordMatch': 0,
    'Spelling': 0,
    'SentenceBuilder': 0,
    'Listening': 0,
  };

  late AnimationController _timerAnimationController;

  @override
  void initState() {
    super.initState();
    _timerAnimationController = AnimationController(
      vsync: this,
      duration: const Duration(seconds: 1),
    )..repeat();
    _initializeGames();
  }

  @override
  void dispose() {
    _wordMatchTimer?.cancel();
    _timerAnimationController.dispose();
    super.dispose();
  }

  void _initializeGames() {
    _wordMatchQuestions = GameData.getShuffledGames(GameData.wordMatchGame);
    _spellingQuestions = GameData.getShuffledGames(GameData.spellingGame);
    _sentenceQuestions = GameData.getShuffledGames(GameData.sentenceBuilder);
    _listeningQuestions = GameData.getShuffledGames(GameData.listeningPractice);
    
    _loadWordMatchGame();
    _loadSpellingGame();
    _loadSentenceGame();
    _loadListeningGame();
  }

  void _loadWordMatchGame() {
    if (_wordMatchQuestions.isEmpty) return;
    
    final currentGame = _wordMatchQuestions[_currentWordMatch];
    final options = List<String>.from(currentGame['options'] as List);
    final correctAnswer = options[currentGame['correct']];
    
    options.shuffle();
    
    final newCorrectIndex = options.indexOf(correctAnswer);
    
    _wordMatchQuestions[_currentWordMatch] = {
      ...currentGame,
      'options': options,
      'correct': newCorrectIndex,
    };
    
    setState(() {
      _selectedOption = null;
      _showResult = false;
      if (_currentGameIndex == 0) {
        _wordMatchTimerActive = true;
        _wordMatchTimeLeft = 30;
      }
    });
    
    if (_currentGameIndex == 0) {
      _startWordMatchTimer();
    }
  }

  void _startWordMatchTimer() {
    _wordMatchTimer?.cancel();
    _wordMatchTimer = Timer.periodic(const Duration(seconds: 1), (timer) {
      if (_currentGameIndex != 0 || !_wordMatchTimerActive) {
        return;
      }
      
      setState(() {
        _wordMatchTimeLeft--;
      });
      
      if (_wordMatchTimeLeft <= 0) {
        timer.cancel();
        if (_currentGameIndex == 0) {
          _showTimeUpDialog();
        }
      }
    });
  }

  void _showTimeUpDialog() {
    final isDark = Theme.of(context).brightness == Brightness.dark;
    
    showDialog(
      context: context,
      barrierDismissible: false,
      builder: (context) => AlertDialog(
        backgroundColor: isDark ? const Color(0xFF2C2C2C) : Colors.white,
        shape: RoundedRectangleBorder(
          borderRadius: BorderRadius.circular(context.sb(20)),
          side: BorderSide(
            color: AppThemes.getAccentColor(context, dorado).withOpacity(0.3), 
            width: context.sb(1)
          ),
        ),
        title: Text(
          '⏰ Tiempo Agotado',
          style: TextStyle(
            fontWeight: FontWeight.bold,
            color: Colors.red,
            fontSize: context.st(20),
          ),
        ),
        content: Text(
          'Se te acabó el tiempo para esta pregunta.',
          style: TextStyle(fontSize: context.st(16)),
        ),
        actions: [
          TextButton(
            onPressed: () {
              Navigator.pop(context);
              _nextWordMatchQuestion();
            },
            child: Text(
              'Siguiente',
              style: TextStyle(
                color: AppThemes.getTextColor(context),
                fontSize: context.st(16),
              ),
            ),
          ),
        ],
      ),
    );
  }

  void _nextWordMatchQuestion() {
    setState(() {
      if (_currentWordMatch < _wordMatchQuestions.length - 1) {
        _currentWordMatch++;
        _loadWordMatchGame();
      } else {
        _showWordMatchResults();
      }
    });
  }

  void _playWordMatchGame(int selectedIndex) {
    if (_showResult || !_wordMatchTimerActive) return;
    
    setState(() {
      _wordMatchTimerActive = false;
      _selectedOption = selectedIndex;
      _showResult = true;
      _gameAttempts['WordMatch'] = (_gameAttempts['WordMatch'] ?? 0) + 1;
      
      final currentGame = _wordMatchQuestions[_currentWordMatch];
      final isCorrect = selectedIndex == currentGame['correct'];
      
      if (isCorrect) {
        final timeBonus = 30 - _wordMatchTimeLeft;
        final score = GameData.calculateScore(
          currentGame['difficulty'] as String,
          true,
          timeBonus
        );
        _wordMatchScore += score;
        _gameScores['WordMatch'] = (_gameScores['WordMatch'] ?? 0) + score;
      }
    });

    Future.delayed(const Duration(seconds: 2), () {
      _nextWordMatchQuestion();
    });
  }

  void _showWordMatchResults() {
    final isDark = Theme.of(context).brightness == Brightness.dark;
    final textColor = AppThemes.getTextColor(context);
    final doradoColor = AppThemes.getAccentColor(context, dorado);
    
    final accuracy = _gameAttempts['WordMatch']! > 0 
      ? ((_wordMatchScore / (_gameAttempts['WordMatch']! * 10)) * 100).round() 
      : 0;
    
    showDialog(
      context: context,
      barrierDismissible: false,
      builder: (context) => AlertDialog(
        backgroundColor: isDark ? const Color(0xFF2C2C2C) : Colors.white,
        shape: RoundedRectangleBorder(
          borderRadius: BorderRadius.circular(context.sb(20)),
          side: BorderSide(color: doradoColor.withOpacity(0.3), width: context.sb(1)),
        ),
        title: Text(
          '🎮 Word Match Completado',
          style: TextStyle(
            fontWeight: FontWeight.bold,
            color: azulOscuro,
            fontSize: context.st(20),
          ),
        ),
        content: Column(
          mainAxisSize: MainAxisSize.min,
          children: [
            Icon(Icons.emoji_events, size: context.si(60), color: doradoColor),
            SizedBox(height: context.h(2)),
            Text(
              'Puntuación: $_wordMatchScore',
              style: TextStyle(
                fontSize: context.fontSize(mobile: 20, tablet: 22, desktop: 24),
                fontWeight: FontWeight.bold,
                color: Colors.green,
              ),
            ),
            SizedBox(height: context.h(1)),
            Text(
              'Precisión: $accuracy%',
              style: TextStyle(
                fontSize: context.fontSize(mobile: 16, tablet: 17, desktop: 18),
                color: isDark ? Colors.grey[400] : Colors.grey,
              ),
            ),
            SizedBox(height: context.h(2)),
            Text(
              _wordMatchScore >= 200 
                ? '¡Rendimiento Sobresaliente! 🌟'
                : _wordMatchScore >= 150
                  ? '¡Excelente Trabajo! 🎉'
                  : _wordMatchScore >= 100
                    ? '¡Buen Trabajo! 👍'
                    : '¡Sigue Practicando! 💪',
              style: TextStyle(
                fontSize: context.fontSize(mobile: 14, tablet: 15, desktop: 16),
                color: textColor,
              ),
              textAlign: TextAlign.center,
            ),
          ],
        ),
        actions: [
          TextButton(
            onPressed: () {
              Navigator.pop(context);
              setState(() {
                _currentWordMatch = 0;
                _wordMatchScore = 0;
                _selectedOption = null;
                _showResult = false;
                _wordMatchQuestions = GameData.getShuffledGames(GameData.wordMatchGame);
                _loadWordMatchGame();
              });
            },
            child: Text(
              'Jugar Otra Vez',
              style: TextStyle(
                color: textColor,
                fontSize: context.st(16),
              ),
            ),
          ),
          ElevatedButton(
            onPressed: () {
              Navigator.pop(context);
              setState(() {
                _currentGameIndex = 1;
                _wordMatchTimerActive = false;
                _wordMatchTimer?.cancel();
              });
            },
            child: Text(
              'Siguiente Juego',
              style: TextStyle(fontSize: context.st(16)),
            ),
            style: ElevatedButton.styleFrom(
              backgroundColor: AppThemes.getAccentColor(context, rojo),
              shape: RoundedRectangleBorder(
                borderRadius: BorderRadius.circular(context.sb(12)),
              ),
            ),
          ),
        ],
      ),
    );
  }

  void _loadSpellingGame() {
    if (_spellingQuestions.isEmpty) return;
    
    final randomIndex = Random().nextInt(_spellingQuestions.length);
    final game = _spellingQuestions[randomIndex];
    
    final wordLetters = (game['word'] as String).split('');
    final extraLetters = (game['letters'] as List<String>)
        .where((letter) => !wordLetters.contains(letter))
        .toList();
    
    final allLetters = [...wordLetters, ...extraLetters];
    allLetters.shuffle();
    
    setState(() {
      _spellingWord = game['word'] as String;
      _spellingHint = game['hint'] as String;
      _spellingLetters = allLetters;
      _selectedSpellingLetters.clear();
      _spellingHintUsed = false;
      _availableLetterIndices = List.generate(_spellingLetters.length, (index) => index);
    });
  }

  void _selectSpellingLetter(int index) {
    if (_selectedSpellingLetters.length < _spellingWord.length) {
      setState(() {
        _selectedSpellingLetters.add(_spellingLetters[index]);
        _availableLetterIndices.remove(index);
      });
      
      if (_selectedSpellingLetters.length == _spellingWord.length) {
        _checkSpellingAnswer();
      }
    }
  }

  void _checkSpellingAnswer() {
    _spellingAttempts++;
    _gameAttempts['Spelling'] = (_gameAttempts['Spelling'] ?? 0) + 1;
    
    final userWord = _selectedSpellingLetters.join();
    final isCorrect = userWord.toLowerCase() == _spellingWord.toLowerCase();
    
    if (isCorrect) {
      final currentGame = _spellingQuestions.firstWhere(
        (g) => (g['word'] as String).toLowerCase() == _spellingWord.toLowerCase(),
        orElse: () => _spellingQuestions[0]
      );
      final score = GameData.calculateScore(
        currentGame['difficulty'] as String,
        true,
        5
      );
      _spellingScore += score;
      _gameScores['Spelling'] = (_gameScores['Spelling'] ?? 0) + score;
    }
    
    _showSpellingResult(isCorrect);
  }

  void _removeSpellingLetter() {
    if (_selectedSpellingLetters.isNotEmpty) {
      setState(() {
        final removedLetter = _selectedSpellingLetters.removeLast();
        final index = _spellingLetters.indexOf(removedLetter);
        if (index != -1) {
          _availableLetterIndices.add(index);
          _availableLetterIndices.sort();
        }
      });
    }
  }

  void _useSpellingHint() {
    if (_spellingHintUsed) return;
    
    setState(() {
      _spellingHintUsed = true;
    });
    
    ScaffoldMessenger.of(context).showSnackBar(
      SnackBar(
        content: Text(
          'Pista: $_spellingHint',
          style: TextStyle(fontSize: context.st(14)),
        ),
        backgroundColor: AppThemes.getAccentColor(context, rojo),
        duration: const Duration(seconds: 3),
        behavior: SnackBarBehavior.floating,
        shape: RoundedRectangleBorder(
          borderRadius: BorderRadius.circular(context.sb(10)),
        ),
      ),
    );
  }

  void _showSpellingResult(bool isCorrect) {
    final isDark = Theme.of(context).brightness == Brightness.dark;
    final textColor = AppThemes.getTextColor(context);
    final doradoColor = AppThemes.getAccentColor(context, dorado);
    
    final currentGame = _spellingQuestions.firstWhere(
      (g) => (g['word'] as String).toLowerCase() == _spellingWord.toLowerCase(),
      orElse: () => _spellingQuestions[0]
    );
    
    showDialog(
      context: context,
      barrierDismissible: false,
      builder: (context) => AlertDialog(
        backgroundColor: isDark ? const Color(0xFF2C2C2C) : Colors.white,
        shape: RoundedRectangleBorder(
          borderRadius: BorderRadius.circular(context.sb(20)),
          side: BorderSide(color: doradoColor.withOpacity(0.3), width: context.sb(1)),
        ),
        title: Text(
          isCorrect ? '¡Correcto! 🎉' : 'Intenta Nuevamente',
          style: TextStyle(
            fontWeight: FontWeight.bold,
            color: isCorrect ? Colors.green : rojo,
            fontSize: context.st(20),
          ),
        ),
        content: Column(
          mainAxisSize: MainAxisSize.min,
          children: [
            Text(
              isCorrect 
                ? '¡Perfecto! Deletreaste "$_spellingWord" correctamente.'
                : 'La ortografía correcta es "$_spellingWord"',
              textAlign: TextAlign.center,
              style: TextStyle(
                color: textColor,
                fontSize: context.st(16),
              ),
            ),
            SizedBox(height: context.h(1.5)),
            Text(
              'Pista: $_spellingHint',
              style: TextStyle(
                fontStyle: FontStyle.italic,
                color: isDark ? Colors.grey[400] : Colors.grey[600],
                fontSize: context.st(14),
              ),
              textAlign: TextAlign.center,
            ),
            SizedBox(height: context.h(1)),
            Text(
              'Dificultad: ${currentGame['difficulty']}',
              style: TextStyle(
                color: currentGame['difficulty'] == 'Easy' ? Colors.green :
                       currentGame['difficulty'] == 'Medium' ? Colors.orange : rojo,
                fontWeight: FontWeight.bold,
                fontSize: context.st(14),
              ),
            ),
            SizedBox(height: context.h(1)),
            Text(
              'Puntuación: $_spellingScore | Intentos: $_spellingAttempts',
              style: TextStyle(
                fontSize: context.st(14),
                color: isDark ? Colors.grey[400] : Colors.grey[600],
              ),
            ),
          ],
        ),
        actions: [
          TextButton(
            onPressed: () {
              Navigator.pop(context);
              _loadSpellingGame();
            },
            child: Text(
              isCorrect ? 'Siguiente Palabra' : 'Intentar Nuevamente',
              style: TextStyle(
                color: textColor,
                fontSize: context.st(16),
              ),
            ),
          ),
        ],
      ),
    );
  }

  void _loadSentenceGame() {
    if (_sentenceQuestions.isEmpty) return;
    
    final randomIndex = Random().nextInt(_sentenceQuestions.length);
    final game = _sentenceQuestions[randomIndex];
    
    setState(() {
      _sentenceAnswer = game['sentence'] as String;
      _sentenceHint = game['hint'] as String;
      _sentenceWords = _sentenceAnswer.split(' ');
      _shuffledSentenceWords = List.from(_sentenceWords)..shuffle();
      _selectedSentenceWords.clear();
    });
  }

  void _selectSentenceWord(int index) {
    setState(() {
      final word = _shuffledSentenceWords[index];
      _selectedSentenceWords.add(word);
      _shuffledSentenceWords.removeAt(index);
    });
    
    if (_selectedSentenceWords.length == _sentenceWords.length) {
      _checkSentenceAnswer();
    }
  }

  void _checkSentenceAnswer() {
    _sentenceAttempts++;
    _gameAttempts['SentenceBuilder'] = (_gameAttempts['SentenceBuilder'] ?? 0) + 1;
    
    final userSentence = _selectedSentenceWords.join(' ');
    final isCorrect = userSentence == _sentenceAnswer;
    
    if (isCorrect) {
      final currentGame = _sentenceQuestions.firstWhere(
        (g) => g['sentence'] == _sentenceAnswer,
        orElse: () => _sentenceQuestions[0]
      );
      final score = GameData.calculateScore(
        currentGame['difficulty'] as String,
        true,
        10
      );
      _sentenceScore += score;
      _gameScores['SentenceBuilder'] = (_gameScores['SentenceBuilder'] ?? 0) + score;
      _sentenceStreak++;
    } else {
      _sentenceStreak = 0;
    }
    
    _showSentenceResult(isCorrect);
  }

  void _removeSentenceWord() {
    if (_selectedSentenceWords.isNotEmpty) {
      setState(() {
        final word = _selectedSentenceWords.removeLast();
        _shuffledSentenceWords.add(word);
        _shuffledSentenceWords.shuffle();
      });
    }
  }

  void _showSentenceResult(bool isCorrect) {
    final isDark = Theme.of(context).brightness == Brightness.dark;
    final textColor = AppThemes.getTextColor(context);
    final doradoColor = AppThemes.getAccentColor(context, dorado);
    
    final currentGame = _sentenceQuestions.firstWhere(
      (g) => g['sentence'] == _sentenceAnswer,
      orElse: () => _sentenceQuestions[0]
    );
    
    showDialog(
      context: context,
      barrierDismissible: false,
      builder: (context) => AlertDialog(
        backgroundColor: isDark ? const Color(0xFF2C2C2C) : Colors.white,
        shape: RoundedRectangleBorder(
          borderRadius: BorderRadius.circular(context.sb(20)),
          side: BorderSide(color: doradoColor.withOpacity(0.3), width: context.sb(1)),
        ),
        title: Text(
          isCorrect ? '¡Perfecto! 🌟' : '¡Casi Lo Logras!',
          style: TextStyle(
            fontWeight: FontWeight.bold,
            color: isCorrect ? Colors.green : rojo,
            fontSize: context.st(20),
          ),
        ),
        content: Column(
          mainAxisSize: MainAxisSize.min,
          children: [
            if (isCorrect && _sentenceStreak > 1)
              Text(
                'Racha: $_sentenceStreak correctas seguidas! 🔥',
                style: TextStyle(
                  color: doradoColor,
                  fontWeight: FontWeight.bold,
                  fontSize: context.st(16),
                ),
              ),
            SizedBox(height: context.h(1)),
            Text(
              isCorrect 
                ? '¡Estructura de oración perfecta!'
                : '¡Intenta nuevamente! La oración correcta es:',
              textAlign: TextAlign.center,
              style: TextStyle(
                color: textColor,
                fontSize: context.st(16),
              ),
            ),
            if (!isCorrect) ...[
              SizedBox(height: context.h(1)),
              Text(
                _sentenceAnswer,
                style: TextStyle(
                  fontWeight: FontWeight.bold,
                  color: Colors.green,
                  fontSize: context.st(18),
                ),
                textAlign: TextAlign.center,
              ),
            ],
            SizedBox(height: context.h(1.5)),
            Text(
              'Pista: $_sentenceHint',
              style: TextStyle(
                fontStyle: FontStyle.italic,
                color: isDark ? Colors.grey[400] : Colors.grey[600],
                fontSize: context.st(14),
              ),
              textAlign: TextAlign.center,
            ),
            SizedBox(height: context.h(1)),
            Text(
              'Dificultad: ${currentGame['difficulty']}',
              style: TextStyle(
                color: currentGame['difficulty'] == 'Easy' ? Colors.green :
                       currentGame['difficulty'] == 'Medium' ? Colors.orange : rojo,
                fontWeight: FontWeight.bold,
                fontSize: context.st(14),
              ),
            ),
            SizedBox(height: context.h(1)),
            Text(
              'Puntuación: $_sentenceScore | Intentos: $_sentenceAttempts',
              style: TextStyle(
                fontSize: context.st(14),
                color: isDark ? Colors.grey[400] : Colors.grey[600],
              ),
            ),
          ],
        ),
        actions: [
          TextButton(
            onPressed: () {
              Navigator.pop(context);
              _loadSentenceGame();
            },
            child: Text(
              isCorrect ? 'Siguiente Oración' : 'Intentar Nuevamente',
              style: TextStyle(
                color: textColor,
                fontSize: context.st(16),
              ),
            ),
          ),
        ],
      ),
    );
  }

  void _loadListeningGame() {
    if (_listeningQuestions.isEmpty) return;
    
    setState(() {
      _selectedListeningOption = null;
      _showListeningResult = false;
    });
  }

  void _playListeningPractice(int selectedIndex) {
    if (_showListeningResult) return;
    
    setState(() {
      _selectedListeningOption = selectedIndex;
      _showListeningResult = true;
      _gameAttempts['Listening'] = (_gameAttempts['Listening'] ?? 0) + 1;
      
      final currentGame = _listeningQuestions[_currentListeningQuestion];
      if (selectedIndex == currentGame['correct']) {
        final score = GameData.calculateScore(
          currentGame['difficulty'] as String,
          true,
          5
        );
        _listeningScore += score;
        _gameScores['Listening'] = (_gameScores['Listening'] ?? 0) + score;
      }
    });

    Future.delayed(const Duration(seconds: 2), () {
      setState(() {
        if (_currentListeningQuestion < _listeningQuestions.length - 1) {
          _currentListeningQuestion++;
          _loadListeningGame();
        } else {
          _showListeningResults();
        }
      });
    });
  }

  void _showListeningResults() {
    final isDark = Theme.of(context).brightness == Brightness.dark;
    final textColor = AppThemes.getTextColor(context);
    final doradoColor = AppThemes.getAccentColor(context, dorado);
    
    final accuracy = _gameAttempts['Listening']! > 0 
      ? ((_listeningScore / (_gameAttempts['Listening']! * 10)) * 100).round() 
      : 0;
    
    showDialog(
      context: context,
      barrierDismissible: false,
      builder: (context) => AlertDialog(
        backgroundColor: isDark ? const Color(0xFF2C2C2C) : Colors.white,
        shape: RoundedRectangleBorder(
          borderRadius: BorderRadius.circular(context.sb(20)),
          side: BorderSide(color: doradoColor.withOpacity(0.3), width: context.sb(1)),
        ),
        title: Text(
          '🎧 Práctica de Escucha Completada',
          style: TextStyle(
            fontWeight: FontWeight.bold,
            color: azulOscuro,
            fontSize: context.st(20),
          ),
        ),
        content: Column(
          mainAxisSize: MainAxisSize.min,
          children: [
            Icon(Icons.headphones, size: context.si(60), color: doradoColor),
            SizedBox(height: context.h(2)),
            Text(
              'Puntuación: $_listeningScore',
              style: TextStyle(
                fontSize: context.fontSize(mobile: 20, tablet: 22, desktop: 24),
                fontWeight: FontWeight.bold,
                color: Colors.green,
              ),
            ),
            SizedBox(height: context.h(1)),
            Text(
              'Precisión: $accuracy%',
              style: TextStyle(
                fontSize: context.fontSize(mobile: 16, tablet: 17, desktop: 18),
                color: isDark ? Colors.grey[400] : Colors.grey,
              ),
            ),
            SizedBox(height: context.h(2)),
            Text(
              _listeningScore >= 200 
                ? '¡Habilidades Increíbles! 🎯'
                : _listeningScore >= 150
                  ? '¡Gran Escucha! 👂'
                  : _listeningScore >= 100
                    ? '¡Buen Trabajo! 👍'
                    : '¡Sigue Practicando! 💪',
              style: TextStyle(
                fontSize: context.fontSize(mobile: 14, tablet: 15, desktop: 16),
                color: textColor,
              ),
              textAlign: TextAlign.center,
            ),
          ],
        ),
        actions: [
          TextButton(
            onPressed: () {
              Navigator.pop(context);
              setState(() {
                _currentListeningQuestion = 0;
                _listeningScore = 0;
                _selectedListeningOption = null;
                _showListeningResult = false;
                _listeningQuestions = GameData.getShuffledGames(GameData.listeningPractice);
                _loadListeningGame();
              });
            },
            child: Text(
              'Jugar Otra Vez',
              style: TextStyle(
                color: textColor,
                fontSize: context.st(16),
              ),
            ),
          ),
        ],
      ),
    );
  }

  void _filterGamesByDifficulty(String difficulty) {
    String gameType;
    switch (_currentGameIndex) {
      case 0:
        gameType = 'WordMatch';
        break;
      case 1:
        gameType = 'Spelling';
        break;
      case 2:
        gameType = 'Sentence';
        break;
      case 3:
        gameType = 'Listening';
        break;
      default:
        gameType = '';
    }
    
    List<Map<String, dynamic>> filteredGames = [];
    
    switch (gameType) {
      case 'WordMatch':
        filteredGames = difficulty == 'All' 
          ? GameData.getShuffledGames(GameData.wordMatchGame)
          : GameData.getGamesByDifficulty(GameData.wordMatchGame, difficulty);
        _wordMatchQuestions = filteredGames;
        _wordMatchDifficulty = difficulty;
        _currentWordMatch = 0;
        _wordMatchScore = 0;
        _loadWordMatchGame();
        break;
      case 'Spelling':
        filteredGames = difficulty == 'All' 
          ? GameData.getShuffledGames(GameData.spellingGame)
          : GameData.getGamesByDifficulty(GameData.spellingGame, difficulty);
        _spellingQuestions = filteredGames;
        _spellingDifficulty = difficulty;
        _spellingScore = 0;
        _loadSpellingGame();
        break;
      case 'Sentence':
        filteredGames = difficulty == 'All' 
          ? GameData.getShuffledGames(GameData.sentenceBuilder)
          : GameData.getGamesByDifficulty(GameData.sentenceBuilder, difficulty);
        _sentenceQuestions = filteredGames;
        _sentenceDifficulty = difficulty;
        _sentenceScore = 0;
        _loadSentenceGame();
        break;
      case 'Listening':
        filteredGames = difficulty == 'All' 
          ? GameData.getShuffledGames(GameData.listeningPractice)
          : GameData.getGamesByDifficulty(GameData.listeningPractice, difficulty);
        _listeningQuestions = filteredGames;
        _listeningDifficulty = difficulty;
        _currentListeningQuestion = 0;
        _listeningScore = 0;
        _loadListeningGame();
        break;
    }
    
    if (filteredGames.isEmpty) {
      ScaffoldMessenger.of(context).showSnackBar(
        SnackBar(
          content: Text(
            'No hay preguntas $difficulty disponibles',
            style: TextStyle(fontSize: context.st(14)),
          ),
          backgroundColor: AppThemes.getAccentColor(context, rojo),
          duration: const Duration(seconds: 2),
          behavior: SnackBarBehavior.floating,
          shape: RoundedRectangleBorder(
            borderRadius: BorderRadius.circular(context.sb(10)),
          ),
        ),
      );
    }
  }

  void _showGameInstructions() {
    final isDark = Theme.of(context).brightness == Brightness.dark;
    final textColor = AppThemes.getTextColor(context);
    final doradoColor = AppThemes.getAccentColor(context, dorado);
    
    final List<String> instructions = [
      'Word Match: Empareja palabras en inglés con su traducción en español. ¡Tienes 30 segundos por pregunta!',
      'Spelling Bee: Deletrea palabras en inglés usando las letras disponibles. Usa pistas si necesitas ayuda.',
      'Sentence Builder: Construye oraciones en inglés arrastrando palabras al orden correcto.',
      'Práctica de Escucha: Lee preguntas en inglés y selecciona la respuesta correcta en español.'
    ];
    
    final List<String> titles = ['Word Match', 'Spelling Bee', 'Sentence Builder', 'Práctica de Escucha'];
    
    showDialog(
      context: context,
      builder: (context) => AlertDialog(
        backgroundColor: isDark ? const Color(0xFF2C2C2C) : Colors.white,
        shape: RoundedRectangleBorder(
          borderRadius: BorderRadius.circular(context.sb(20)),
          side: BorderSide(color: doradoColor.withOpacity(0.3), width: context.sb(1)),
        ),
        title: Text(
          '📚 Instrucciones de Juego',
          style: TextStyle(
            fontWeight: FontWeight.bold,
            color: azulOscuro,
            fontSize: context.st(20),
          ),
        ),
        content: SizedBox(
          width: double.maxFinite,
          child: ListView.builder(
            shrinkWrap: true,
            itemCount: 4,
            itemBuilder: (context, index) {
              final gameColor = _getGameColor(index);
              
              return Container(
                margin: EdgeInsets.only(bottom: context.h(1.5)),
                padding: context.padding(all: 3),
                decoration: BoxDecoration(
                  color: _currentGameIndex == index 
                      ? gameColor.withOpacity(0.1)
                      : (isDark ? Colors.grey[800]! : Colors.grey[50]!),
                  borderRadius: BorderRadius.circular(context.sb(10)),
                  border: Border.all(
                    color: _currentGameIndex == index ? gameColor : Colors.grey.shade300,
                    width: context.sb(1),
                  ),
                ),
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Row(
                      children: [
                        Icon(
                          _getGameIcon(index),
                          color: gameColor,
                          size: context.si(24),
                        ),
                        SizedBox(width: context.w(1)),
                        Text(
                          titles[index],
                          style: TextStyle(
                            fontWeight: FontWeight.bold,
                            color: gameColor,
                            fontSize: context.st(16),
                          ),
                        ),
                      ],
                    ),
                    SizedBox(height: context.h(0.5)),
                    Text(
                      instructions[index],
                      style: TextStyle(
                        fontSize: context.fontSize(mobile: 12, tablet: 13, desktop: 14),
                        color: textColor,
                      ),
                    ),
                  ],
                ),
              );
            },
          ),
        ),
        actions: [
          TextButton(
            onPressed: () => Navigator.pop(context),
            child: Text(
              'Cerrar',
              style: TextStyle(
                color: textColor,
                fontSize: context.st(16),
              ),
            ),
          ),
        ],
      ),
    );
  }

  IconData _getGameIcon(int index) {
    switch (index) {
      case 0: return Icons.memory;
      case 1: return Icons.spellcheck;
      case 2: return Icons.text_fields;
      case 3: return Icons.hearing;
      default: return Icons.games;
    }
  }

  Color _getGameColor(int index) {
    switch (index) {
      case 0: return azulOscuro;
      case 1: return rojo;
      case 2: return rojo;
      case 3: return dorado;
      default: return rojo;
    }
  }

  void _showStatsDialog() {
    final isDark = Theme.of(context).brightness == Brightness.dark;
    final textColor = AppThemes.getTextColor(context);
    final doradoColor = AppThemes.getAccentColor(context, dorado);
    
    final report = GameData.generateProgressReport(_gameScores, _gameAttempts);
    
    showDialog(
      context: context,
      builder: (context) => AlertDialog(
        backgroundColor: isDark ? const Color(0xFF2C2C2C) : Colors.white,
        shape: RoundedRectangleBorder(
          borderRadius: BorderRadius.circular(context.sb(20)),
          side: BorderSide(color: doradoColor.withOpacity(0.3), width: context.sb(1)),
        ),
        title: Text(
          '📊 Tus Estadísticas',
          style: TextStyle(
            fontWeight: FontWeight.bold,
            color: azulOscuro,
            fontSize: context.st(20),
          ),
        ),
        content: SingleChildScrollView(
          child: Column(
            mainAxisSize: MainAxisSize.min,
            children: [
              Container(
                padding: context.padding(all: 4),
                decoration: BoxDecoration(
                  gradient: LinearGradient(
                    colors: [
                      azulOscuro.withOpacity(0.05),
                      doradoColor.withOpacity(0.05),
                    ],
                    begin: Alignment.topLeft,
                    end: Alignment.bottomRight,
                  ),
                  borderRadius: BorderRadius.circular(context.sb(15)),
                ),
                child: Column(
                  children: [
                    Text(
                      report['rank'] as String,
                      style: TextStyle(
                        fontSize: context.fontSize(mobile: 20, tablet: 22, desktop: 24),
                        fontWeight: FontWeight.bold,
                        color: textColor,
                      ),
                    ),
                    SizedBox(height: context.h(1)),
                    Text(
                      'Puntuación Total: ${report['totalScore']}',
                      style: TextStyle(
                        fontSize: context.fontSize(mobile: 16, tablet: 17, desktop: 18),
                        color: Colors.green,
                      ),
                    ),
                    SizedBox(height: context.h(0.5)),
                    Text(
                      'Precisión: ${report['accuracy']}%',
                      style: TextStyle(
                        fontSize: context.fontSize(mobile: 14, tablet: 15, desktop: 16),
                        color: isDark ? Colors.grey[400] : Colors.grey,
                      ),
                    ),
                  ],
                ),
              ),
              SizedBox(height: context.h(2)),
              Text(
                'Desglose por Juego:',
                style: TextStyle(
                  fontWeight: FontWeight.bold,
                  fontSize: context.st(16),
                  color: textColor,
                ),
              ),
              SizedBox(height: context.h(1)),
              _buildStatRow('Word Match', _gameScores['WordMatch']!, _gameAttempts['WordMatch']!, azulOscuro),
              _buildStatRow('Spelling Bee', _gameScores['Spelling']!, _gameAttempts['Spelling']!, rojo),
              _buildStatRow('Sentence Builder', _gameScores['SentenceBuilder']!, _gameAttempts['SentenceBuilder']!, rojo),
              _buildStatRow('Práctica de Escucha', _gameScores['Listening']!, _gameAttempts['Listening']!, dorado),
            ],
          ),
        ),
        actions: [
          TextButton(
            onPressed: () => Navigator.pop(context),
            child: Text(
              'Cerrar',
              style: TextStyle(
                color: textColor,
                fontSize: context.st(16),
              ),
            ),
          ),
        ],
      ),
    );
  }

  Widget _buildStatRow(String game, int score, int attempts, Color gameColor) {
    final isDark = Theme.of(context).brightness == Brightness.dark;
    final accuracy = attempts > 0 ? (score ~/ 10) / attempts * 100 : 0;
    
    return Container(
      margin: EdgeInsets.symmetric(vertical: context.h(0.5)),
      padding: EdgeInsets.symmetric(
        horizontal: context.w(2),
        vertical: context.h(1),
      ),
      decoration: BoxDecoration(
        color: isDark ? Colors.grey[800] : Colors.grey[50],
        borderRadius: BorderRadius.circular(context.sb(10)),
        border: Border.all(color: gameColor.withOpacity(0.3), width: context.sb(1)),
      ),
      child: Row(
        mainAxisAlignment: MainAxisAlignment.spaceBetween,
        children: [
          Expanded(
            child: Text(
              game,
              style: TextStyle(
                fontWeight: FontWeight.w500,
                color: gameColor,
                fontSize: context.st(14),
              ),
            ),
          ),
          Text(
            '${accuracy.toStringAsFixed(0)}%',
            style: TextStyle(
              color: accuracy >= 80 ? Colors.green :
                     accuracy >= 60 ? Colors.orange : rojo,
              fontWeight: FontWeight.bold,
              fontSize: context.st(14),
            ),
          ),
          SizedBox(width: context.w(2)),
          Text(
            '$score pts',
            style: TextStyle(
              color: gameColor,
              fontWeight: FontWeight.bold,
              fontSize: context.st(14),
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
    final rojoColor = AppThemes.getAccentColor(context, rojo);
    
    return Scaffold(
      backgroundColor: isDark ? const Color(0xFF121212) : const Color(0xFFF8F9FA),
      appBar: AppBar(
        title: Text(
          '🎮 EasyEnglish Games',
          style: TextStyle(
            fontWeight: FontWeight.bold,
            fontSize: context.st(20),
            color: Colors.white,
          ),
        ),
        backgroundColor: rojoColor,
        centerTitle: true,
        leading: IconButton(
          icon: Icon(Icons.arrow_back, color: Colors.white, size: context.si(24)),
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
            icon: Icon(Icons.leaderboard, color: Colors.white, size: context.si(24)),
            onPressed: _showStatsDialog,
            tooltip: 'Ver Estadísticas',
          ),
          IconButton(
            icon: Icon(Icons.help, color: Colors.white, size: context.si(24)),
            onPressed: _showGameInstructions,
            tooltip: 'Instrucciones',
          ),
        ],
      ),
      body: Column(
        children: [
          // Game Selection Tabs
          Container(
            decoration: BoxDecoration(
              color: isDark ? const Color(0xFF1E1E1E) : Colors.white,
              boxShadow: [
                BoxShadow(
                  color: isDark ? Colors.black26 : Colors.grey.withOpacity(0.1),
                  blurRadius: context.sb(10),
                  offset: const Offset(0, 2),
                ),
              ],
            ),
            child: Row(
              children: [
                _buildGameTab(0, 'Word\nMatch', Icons.memory),
                _buildGameTab(1, 'Spelling\nBee', Icons.spellcheck),
                _buildGameTab(2, 'Sentence\nBuilder', Icons.text_fields),
                _buildGameTab(3, 'Práctica de\nEscucha', Icons.hearing),
              ],
            ),
          ),

          // Difficulty Filter
          Container(
            padding: EdgeInsets.symmetric(
              vertical: context.h(1),
              horizontal: context.w(4),
            ),
            decoration: BoxDecoration(
              color: isDark ? const Color(0xFF1E1E1E) : Colors.white,
              boxShadow: [
                BoxShadow(
                  color: isDark ? Colors.black26 : Colors.grey.withOpacity(0.05),
                  blurRadius: context.sb(5),
                ),
              ],
            ),
            child: Row(
              mainAxisAlignment: MainAxisAlignment.spaceBetween,
              children: [
                Text(
                  'Filtrar por Dificultad:',
                  style: TextStyle(
                    fontWeight: FontWeight.w600,
                    fontSize: context.fontSize(mobile: 12, tablet: 13, desktop: 14),
                    color: textColor,
                  ),
                ),
                Row(
                  children: [
                    _buildDifficultyFilter('All', 'Todas'),
                    _buildDifficultyFilter('Easy', 'Fácil'),
                    _buildDifficultyFilter('Medium', 'Medio'),
                    _buildDifficultyFilter('Hard', 'Difícil'),
                  ],
                ),
              ],
            ),
          ),

          // Current Game
          Expanded(
            child: Container(
              color: isDark ? const Color(0xFF121212) : const Color(0xFFF8F9FA),
              child: IndexedStack(
                index: _currentGameIndex,
                children: [
                  _buildWordMatchGame(),
                  _buildSpellingGame(),
                  _buildSentenceGame(),
                  _buildListeningGame(),
                ],
              ),
            ),
          ),
        ],
      ),
    );
  }

  Widget _buildGameTab(int index, String title, IconData icon) {
    final gameColor = _getGameColor(index);
    final isDark = Theme.of(context).brightness == Brightness.dark;
    
    return Expanded(
      child: Material(
        color: Colors.transparent,
        child: InkWell(
          onTap: () {
            setState(() {
              _currentGameIndex = index;
              if (index != 0) {
                _wordMatchTimerActive = false;
                _wordMatchTimer?.cancel();
              } else {
                _wordMatchTimerActive = true;
                _startWordMatchTimer();
              }
            });
          },
          splashColor: gameColor.withOpacity(0.2),
          child: Container(
            padding: EdgeInsets.symmetric(vertical: context.h(1.2)),
            decoration: BoxDecoration(
              border: Border(
                bottom: BorderSide(
                  color: _currentGameIndex == index ? gameColor : Colors.transparent,
                  width: context.sb(3),
                ),
              ),
            ),
            child: Column(
              mainAxisAlignment: MainAxisAlignment.center,
              children: [
                Icon(
                  icon,
                  color: _currentGameIndex == index ? gameColor : 
                         (isDark ? Colors.grey[500] : Colors.grey[600]),
                  size: context.fontSize(mobile: 22, tablet: 23, desktop: 24),
                ),
                SizedBox(height: context.h(0.4)),
                Text(
                  title,
                  textAlign: TextAlign.center,
                  style: TextStyle(
                    fontSize: context.fontSize(mobile: 10, tablet: 10.5, desktop: 11),
                    fontWeight: FontWeight.w600,
                    color: _currentGameIndex == index ? gameColor : 
                           (isDark ? Colors.grey[500] : Colors.grey[600]),
                  ),
                ),
              ],
            ),
          ),
        ),
      ),
    );
  }

  Widget _buildDifficultyFilter(String difficulty, String label) {
    String currentDifficulty;
    switch (_currentGameIndex) {
      case 0: currentDifficulty = _wordMatchDifficulty; break;
      case 1: currentDifficulty = _spellingDifficulty; break;
      case 2: currentDifficulty = _sentenceDifficulty; break;
      case 3: currentDifficulty = _listeningDifficulty; break;
      default: currentDifficulty = 'All';
    }
    
    return Padding(
      padding: EdgeInsets.only(left: context.w(0.6)),
      child: Material(
        color: Colors.transparent,
        child: InkWell(
          onTap: () => _filterGamesByDifficulty(difficulty),
          borderRadius: BorderRadius.circular(context.sb(20)),
          child: Container(
            padding: EdgeInsets.symmetric(
              horizontal: context.w(2),
              vertical: context.h(0.6),
            ),
            decoration: BoxDecoration(
              color: currentDifficulty == difficulty 
                  ? _getDifficultyColor(difficulty)
                  : (Theme.of(context).brightness == Brightness.dark 
                      ? Colors.grey[800] 
                      : Colors.grey[100]),
              borderRadius: BorderRadius.circular(context.sb(20)),
              border: Border.all(
                color: currentDifficulty == difficulty 
                  ? _getDifficultyColor(difficulty).withOpacity(0.5)
                  : Colors.transparent,
                width: context.sb(1),
              ),
            ),
            child: Text(
              label,
              style: TextStyle(
                fontSize: context.fontSize(mobile: 11, tablet: 11.5, desktop: 12),
                fontWeight: FontWeight.w500,
                color: currentDifficulty == difficulty 
                    ? Colors.white
                    : (Theme.of(context).brightness == Brightness.dark
                        ? Colors.grey[400]
                        : Colors.grey[600]),
              ),
            ),
          ),
        ),
      ),
    );
  }

  Color _getDifficultyColor(String difficulty) {
    switch (difficulty) {
      case 'Easy': return Colors.green;
      case 'Medium': return Colors.orange;
      case 'Hard': return AppThemes.getAccentColor(context, rojo);
      default: return AppThemes.getAccentColor(context, azulOscuro);
    }
  }

  Widget _buildWordMatchGame() {
    if (_wordMatchQuestions.isEmpty) {
      return _buildEmptyState();
    }
    
    final isDark = Theme.of(context).brightness == Brightness.dark;
    final textColor = AppThemes.getTextColor(context);
    final azulOscuroColor = AppThemes.getAccentColor(context, azulOscuro);
    final rojoColor = AppThemes.getAccentColor(context, rojo);
    
    final currentGame = _wordMatchQuestions[_currentWordMatch];
    final gameColor = azulOscuroColor;
    
    return SingleChildScrollView(
      child: Padding(
        padding: context.padding(all: 4),
        child: Column(
          children: [
            Container(
              decoration: BoxDecoration(
                color: isDark ? const Color(0xFF2C2C2C) : Colors.white,
                borderRadius: BorderRadius.circular(context.sb(15)),
                boxShadow: [
                  BoxShadow(
                    color: isDark ? Colors.black26 : Colors.grey.withOpacity(0.1),
                    blurRadius: context.sb(10),
                    offset: const Offset(0, 2),
                  ),
                ],
                border: Border.all(color: gameColor.withOpacity(0.3), width: context.sb(1)),
              ),
              child: Padding(
                padding: context.padding(all: 4),
                child: Column(
                  children: [
                    Row(
                      mainAxisAlignment: MainAxisAlignment.spaceBetween,
                      children: [
                        Column(
                          crossAxisAlignment: CrossAxisAlignment.start,
                          children: [
                            Row(
                              children: [
                                Icon(Icons.memory, color: gameColor, size: context.si(24)),
                                SizedBox(width: context.w(1)),
                                Text(
                                  'Word Match',
                                  style: TextStyle(
                                    fontSize: context.fontSize(mobile: 16, tablet: 17, desktop: 18),
                                    fontWeight: FontWeight.bold,
                                    color: gameColor,
                                  ),
                                ),
                              ],
                            ),
                            SizedBox(height: context.h(0.8)),
                            Text(
                              'Palabra ${_currentWordMatch + 1}/${_wordMatchQuestions.length}',
                              style: TextStyle(
                                fontSize: context.fontSize(mobile: 12, tablet: 13, desktop: 14),
                                color: AppThemes.getSecondaryTextColor(context),
                              ),
                            ),
                          ],
                        ),
                        Container(
                          padding: EdgeInsets.symmetric(
                            horizontal: context.w(2),
                            vertical: context.h(0.6),
                          ),
                          decoration: BoxDecoration(
                            color: _getDifficultyColor(currentGame['difficulty'] as String).withOpacity(0.1),
                            borderRadius: BorderRadius.circular(context.sb(20)),
                            border: Border.all(
                              color: _getDifficultyColor(currentGame['difficulty'] as String).withOpacity(0.3),
                              width: context.sb(1),
                            ),
                          ),
                          child: Text(
                            currentGame['difficulty'] as String,
                            style: TextStyle(
                              fontSize: context.fontSize(mobile: 11, tablet: 11.5, desktop: 12),
                              fontWeight: FontWeight.bold,
                              color: _getDifficultyColor(currentGame['difficulty'] as String),
                            ),
                          ),
                        ),
                      ],
                    ),
                    SizedBox(height: context.h(1.5)),
                    Row(
                      mainAxisAlignment: MainAxisAlignment.spaceBetween,
                      children: [
                        Column(
                          children: [
                            Text(
                              'Puntuación',
                              style: TextStyle(
                                fontSize: context.fontSize(mobile: 11, tablet: 11.5, desktop: 12),
                                color: AppThemes.getSecondaryTextColor(context),
                              ),
                            ),
                            Text(
                              '$_wordMatchScore',
                              style: TextStyle(
                                fontSize: context.fontSize(mobile: 18, tablet: 19, desktop: 20),
                                fontWeight: FontWeight.bold,
                                color: Colors.green,
                              ),
                            ),
                          ],
                        ),
                        Column(
                          children: [
                            Text(
                              'Tiempo',
                              style: TextStyle(
                                fontSize: context.fontSize(mobile: 11, tablet: 11.5, desktop: 12),
                                color: AppThemes.getSecondaryTextColor(context),
                              ),
                            ),
                            Text(
                              '$_wordMatchTimeLeft s',
                              style: TextStyle(
                                fontSize: context.fontSize(mobile: 18, tablet: 19, desktop: 20),
                                fontWeight: FontWeight.bold,
                                color: _wordMatchTimeLeft < 10 ? rojoColor : gameColor,
                              ),
                            ),
                          ],
                        ),
                      ],
                    ),
                  ],
                ),
              ),
            ),

            SizedBox(height: context.h(2.5)),

            LinearProgressIndicator(
              value: (_currentWordMatch + 1) / _wordMatchQuestions.length,
              backgroundColor: isDark ? Colors.grey[800] : Colors.grey[200],
              color: gameColor,
              minHeight: context.sb(6),
              borderRadius: BorderRadius.circular(context.sb(3)),
            ),

            SizedBox(height: context.h(3)),

            Container(
              padding: EdgeInsets.symmetric(
                vertical: context.h(3),
                horizontal: context.w(4),
              ),
              decoration: BoxDecoration(
                color: isDark ? const Color(0xFF2C2C2C) : Colors.white,
                borderRadius: BorderRadius.circular(context.sb(15)),
                boxShadow: [
                  BoxShadow(
                    color: gameColor.withOpacity(0.1),
                    blurRadius: context.sb(10),
                  ),
                ],
                border: Border.all(color: gameColor.withOpacity(0.3), width: context.sb(1)),
              ),
              child: Column(
                children: [
                  Text(
                    currentGame['word'] as String,
                    style: TextStyle(
                      fontSize: context.fontSize(mobile: 32, tablet: 36, desktop: 40),
                      fontWeight: FontWeight.bold,
                      color: gameColor,
                    ),
                  ),
                  SizedBox(height: context.h(2)),
                  Text(
                    currentGame['image'] as String,
                    style: TextStyle(
                      fontSize: context.fontSize(mobile: 45, tablet: 50, desktop: 55),
                    ),
                  ),
                ],
              ),
            ),

            SizedBox(height: context.h(3)),

            Column(
              children: List.generate(
                (currentGame['options'] as List).length,
                (index) => Container(
                  margin: EdgeInsets.only(bottom: context.h(1.2)),
                  child: Material(
                    color: Colors.transparent,
                    child: InkWell(
                      onTap: _showResult ? null : () => _playWordMatchGame(index),
                      borderRadius: BorderRadius.circular(context.sb(12)),
                      child: Container(
                        width: double.infinity,
                        padding: EdgeInsets.symmetric(
                          vertical: context.h(1.5),
                          horizontal: context.w(4),
                        ),
                        decoration: BoxDecoration(
                          color: _getGameOptionColor(context, currentGame, index, _showResult, _selectedOption),
                          borderRadius: BorderRadius.circular(context.sb(12)),
                          border: Border.all(
                            color: _getGameBorderColor(context, currentGame, index, _showResult, _selectedOption),
                            width: context.sb(2),
                          ),
                        ),
                        child: Center(
                          child: Text(
                            currentGame['options'][index] as String,
                            style: TextStyle(
                              fontSize: context.fontSize(mobile: 16, tablet: 17, desktop: 18),
                              fontWeight: FontWeight.w500,
                              color: _getGameTextColor(context, currentGame, index, _showResult, _selectedOption),
                            ),
                          ),
                        ),
                      ),
                    ),
                  ),
                ),
              ),
            ),

            SizedBox(height: context.h(2)),

            if (_showResult)
              Container(
                padding: context.padding(all: 3),
                decoration: BoxDecoration(
                  color: _selectedOption == currentGame['correct'] 
                      ? Colors.green.withOpacity(0.1)
                      : rojoColor.withOpacity(0.1),
                  borderRadius: BorderRadius.circular(context.sb(12)),
                  border: Border.all(
                    color: _selectedOption == currentGame['correct'] 
                        ? Colors.green
                        : rojoColor,
                    width: context.sb(2),
                  ),
                ),
                child: Row(
                  mainAxisAlignment: MainAxisAlignment.center,
                  children: [
                    Icon(
                      _selectedOption == currentGame['correct'] 
                          ? Icons.check_circle
                          : Icons.error,
                      color: _selectedOption == currentGame['correct'] 
                          ? Colors.green
                          : rojoColor,
                      size: context.si(24),
                    ),
                    SizedBox(width: context.w(1.5)),
                    Expanded(
                      child: Text(
                        _selectedOption == currentGame['correct'] 
                            ? '¡Correcto! +${GameData.calculateScore(currentGame['difficulty'] as String, true, 30 - _wordMatchTimeLeft)} puntos'
                            : 'Respuesta correcta: ${currentGame['options'][currentGame['correct']]}',
                        style: TextStyle(
                          fontSize: context.fontSize(mobile: 14, tablet: 15, desktop: 16),
                          fontWeight: FontWeight.w500,
                          color: _selectedOption == currentGame['correct'] 
                              ? Colors.green
                              : rojoColor,
                        ),
                        textAlign: TextAlign.center,
                      ),
                    ),
                  ],
                ),
              ),

            SizedBox(height: context.h(2)),
          ],
        ),
      ),
    );
  }

  // Funciones auxiliares para colores de juegos
  Color _getGameOptionColor(BuildContext context, Map<String, dynamic> game, int index, bool showResult, int? selectedOption) {
    final isDark = Theme.of(context).brightness == Brightness.dark;
    
    if (!showResult) return isDark ? const Color(0xFF2C2C2C) : Colors.white;
    
    if (index == game['correct']) return Colors.green.withOpacity(isDark ? 0.3 : 0.15);
    if (index == selectedOption) return AppThemes.rojo.withOpacity(isDark ? 0.3 : 0.15);
    return isDark ? const Color(0xFF1E1E1E) : Colors.grey.shade100;
  }

  Color _getGameBorderColor(BuildContext context, Map<String, dynamic> game, int index, bool showResult, int? selectedOption) {
    final gameColor = AppThemes.getAccentColor(context, azulOscuro);
    
    if (!showResult) return gameColor.withOpacity(0.2);
    
    if (index == game['correct']) return Colors.green;
    if (index == selectedOption) return AppThemes.rojo;
    return gameColor.withOpacity(0.2);
  }

  Color _getGameTextColor(BuildContext context, Map<String, dynamic> game, int index, bool showResult, int? selectedOption) {
    final textColor = AppThemes.getTextColor(context);
    
    if (!showResult) return textColor;
    
    if (index == game['correct'] || index == selectedOption) return Colors.white;
    return Colors.grey.shade600;
  }

  Widget _buildSpellingGame() {
    final isDark = Theme.of(context).brightness == Brightness.dark;
    final textColor = AppThemes.getTextColor(context);
    final rojoColor = AppThemes.getAccentColor(context, rojo);
    
    final gameColor = rojoColor;
    
    return Padding(
      padding: context.padding(all: 4),
      child: Column(
        children: [
          Container(
            decoration: BoxDecoration(
              color: isDark ? const Color(0xFF2C2C2C) : Colors.white,
              borderRadius: BorderRadius.circular(context.sb(15)),
              boxShadow: [
                BoxShadow(
                  color: isDark ? Colors.black26 : Colors.grey.withOpacity(0.1),
                  blurRadius: context.sb(10),
                ),
              ],
              border: Border.all(color: gameColor.withOpacity(0.3), width: context.sb(1)),
            ),
            child: Padding(
              padding: context.padding(all: 4),
              child: Column(
                children: [
                  Row(
                    mainAxisAlignment: MainAxisAlignment.spaceBetween,
                    children: [
                      Row(
                        children: [
                          Icon(Icons.spellcheck, color: gameColor, size: context.si(24)),
                          SizedBox(width: context.w(1)),
                          Text(
                            'Spelling Bee',
                            style: TextStyle(
                              fontSize: context.fontSize(mobile: 16, tablet: 17, desktop: 18),
                              fontWeight: FontWeight.bold,
                              color: gameColor,
                            ),
                          ),
                        ],
                      ),
                      Column(
                        crossAxisAlignment: CrossAxisAlignment.end,
                        children: [
                          Text(
                            '$_spellingScore pts',
                            style: TextStyle(
                              fontSize: context.fontSize(mobile: 14, tablet: 15, desktop: 16),
                              fontWeight: FontWeight.bold,
                              color: Colors.green,
                            ),
                          ),
                          Text(
                            '$_spellingAttempts intentos',
                            style: TextStyle(
                              fontSize: context.fontSize(mobile: 11, tablet: 11.5, desktop: 12),
                              color: AppThemes.getSecondaryTextColor(context),
                            ),
                          ),
                        ],
                      ),
                    ],
                  ),
                  SizedBox(height: context.h(1.5)),
                  Text(
                    'Deletrea: "$_spellingHint"',
                    style: TextStyle(
                      fontSize: context.fontSize(mobile: 14, tablet: 15, desktop: 16),
                      color: AppThemes.getSecondaryTextColor(context),
                    ),
                    textAlign: TextAlign.center,
                  ),
                ],
              ),
            ),
          ),

          SizedBox(height: context.h(2)),

          Container(
            height: context.sb(60),
            margin: EdgeInsets.symmetric(horizontal: context.w(4)),
            decoration: BoxDecoration(
              color: gameColor.withOpacity(0.05),
              borderRadius: BorderRadius.circular(context.sb(12)),
              border: Border.all(color: gameColor.withOpacity(0.3), width: context.sb(1)),
            ),
            child: Center(
              child: Text(
                _selectedSpellingLetters.isEmpty 
                    ? '🔤'
                    : _selectedSpellingLetters.join(' '),
                style: TextStyle(
                  fontSize: _selectedSpellingLetters.isEmpty 
                      ? context.fontSize(mobile: 16, tablet: 17, desktop: 18)
                      : context.fontSize(mobile: 24, tablet: 26, desktop: 28),
                  fontWeight: FontWeight.bold,
                  color: gameColor,
                  letterSpacing: _selectedSpellingLetters.isEmpty ? 0 : 6,
                ),
              ),
            ),
          ),

          SizedBox(height: context.h(2)),

          Expanded(
            flex: 4,
            child: GridView.builder(
              gridDelegate: const SliverGridDelegateWithFixedCrossAxisCount(
                crossAxisCount: 4,
                crossAxisSpacing: 12,
                mainAxisSpacing: 12,
                childAspectRatio: 1.0,
              ),
              padding: EdgeInsets.symmetric(horizontal: context.w(4)),
              itemCount: _spellingLetters.length,
              itemBuilder: (context, index) {
                final isAvailable = _availableLetterIndices.contains(index);
                final letter = _spellingLetters[index];
                
                return Material(
                  color: Colors.transparent,
                  child: InkWell(
                    onTap: isAvailable ? () => _selectSpellingLetter(index) : null,
                    borderRadius: BorderRadius.circular(context.sb(15)),
                    child: Container(
                      decoration: BoxDecoration(
                        color: isAvailable 
                            ? (isDark ? const Color(0xFF2C2C2C) : Colors.white)
                            : (isDark ? Colors.grey[800] : Colors.grey.shade200),
                        borderRadius: BorderRadius.circular(context.sb(15)),
                        border: Border.all(
                          color: isAvailable ? gameColor : 
                                 (isDark ? Colors.grey[700]! : Colors.grey.shade400),
                          width: isAvailable ? context.sb(3) : context.sb(1),
                        ),
                        boxShadow: isAvailable ? [
                          BoxShadow(
                            color: gameColor.withOpacity(0.3),
                            blurRadius: context.sb(8),
                            offset: const Offset(0, 3),
                          ),
                        ] : null,
                      ),
                      child: Center(
                        child: Text(
                          letter,
                          style: TextStyle(
                            fontSize: context.fontSize(mobile: 28, tablet: 30, desktop: 32),
                            fontWeight: FontWeight.bold,
                            color: isAvailable ? gameColor : 
                                   (isDark ? Colors.grey[600] : Colors.grey.shade500),
                          ),
                        ),
                      ),
                    ),
                  ),
                );
              },
            ),
          ),

          SizedBox(height: context.h(1.5)),

          Padding(
            padding: EdgeInsets.symmetric(horizontal: context.w(4)),
            child: Row(
              mainAxisAlignment: MainAxisAlignment.spaceEvenly,
              children: [
                _buildControlButton(
                  Icons.backspace,
                  'Borrar',
                  gameColor,
                  _removeSpellingLetter,
                  _selectedSpellingLetters.isEmpty,
                ),
                _buildControlButton(
                  _spellingHintUsed ? Icons.lightbulb : Icons.lightbulb_outline,
                  _spellingHintUsed ? 'Pista Usada' : 'Pista',
                  _spellingHintUsed ? Colors.grey : azulOscuro,
                  _useSpellingHint,
                  _spellingHintUsed,
                ),
                _buildControlButton(
                  Icons.refresh,
                  'Nueva',
                  Colors.green,
                  _loadSpellingGame,
                  false,
                ),
              ],
            ),
          ),

          SizedBox(height: context.h(1.5)),

          if (_selectedSpellingLetters.isNotEmpty)
            Padding(
              padding: EdgeInsets.symmetric(horizontal: context.w(4)),
              child: SizedBox(
                width: double.infinity,
                child: ElevatedButton.icon(
                  onPressed: _checkSpellingAnswer,
                  icon: const Icon(Icons.check),
                  label: Text(
                    'Verificar Respuesta',
                    style: TextStyle(
                      fontSize: context.fontSize(mobile: 14, tablet: 15, desktop: 16),
                    ),
                  ),
                  style: ElevatedButton.styleFrom(
                    backgroundColor: gameColor,
                    padding: EdgeInsets.symmetric(vertical: context.h(1.5)),
                    shape: RoundedRectangleBorder(
                      borderRadius: BorderRadius.circular(context.sb(12)),
                    ),
                  ),
                ),
              ),
            ),

          SizedBox(height: context.h(1.5)),
        ],
      ),
    );
  }

  Widget _buildControlButton(IconData icon, String label, Color color, VoidCallback onPressed, bool disabled) {
    final isDark = Theme.of(context).brightness == Brightness.dark;
    final textColor = AppThemes.getTextColor(context);
    
    return Column(
      children: [
        Container(
          decoration: BoxDecoration(
            color: disabled 
                ? (isDark ? Colors.grey[800] : Colors.grey.shade300)
                : color,
            borderRadius: BorderRadius.circular(context.sb(12)),
            boxShadow: disabled ? null : [
              BoxShadow(
                color: color.withOpacity(0.3),
                blurRadius: context.sb(5),
                offset: const Offset(0, 2),
              ),
            ],
          ),
          child: IconButton(
            onPressed: disabled ? null : onPressed,
            icon: Icon(
              icon,
              color: disabled 
                  ? (isDark ? Colors.grey[600] : Colors.grey.shade600)
                  : Colors.white,
              size: context.si(24),
            ),
          ),
        ),
        SizedBox(height: context.h(0.5)),
        Text(
          label,
          style: TextStyle(
            fontSize: context.fontSize(mobile: 11, tablet: 11.5, desktop: 12),
            color: disabled 
                ? (isDark ? Colors.grey[600] : Colors.grey.shade500)
                : textColor,
          ),
        ),
      ],
    );
  }

  Widget _buildSentenceGame() {
    final isDark = Theme.of(context).brightness == Brightness.dark;
    final textColor = AppThemes.getTextColor(context);
    final rojoColor = AppThemes.getAccentColor(context, rojo);
    final doradoColor = AppThemes.getAccentColor(context, dorado);
    
    final gameColor = rojoColor;
    
    return Padding(
      padding: context.padding(all: 4),
      child: Column(
        children: [
          Container(
            decoration: BoxDecoration(
              color: isDark ? const Color(0xFF2C2C2C) : Colors.white,
              borderRadius: BorderRadius.circular(context.sb(15)),
              boxShadow: [
                BoxShadow(
                  color: isDark ? Colors.black26 : Colors.grey.withOpacity(0.1),
                  blurRadius: context.sb(10),
                ),
              ],
              border: Border.all(color: gameColor.withOpacity(0.3), width: context.sb(1)),
            ),
            child: Padding(
              padding: context.padding(all: 4),
              child: Column(
                children: [
                  Row(
                    mainAxisAlignment: MainAxisAlignment.spaceBetween,
                    children: [
                      Row(
                        children: [
                          Icon(Icons.text_fields, color: gameColor, size: context.si(24)),
                          SizedBox(width: context.w(1)),
                          Text(
                            'Sentence Builder',
                            style: TextStyle(
                              fontSize: context.fontSize(mobile: 16, tablet: 17, desktop: 18),
                              fontWeight: FontWeight.bold,
                              color: gameColor,
                            ),
                          ),
                        ],
                      ),
                      Column(
                        crossAxisAlignment: CrossAxisAlignment.end,
                        children: [
                          Text(
                            '$_sentenceScore pts',
                            style: TextStyle(
                              fontSize: context.fontSize(mobile: 14, tablet: 15, desktop: 16),
                              fontWeight: FontWeight.bold,
                              color: Colors.green,
                            ),
                          ),
                          Text(
                            'Racha: $_sentenceStreak',
                            style: TextStyle(
                              fontSize: context.fontSize(mobile: 11, tablet: 11.5, desktop: 12),
                              color: _sentenceStreak > 1 ? doradoColor : AppThemes.getSecondaryTextColor(context),
                              fontWeight: _sentenceStreak > 1 ? FontWeight.bold : FontWeight.normal,
                            ),
                          ),
                        ],
                      ),
                    ],
                  ),
                  SizedBox(height: context.h(1.5)),
                  Text(
                    'Pista: "$_sentenceHint"',
                    style: TextStyle(
                      fontSize: context.fontSize(mobile: 14, tablet: 15, desktop: 16),
                      color: AppThemes.getSecondaryTextColor(context),
                    ),
                    textAlign: TextAlign.center,
                  ),
                ],
              ),
            ),
          ),

          SizedBox(height: context.h(2.5)),

          Container(
            constraints: BoxConstraints(minHeight: context.sb(80)),
            margin: EdgeInsets.symmetric(horizontal: context.w(4)),
            padding: context.padding(all: 3),
            decoration: BoxDecoration(
              color: gameColor.withOpacity(0.05),
              borderRadius: BorderRadius.circular(context.sb(12)),
              border: Border.all(color: gameColor.withOpacity(0.3), width: context.sb(1)),
            ),
            child: _selectedSentenceWords.isEmpty
                ? Center(
                    child: Text(
                      'Arrastra palabras aquí para formar la oración',
                      style: TextStyle(
                        fontSize: context.fontSize(mobile: 14, tablet: 15, desktop: 16),
                        color: gameColor.withOpacity(0.7),
                        fontStyle: FontStyle.italic,
                      ),
                      textAlign: TextAlign.center,
                    ),
                  )
                : Wrap(
                    spacing: context.w(1),
                    runSpacing: context.h(0.5),
                    children: _selectedSentenceWords.map((word) {
                      return Chip(
                        label: Text(
                          word,
                          style: TextStyle(
                            fontSize: context.fontSize(mobile: 14, tablet: 15, desktop: 16),
                            fontWeight: FontWeight.w500,
                            color: Colors.white,
                          ),
                        ),
                        backgroundColor: gameColor,
                        deleteIcon: Icon(Icons.clear, size: context.si(16), color: Colors.white),
                        onDeleted: () {
                          final index = _selectedSentenceWords.indexOf(word);
                          if (index != -1) {
                            setState(() {
                              final removedWord = _selectedSentenceWords.removeAt(index);
                              _shuffledSentenceWords.add(removedWord);
                              _shuffledSentenceWords.shuffle();
                            });
                          }
                        },
                      );
                    }).toList(),
                  ),
          ),

          SizedBox(height: context.h(2.5)),

          Expanded(
            child: GridView.builder(
              gridDelegate: const SliverGridDelegateWithFixedCrossAxisCount(
                crossAxisCount: 3,
                crossAxisSpacing: 12,
                mainAxisSpacing: 12,
                childAspectRatio: 1.8,
              ),
              padding: EdgeInsets.symmetric(horizontal: context.w(4)),
              itemCount: _shuffledSentenceWords.length,
              itemBuilder: (context, index) {
                final word = _shuffledSentenceWords[index];
                return Material(
                  color: Colors.transparent,
                  child: InkWell(
                    onTap: () => _selectSentenceWord(index),
                    borderRadius: BorderRadius.circular(context.sb(12)),
                    child: Container(
                      decoration: BoxDecoration(
                        color: isDark ? const Color(0xFF2C2C2C) : Colors.white,
                        borderRadius: BorderRadius.circular(context.sb(12)),
                        border: Border.all(color: gameColor.withOpacity(0.3), width: context.sb(1)),
                        boxShadow: [
                          BoxShadow(
                            color: gameColor.withOpacity(0.1),
                            blurRadius: context.sb(5),
                            offset: const Offset(0, 2),
                          ),
                        ],
                      ),
                      child: Center(
                        child: Text(
                          word,
                          style: TextStyle(
                            fontSize: context.fontSize(mobile: 14, tablet: 15, desktop: 16),
                            fontWeight: FontWeight.w500,
                            color: gameColor,
                          ),
                        ),
                      ),
                    ),
                  ),
                );
              },
            ),
          ),

          SizedBox(height: context.h(1.5)),

          Padding(
            padding: EdgeInsets.symmetric(horizontal: context.w(4)),
            child: Row(
              mainAxisAlignment: MainAxisAlignment.spaceEvenly,
              children: [
                _buildControlButton(
                  Icons.undo,
                  'Deshacer',
                  gameColor,
                  _removeSentenceWord,
                  _selectedSentenceWords.isEmpty,
                ),
                _buildControlButton(
                  Icons.shuffle,
                  'Mezclar',
                  azulOscuro,
                  () {
                    setState(() {
                      _shuffledSentenceWords.shuffle();
                    });
                  },
                  false,
                ),
                _buildControlButton(
                  Icons.refresh,
                  'Nueva',
                  Colors.green,
                  _loadSentenceGame,
                  false,
                ),
              ],
            ),
          ),

          SizedBox(height: context.h(1.5)),

          if (_selectedSentenceWords.isNotEmpty)
            Padding(
              padding: EdgeInsets.symmetric(horizontal: context.w(4)),
              child: SizedBox(
                width: double.infinity,
                child: ElevatedButton.icon(
                  onPressed: _checkSentenceAnswer,
                  icon: const Icon(Icons.check),
                  label: Text(
                    'Verificar Oración',
                    style: TextStyle(
                      fontSize: context.fontSize(mobile: 14, tablet: 15, desktop: 16),
                    ),
                  ),
                  style: ElevatedButton.styleFrom(
                    backgroundColor: gameColor,
                    padding: EdgeInsets.symmetric(vertical: context.h(1.5)),
                    shape: RoundedRectangleBorder(
                      borderRadius: BorderRadius.circular(context.sb(12)),
                    ),
                  ),
                ),
              ),
            ),

          SizedBox(height: context.h(1.5)),
        ],
      ),
    );
  }

  Widget _buildListeningGame() {
    if (_listeningQuestions.isEmpty) {
      return _buildEmptyState();
    }
    
    final isDark = Theme.of(context).brightness == Brightness.dark;
    final textColor = AppThemes.getTextColor(context);
    final doradoColor = AppThemes.getAccentColor(context, dorado);
    final rojoColor = AppThemes.getAccentColor(context, rojo);
    
    final currentGame = _listeningQuestions[_currentListeningQuestion];
    final gameColor = doradoColor;
    
    return SingleChildScrollView(
      child: Padding(
        padding: context.padding(all: 4),
        child: Column(
          children: [
            Container(
              decoration: BoxDecoration(
                color: isDark ? const Color(0xFF2C2C2C) : Colors.white,
                borderRadius: BorderRadius.circular(context.sb(15)),
                boxShadow: [
                  BoxShadow(
                    color: isDark ? Colors.black26 : Colors.grey.withOpacity(0.1),
                    blurRadius: context.sb(10),
                  ),
                ],
                border: Border.all(color: gameColor.withOpacity(0.3), width: context.sb(1)),
              ),
              child: Padding(
                padding: context.padding(all: 4),
                child: Column(
                  children: [
                    Row(
                      mainAxisAlignment: MainAxisAlignment.spaceBetween,
                      children: [
                        Row(
                          children: [
                            Icon(Icons.hearing, color: gameColor, size: context.si(24)),
                            SizedBox(width: context.w(1)),
                            Text(
                              'Práctica de Escucha',
                              style: TextStyle(
                                fontSize: context.fontSize(mobile: 16, tablet: 17, desktop: 18),
                                fontWeight: FontWeight.bold,
                                color: gameColor,
                              ),
                            ),
                          ],
                        ),
                        Column(
                          crossAxisAlignment: CrossAxisAlignment.end,
                          children: [
                            Text(
                              '$_listeningScore pts',
                              style: TextStyle(
                                fontSize: context.fontSize(mobile: 14, tablet: 15, desktop: 16),
                                fontWeight: FontWeight.bold,
                                color: Colors.green,
                              ),
                            ),
                            Text(
                              'Pregunta ${_currentListeningQuestion + 1}/${_listeningQuestions.length}',
                              style: TextStyle(
                                fontSize: context.fontSize(mobile: 11, tablet: 11.5, desktop: 12),
                                color: AppThemes.getSecondaryTextColor(context),
                              ),
                            ),
                          ],
                        ),
                      ],
                    ),
                    SizedBox(height: context.h(1.5)),
                    Text(
                      currentGame['category'] as String,
                      style: TextStyle(
                        fontSize: context.fontSize(mobile: 12, tablet: 13, desktop: 14),
                        color: gameColor,
                        fontWeight: FontWeight.w500,
                      ),
                    ),
                  ],
                ),
              ),
            ),

            SizedBox(height: context.h(2.5)),

            LinearProgressIndicator(
              value: (_currentListeningQuestion + 1) / _listeningQuestions.length,
              backgroundColor: isDark ? Colors.grey[800] : Colors.grey[200],
              color: gameColor,
              minHeight: context.sb(6),
              borderRadius: BorderRadius.circular(context.sb(3)),
            ),

            SizedBox(height: context.h(3)),

            Container(
              padding: context.padding(all: 5),
              decoration: BoxDecoration(
                color: isDark ? const Color(0xFF2C2C2C) : Colors.white,
                borderRadius: BorderRadius.circular(context.sb(15)),
                boxShadow: [
                  BoxShadow(
                    color: gameColor.withOpacity(0.1),
                    blurRadius: context.sb(10),
                  ),
                ],
                border: Border.all(color: gameColor.withOpacity(0.3), width: context.sb(1)),
              ),
              child: Column(
                children: [
                  Text(
                    currentGame['question'] as String,
                    style: TextStyle(
                      fontSize: context.fontSize(mobile: 18, tablet: 20, desktop: 22),
                      fontWeight: FontWeight.w600,
                      color: textColor,
                    ),
                    textAlign: TextAlign.center,
                  ),
                  SizedBox(height: context.h(2)),
                  Container(
                    padding: context.padding(all: 3),
                    decoration: BoxDecoration(
                      color: gameColor.withOpacity(0.05),
                      borderRadius: BorderRadius.circular(context.sb(12)),
                      border: Border.all(color: gameColor.withOpacity(0.3), width: context.sb(1)),
                    ),
                    child: Column(
                      children: [
                        Text(
                          'Texto en inglés:',
                          style: TextStyle(
                            fontWeight: FontWeight.bold,
                            color: textColor,
                            fontSize: context.st(14),
                          ),
                        ),
                        SizedBox(height: context.h(1)),
                        Text(
                          '"${currentGame['audioText']}"',
                          style: TextStyle(
                            fontSize: context.fontSize(mobile: 16, tablet: 17, desktop: 18),
                            fontStyle: FontStyle.italic,
                            color: textColor,
                          ),
                          textAlign: TextAlign.center,
                        ),
                      ],
                    ),
                  ),
                ],
              ),
            ),

            SizedBox(height: context.h(3)),

            Column(
              children: List.generate(
                (currentGame['options'] as List).length,
                (index) => Container(
                  margin: EdgeInsets.only(bottom: context.h(1.2)),
                  child: Material(
                    color: Colors.transparent,
                    child: InkWell(
                      onTap: _showListeningResult ? null : () => _playListeningPractice(index),
                      borderRadius: BorderRadius.circular(context.sb(12)),
                      child: Container(
                        width: double.infinity,
                        padding: EdgeInsets.symmetric(
                          vertical: context.h(1.5),
                          horizontal: context.w(4),
                        ),
                        decoration: BoxDecoration(
                          color: _getListeningOptionColor(context, currentGame, index, _showListeningResult, _selectedListeningOption),
                          borderRadius: BorderRadius.circular(context.sb(12)),
                          border: Border.all(
                            color: _getListeningBorderColor(context, currentGame, index, _showListeningResult, _selectedListeningOption),
                            width: context.sb(2),
                          ),
                        ),
                        child: Center(
                          child: Text(
                            currentGame['options'][index] as String,
                            style: TextStyle(
                              fontSize: context.fontSize(mobile: 16, tablet: 17, desktop: 18),
                              fontWeight: FontWeight.w500,
                              color: _getListeningTextColor(context, currentGame, index, _showListeningResult, _selectedListeningOption),
                            ),
                          ),
                        ),
                      ),
                    ),
                  ),
                ),
              ),
            ),

            SizedBox(height: context.h(2)),

            if (_showListeningResult)
              Container(
                padding: context.padding(all: 3),
                decoration: BoxDecoration(
                  color: _selectedListeningOption == currentGame['correct'] 
                      ? Colors.green.withOpacity(0.1)
                      : rojoColor.withOpacity(0.1),
                  borderRadius: BorderRadius.circular(context.sb(12)),
                  border: Border.all(
                    color: _selectedListeningOption == currentGame['correct'] 
                        ? Colors.green
                        : rojoColor,
                    width: context.sb(2),
                  ),
                ),
                child: Row(
                  mainAxisAlignment: MainAxisAlignment.center,
                  children: [
                    Icon(
                      _selectedListeningOption == currentGame['correct'] 
                          ? Icons.check_circle
                          : Icons.error,
                      color: _selectedListeningOption == currentGame['correct'] 
                          ? Colors.green
                          : rojoColor,
                      size: context.si(24),
                    ),
                    SizedBox(width: context.w(1.5)),
                    Expanded(
                      child: Text(
                        _selectedListeningOption == currentGame['correct'] 
                            ? '¡Correcto! +${GameData.calculateScore(currentGame['difficulty'] as String, true, 5)} puntos'
                            : 'Respuesta correcta: ${currentGame['options'][currentGame['correct']]}',
                        style: TextStyle(
                          fontSize: context.fontSize(mobile: 14, tablet: 15, desktop: 16),
                          fontWeight: FontWeight.w500,
                          color: _selectedListeningOption == currentGame['correct'] 
                              ? Colors.green
                              : rojoColor,
                        ),
                        textAlign: TextAlign.center,
                      ),
                    ),
                  ],
                ),
              ),

            SizedBox(height: context.h(2)),
          ],
        ),
      ),
    );
  }

  Color _getListeningOptionColor(BuildContext context, Map<String, dynamic> game, int index, bool showResult, int? selectedOption) {
    final isDark = Theme.of(context).brightness == Brightness.dark;
    
    if (!showResult) return isDark ? const Color(0xFF2C2C2C) : Colors.white;
    
    if (index == game['correct']) return Colors.green.withOpacity(isDark ? 0.3 : 0.15);
    if (index == selectedOption) return AppThemes.rojo.withOpacity(isDark ? 0.3 : 0.15);
    return isDark ? const Color(0xFF1E1E1E) : Colors.grey.shade100;
  }

  Color _getListeningBorderColor(BuildContext context, Map<String, dynamic> game, int index, bool showResult, int? selectedOption) {
    final doradoColor = AppThemes.getAccentColor(context, dorado);
    
    if (!showResult) return doradoColor.withOpacity(0.2);
    
    if (index == game['correct']) return Colors.green;
    if (index == selectedOption) return AppThemes.rojo;
    return doradoColor.withOpacity(0.2);
  }

  Color _getListeningTextColor(BuildContext context, Map<String, dynamic> game, int index, bool showResult, int? selectedOption) {
    final textColor = AppThemes.getTextColor(context);
    
    if (!showResult) return textColor;
    
    if (index == game['correct'] || index == selectedOption) return Colors.white;
    return Colors.grey.shade600;
  }

  Widget _buildEmptyState() {
    final isDark = Theme.of(context).brightness == Brightness.dark;
    final textColor = AppThemes.getTextColor(context);
    final rojoColor = AppThemes.getAccentColor(context, rojo);
    
    return Center(
      child: Padding(
        padding: context.padding(all: 8),
        child: Column(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            Icon(
              Icons.search_off,
              size: context.fontSize(mobile: 50, tablet: 60, desktop: 70),
              color: isDark ? Colors.grey[600] : Colors.grey.shade400,
            ),
            SizedBox(height: context.h(2)),
            Text(
              'No hay preguntas disponibles',
              style: TextStyle(
                fontSize: context.fontSize(mobile: 16, tablet: 17, desktop: 18),
                fontWeight: FontWeight.w600,
                color: isDark ? Colors.grey[400] : Colors.grey,
              ),
            ),
            SizedBox(height: context.h(1)),
            Text(
              'Prueba cambiando el filtro de dificultad',
              style: TextStyle(
                fontSize: context.fontSize(mobile: 13, tablet: 14, desktop: 15),
                color: isDark ? Colors.grey[500] : Colors.grey.shade500,
              ),
              textAlign: TextAlign.center,
            ),
            SizedBox(height: context.h(3)),
            ElevatedButton.icon(
              onPressed: () => _filterGamesByDifficulty('All'),
              icon: const Icon(Icons.refresh),
              label: Text(
                'Cargar Todas las Preguntas',
                style: TextStyle(
                  fontSize: context.fontSize(mobile: 14, tablet: 15, desktop: 16),
                ),
              ),
              style: ElevatedButton.styleFrom(
                backgroundColor: rojoColor,
                padding: EdgeInsets.symmetric(
                  horizontal: context.w(6),
                  vertical: context.h(1.5),
                ),
                shape: RoundedRectangleBorder(
                  borderRadius: BorderRadius.circular(context.sb(12)),
                ),
              ),
            ),
          ],
        ),
      ),
    );
  }
}