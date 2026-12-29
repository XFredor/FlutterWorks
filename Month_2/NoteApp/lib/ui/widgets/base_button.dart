import 'package:material_ui/material_ui.dart';

import 'package:homework10/core/ui/app_colors.dart';
import 'package:homework10/core/ui/app_text_styles.dart';

class BaseButton extends StatelessWidget {
  final String title;
  final VoidCallback onTap;
  final bool isEnabled;
  final Color color;
  final Color textColor;
  final double verticalPadding;

  const BaseButton({
    super.key,
    required this.title,
    required this.onTap,
    this.isEnabled = true,
    this.color = AppColors.accent,
    this.textColor = Colors.white,
    this.verticalPadding = 16,
  });

  @override
  Widget build(BuildContext context) {
    return GestureDetector(
      onTap: isEnabled ? onTap : null,
      child: AnimatedContainer(
        duration: const Duration(milliseconds: 200),
        width: double.infinity,
        padding: EdgeInsets.symmetric(vertical: verticalPadding),
        alignment: Alignment.center,
        decoration: BoxDecoration(
          color: isEnabled ? color : AppColors.disabled,
          borderRadius: BorderRadius.circular(16),
        ),
        child: Text(
          title,
          style: AppTextStyles.button.copyWith(
            color: isEnabled ? textColor : AppColors.textHint,
          ),
        ),
      ),
    );
  }
}
