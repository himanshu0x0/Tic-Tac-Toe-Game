import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:go_router/go_router.dart';

import '../../core/app_text_styles.dart';
import '../../core/app_colors.dart';
import '../../widgets/custom_button.dart';

class HomeScreen extends ConsumerWidget {
  const HomeScreen({super.key});

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    return Scaffold(
      backgroundColor: Colors.black87,
      body: Center(
        child: Padding(
          padding: const EdgeInsets.symmetric(horizontal: 32.0),
          child: Column(
            mainAxisSize: MainAxisSize.min,
            children: [
              Text(
                "Tic Tac Toe",
                style: AppTextStyles.gameTitle.copyWith(fontSize: 32),
                textAlign: TextAlign.center,
              ),
              const SizedBox(height: 50),

              // Quick Play Button
              CustomButton(
                text: "Quick Play",
                icon: Icons.play_arrow,
                color: AppColors.primary,
                onPressed: () {
                  // Quick Play: starts game immediately
                  context.push('/game', extra: {'mode': 'quick', 'passAndPlay': false});
                },
              ),
              const SizedBox(height: 20),

              // ✅ Play with Friends Button (Pass & Play)
              CustomButton(
                text: "Play with Friend (Pass & Play)",
                icon: Icons.group,
                color: Colors.purpleAccent,
                onPressed: () => context.push('/player-names'),
              ),
            ],
          ),
        ),
      ),
    );
  }
}
