import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:provider/provider.dart';

import '../../core/theme/app_theme.dart';
import '../../core/constants/app_strings.dart';
import '../../domain/entities/game_state.dart';
import '../viewmodels/game_view_model.dart';
import '../widgets/attempt_chip.dart';
import '../widgets/attempts_indicator.dart';
import '../widgets/guess_result_card.dart';

class GamePage extends StatefulWidget {
  const GamePage({super.key});

  @override
  State<GamePage> createState() => _GamePageState();
}

class _GamePageState extends State<GamePage> {
  final _controller = TextEditingController();
  final _focusNode  = FocusNode();

  @override
  void dispose() {
    // Siempre liberar recursos de UI
    _controller.dispose();
    _focusNode.dispose();
    super.dispose();
  }

  void _onStartGame(GameViewModel vm) {
    vm.startGame(_controller.text);
    if (vm.status == GameStatus.playing) {
      _controller.clear();
      _focusNode.unfocus();
    }
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text(AppStrings.appTitle)),
      body: Consumer<GameViewModel>(
        builder: (context, vm, _) {
          return SafeArea(
            child: SingleChildScrollView(
              padding: const EdgeInsets.symmetric(
                horizontal: 24,
                vertical: 16,
              ),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.stretch,
                children: [
                  _buildHeader(),
                  const SizedBox(height: 24),

                  // ── Fase 1: ingresar número ──────────────────
                  if (vm.status == GameStatus.idle) ...[
                    _buildInputSection(vm),
                  ],

                  // ── Fase 2 y 3: jugando / resultado ─────────
                  if (vm.status != GameStatus.idle) ...[
                    AttemptsIndicator(attemptsLeft: vm.attemptsLeft),
                    const SizedBox(height: 8),
                    _buildAttemptsLabel(vm.attemptsLeft),
                    const SizedBox(height: 20),
                    GuessResultCard(
                      lastGuess: vm.lastGuess,
                      result: vm.lastResult,
                      isGuessing: vm.isGuessing,
                    ),
                    const SizedBox(height: 20),

                    if (!vm.isGameOver)
                      _buildGuessButton(vm),

                    if (vm.isGameOver) ...[
                      const SizedBox(height: 8),
                      _buildGameOverBanner(vm.status),
                      const SizedBox(height: 16),
                      _buildPlayAgainButton(vm),
                    ],

                    if (vm.guessHistory.isNotEmpty) ...[
                      const SizedBox(height: 28),
                      _buildHistory(vm.guessHistory),
                    ],
                  ],

                  // Error message
                  if (vm.errorMessage != null) ...[
                    const SizedBox(height: 16),
                    _buildErrorMessage(vm.errorMessage!),
                  ],
                ],
              ),
            ),
          );
        },
      ),
    );
  }

  // ── Builders privados ──────────────────────────────────────

  Widget _buildHeader() {
    return Column(
      children: [
        const Text(
          '🔮',
          style: TextStyle(fontSize: 56),
          textAlign: TextAlign.center,
        ),
        const SizedBox(height: 12),
        const Text(
          AppStrings.subtitle,
          style: TextStyle(
            fontSize: 15,
            color: AppColors.textSecondary,
            height: 1.5,
          ),
          textAlign: TextAlign.center,
        ),
      ],
    );
  }

  Widget _buildInputSection(GameViewModel vm) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.stretch,
      children: [
        TextField(
          controller: _controller,
          focusNode: _focusNode,
          keyboardType: TextInputType.number,
          textAlign: TextAlign.center,
          style: const TextStyle(
            fontSize: 20,
            fontWeight: FontWeight.w700,
            color: AppColors.textPrimary,
          ),
          inputFormatters: [
            FilteringTextInputFormatter.digitsOnly,
            LengthLimitingTextInputFormatter(3),
          ],
          decoration: const InputDecoration(
            hintText: AppStrings.inputHint,
          ),
          onSubmitted: (_) => _onStartGame(vm),
        ),
        const SizedBox(height: 16),
        ElevatedButton(
          onPressed: () => _onStartGame(vm),
          child: const Text(AppStrings.startButton),
        ),
      ],
    );
  }

  Widget _buildAttemptsLabel(int attemptsLeft) {
    return Text(
      '$attemptsLeft ${AppStrings.attemptsLeft}',
      style: const TextStyle(
        fontSize: 13,
        color: AppColors.textSecondary,
        fontWeight: FontWeight.w500,
      ),
      textAlign: TextAlign.center,
    );
  }

  Widget _buildGuessButton(GameViewModel vm) {
    return ElevatedButton(
      onPressed: vm.isGuessing ? null : () => vm.makeGuess(),
      child: Text(
        vm.isGuessing ? AppStrings.guessingLabel : AppStrings.guessButton,
      ),
    );
  }

  Widget _buildGameOverBanner(GameStatus status) {
    final isWon = status == GameStatus.won;
    return Container(
      padding: const EdgeInsets.symmetric(vertical: 16, horizontal: 20),
      decoration: BoxDecoration(
        color: isWon
            ? AppColors.success.withValues(alpha: 0.2)
            : AppColors.error.withValues(alpha: 0.2),
        borderRadius: BorderRadius.circular(14),
        border: Border.all(
          color: isWon ? AppColors.success : AppColors.error,
          width: 1.5,
        ),
      ),
      child: Text(
        isWon ? AppStrings.wonMessage : AppStrings.lostMessage,
        style: TextStyle(
          fontSize: 18,
          fontWeight: FontWeight.w700,
          color: isWon
              ? const Color(0xFF2E7D32)
              : const Color(0xFFC62828),
        ),
        textAlign: TextAlign.center,
      ),
    );
  }

  Widget _buildPlayAgainButton(GameViewModel vm) {
    return OutlinedButton(
      onPressed: vm.resetGame,
      style: OutlinedButton.styleFrom(
        foregroundColor: AppColors.primary,
        minimumSize: const Size.fromHeight(52),
        side: const BorderSide(color: AppColors.primary, width: 1.5),
        shape: RoundedRectangleBorder(
          borderRadius: BorderRadius.circular(14),
        ),
      ),
      child: const Text(
        AppStrings.playAgain,
        style: TextStyle(fontSize: 16, fontWeight: FontWeight.w600),
      ),
    );
  }

  Widget _buildHistory(List<int> history) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        const Text(
          AppStrings.historyTitle,
          style: TextStyle(
            fontSize: 13,
            fontWeight: FontWeight.w600,
            color: AppColors.textSecondary,
          ),
        ),
        const SizedBox(height: 10),
        Wrap(
          spacing: 8,
          runSpacing: 8,
          children: history
              .asMap()
              .entries
              .map((e) => AttemptChip(number: e.value, index: e.key))
              .toList(),
        ),
      ],
    );
  }

  Widget _buildErrorMessage(String message) {
    return Container(
      padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 12),
      decoration: BoxDecoration(
        color: AppColors.error.withValues(alpha: 0.15),
        borderRadius: BorderRadius.circular(10),
      ),
      child: Row(
        children: [
          const Icon(Icons.info_outline, color: AppColors.error, size: 18),
          const SizedBox(width: 10),
          Expanded(
            child: Text(
              message,
              style: const TextStyle(
                color: Color(0xFFC62828),
                fontSize: 13,
                fontWeight: FontWeight.w500,
              ),
            ),
          ),
        ],
      ),
    );
  }
}