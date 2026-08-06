import 'package:flutter/material.dart';

/// Represents a reusable gradient preset.
class GradientPreset {
  const GradientPreset({
    required this.name,
    required this.colors,
    this.begin = Alignment.topLeft,
    this.end = Alignment.bottomRight,
  });

  /// Gradient display name.
  final String name;

  /// Colors used in the gradient.
  final List<Color> colors;

  /// Gradient start alignment.
  final Alignment begin;

  /// Gradient end alignment.
  final Alignment end;

  /// Returns a LinearGradient instance.
  LinearGradient get gradient {
    return LinearGradient(
      colors: colors,
      begin: begin,
      end: end,
    );
  }
}