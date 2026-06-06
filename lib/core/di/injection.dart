import 'package:provider/provider.dart';
import 'package:flutter/widgets.dart';

import '../../data/repositories/game_repository_impl.dart';
import '../../domain/usecases/guess_number_use_case.dart';
import '../../presentation/viewmodels/game_view_model.dart';

/// Envuelve toda la app con los providers necesarios.
/// Agregar una dependencia nueva = una línea aquí, nada más.
Widget setupDependencies({required Widget child}) {
  return MultiProvider(
    providers: [
      /// 1. Repositorio concreto
      Provider<GameRepositoryImpl>(
        create: (_) => GameRepositoryImpl(),
      ),

      /// 2. Caso de uso — recibe el repo via context
      ProxyProvider<GameRepositoryImpl, GuessNumberUseCase>(
        update: (_, repo, __) => GuessNumberUseCase(repo),
      ),

      /// 3. ViewModel — recibe el caso de uso via context
      ChangeNotifierProxyProvider<GuessNumberUseCase, GameViewModel>(
        create: (ctx) => GameViewModel(
          ctx.read<GuessNumberUseCase>(),
        ),
        update: (_, useCase, previous) =>
            previous ?? GameViewModel(useCase),
      ),
    ],
    child: child,
  );
}