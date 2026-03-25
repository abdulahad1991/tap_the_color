import 'dart:math';
import 'package:flutter/material.dart';
import 'package:shared_preferences/shared_preferences.dart';

enum GameState { idle, playing, lost }

class ColorWord {
  final String word;
  final Color inkColor;
  final String correctColorName;

  const ColorWord({
    required this.word,
    required this.inkColor,
    required this.correctColorName,
  });
}

class GameProvider extends ChangeNotifier {
  static const String _highScoreKey = 'ttc_high_score';
  static const String _sessionCountKey = 'ttc_session_count';

  // All available colors with names
  static const Map<String, Color> _colorMap = {
    'RED': Color(0xFFE53935),
    'BLUE': Color(0xFF1E88E5),
    'GREEN': Color(0xFF43A047),
    'YELLOW': Color(0xFFFDD835),
    'PURPLE': Color(0xFF8E24AA),
    'ORANGE': Color(0xFFFB8C00),
    'PINK': Color(0xFFE91E63),
    'CYAN': Color(0xFF00ACC1),
  };

  GameState _state = GameState.idle;
  ColorWord? _current;
  int _score = 0;
  int _highScore = 0;
  int _sessionCount = 0;
  int _timeLeft = 3000; // milliseconds per round, decreases
  bool _isCorrect = false;
  bool _showFeedback = false;

  GameState get state => _state;
  ColorWord? get current => _current;
  int get score => _score;
  int get highScore => _highScore;
  int get sessionCount => _sessionCount;
  int get timeLeft => _timeLeft;
  bool get showFeedback => _showFeedback;
  bool get isCorrect => _isCorrect;

  List<String> get colorNames => _colorMap.keys.toList();

  GameProvider() {
    _loadPrefs();
  }

  Future<void> _loadPrefs() async {
    final prefs = await SharedPreferences.getInstance();
    _highScore = prefs.getInt(_highScoreKey) ?? 0;
    _sessionCount = prefs.getInt(_sessionCountKey) ?? 0;
    notifyListeners();
  }

  Future<void> _savePrefs() async {
    final prefs = await SharedPreferences.getInstance();
    await prefs.setInt(_highScoreKey, _highScore);
    await prefs.setInt(_sessionCountKey, _sessionCount);
  }

  void startGame() {
    _score = 0;
    _state = GameState.playing;
    _timeLeft = 3000;
    _sessionCount++;
    _savePrefs();
    _nextRound();
    notifyListeners();
  }

  void _nextRound() {
    final random = Random();
    final names = _colorMap.keys.toList();

    // Word text: any color name
    final wordName = names[random.nextInt(names.length)];
    // Ink color: different color
    String inkName;
    do {
      inkName = names[random.nextInt(names.length)];
    } while (inkName == wordName);

    _current = ColorWord(
      word: wordName,
      inkColor: _colorMap[inkName]!,
      correctColorName: inkName,
    );
    _showFeedback = false;
    notifyListeners();
  }

  void tapColor(String colorName) {
    if (_state != GameState.playing || _current == null) return;
    if (_showFeedback) return;

    _isCorrect = colorName == _current!.correctColorName;
    _showFeedback = true;

    if (_isCorrect) {
      _score++;
      if (_score > _highScore) {
        _highScore = _score;
        _savePrefs();
      }
      // Speed up slightly each correct answer (min 800ms)
      _timeLeft = max(800, _timeLeft - 100);
      Future.delayed(const Duration(milliseconds: 400), () {
        if (_state == GameState.playing) _nextRound();
      });
    } else {
      _state = GameState.lost;
    }
    notifyListeners();
  }

  void timeOut() {
    if (_state == GameState.playing) {
      _state = GameState.lost;
      notifyListeners();
    }
  }
}
