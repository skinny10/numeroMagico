import '../../domain/entities/game_state.dart';

class GameModel extends GameState {
  final int low;   // límite inferior actual de búsqueda
  final int high;  // límite superior actual de búsqueda

  const GameModel({
    required this.low,
    required this.high,
    super.secretNumber,
    super.lastGuess,
    super.lastResult,
    super.status,
    super.attemptsLeft,
    super.guessHistory,
  });

  /// Estado inicial vacío antes de que el usuario ingrese su número.
  factory GameModel.initial() => const GameModel(
        low: GameState.minRange,
        high: GameState.maxRange,
      );

  /// Calcula el siguiente intento usando el punto medio (búsqueda binaria).
  int get nextGuess => ((low + high) / 2).floor();

  @override
  GameModel copyWith({
    int? low,
    int? high,
    int? secretNumber,
    int? lastGuess,
    GuessResult? lastResult,
    GameStatus? status,
    int? attemptsLeft,
    List<int>? guessHistory,
  }) {
    return GameModel(
      low: low ?? this.low,
      high: high ?? this.high,
      secretNumber: secretNumber ?? this.secretNumber,
      lastGuess: lastGuess ?? this.lastGuess,
      lastResult: lastResult ?? this.lastResult,
      status: status ?? this.status,
      attemptsLeft: attemptsLeft ?? this.attemptsLeft,
      guessHistory: guessHistory ?? this.guessHistory,
    );
  }
}