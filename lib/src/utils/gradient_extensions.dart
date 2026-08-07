import '../enums/gradient_category.dart';
import '../models/gradient_preset.dart';
import '../presets/blue_gradients.dart';
import '../presets/dark_gradients.dart';
import '../presets/green_gradients.dart';
import '../presets/neon_gradients.dart';
import '../presets/orange_gradients.dart';
import '../presets/pastel_gradients.dart';
import '../presets/purple_gradients.dart';
import '../presets/red_gradients.dart';

extension GradientCategoryExtension on GradientCategory {
  /// Returns all presets belonging to this category.
  List<GradientPreset> get presets {
    switch (this) {
      case GradientCategory.blue:
        return BlueGradients.all;
      case GradientCategory.green:
        return GreenGradients.all;
      case GradientCategory.red:
        return RedGradients.all;
      case GradientCategory.purple:
        return PurpleGradients.all;
      case GradientCategory.orange:
        return OrangeGradients.all;
      case GradientCategory.dark:
        return DarkGradients.all;
      case GradientCategory.pastel:
        return PastelGradients.all;
      case GradientCategory.neon:
        return NeonGradients.all;
    }
  }

  /// Returns a user-friendly display name for the category.
  String get displayName {
    switch (this) {
      case GradientCategory.blue:
        return 'Blue';
      case GradientCategory.green:
        return 'Green';
      case GradientCategory.red:
        return 'Red';
      case GradientCategory.purple:
        return 'Purple';
      case GradientCategory.orange:
        return 'Orange';
      case GradientCategory.dark:
        return 'Dark';
      case GradientCategory.pastel:
        return 'Pastel';
      case GradientCategory.neon:
        return 'Neon';
    }
  }
}
