import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:go_router/go_router.dart';

import '../../core/app_text_styles.dart';
import '../../core/app_colors.dart';
import '../../providers/game_provider.dart';
import '../../widgets/custom_button.dart';

class PlayerNameScreen extends ConsumerStatefulWidget {
  const PlayerNameScreen({super.key});

  @override
  ConsumerState<PlayerNameScreen> createState() => _PlayerNameScreenState();
}

class _PlayerNameScreenState extends ConsumerState<PlayerNameScreen> {
  final TextEditingController _player1Controller = TextEditingController();
  final TextEditingController _player2Controller = TextEditingController();

  @override
  void dispose() {
    _player1Controller.dispose();
    _player2Controller.dispose();
    super.dispose();
  }

  void _startGame() {
    final player1 = _player1Controller.text.trim().isEmpty
        ? "Player 1"
        : _player1Controller.text.trim();
    final player2 = _player2Controller.text.trim().isEmpty
        ? "Player 2"
        : _player2Controller.text.trim();

    // Save names in provider
    ref.read(gameProvider.notifier).setPlayerNames(
          playerX: player1,
          playerO: player2,
        );

    // Navigate to Game Screen with passAndPlay = true
    context.push('/game', extra: {'mode': 'local', 'passAndPlay': true});
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Colors.black87,
      body: Center(
        child: Padding(
          padding: const EdgeInsets.symmetric(horizontal: 32.0),
          child: Column(
            mainAxisSize: MainAxisSize.min,
            children: [
              Text("Enter Player Names", style: AppTextStyles.gameTitle.copyWith(fontSize: 28)),
              const SizedBox(height: 30),

              // Player 1
              TextField(
                controller: _player1Controller,
                style: AppTextStyles.body.copyWith(color: Colors.white),
                decoration: InputDecoration(
                  labelText: "Player 1 Name",
                  labelStyle: AppTextStyles.body.copyWith(color: Colors.white70),
                  filled: true,
                  fillColor: Colors.white12,
                  enabledBorder: OutlineInputBorder(
                    borderRadius: BorderRadius.circular(12),
                    borderSide: const BorderSide(color: Colors.white38),
                  ),
                  focusedBorder: OutlineInputBorder(
                    borderRadius: BorderRadius.circular(12),
                    borderSide: const BorderSide(color: AppColors.accent),
                  ),
                ),
              ),
              const SizedBox(height: 16),

              // Player 2
              TextField(
                controller: _player2Controller,
                style: AppTextStyles.body.copyWith(color: Colors.white),
                decoration: InputDecoration(
                  labelText: "Player 2 Name",
                  labelStyle: AppTextStyles.body.copyWith(color: Colors.white70),
                  filled: true,
                  fillColor: Colors.white12,
                  enabledBorder: OutlineInputBorder(
                    borderRadius: BorderRadius.circular(12),
                    borderSide: const BorderSide(color: Colors.white38),
                  ),
                  focusedBorder: OutlineInputBorder(
                    borderRadius: BorderRadius.circular(12),
                    borderSide: const BorderSide(color: AppColors.accent),
                  ),
                ),
              ),
              const SizedBox(height: 30),

              // Start Game Button
              CustomButton(
                text: "Start Game",
                icon: Icons.play_arrow,
                color: AppColors.accent,
                onPressed: _startGame,
              ),
            ],
          ),
        ),
      ),
    );
  }
}
