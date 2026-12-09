import 'package:material_ui/material_ui.dart';

import '../../theme/app_colors.dart';
import '../../widgets/labeled_field.dart';
import '../../widgets/logo_placeholder.dart';
import '../../widgets/primary_button.dart';

/// Экран входа. Три состояния из макета:
/// 1. поля пустые — кнопка серая (неактивна);
/// 2. ввод — открыта клавиатура, контент прокручивается;
/// 3. поля заполнены — кнопка оранжевая (активна).
class LoginPage extends StatefulWidget {
  const LoginPage({super.key});

  @override
  State<LoginPage> createState() => _LoginPageState();
}

class _LoginPageState extends State<LoginPage> {
  final TextEditingController _loginController = TextEditingController();
  final TextEditingController _passwordController = TextEditingController();

  bool get _canSubmit =>
      _loginController.text.trim().isNotEmpty &&
      _passwordController.text.isNotEmpty;

  @override
  void dispose() {
    _loginController.dispose();
    _passwordController.dispose();
    super.dispose();
  }

  void _onChanged(String _) => setState(() {});

  void _submit() {
    FocusScope.of(context).unfocus();
    ScaffoldMessenger.of(context).showSnackBar(
      SnackBar(content: Text('Вход: ${_loginController.text.trim()}')),
    );
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: AppColors.background,
      body: GestureDetector(
        onTap: () => FocusScope.of(context).unfocus(),
        behavior: HitTestBehavior.opaque,
        child: SafeArea(
          child: SingleChildScrollView(
            padding: const EdgeInsets.fromLTRB(28, 48, 28, 24),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.stretch,
              children: [
                const Center(child: LogoPlaceholder()),
                const SizedBox(height: 16),
                const Text(
                  'Войти',
                  textAlign: TextAlign.center,
                  style: TextStyle(
                    fontSize: 34,
                    fontWeight: FontWeight.w500,
                    color: AppColors.textDark,
                  ),
                ),
                const SizedBox(height: 14),
                const Text(
                  'Заполните данные для регистрации в\nмаркетплейсе SNAB',
                  textAlign: TextAlign.center,
                  style: TextStyle(
                    fontSize: 15,
                    height: 1.45,
                    color: AppColors.textGrey,
                  ),
                ),
                const SizedBox(height: 56),
                LabeledField(
                  label: 'Логин',
                  hint: 'Введите  логин',
                  controller: _loginController,
                  onChanged: _onChanged,
                ),
                const SizedBox(height: 24),
                LabeledField(
                  label: 'Пароль',
                  hint: '*********',
                  controller: _passwordController,
                  obscureText: true,
                  textInputAction: TextInputAction.done,
                  onChanged: _onChanged,
                ),
                const SizedBox(height: 16),
                Align(
                  alignment: Alignment.centerRight,
                  child: GestureDetector(
                    onTap: () {},
                    child: const Text(
                      'Забыли пароль ?',
                      style: TextStyle(fontSize: 17, color: AppColors.textGrey),
                    ),
                  ),
                ),
                const SizedBox(height: 22),
                PrimaryButton(
                  text: 'Создать аккаунт',
                  onPressed: _canSubmit ? _submit : null,
                ),
                const SizedBox(height: 26),
                Center(
                  child: GestureDetector(
                    onTap: () {},
                    child: const Text.rich(
                      TextSpan(
                        text: 'Еще нет аккаунта ? ',
                        style: TextStyle(
                          fontSize: 15,
                          color: AppColors.textGrey,
                        ),
                        children: [
                          TextSpan(
                            text: 'Регистрация',
                            style: TextStyle(
                              fontWeight: FontWeight.w700,
                              color: AppColors.link,
                            ),
                          ),
                        ],
                      ),
                    ),
                  ),
                ),
              ],
            ),
          ),
        ),
      ),
    );
  }
}
