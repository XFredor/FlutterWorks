import 'package:material_ui/material_ui.dart';

import 'package:homework10/core/ui/app_colors.dart';

class AppTextStyles {
  static const String fontFamily = 'Manrope';

  static TextStyle _style(
    double size,
    double lineHeight,
    int weight, {
    Color color = AppColors.textPrimary,
  }) {
    return TextStyle(
      fontFamily: fontFamily,
      fontSize: size,
      height: lineHeight / size,
      fontWeight: FontWeight.values[weight ~/ 100 - 1],
      fontVariations: [FontVariation('wght', weight.toDouble())],
      color: color,
    );
  }

  static final TextStyle h1 = _style(32, 40, 800);

  static final TextStyle h2 = _style(20, 28, 700);

  static final TextStyle title = _style(16, 22, 700);

  static final TextStyle body = _style(
    14,
    20,
    500,
    color: AppColors.textSecondary,
  );

  static final TextStyle label = _style(
    14,
    20,
    600,
    color: AppColors.textSecondary,
  );

  static final TextStyle input = _style(16, 24, 500);

  static final TextStyle button = _style(16, 24, 700);

  static final TextStyle skip = _style(16, 24, 600, color: AppColors.accent);

  static final TextStyle caption = _style(
    13,
    18,
    600,
    color: AppColors.textSecondary,
  );
}
