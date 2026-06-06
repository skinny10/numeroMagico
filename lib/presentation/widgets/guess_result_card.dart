import 'package:flutter/material.dart';
import '../../core/theme/app_theme.dart';
import '../../core/constants/app_strings.dart';
import '../../domain/entities/game_state.dart';

class GuessResultCard extends StatelessWidget {
  final int? lastGuess;
  final GuessResult result;
  final bool isGuessing;

  const GuessResultCard({
    super.key,
    required this.lastGuess,
    required this.result,
    required this.isGuessing,
  });

  @override
  Widget build(BuildContext context) {
    return Card(
      child: Padding(
        padding: const EdgeInsets.symmetric(horizontal: 24, vertical: 28),
        child: Column(
          children: [
            Text(
              AppStrings.myGuessIs,
              style: const TextStyle(
                fontSize: 14,
                color: AppColors.textSecondary,
                fontWeight: FontWeight.w500,
              ),
            ),
            const SizedBox(height: 12),

            // Número con transición animada
            AnimatedSwitcher(
              duration: const Duration(milliseconds: 400),
              transitionBuilder: (child, animation) => ScaleTransition(
                scale: animation,
                child: child,
              ),
              child: isGuessing
                  ? const SizedBox(
                      key: ValueKey('loader'),
                      width: 48,
                      height: 48,
                      child: CircularProgressIndicator(
                        color: AppColors.primary,
                        strokeWidth: 3,
                      ),
                    )
                  : Text(
                      key: ValueKey(lastGuess),
                      lastGuess != null ? '$lastGuess' : '?',
                      style: const TextStyle(
                        fontSize: 72,
                        fontWeight: FontWeight.w800,
                        color: AppColors.primary,
                        height: 1,
                      ),
                    ),
            ),

            const SizedBox(height: 16),

            // Mensaje de resultado
            AnimatedSwitcher(
              duration: const Duration(milliseconds: 300),
              child: Text(
                key: ValueKey(result),
                _resultMessage(result),
                style: TextStyle(
                  fontSize: 15,
                  fontWeight: FontWeight.w600,
                  color: _resultColor(result),
                ),
                textAlign: TextAlign.center,
              ),
            ),
          ],
        ),
      ),
    );
  }

  String _resultMessage(GuessResult result) => switch (result) {
        GuessResult.tooLow     => AppStrings.tooLow,
        GuessResult.tooHigh    => AppStrings.tooHigh,
        GuessResult.correct    => AppStrings.correct,
        GuessResult.notStarted => '¿Listo para empezar?',
      };

  Color _resultColor(GuessResult result) => switch (result) {
        GuessResult.tooLow     => AppColors.warning,
        GuessResult.tooHigh    => AppColors.warning,
        GuessResult.correct    => AppColors.success,
        GuessResult.notStarted => AppColors.textHint,
      };
}