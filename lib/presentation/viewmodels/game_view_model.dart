import 'package:flutter/foundation.dart';

import '../../domain/entities/game_state.dart';
import '../../domain/usecases/guess_number_use_case.dart';

class GameViewModel extends ChangeNotifier {
  final GuessNumberUseCase _useCase;

  GameViewModel(this._useCase);

  GameState _state = const GameState();
  String? _errorMessage;
  bool _isGuessing = false; // bloquea doble-tap durante animación

  // ── Getters públicos (la UI lee solo estos) ─────────────────
  GameState get state => _state;
  String? get errorMessage => _errorMessage;
  bool get isGuessing => _isGuessing;

  // Atajos convenientes para que los widgets no accedan a _state directo
  GameStatus get status => _state.status;
  int get attemptsLeft => _state.attemptsLeft;
  int? get lastGuess => _state.lastGuess;
  GuessResult get lastResult => _state.lastResult;
  List<int> get guessHistory => _state.guessHistory;
  bool get isGameOver => _state.isGameOver;


  /// El usuario confirmó su número secreto.
  void startGame(String input) {
    _clearError();

    final number = int.tryParse(input.trim());

    if (number == null) {
      _setError('Ingresa un número válido.');
      return;
    }

    try {
      _state = _useCase.startGame(number);
      notifyListeners();
    } on ArgumentError catch (e) {
      _setError(e.message.toString());
    }
  }

  /// La computadora realiza su siguiente intento.
  Future<void> makeGuess() async {
    if (_isGuessing || isGameOver) return;

    _isGuessing = true;
    _clearError();
    notifyListeners(); // muestra estado "cargando"

    // Pequeña pausa para que el usuario perciba el "pensamiento"
    await Future.delayed(const Duration(milliseconds: 600));

    try {
      _state = _useCase.executeGuess(_state);
    } on StateError catch (e) {
      _setError(e.message);
    } finally {
      _isGuessing = false;
      notifyListeners();
    }
  }

  /// Reinicia todo para una partida nueva.
  void resetGame() {
    _state = _useCase.resetGame();
    _clearError();
    _isGuessing = false;
    notifyListeners();
  }

  // ── Helpers privados ────────────────────────────────────────
  void _setError(String message) {
    _errorMessage = message;
    notifyListeners();
  }

  void _clearError() {
    _errorMessage = null;
  }
}