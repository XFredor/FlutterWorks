import 'package:flutter_svg/flutter_svg.dart';
import 'package:material_ui/material_ui.dart';
import 'package:homework10/core/ui/app_colors.dart';
import 'package:homework10/core/ui/app_text_styles.dart';
import 'package:homework10/data/models/on_board_model.dart';
import 'package:homework10/ui/widgets/base_button.dart';

class OnBoardWidget extends StatelessWidget {
  const OnBoardWidget({
    super.key,
    required this.onBoard,
    required this.onSkip,
    required this.onStart,
    required this.isFinish,
  });

  final OnBoardModel onBoard;
  final VoidCallback onSkip;
  final VoidCallback onStart;
  final bool isFinish;

  @override
  Widget build(BuildContext context) {
    return Column(
      children: [
        Align(
          alignment: Alignment.topRight,
          child: Padding(
            padding: const EdgeInsets.only(right: 24, top: 16),
            child: Visibility(
              visible: !isFinish,
              child: InkWell(
                onTap: onSkip,
                child: Text('Пропустить', style: AppTextStyles.skip),
              ),
            ),
          ),
        ),
        const SizedBox(height: 86),
        Container(
          padding: const EdgeInsets.all(44),
          decoration: const BoxDecoration(
            color: AppColors.accentLight,
            shape: BoxShape.circle,
          ),
          child: Container(
            padding: const EdgeInsets.all(34),
            decoration: const BoxDecoration(
              color: AppColors.surface,
              shape: BoxShape.circle,
            ),
            child: SvgPicture.asset(onBoard.icon),
          ),
        ),
        const SizedBox(height: 40),
        Padding(
          padding: const EdgeInsets.symmetric(horizontal: 80),
          child: Text(
            onBoard.title,
            textAlign: TextAlign.center,
            style: AppTextStyles.h1,
          ),
        ),
        const SizedBox(height: 12),
        Padding(
          padding: const EdgeInsets.symmetric(horizontal: 40),
          child: Text(
            onBoard.desc,
            textAlign: TextAlign.center,
            style: AppTextStyles.body,
          ),
        ),
        const Spacer(),
        Padding(
          padding: const EdgeInsets.symmetric(horizontal: 24),
          child: BaseButton(
            title: isFinish ? 'Начать' : 'Далее',
            onTap: onStart,
          ),
        ),
        const SizedBox(height: 44),
      ],
    );
  }
}
