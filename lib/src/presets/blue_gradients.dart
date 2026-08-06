import 'package:flutter/material.dart';

import '../models/gradient_preset.dart';

class BlueGradients {
  BlueGradients._();

  static const GradientPreset ocean = GradientPreset(
    name: 'Ocean',
    colors: [
      Color(0xff2193b0),
      Color(0xff6dd5ed),
    ],
  );

  static const GradientPreset royal = GradientPreset(
    name: 'Royal',
    colors: [
      Color(0xff396afc),
      Color(0xff2948ff),
    ],
  );

  static const GradientPreset sky = GradientPreset(
    name: 'Sky',
    colors: [
      Color(0xff56ccf2),
      Color(0xff2f80ed),
    ],
  );

  static const GradientPreset deepBlue = GradientPreset(
    name: 'Deep Blue',
    colors: [
      Color(0xff000428),
      Color(0xff004e92),
    ],
  );

  static const List<GradientPreset> all = [
    ocean,
    royal,
    sky,
    deepBlue,
  ];
}