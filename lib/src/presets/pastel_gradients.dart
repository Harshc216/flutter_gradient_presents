import 'package:flutter/material.dart';

import '../models/gradient_preset.dart';

class PastelGradients {
  PastelGradients._();

  static const GradientPreset babyBlue = GradientPreset(
    name: 'Baby Blue',
    colors: [
      Color(0xffa1c4fd),
      Color(0xffc2e9fb),
    ],
  );

  static const GradientPreset cream = GradientPreset(
    name: 'Cream',
    colors: [
      Color(0xffffecd2),
      Color(0xfffcb69f),
    ],
  );

  static const GradientPreset softPink = GradientPreset(
    name: 'Soft Pink',
    colors: [
      Color(0xfffbc2eb),
      Color(0xffa6c1ee),
    ],
  );

  static const GradientPreset mint = GradientPreset(
    name: 'Mint',
    colors: [
      Color(0xff84fab0),
      Color(0xff8fd3f4),
    ],
  );

  static const List<GradientPreset> all = [
    babyBlue,
    cream,
    softPink,
    mint,
  ];
}