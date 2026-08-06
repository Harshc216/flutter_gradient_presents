import 'package:flutter/material.dart';

import '../models/gradient_preset.dart';

class PurpleGradients {
  PurpleGradients._();

  static const GradientPreset galaxy = GradientPreset(
    name: 'Galaxy',
    colors: [
      Color(0xff654ea3),
      Color(0xffeaafc8),
    ],
  );

  static const GradientPreset lavender = GradientPreset(
    name: 'Lavender',
    colors: [
      Color(0xff8e2de2),
      Color(0xff4a00e0),
    ],
  );

  static const GradientPreset violet = GradientPreset(
    name: 'Violet',
    colors: [
      Color(0xff7f00ff),
      Color(0xffe100ff),
    ],
  );

  static const GradientPreset sunsetPurple = GradientPreset(
    name: 'Sunset Purple',
    colors: [
      Color(0xffc471ed),
      Color(0xfff64f59),
    ],
  );

  static const List<GradientPreset> all = [
    galaxy,
    lavender,
    violet,
    sunsetPurple,
  ];
}