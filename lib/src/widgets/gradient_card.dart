import 'package:flutter/material.dart';

import '../models/gradient_preset.dart';
import '../utils/gradient_constants.dart';

/// Gradient card widget.
class GradientCard extends StatelessWidget {
  const GradientCard({
    super.key,
    required this.preset,
    this.title,
    this.subtitle,
    this.height = GradientConstants.cardHeight,
    this.width,
    this.child,
    this.onTap,
  });

  final GradientPreset preset;

  final String? title;

  final String? subtitle;

  final double height;

  final double? width;

  final Widget? child;

  final VoidCallback? onTap;

  @override
  Widget build(BuildContext context) {
    return InkWell(
      borderRadius: BorderRadius.circular(
        GradientConstants.borderRadius,
      ),
      onTap: onTap,
      child: Container(
        width: width,
        height: height,
        padding: const EdgeInsets.all(20),
        decoration: BoxDecoration(
          gradient: preset.gradient,
          borderRadius: BorderRadius.circular(
            GradientConstants.borderRadius,
          ),
        ),
        child: child ??
            Column(
              crossAxisAlignment:
              CrossAxisAlignment.start,
              mainAxisAlignment:
              MainAxisAlignment.end,
              children: [
                if (title != null)
                  Text(
                    title!,
                    style: const TextStyle(
                      color: Colors.white,
                      fontWeight: FontWeight.bold,
                      fontSize: 22,
                    ),
                  ),
                if (subtitle != null)
                  Padding(
                    padding: const EdgeInsets.only(
                      top: 6,
                    ),
                    child: Text(
                      subtitle!,
                      style: const TextStyle(
                        color: Colors.white70,
                        fontSize: 15,
                      ),
                    ),
                  ),
              ],
            ),
      ),
    );
  }
}