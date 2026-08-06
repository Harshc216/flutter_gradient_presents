import 'package:flutter/material.dart';

import '../models/gradient_preset.dart';
import '../utils/gradient_constants.dart';

/// Gradient filled button.
class GradientButton extends StatelessWidget {
  const GradientButton({
    super.key,
    required this.text,
    required this.preset,
    this.onPressed,
    this.height = GradientConstants.buttonHeight,
    this.width,
    this.borderRadius,
    this.textStyle,
  });

  final String text;

  final GradientPreset preset;

  final VoidCallback? onPressed;

  final double height;

  final double? width;

  final double? borderRadius;

  final TextStyle? textStyle;

  @override
  Widget build(BuildContext context) {
    return SizedBox(
      width: width,
      height: height,
      child: DecoratedBox(
        decoration: BoxDecoration(
          gradient: preset.gradient,
          borderRadius: BorderRadius.circular(
            borderRadius ??
                GradientConstants.borderRadius,
          ),
        ),
        child: Material(
          color: Colors.transparent,
          child: InkWell(
            borderRadius: BorderRadius.circular(
              borderRadius ??
                  GradientConstants.borderRadius,
            ),
            onTap: onPressed,
            child: Center(
              child: Text(
                text,
                style: textStyle ??
                    const TextStyle(
                      color: Colors.white,
                      fontSize: 16,
                      fontWeight: FontWeight.bold,
                    ),
              ),
            ),
          ),
        ),
      ),
    );
  }
}