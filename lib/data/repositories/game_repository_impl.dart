import '../../domain/entities/game_state.dart';
import '../../domain/repositories/game_repository.dart';
import '../models/game_model.dart';

class GameRepositoryImpl implements GameRepository {
  @override
  GameState startGame(int secretNumber) {
    // Arranca con el rango completo y estado "playing"
    return GameModel.initial().copyWith(
      secretNumber: secretNumber,
      status: GameStatus.playing,
    );
  }

  @override
  GameState makeGuess(GameState currentState) {
    // Casteamos a GameModel para acceder a low/high/nextGuess
    final model = _toModel(currentState);
    final guess = model.nextGuess;
    final secret = model.secretNumber!;

    final updatedHistory = [...model.guessHistory, guess];
    final remainingAttempts = model.attemptsLeft - 1;

    // --- ¿Acertó? ---
    if (guess == secret) {
      return model.copyWith(
        lastGuess: guess,
        lastResult: GuessResult.correct,
        status: GameStatus.won,
        attemptsLeft: remainingAttempts,
        guessHistory: updatedHistory,
      );
    }

    if (remainingAttempts <= 0) {
      return model.copyWith(
        lastGuess: guess,
        lastResult: guess < secret ? GuessResult.tooLow : GuessResult.tooHigh,
        status: GameStatus.lost,
        attemptsLeft: 0,
        guessHistory: updatedHistory,
      );
    }

    if (guess < secret) {
      // El secreto está más arriba → sube el límite inferior
      return model.copyWith(
        low: guess + 1,
        lastGuess: guess,
        lastResult: GuessResult.tooLow,
        attemptsLeft: remainingAttempts,
        guessHistory: updatedHistory,
      );
    } else {
      // El secreto está más abajo → baja el límite superior
      return model.copyWith(
        high: guess - 1,
        lastGuess: guess,
        lastResult: GuessResult.tooHigh,
        attemptsLeft: remainingAttempts,
        guessHistory: updatedHistory,
      );
    }
  }

  @override
  GameState resetGame() => GameModel.initial();

  GameModel _toModel(GameState state) {
    if (state is GameModel) return state;

    return GameModel(
      low: GameState.minRange,
      high: GameState.maxRange,
      secretNumber: state.secretNumber,
      lastGuess: state.lastGuess,
      lastResult: state.lastResult,
      status: state.status,
      attemptsLeft: state.attemptsLeft,
      guessHistory: state.guessHistory,
    );
  }
}