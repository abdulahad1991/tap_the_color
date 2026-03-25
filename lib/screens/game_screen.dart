import 'dart:async';
import 'package:flutter/material.dart';
import 'package:flutter_animate/flutter_animate.dart';
import 'package:provider/provider.dart';
import '../providers/game_provider.dart';
import '../services/ad_service.dart';
import '../widgets/banner_ad_widget.dart';

class GameScreen extends StatefulWidget {
  const GameScreen({super.key});

  @override
  State<GameScreen> createState() => _GameScreenState();
}

class _GameScreenState extends State<GameScreen> {
  Timer? _timer;
  int _elapsed = 0;

  @override
  void initState() {
    super.initState();
    WidgetsBinding.instance.addPostFrameCallback((_) {
      context.read<GameProvider>().startGame();
      _startTimer();
    });
  }

  void _startTimer() {
    _timer?.cancel();
    _elapsed = 0;
    _timer = Timer.periodic(const Duration(milliseconds: 100), (_) {
      final provider = context.read<GameProvider>();
      if (provider.state != GameState.playing) {
        _timer?.cancel();
        return;
      }
      _elapsed += 100;
      if (_elapsed >= provider.timeLeft) {
        provider.timeOut();
        _timer?.cancel();
        _showGameOver();
      }
      setState(() {});
    });
  }

  void _showGameOver() {
    final provider = context.read<GameProvider>();
    context.read<AdService>().showInterstitial();

    showDialog(
      context: context,
      barrierDismissible: false,
      builder: (_) => AlertDialog(
        title: const Text('Game Over!'),
        content: Column(
          mainAxisSize: MainAxisSize.min,
          children: [
            Text('Score: ${provider.score}',
                style: const TextStyle(fontSize: 22, fontWeight: FontWeight.bold)),
            const SizedBox(height: 4),
            Text('Best: ${provider.highScore}',
                style: const TextStyle(color: Colors.amber)),
          ],
        ),
        actions: [
          TextButton(
            onPressed: () {
              Navigator.pop(context);
              Navigator.pop(context);
            },
            child: const Text('Menu'),
          ),
          FilledButton(
            onPressed: () {
              Navigator.pop(context);
              provider.startGame();
              _startTimer();
            },
            child: const Text('Play Again'),
          ),
        ],
      ),
    );
  }

  @override
  void dispose() {
    _timer?.cancel();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);
    final provider = context.watch<GameProvider>();
    final current = provider.current;

    if (provider.state == GameState.lost && _timer?.isActive == false) {
      WidgetsBinding.instance.addPostFrameCallback((_) => _showGameOver());
    }

    // Progress of current round timer
    final progress = current != null
        ? 1.0 - (_elapsed / provider.timeLeft).clamp(0.0, 1.0)
        : 1.0;

    return Scaffold(
      appBar: AppBar(
        title: Text('Score: ${provider.score}'),
        actions: [
          Padding(
            padding: const EdgeInsets.only(right: 16),
            child: Center(
              child: Row(
                children: [
                  const Icon(Icons.emoji_events, color: Colors.amber, size: 20),
                  const SizedBox(width: 4),
                  Text('${provider.highScore}',
                      style: theme.textTheme.titleMedium),
                ],
              ),
            ),
          ),
        ],
      ),
      body: Column(
        children: [
          Expanded(
            child: SafeArea(
              bottom: false,
              child: Padding(
                padding: const EdgeInsets.all(24),
                child: Column(
                  mainAxisAlignment: MainAxisAlignment.center,
                  children: [
                    // Timer bar
                    LinearProgressIndicator(
                      value: progress,
                      color: progress < 0.3 ? Colors.red : theme.colorScheme.primary,
                      backgroundColor: theme.colorScheme.surfaceContainerHighest,
                      minHeight: 8,
                    ),

                    const SizedBox(height: 48),

                    // The word in ink color
                    if (current != null)
                      Text(
                        current.word,
                        style: theme.textTheme.displayLarge?.copyWith(
                          color: current.inkColor,
                          fontWeight: FontWeight.bold,
                          letterSpacing: 4,
                        ),
                      )
                          .animate(key: ValueKey(current.word))
                          .fadeIn(duration: 200.ms)
                          .scale(begin: const Offset(0.8, 0.8)),

                    const SizedBox(height: 12),
                    Text('Tap the ink color',
                        style: theme.textTheme.bodyLarge?.copyWith(
                            color: theme.colorScheme.onSurfaceVariant)),

                    const SizedBox(height: 48),

                    // Color buttons — 4 per row
                    Wrap(
                      spacing: 12,
                      runSpacing: 12,
                      alignment: WrapAlignment.center,
                      children: provider.colorNames.map((name) {
                        return SizedBox(
                          width: 80,
                          height: 80,
                          child: ElevatedButton(
                            style: ElevatedButton.styleFrom(
                              backgroundColor: _colorForName(name),
                              foregroundColor: Colors.white,
                              shape: RoundedRectangleBorder(
                                  borderRadius: BorderRadius.circular(16)),
                              padding: EdgeInsets.zero,
                            ),
                            onPressed: () => provider.tapColor(name),
                            child: Text(name,
                                style: const TextStyle(
                                    fontSize: 11,
                                    fontWeight: FontWeight.bold)),
                          ),
                        );
                      }).toList(),
                    ),
                  ],
                ),
              ),
            ),
          ),
          const SizedBox(height: 32),
          const BannerAdWidget(),
        ],
      ),
    );
  }

  Color _colorForName(String name) {
    const map = {
      'RED': Color(0xFFE53935),
      'BLUE': Color(0xFF1E88E5),
      'GREEN': Color(0xFF43A047),
      'YELLOW': Color(0xFFFDD835),
      'PURPLE': Color(0xFF8E24AA),
      'ORANGE': Color(0xFFFB8C00),
      'PINK': Color(0xFFE91E63),
      'CYAN': Color(0xFF00ACC1),
    };
    return map[name] ?? Colors.grey;
  }
}
