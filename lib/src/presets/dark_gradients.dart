import 'package:flutter/material.dart';

import '../models/gradient_preset.dart';

class DarkGradients {
  DarkGradients._();

  static const GradientPreset midnight = GradientPreset(
    name: 'Midnight',
    colors: [
      Color(0xff232526),
      Color(0xff414345),
    ],
  );

  static const GradientPreset carbon = GradientPreset(
    name: 'Carbon',
    colors: [
      Color(0xff434343),
      Color(0xff000000),
    ],
  );

  static const GradientPreset darkBlue = GradientPreset(
    name: 'Dark Blue',
    colors: [
      Color(0xff141e30),
      Color(0xff243b55),
    ],
  );

  static const GradientPreset black = GradientPreset(
    name: 'Black',
    colors: [
      Color(0xff0f2027),
      Color(0xff203a43),
    ],
  );

  static const List<GradientPreset> all = [
    midnight,
    carbon,
    darkBlue,
    black,
  ];
}