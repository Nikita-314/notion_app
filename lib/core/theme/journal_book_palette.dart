import 'package:flutter/material.dart';

/// Curated ARGB swatches — muted, paper-adjacent (no neon).
abstract final class JournalBookPalette {
  static const List<int> premiumArgb = [
    0xFF3D4A5C,
    0xFF6B8E7F,
    0xFF8B7355,
    0xFF5C6B7A,
    0xFF7A6B8E,
    0xFF8B6F5C,
    0xFF4A6B55,
    0xFF6B5B4A,
    0xFF5A6B7A,
    0xFF7A5A5A,
  ];

  static List<Color> get colors =>
      premiumArgb.map((a) => Color(a)).toList(growable: false);
}
