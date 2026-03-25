import 'package:flutter/material.dart';
import 'package:flutter_animate/flutter_animate.dart';
import 'package:in_app_review/in_app_review.dart';
import 'package:provider/provider.dart';
import '../providers/game_provider.dart';
import 'game_screen.dart';
import 'settings_screen.dart';

class HomeScreen extends StatefulWidget {
  const HomeScreen({super.key});

  @override
  State<HomeScreen> createState() => _HomeScreenState();
}

class _HomeScreenState extends State<HomeScreen> {
  @override
  void initState() {
    super.initState();
    WidgetsBinding.instance.addPostFrameCallback((_) => _maybeRequestReview());
  }

  Future<void> _maybeRequestReview() async {
    final provider = context.read<GameProvider>();
    if (provider.sessionCount >= 3) {
      final inAppReview = InAppReview.instance;
      if (await inAppReview.isAvailable()) {
        await inAppReview.requestReview();
      }
    }
  }

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);
    final highScore = context.watch<GameProvider>().highScore;

    return Scaffold(
      appBar: AppBar(
        title: const Text('Tap the Color'),
        actions: [
          IconButton(
            icon: const Icon(Icons.settings),
            onPressed: () => Navigator.push(
                context, MaterialPageRoute(builder: (_) => const SettingsScreen())),
          ),
        ],
      ),
      body: SafeArea(
        child: Center(
          child: Padding(
            padding: const EdgeInsets.all(24),
            child: Column(
              mainAxisAlignment: MainAxisAlignment.center,
              children: [
                // Demo of the Stroop effect
                Text(
                  'BLUE',
                  style: theme.textTheme.displayMedium?.copyWith(
                    color: const Color(0xFFE53935), // RED ink
                    fontWeight: FontWeight.bold,
                    letterSpacing: 4,
                  ),
                ).animate().fadeIn(duration: 800.ms).scale(),

                const SizedBox(height: 8),
                Text('Tap the INK color, not the word!',
                    style: theme.textTheme.bodyLarge,
                    textAlign: TextAlign.center)
                    .animate().fadeIn(delay: 400.ms),

                const SizedBox(height: 32),
                if (highScore > 0)
                  Card(
                    child: Padding(
                      padding: const EdgeInsets.symmetric(
                          horizontal: 24, vertical: 12),
                      child: Row(
                        mainAxisSize: MainAxisSize.min,
                        children: [
                          const Icon(Icons.emoji_events, color: Colors.amber),
                          const SizedBox(width: 8),
                          Text('Best: $highScore',
                              style: theme.textTheme.titleMedium),
                        ],
                      ),
                    ),
                  ).animate().fadeIn(delay: 500.ms),

                const SizedBox(height: 40),

                SizedBox(
                  width: double.infinity,
                  height: 56,
                  child: FilledButton.icon(
                    onPressed: () => Navigator.push(
                        context,
                        MaterialPageRoute(builder: (_) => const GameScreen())),
                    icon: const Icon(Icons.play_arrow),
                    label: const Text('Play', style: TextStyle(fontSize: 18)),
                  ),
                ).animate().fadeIn(delay: 600.ms).slideY(begin: 0.3),
              ],
            ),
          ),
        ),
      ),
    );
  }
}
