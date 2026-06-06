enum GuessResult { tooLow, tooHigh, correct, notStarted }

enum GameStatus { idle, playing, won, lost }

class GameState {
  final int? secretNumber;        // número que eligió el usuario
  final int? lastGuess;           // último intento de la compu
  final GuessResult lastResult;   // resultado del último intento
  final GameStatus status;
  final int attemptsLeft;
  final List<int> guessHistory;   // historial de intentos

  const GameState({
    this.secretNumber,
    this.lastGuess,
    this.lastResult = GuessResult.notStarted,
    this.status = GameStatus.idle,
    this.attemptsLeft = 7,
    this.guessHistory = const [],
  });

  // Límites del rango donde la compu busca
  static const int minRange = 1;
  static const int maxRange = 100;
  static const int maxAttempts = 7;

  bool get isGameOver => status == GameStatus.won || status == GameStatus.lost;

  // Patrón copyWith: inmutabilidad — nunca mutamos el estado, creamos uno nuevo
  GameState copyWith({
    int? secretNumber,
    int? lastGuess,
    GuessResult? lastResult,
    GameStatus? status,
    int? attemptsLeft,
    List<int>? guessHistory,
  }) {
    return GameState(
      secretNumber: secretNumber ?? this.secretNumber,
      lastGuess: lastGuess ?? this.lastGuess,
      lastResult: lastResult ?? this.lastResult,
      status: status ?? this.status,
      attemptsLeft: attemptsLeft ?? this.attemptsLeft,
      guessHistory: guessHistory ?? this.guessHistory,
    );
  }
}