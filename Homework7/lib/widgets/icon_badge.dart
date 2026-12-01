import 'package:material_ui/material_ui.dart';

import '../theme/app_colors.dart';

class IconBadge extends StatelessWidget {
  final IconData icon;

  const IconBadge({super.key, required this.icon});

  @override
  Widget build(BuildContext context) {
    return Container(
      width: 84,
      height: 84,
      decoration: BoxDecoration(
        color: AppColors.primaryLight,
        borderRadius: BorderRadius.circular(24),
      ),
      child: Icon(icon, size: 44, color: AppColors.primary),
    );
  }
}
