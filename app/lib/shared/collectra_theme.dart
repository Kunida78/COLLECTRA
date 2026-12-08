// Collectra design system — ported from the web mockup (CSS variables in
// :root). Dark celestial background, glass panels, gold/purple gradients.
import 'dart:ui';

import 'package:flutter/material.dart';

class CollectraColors {
  static const bg = Color(0xFF050816);
  static const panel = Color(0xFF0A0E24);
  static const blue = Color(0xFF2563EB);
  static const purple = Color(0xFF9333EA);
  static const silver = Color(0xFFCBD5E1);
  static const gold = Color(0xFFFBBF24);
  static const white = Color(0xFFF8FAFC);
  static const glass = Color(0x0EFFFFFF); // rgba(255,255,255,.055)
  static const line = Color(0x26CBD5E1); // rgba(203,213,225,.15)

  static const heroGradient = LinearGradient(
    begin: Alignment(-0.9, -1),
    end: Alignment(0.9, 1),
    colors: [blue, purple, gold],
  );
  static const buttonGradient = LinearGradient(
    begin: Alignment.topLeft,
    end: Alignment.bottomRight,
    colors: [blue, purple],
  );
  static const goldGradient = LinearGradient(
    colors: [gold, Color(0xFFF59E0B)],
  );
  static const textGradient = LinearGradient(
    begin: Alignment.centerLeft,
    end: Alignment.centerRight,
    colors: [white, silver, gold, Color(0xFFC084FC)],
  );
}

ThemeData buildCollectraTheme() {
  final base = ThemeData.dark(useMaterial3: true);
  return base.copyWith(
    scaffoldBackgroundColor: CollectraColors.bg,
    colorScheme: base.colorScheme.copyWith(
      primary: CollectraColors.purple,
      secondary: CollectraColors.gold,
      surface: CollectraColors.panel,
      onSurface: CollectraColors.white,
    ),
    textTheme: _textTheme(base.textTheme),
    appBarTheme: const AppBarTheme(
      backgroundColor: Colors.transparent,
      foregroundColor: CollectraColors.white,
      elevation: 0,
      centerTitle: false,
      titleTextStyle: TextStyle(
        fontFamily: 'CormorantGaramond',
        fontSize: 24,
        fontWeight: FontWeight.w600,
        color: CollectraColors.white,
      ),
    ),
    navigationBarTheme: NavigationBarThemeData(
      backgroundColor: CollectraColors.panel.withValues(alpha: 0.85),
      indicatorColor: CollectraColors.purple.withValues(alpha: 0.35),
      iconTheme: WidgetStateProperty.resolveWith((states) => IconThemeData(
            color: states.contains(WidgetState.selected)
                ? CollectraColors.gold
                : CollectraColors.silver,
          )),
      labelTextStyle: WidgetStateProperty.resolveWith((states) => TextStyle(
            fontSize: 11,
            color: states.contains(WidgetState.selected)
                ? CollectraColors.gold
                : CollectraColors.silver,
          )),
    ),
    cardTheme: CardThemeData(
      color: CollectraColors.glass,
      elevation: 0,
      shape: RoundedRectangleBorder(
        borderRadius: BorderRadius.circular(22),
        side: const BorderSide(color: CollectraColors.line),
      ),
      margin: EdgeInsets.zero,
    ),
    filledButtonTheme: FilledButtonThemeData(
      style: FilledButton.styleFrom(
        backgroundColor: CollectraColors.purple,
        foregroundColor: Colors.white,
        shape: const StadiumBorder(),
        padding: const EdgeInsets.symmetric(horizontal: 24, vertical: 13),
      ),
    ),
    outlinedButtonTheme: OutlinedButtonThemeData(
      style: OutlinedButton.styleFrom(
        foregroundColor: CollectraColors.white,
        side: const BorderSide(color: CollectraColors.line),
        shape: const StadiumBorder(),
        padding: const EdgeInsets.symmetric(horizontal: 24, vertical: 13),
      ),
    ),
    chipTheme: base.chipTheme.copyWith(
      backgroundColor: CollectraColors.glass,
      side: const BorderSide(color: CollectraColors.line),
      labelStyle: const TextStyle(color: CollectraColors.silver, fontSize: 12),
      selectedColor: CollectraColors.gold.withValues(alpha: 0.14),
      shape: const StadiumBorder(),
    ),
    inputDecorationTheme: InputDecorationTheme(
      filled: true,
      fillColor: CollectraColors.bg.withValues(alpha: 0.65),
      border: OutlineInputBorder(
        borderRadius: BorderRadius.circular(12),
        borderSide: const BorderSide(color: CollectraColors.line),
      ),
      enabledBorder: OutlineInputBorder(
        borderRadius: BorderRadius.circular(12),
        borderSide: const BorderSide(color: CollectraColors.line),
      ),
      focusedBorder: OutlineInputBorder(
        borderRadius: BorderRadius.circular(12),
        borderSide: const BorderSide(color: CollectraColors.gold, width: 1.5),
      ),
      labelStyle: const TextStyle(color: CollectraColors.silver),
      hintStyle: const TextStyle(color: CollectraColors.silver),
    ),
    dividerTheme: const DividerThemeData(color: CollectraColors.line),
    snackBarTheme: SnackBarThemeData(
      backgroundColor: CollectraColors.panel,
      contentTextStyle: const TextStyle(color: CollectraColors.white),
      behavior: SnackBarBehavior.floating,
      shape: RoundedRectangleBorder(
        borderRadius: BorderRadius.circular(12),
        side: const BorderSide(color: CollectraColors.line),
      ),
    ),
    progressIndicatorTheme: const ProgressIndicatorThemeData(
      color: CollectraColors.gold,
      linearTrackColor: Color(0x14FFFFFF),
    ),
  );
}

