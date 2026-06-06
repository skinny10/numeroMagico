import 'package:flutter/material.dart';
import '../../core/theme/app_theme.dart';
import '../../domain/entities/game_state.dart';

class AttemptsIndicator extends StatelessWidget {
  final int attemptsLeft;

  const AttemptsIndicator({super.key, required this.attemptsLeft});

  @override
  Widget build(BuildContext context) {
    final used = GameState.maxAttempts - attemptsLeft;

    return Row(
      mainAxisAlignment: MainAxisAlignment.center,
      children: List.generate(GameState.maxAttempts, (index) {
        final isUsed = index < used;
        return Padding(
          padding: const EdgeInsets.symmetric(horizontal: 4),
          child: AnimatedContainer(
            duration: const Duration(milliseconds: 300),
            width: 14,
            height: 14,
            decoration: BoxDecoration(
              shape: BoxShape.circle,
              color: isUsed ? AppColors.primary : AppColors.primaryPastel,
              border: Border.all(
                color: isUsed ? AppColors.primary : AppColors.primaryLight,
                width: 1.5,
              ),
            ),
          ),
        );
      }),
    );
  }
}