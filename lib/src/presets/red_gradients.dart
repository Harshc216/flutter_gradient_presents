import 'package:flutter/material.dart';

import '../models/gradient_preset.dart';

class RedGradients {
  RedGradients._();

  static const GradientPreset cherry = GradientPreset(
    name: 'Cherry',
    colors: [
      Color(0xffeb3349),
      Color(0xfff45c43),
    ],
  );

  static const GradientPreset rose = GradientPreset(
    name: 'Rose',
    colors: [
      Color(0xffff416c),
      Color(0xffff4b2b),
    ],
  );

  static const GradientPreset fire = GradientPreset(
    name: 'Fire',
    colors: [
      Color(0xfff12711),
      Color(0xfff5af19),
    ],
  );

  static const GradientPreset crimson = GradientPreset(
    name: 'Crimson',
    colors: [
      Color(0xffcb2d3e),
      Color(0xffef473a),
    ],
  );

  static const List<GradientPreset> all = [
    cherry,
    rose,
    fire,
    crimson,
  ];
}