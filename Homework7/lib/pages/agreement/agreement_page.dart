import 'package:material_ui/material_ui.dart';

import '../../theme/app_colors.dart';
import '../../widgets/icon_badge.dart';
import '../../widgets/primary_button.dart';

class AgreementPage extends StatelessWidget {
  const AgreementPage({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Colors.white,
      body: SafeArea(
        child: Padding(
          padding: const EdgeInsets.fromLTRB(32, 16, 32, 24),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              GestureDetector(
                onTap: () => Navigator.pop(context),
                child: Container(
                  width: 54,
                  height: 54,
                  decoration: BoxDecoration(
                    color: AppColors.field,
                    borderRadius: BorderRadius.circular(18),
                  ),
                  child: const Icon(
                    Icons.arrow_back,
                    color: AppColors.textDark,
                  ),
                ),
              ),
              const SizedBox(height: 16),
              const Expanded(
                child: SingleChildScrollView(
                  padding: EdgeInsets.only(top: 16, bottom: 24),
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      IconBadge(icon: Icons.description_outlined),
                      SizedBox(height: 24),
                      FittedBox(
                        fit: BoxFit.scaleDown,
                        alignment: Alignment.centerLeft,
                        child: Text(
                          'Пользовательское\nсоглашение',
                          style: TextStyle(
                            fontSize: 40,
                            height: 1.15,
                            fontWeight: FontWeight.w800,
                            color: AppColors.textDark,
                          ),
                        ),
                      ),
                      SizedBox(height: 12),
                      Text(
                        'Ознакомьтесь с условиями сервиса.',
                        style: TextStyle(
                          fontSize: 20,
                          color: AppColors.textGrey,
                        ),
                      ),
                      SizedBox(height: 28),
                      _AgreementSection(
                        title: '1. Общие положения',
                        text: 'Соглашение определяет правила использования приложения.',
                      ),
                      _AgreementSection(
                        title: '2. Регистрация',
                        text: 'Для входа необходимо подтвердить свой номер телефона.',
                      ),
                      _AgreementSection(
                        title: '3. Использование сервиса',
                        text: 'Пользователь обязуется соблюдать условия настоящего соглашения.',
                      ),
                      _AgreementSection(
                        title: '4. Персональные данные',
                        text: 'Номер телефона используется только для входа в приложение и не передаётся третьим лицам.',
                      ),
                      _AgreementSection(
                        title: '5. Изменение условий',
                        text: 'Сервис может обновлять условия соглашения. Продолжая пользоваться приложением, вы принимаете новую редакцию.',
                      ),
                    ],
                  ),
                ),
              ),
              PrimaryButton(
                text: 'Принять',
                onPressed: () => Navigator.pop(context, true),
              ),
            ],
          ),
        ),
      ),
    );
  }
}

class _AgreementSection extends StatelessWidget {
  final String title;
  final String text;

  const _AgreementSection({required this.title, required this.text});

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: const EdgeInsets.only(bottom: 16),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Text(
            title,
            style: const TextStyle(
              fontSize: 20,
              fontWeight: FontWeight.w700,
              color: AppColors.textDark,
            ),
          ),
          const SizedBox(height: 6),
          Text(
            text,
            style: const TextStyle(
              fontSize: 18,
              height: 1.4,
              color: AppColors.textGrey,
            ),
          ),
        ],
      ),
    );
  }
}
