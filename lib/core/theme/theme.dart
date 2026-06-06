// lib/core/theme/theme.dart
// Paleta generada manualmente siguiendo Material 3 + pastel morado

import 'package:flutter/material.dart';

class MaterialTheme {
  final TextTheme textTheme;

  const MaterialTheme(this.textTheme);

  // ── Light ────────────────────────────────────────────────────
  static ColorScheme lightScheme() {
    return const ColorScheme(
      brightness: Brightness.light,

      primary:            Color(0xff7C5CBF), // morado medio
      onPrimary:          Color(0xffffffff),
      primaryContainer:   Color(0xffEDE7F6), // lavanda muy suave
      onPrimaryContainer: Color(0xff37265A), // morado oscuro texto

      secondary:            Color(0xffB39DDB), // lavanda
      onSecondary:          Color(0xffffffff),
      secondaryContainer:   Color(0xffF3EEF8), // superficie suave
      onSecondaryContainer: Color(0xff4A3680), // morado medio-oscuro

      tertiary:            Color(0xffCE93D8), // lila/rosa
      onTertiary:          Color(0xffffffff),
      tertiaryContainer:   Color(0xffF8EAF6),
      onTertiaryContainer: Color(0xff6A1B9A),

      error:            Color(0xffba1a1a),
      onError:          Color(0xffffffff),
      errorContainer:   Color(0xffEF9A9A),
      onErrorContainer: Color(0xff7B0000),

      surface:              Color(0xffF8F4FC), // fondo scaffold
      onSurface:            Color(0xff37265A), // texto primario
      onSurfaceVariant:     Color(0xff7B6894), // texto secundario
      outline:              Color(0xffB0A0C8), // bordes hint
      outlineVariant:       Color(0xffD8CCE8), // bordes suaves

      shadow:               Color(0xff000000),
      scrim:                Color(0xff000000),
      inverseSurface:       Color(0xff37265A),
      inversePrimary:       Color(0xffD1B8F5),

      surfaceContainerLowest:  Color(0xffffffff),
      surfaceContainerLow:     Color(0xffF3EEF8),
      surfaceContainer:        Color(0xffEDE7F6),
      surfaceContainerHigh:    Color(0xffE8E0F4),
      surfaceContainerHighest: Color(0xffE0D6F0),
      surfaceDim:              Color(0xffCFC4E8),
      surfaceBright:           Color(0xffF8F4FC),
    );
  }

  ThemeData light() => theme(lightScheme());

  // ── Dark ─────────────────────────────────────────────────────
  static ColorScheme darkScheme() {
    return const ColorScheme(
      brightness: Brightness.dark,

      primary:            Color(0xffD1B8F5),
      onPrimary:          Color(0xff3A1E72),
      primaryContainer:   Color(0xff5940A0),
      onPrimaryContainer: Color(0xffEDE7F6),

      secondary:            Color(0xffCBB8F0),
      onSecondary:          Color(0xff2D1A60),
      secondaryContainer:   Color(0xff4A3680),
      onSecondaryContainer: Color(0xffEDE7F6),

      tertiary:            Color(0xffE8B4F0),
      onTertiary:          Color(0xff4A1060),
      tertiaryContainer:   Color(0xff6A1B9A),
      onTertiaryContainer: Color(0xffF8EAF6),

      error:            Color(0xffffb4ab),
      onError:          Color(0xff690005),
      errorContainer:   Color(0xff93000a),
      onErrorContainer: Color(0xffffdad6),

      surface:              Color(0xff1E1430),
      onSurface:            Color(0xffEDE7F6),
      onSurfaceVariant:     Color(0xffCBB8F0),
      outline:              Color(0xff9080B0),
      outlineVariant:       Color(0xff4A3680),

      shadow:               Color(0xff000000),
      scrim:                Color(0xff000000),
      inverseSurface:       Color(0xffEDE7F6),
      inversePrimary:       Color(0xff7C5CBF),

      surfaceContainerLowest:  Color(0xff130D22),
      surfaceContainerLow:     Color(0xff1E1430),
      surfaceContainer:        Color(0xff251A38),
      surfaceContainerHigh:    Color(0xff2E2244),
      surfaceContainerHighest: Color(0xff382A50),
      surfaceDim:              Color(0xff1E1430),
      surfaceBright:           Color(0xff3D3258),
    );
  }

  ThemeData dark() => theme(darkScheme());

  // ── Builder central ──────────────────────────────────────────
  ThemeData theme(ColorScheme colorScheme) => ThemeData(
        useMaterial3: true,
        brightness: colorScheme.brightness,
        colorScheme: colorScheme,
        scaffoldBackgroundColor: colorScheme.surface,
        canvasColor: colorScheme.surface,
        textTheme: textTheme.apply(
          bodyColor: colorScheme.onSurface,
          displayColor: colorScheme.onSurface,
        ),
      );

  List<ExtendedColor> get extendedColors => [];
}

class ExtendedColor {
  final Color seed, value;
  final ColorFamily light;
  final ColorFamily lightHighContrast;
  final ColorFamily lightMediumContrast;
  final ColorFamily dark;
  final ColorFamily darkHighContrast;
  final ColorFamily darkMediumContrast;

  const ExtendedColor({
    required this.seed,
    required this.value,
    required this.light,
    required this.lightHighContrast,
    required this.lightMediumContrast,
    required this.dark,
    required this.darkHighContrast,
    required this.darkMediumContrast,
  });
}

class ColorFamily {
  const ColorFamily({
    required this.color,
    required this.onColor,
    required this.colorContainer,
    required this.onColorContainer,
  });

  final Color color;
  final Color onColor;
  final Color colorContainer;
  final Color onColorContainer;
}