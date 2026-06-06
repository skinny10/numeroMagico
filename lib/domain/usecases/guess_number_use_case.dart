import '../entities/game_state.dart';
import '../repositories/game_repository.dart';

class GuessNumberUseCase {
  final GameRepository _repository;

  // Inyección de dependencia por constructor
  const GuessNumberUseCase(this._repository);

  /// Arranca el juego con el número elegido por el usuario.
  GameState startGame(int secretNumber) {
    if (secretNumber < GameState.minRange ||
        secretNumber > GameState.maxRange) {
      throw ArgumentError(
        'El número debe estar entre '
        '${GameState.minRange} y ${GameState.maxRange}.',
      );
    }
    return _repository.startGame(secretNumber);
  }

  /// Ejecuta el siguiente intento de la computadora.
  /// Lanza [StateError] si el juego ya terminó.
  GameState executeGuess(GameState currentState) {
    if (currentState.isGameOver) {
      throw StateError('El juego ya terminó. Reinicia para jugar de nuevo.');
    }
    return _repository.makeGuess(currentState);
  }

  /// Reinicia a estado inicial.
  GameState resetGame() => _repository.resetGame();
}