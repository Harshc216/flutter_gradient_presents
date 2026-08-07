import 'package:flutter_test/flutter_test.dart';
import 'package:flutter/material.dart';
import 'package:flutter_gradient_presets/flutter_gradient_presets.dart';

void main() {
  test('Gradient Preset properties are correct', () {
    const preset = PurpleGradients.galaxy;
    expect(preset.name, 'Galaxy');
    expect(preset.colors, contains(const Color(0xff654ea3)));
  });

  test('Gradient category extension returns correct presets', () {
    final bluePresets = GradientCategory.blue.presets;
    expect(bluePresets, isNotEmpty);
    expect(bluePresets.first.name, 'Ocean');
  });
}
