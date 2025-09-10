import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:go_router/go_router.dart';

import '../../core/app_text_styles.dart';
import '../../core/app_colors.dart';
import '../../providers/game_provider.dart';
import '../../widgets/custom_button.dart';

class GameScreen extends ConsumerStatefulWidget {
  final String mode; // 'local' or 'quick'
  final bool passAndPlay; // true = show pass overlay between moves

  const GameScreen({
    super.key,
    this.mode = 'local',
    this.passAndPlay = true,
  });

  @override
  ConsumerState<GameScreen> createState() => _GameScreenState();
}

class _GameScreenState extends ConsumerState<GameScreen> {
  bool _showPassOverlay = false;
  String _overlayText = '';

  void _onCellTap(int index) {
    final gameNotifier = ref.read(gameProvider.notifier);
    gameNotifier.makeMove(index);

    final winner = ref.read(gameProvider).winner;
    if (winner != null) {
      WidgetsBinding.instance.addPostFrameCallback((_) {
        context.go('/result', extra: winner);
        gameNotifier.resetGame();
      });
      return;
    }

    // Pass & Play overlay
    if (widget.passAndPlay) {
      final currentPlayer =
          ref.read(gameProvider).currentPlayer == "X"
              ? ref.read(gameProvider).playerXName
              : ref.read(gameProvider).playerOName;

      setState(() {
        _showPassOverlay = true;
        _overlayText = "Pass to $currentPlayer";
      });
    }
  }

  void _onContinueAfterPass() {
    setState(() {
      _showPassOverlay = false;
    });
  }

  @override
  Widget build(BuildContext context) {
    final game = ref.watch(gameProvider); // used for display
    final gameNotifier = ref.read(gameProvider.notifier);

    return Scaffold(
      backgroundColor: Colors.black87,
      appBar: AppBar(
        title: Text(
          "Tic Tac Toe • ${widget.mode.toUpperCase()}",
          style: AppTextStyles.gameTitle.copyWith(fontSize: 18),
        ),
        centerTitle: true,
      ),
      body: Stack(
        children: [
          Column(
            mainAxisAlignment: MainAxisAlignment.center,
            children: [
              // Current Turn
              Text(
                "Turn: ${game.currentPlayer == "X" ? game.playerXName : game.playerOName}",
                style: AppTextStyles.body.copyWith(
                  fontSize: 20,
                  color: AppColors.accent,
                ),
              ),
              const SizedBox(height: 16),

              // Game Board
              IgnorePointer(
                ignoring: _showPassOverlay,
                child: GridView.builder(
                  shrinkWrap: true,
                  padding: const EdgeInsets.all(20),
                  gridDelegate: const SliverGridDelegateWithFixedCrossAxisCount(
                    crossAxisCount: 3,
                    crossAxisSpacing: 12,
                    mainAxisSpacing: 12,
                  ),
                  itemCount: 9,
                  itemBuilder: (context, index) {
                    final cell = game.board[index];
                    return GestureDetector(
                      onTap: () => _onCellTap(index),
                      child: AnimatedContainer(
                        duration: const Duration(milliseconds: 200),
                        decoration: BoxDecoration(
                          borderRadius: BorderRadius.circular(12),
                          gradient: LinearGradient(
                            colors: cell == ""
                                ? [Colors.grey.shade900, Colors.grey.shade800]
                                : [Colors.purpleAccent, Colors.deepPurple],
                          ),
                          boxShadow: [
                            if (cell != "")
                              BoxShadow(
                                color: cell == "X"
                                    ? Colors.blueAccent.withOpacity(0.6)
                                    : Colors.redAccent.withOpacity(0.6),
                                blurRadius: 20,
                                spreadRadius: 2,
                              ),
                          ],
                        ),
                        child: Center(
                          child: Text(
                            cell,
                            style: AppTextStyles.button.copyWith(
                              fontSize: 36,
                              color: cell == "X"
                                  ? Colors.blueAccent
                                  : Colors.redAccent,
                            ),
                          ),
                        ),
                      ),
                    );
                  },
                ),
              ),
              const SizedBox(height: 24),

              // Reset Button
              CustomButton(
                text: "Reset Game",
                icon: Icons.refresh,
                color: Colors.grey.shade700,
                onPressed: () => gameNotifier.resetGame(),
              ),
            ],
          ),

          // Pass Overlay
          if (_showPassOverlay)
            Positioned.fill(
              child: Container(
                color: Colors.black.withOpacity(0.85),
                child: Center(
                  child: Padding(
                    padding: const EdgeInsets.symmetric(horizontal: 32.0),
                    child: Column(
                      mainAxisSize: MainAxisSize.min,
                      children: [
                        Text(
                          _overlayText,
                          style: AppTextStyles.gameTitle.copyWith(
                            fontSize: 24,
                            color: AppColors.accent,
                          ),
                          textAlign: TextAlign.center,
                        ),
                        const SizedBox(height: 18),
                        Text(
                          'Hand the device to the next player and tap continue when ready.',
                          style: AppTextStyles.body.copyWith(
                            fontSize: 14,
                            color: Colors.white70,
                          ),
                          textAlign: TextAlign.center,
                        ),
                        const SizedBox(height: 24),
                        CustomButton(
                          text: "Continue",
                          icon: Icons.play_arrow,
                          color: AppColors.primary,
                          onPressed: _onContinueAfterPass,
                        ),
                      ],
                    ),
                  ),
                ),
              ),
            ),
        ],
      ),
    );
  }
}
