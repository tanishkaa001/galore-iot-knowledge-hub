import 'package:flutter/material.dart';

class C {
  static const navy = Color(0xFF0B1F3A);
  static const navy2 = Color(0xFF12356B);
  static const side = Color(0xFF0F2744);
  static const blue = Color(0xFF0369A1);
  static const cyan = Color(0xFF22D3EE);
  static const bg = Color(0xFFF1F4F9);
  static const ink = Color(0xFF0F172A);
  static const muted = Color(0xFF64748B);
  static const line = Color(0xFFE2E8F0);
  static const amber = Color(0xFFF59E0B);
  static const green = Color(0xFF047857);
  static const red = Color(0xFFB91C1C);
}

const brandGradient = LinearGradient(
  begin: Alignment.topLeft,
  end: Alignment.bottomRight,
  colors: [C.navy, C.navy2],
);

TextStyle ts(double s, FontWeight w, Color c, {double? height, double? ls}) =>
    TextStyle(fontSize: s, fontWeight: w, color: c, height: height, letterSpacing: ls);

Color shade(Color c, [double a = 0.12]) {
  final h = HSLColor.fromColor(c);
  return h.withLightness((h.lightness - a).clamp(0.0, 1.0).toDouble()).toColor();
}

BoxDecoration cardBox({double r = 18}) => BoxDecoration(
  color: Colors.white,
  borderRadius: BorderRadius.circular(r),
  border: Border.all(color: C.line),
  boxShadow: const [
    BoxShadow(color: Color(0x140B1F3A), blurRadius: 18, offset: Offset(0, 8))
  ],
);

ThemeData buildTheme() => ThemeData(
  useMaterial3: true,
  colorScheme: ColorScheme.fromSeed(seedColor: C.navy),
  scaffoldBackgroundColor: C.bg,
);