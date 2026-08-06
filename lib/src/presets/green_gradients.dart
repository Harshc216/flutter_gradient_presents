import 'package:flutter/material.dart';

import '../models/gradient_preset.dart';

class GreenGradients {
  GreenGradients._();

  static const GradientPreset forest = GradientPreset(
    name: 'Forest',
    colors: [
      Color(0xff11998e),
      Color(0xff38ef7d),
    ],
  );

  static const GradientPreset emerald = GradientPreset(
    name: 'Emerald',
    colors: [
      Color(0xff348f50),
      Color(0xff56b4d3),
    ],
  );

  static const GradientPreset mint = GradientPreset(
    name: 'Mint',
    colors: [
      Color(0xff76b852),
      Color(0xff8dc26f),
    ],
  );

  static const GradientPreset nature = GradientPreset(
    name: 'Nature',
    colors: [
      Color(0xff56ab2f),
      Color(0xffa8e063),
    ],
  );

  static const List<GradientPreset> all = [
    forest,
    emerald,
    mint,
    nature,
  ];
}