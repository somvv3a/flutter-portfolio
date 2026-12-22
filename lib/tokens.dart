import 'package:flutter/material.dart';

/// Single source of truth for colour + type. Swap this block only.
class T {
  static const bg = Color(0xFFF6F6F4);
  static const surface = Color(0xFFFFFFFF);
  static const dark = Color(0xFF0F1113);
  static const dark2 = Color(0xFF171A1D);
  static const ink = Color(0xFF0F1113);
  static const ink2 = Color(0xFF1A1D20);
  static const muted = Color(0xFF5C6066);
  static const onDark = Color(0xFFEDEDEA);
  static const onDarkMuted = Color(0xFF9EA3A8);
  static const line = Color(0xFFDFDFDB);
  static const line2 = Color(0xFFC6C6C0);
  static const lineDark = Color(0xFF2A2E32);
  static const accent = Color(0xFFB4552A);
  static const accent2 = Color(0xFF8E4220);
  static const accentWash = Color(0xFFF3E7E0);
  static const accentOnDark = Color(0xFFE9A98B);
  // cinematic layer
  static const glowA = Color(0xFFE7C9B8);
  static const glowB = Color(0xFFD9E7D2);
  static const glowC = Color(0xFFE3DCEF);
  static const inkSoft = Color(0xFF3A3D42);

  static const r = 6.0;
  static const rLg = 10.0;
  static const wrap = 1160.0;

  static const body = 'IBM';
  static const disp = 'Alexandria';
}

ThemeData siteTheme() => ThemeData(
      useMaterial3: true,
      brightness: Brightness.light,
      scaffoldBackgroundColor: T.bg,
      fontFamily: T.body,
      colorScheme: ColorScheme.fromSeed(
        seedColor: T.accent,
        brightness: Brightness.light,
        primary: T.accent,
        onPrimary: Colors.white,
        surface: T.surface,
        onSurface: T.ink,
      ),
      textTheme: const TextTheme(
        displayLarge: TextStyle(fontFamily: T.disp, fontSize: 54, height: 1.1, fontWeight: FontWeight.w700, color: T.ink, letterSpacing: -1),
        headlineMedium: TextStyle(fontFamily: T.disp, fontSize: 30, height: 1.2, fontWeight: FontWeight.w700, color: T.ink),
        titleLarge: TextStyle(fontFamily: T.disp, fontSize: 19, fontWeight: FontWeight.w600, color: T.ink),
        bodyLarge: TextStyle(fontSize: 16, height: 1.75, color: T.ink),
        bodyMedium: TextStyle(fontSize: 14.5, height: 1.7, color: T.ink),
        bodySmall: TextStyle(fontSize: 13, height: 1.6, color: T.muted),
        labelSmall: TextStyle(fontSize: 11.5, letterSpacing: 1.4, fontWeight: FontWeight.w600, color: T.accent),
      ),
    );