TextTheme _textTheme(TextTheme base) {
  const serif = 'CormorantGaramond';
  return base.copyWith(
    titleLarge: base.titleLarge?.copyWith(
        fontFamily: serif, fontSize: 22, fontWeight: FontWeight.w600),
    titleMedium: base.titleMedium?.copyWith(
        fontFamily: serif, fontSize: 19, fontWeight: FontWeight.w600),
    headlineSmall: base.headlineSmall?.copyWith(
        fontFamily: serif, fontWeight: FontWeight.w600),
    bodyMedium: base.bodyMedium?.copyWith(color: CollectraColors.white),
    bodySmall: base.bodySmall?.copyWith(color: CollectraColors.silver),
    labelMedium: base.labelMedium
        ?.copyWith(color: CollectraColors.silver, letterSpacing: 0.5),
  );
}

/// 'eye' style section eyebrow — small gold uppercase label.
class Eyebrow extends StatelessWidget {
  const Eyebrow(this.text, {super.key});
  final String text;

  @override
  Widget build(BuildContext context) {
    return Text(
      text.toUpperCase(),
      style: const TextStyle(
        fontSize: 11,
        letterSpacing: 4.5,
        color: CollectraColors.gold,
        fontWeight: FontWeight.w500,
      ),
    );
  }
}

/// Gradient text used for the app title / big numbers.
class GradientText extends StatelessWidget {
  const GradientText(this.text, {super.key, this.style});
  final String text;
  final TextStyle? style;

  @override
  Widget build(BuildContext context) {
    return ShaderMask(
      shaderCallback: (bounds) => CollectraColors.textGradient.createShader(
        Rect.fromLTWH(0, 0, bounds.width, bounds.height),
      ),
      child: Text(text,
          style: (style ?? const TextStyle(fontSize: 32)).copyWith(
              color: Colors.white,
              fontFamily: 'CormorantGaramond',
              fontWeight: FontWeight.w600)),
    );
  }
}
