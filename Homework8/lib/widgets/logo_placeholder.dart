import 'package:material_ui/material_ui.dart';

import '../theme/app_colors.dart';

/// Заглушка логотипа SNAB: буква «А» поверх оранжевой тележки.
class LogoPlaceholder extends StatelessWidget {
  const LogoPlaceholder({super.key});

  @override
  Widget build(BuildContext context) {
    return const SizedBox(
      width: 80,
      height: 80,
      child: Stack(
        alignment: Alignment.center,
        children: [
          Icon(
            Icons.shopping_cart_outlined,
            size: 80,
            color: AppColors.primary,
          ),
          Positioned(
            top: 2,
            child: Text(
              'A',
              style: TextStyle(
                fontSize: 52,
                height: 1,
                fontWeight: FontWeight.w900,
                color: AppColors.logoDark,
              ),
            ),
          ),
        ],
      ),
    );
  }
}
