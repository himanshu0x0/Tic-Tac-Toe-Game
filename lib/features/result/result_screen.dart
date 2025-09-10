import 'package:flutter/material.dart';
import 'package:go_router/go_router.dart';
import 'package:confetti/confetti.dart';
import '../../core/app_text_styles.dart';
import '../../core/app_colors.dart';
import '../../widgets/custom_button.dart';

class ResultScreen extends StatefulWidget {
  final String result; // e.g. "Player X Wins!" or "It's a Draw!"

  const ResultScreen({super.key, required this.result});

  @override
  State<ResultScreen> createState() => _ResultScreenState();
}

class _ResultScreenState extends State<ResultScreen> {
  late ConfettiController _confettiController;

  @override
  void initState() {
    super.initState();
    _confettiController =
        ConfettiController(duration: const Duration(seconds: 3));
    _confettiController.play(); // start confetti when screen opens
  }

  @override
  void dispose() {
    _confettiController.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Colors.black87,
      body: Stack(
        children: [
          // Confetti
          Align(
            alignment: Alignment.topCenter,
            child: ConfettiWidget(
              confettiController: _confettiController,
              blastDirectionality: BlastDirectionality.explosive,
              shouldLoop: false,
              colors: const [
                Colors.purple,
                Colors.amber,
                Colors.red,
                Colors.blue,
                Colors.green,
              ],
            ),
          ),

          // Main Content
          Center(
            child: Column(
              mainAxisAlignment: MainAxisAlignment.center,
              children: [
                // Winner/Draw text with animation
                TweenAnimationBuilder<double>(
                  tween: Tween(begin: 0.5, end: 1.0),
                  duration: const Duration(milliseconds: 600),
                  curve: Curves.elasticOut,
                  builder: (context, scale, child) {
                    return Transform.scale(
                      scale: scale,
                      child: Text(
                        widget.result,
                        textAlign: TextAlign.center,
                        style: AppTextStyles.gameTitle.copyWith(
                          fontSize: 28,
                          color: AppColors.accent,
                          shadows: [
                            const Shadow(
                              color: Colors.purpleAccent,
                              blurRadius: 30,
                              offset: Offset(0, 0),
                            ),
                          ],
                        ),
                      ),
                    );
                  },
                ),
                const SizedBox(height: 50),

                // ✅ Play Again button using CustomButton
                CustomButton(
                  text: "Play Again",
                  icon: Icons.replay,
                  color: AppColors.accent,
                  onPressed: () => context.go('/game'),
                ),

                const SizedBox(height: 20),

                // Back to Home button (keep as text button)
                TextButton(
                  onPressed: () => context.go('/'),
                  child: Text(
                    "Back to Home",
                    style: AppTextStyles.body.copyWith(
                      color: Colors.white70,
                    ),
                  ),
                ),
              ],
            ),
          ),
        ],
      ),
    );
  }
}
