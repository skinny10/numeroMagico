import '../entities/game_state.dart';

abstract class GameRepository {
  /// Inicializa una partida nueva con el número secreto del usuario.
  GameState startGame(int secretNumber);

  /// La computadora hace un intento y devuelve el estado actualizado.
  GameState makeGuess(GameState currentState);

  /// Reinicia el juego por completo.
  GameState resetGame();
}