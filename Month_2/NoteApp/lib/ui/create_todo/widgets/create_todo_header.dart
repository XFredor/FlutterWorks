import 'package:auto_route/auto_route.dart';
import 'package:material_ui/material_ui.dart';
import 'package:homework10/core/ui/app_colors.dart';
import 'package:homework10/core/ui/app_text_styles.dart';

class CreateTodoHeader extends StatelessWidget {
  final String title;

  const CreateTodoHeader({super.key, required this.title});

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: const EdgeInsets.fromLTRB(24, 12, 24, 8),
      child: Stack(
        alignment: Alignment.center,
        children: [
          Align(
            alignment: Alignment.centerLeft,
            child: GestureDetector(
              onTap: () => context.router.maybePop(),
              child: Container(
                width: 40,
                height: 40,
                decoration: BoxDecoration(
                  color: AppColors.surface,
                  borderRadius: BorderRadius.circular(12),
                  border: Border.all(color: AppColors.border),
                ),
                child: const Icon(
                  Icons.chevron_left,
                  color: AppColors.textPrimary,
                ),
              ),
            ),
          ),
          Text(title, style: AppTextStyles.h2),
        ],
      ),
    );
  }
}
