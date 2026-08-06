import 'package:flutter/material.dart';

import '../models/gradient_preset.dart';
import '../utils/gradient_constants.dart';

/// A reusable container with a gradient background.
class GradientContainer extends StatelessWidget {
  const GradientContainer({
    super.key,
    required this.preset,
    this.width,
    this.height,
    this.padding,
    this.margin,
    this.borderRadius,
    this.alignment,
    this.child,
  });

  final GradientPreset preset;

  final double? width;

  final double? height;

  final EdgeInsetsGeometry? padding;

  final EdgeInsetsGeometry? margin;

  final BorderRadius? borderRadius;

  final AlignmentGeometry? alignment;

  final Widget? child;

  @override
  Widget build(BuildContext context) {
    return Container(
      width: width,
      height: height,
      margin: margin,
      padding: padding,
      alignment: alignment,
      decoration: BoxDecoration(
        gradient: preset.gradient,
        borderRadius: borderRadius ??
            BorderRadius.circular(
              GradientConstants.borderRadius,
            ),
      ),
      child: child,
    );
  }
}