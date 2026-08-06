import 'package:flutter/material.dart';

import '../models/gradient_preset.dart';

class NeonGradients {
  NeonGradients._();

  static const GradientPreset cyber = GradientPreset(
    name: 'Cyber',
    colors: [
      Color(0xff00f260),
      Color(0xff0575e6),
    ],
  );

  static const GradientPreset electric = GradientPreset(
    name: 'Electric',
    colors: [
      Color(0xff12c2e9),
      Color(0xffc471ed),
    ],
  );

  static const GradientPreset gaming = GradientPreset(
    name: 'Gaming',
    colors: [
      Color(0xfffc466b),
      Color(0xff3f5efb),
    ],
  );

  static const GradientPreset rgb = GradientPreset(
    name: 'RGB',
    colors: [
      Color(0xff00dbde),
      Color(0xfffc00ff),
    ],
  );

  static const List<GradientPreset> all = [
    cyber,
    electric,
    gaming,
    rgb,
  ];
}