import 'package:material_ui/material_ui.dart';
import 'package:homework10/core/helper/date_helper.dart';
import 'package:homework10/core/ui/app_colors.dart';
import 'package:homework10/core/ui/app_text_styles.dart';

class MainHeader extends StatelessWidget {
  final int count;

  const MainHeader({super.key, required this.count});

  String _formatCount(int count) {
    final mod10 = count % 10;
    final mod100 = count % 100;
    if (mod10 == 1 && mod100 != 11) return '$count задача';
    if (mod10 >= 2 && mod10 <= 4 && (mod100 < 12 || mod100 > 14)) {
      return '$count задачи';
    }
    return '$count задач';
  }

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: const EdgeInsets.fromLTRB(24, 24, 24, 8),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Text(
            DateHelper.formatDate(DateTime.now()),
            style: AppTextStyles.caption,
          ),
          const SizedBox(height: 4),
          Row(
            children: [
              Expanded(child: Text('Мои задачи', style: AppTextStyles.h1)),
              if (count > 0)
                Container(
                  padding: const EdgeInsets.symmetric(
                    horizontal: 12,
                    vertical: 4,
                  ),
                  decoration: BoxDecoration(
                    color: AppColors.accentLight,
                    borderRadius: BorderRadius.circular(12),
                  ),
                  child: Text(
                    _formatCount(count),
                    style: AppTextStyles.caption.copyWith(
                      color: AppColors.accent,
                    ),
                  ),
                ),
            ],
          ),
        ],
      ),
    );
  }
}
