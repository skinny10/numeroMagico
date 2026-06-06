import 'package:device_preview/device_preview.dart';
import 'package:flutter/material.dart';

import 'core/di/injection.dart';
import 'core/theme/app_theme.dart';
import 'presentation/pages/game_page.dart';

class App extends StatelessWidget {
  const App({super.key});

  @override
  Widget build(BuildContext context) {
    return setupDependencies(
      child: MaterialApp(
        title: 'Número Mágico',
        debugShowCheckedModeBanner: false,
        theme: AppTheme.light(),

        // Requeridos por DevicePreview
        useInheritedMediaQuery: true,
        locale: DevicePreview.locale(context),
        builder: DevicePreview.appBuilder,

        home: const GamePage(),
      ),
    );
  }
}