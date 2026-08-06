import 'package:flutter/material.dart';

import '../models/gradient_preset.dart';

class OrangeGradients {
  OrangeGradients._();

  static const GradientPreset sunrise = GradientPreset(
    name: 'Sunrise',
    colors: [
      Color(0xffff9966),
      Color(0xffff5e62),
    ],
  );

  static const GradientPreset peach = GradientPreset(
    name: 'Peach',
    colors: [
      Color(0xffed4264),
      Color(0xffffedbc),
    ],
  );

  static const GradientPreset amber = GradientPreset(
    name: 'Amber',
    colors: [
      Color(0xfff7971e),
      Color(0xffffd200),
    ],
  );

  static const GradientPreset gold = GradientPreset(
    name: 'Gold',
    colors: [
      Color(0xfff7971e),
      Color(0xffffc371),
    ],
  );

  static const List<GradientPreset> all = [
    sunrise,
    peach,
    amber,
    gold,
  ];
}