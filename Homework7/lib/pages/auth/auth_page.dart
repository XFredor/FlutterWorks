import 'package:flutter/services.dart';
import 'package:material_ui/material_ui.dart';

import '../../theme/app_colors.dart';
import '../../widgets/icon_badge.dart';
import '../../widgets/primary_button.dart';
import '../agreement/agreement_page.dart';

class AuthPage extends StatefulWidget {
  const AuthPage({super.key});

  @override
  State<AuthPage> createState() => _AuthPageState();
}

class _AuthPageState extends State<AuthPage> {
  static const int _phoneLength = 9;

  final TextEditingController _phoneController = TextEditingController();
  bool _isAgreementAccepted = false;

  bool get _canContinue =>
      _phoneController.text.length == _phoneLength && _isAgreementAccepted;

  @override
  void dispose() {
    _phoneController.dispose();
    super.dispose();
  }

  Future<void> _openAgreement() async {
    final bool? accepted = await Navigator.push<bool>(
      context,
      MaterialPageRoute(builder: (context) => const AgreementPage()),
    );
    if (accepted == true && mounted) {
      setState(() => _isAgreementAccepted = true);
    }
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Colors.white,
      body: SafeArea(
        child: Padding(
          padding: const EdgeInsets.fromLTRB(32, 0, 32, 24),
          child: Column(
            children: [
              Expanded(
                child: SingleChildScrollView(
                  padding: const EdgeInsets.only(top: 48),
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      const IconBadge(icon: Icons.smartphone_outlined),
                      const SizedBox(height: 24),
                      const Text(
                        'Добро пожаловать!',
                        style: TextStyle(
                          fontSize: 42,
                          height: 1.15,
                          fontWeight: FontWeight.w800,
                          color: AppColors.textDark,
                        ),
                      ),
                      const SizedBox(height: 16),
                      const Text(
                        'Введите номер телефона, чтобы войти или зарегистрироваться.',
                        style: TextStyle(
                          fontSize: 20,
                          height: 1.5,
                          color: AppColors.textGrey,
                        ),
                      ),
                      const SizedBox(height: 32),
                      const Text(
                        'Номер телефона',
                        style: TextStyle(
                          fontSize: 20,
                          fontWeight: FontWeight.w600,
                          color: AppColors.textDark,
                        ),
                      ),
                      const SizedBox(height: 14),
                      _buildPhoneField(),
                      const SizedBox(height: 24),
                      _buildAgreement(),
                    ],
                  ),
                ),
              ),
              PrimaryButton(
                text: 'Продолжить',
                onPressed: _canContinue ? () {} : null,
              ),
            ],
          ),
        ),
      ),
    );
  }

  Widget _buildPhoneField() {
    return Container(
      height: 76,
      padding: const EdgeInsets.symmetric(horizontal: 20),
      decoration: BoxDecoration(
        color: AppColors.field,
        borderRadius: BorderRadius.circular(20),
      ),
      child: Row(
        children: [
          Container(
            width: 28,
            height: 20,
            color: const Color(0xFFE8112D),
            alignment: Alignment.center,
            child: Container(
              width: 10,
              height: 10,
              decoration: const BoxDecoration(
                color: Color(0xFFFFD43B),
                shape: BoxShape.circle,
              ),
            ),
          ),
          const SizedBox(width: 10),
          const Text(
            '+996',
            style: TextStyle(
              fontSize: 22,
              fontWeight: FontWeight.w700,
              color: AppColors.textDark,
            ),
          ),
          Container(
            width: 2,
            height: 36,
            margin: const EdgeInsets.symmetric(horizontal: 12),
            color: const Color(0xFFDDDFE6),
          ),
          Expanded(
            child: TextField(
              controller: _phoneController,
              keyboardType: TextInputType.phone,
              inputFormatters: [
                FilteringTextInputFormatter.digitsOnly,
                LengthLimitingTextInputFormatter(_phoneLength),
              ],
              onChanged: (_) => setState(() {}),
              style: const TextStyle(fontSize: 22, color: AppColors.textDark),
              decoration: const InputDecoration(
                border: InputBorder.none,
                hintText: '700 123 456',
                hintStyle: TextStyle(color: Color(0xFFA6A9B6)),
              ),
            ),
          ),
        ],
      ),
    );
  }

  Widget _buildAgreement() {
    return Row(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Transform.scale(
          scale: 1.6,
          child: Checkbox(
            value: _isAgreementAccepted,
            onChanged: (value) =>
                setState(() => _isAgreementAccepted = value ?? false),
            activeColor: AppColors.primary,
            materialTapTargetSize: MaterialTapTargetSize.shrinkWrap,
            visualDensity: VisualDensity.compact,
            side: const BorderSide(color: AppColors.border, width: 1.5),
            shape: RoundedRectangleBorder(
              borderRadius: BorderRadius.circular(5),
            ),
          ),
        ),
        const SizedBox(width: 16),
        Expanded(
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              const Text(
                'Я принимаю условия',
                style: TextStyle(fontSize: 18, color: AppColors.textGrey),
              ),
              GestureDetector(
                onTap: _openAgreement,
                child: const Text(
                  'Пользовательского соглашения',
                  style: TextStyle(
                    fontSize: 18,
                    fontWeight: FontWeight.w600,
                    color: AppColors.primary,
                  ),
                ),
              ),
            ],
          ),
        ),
      ],
    );
  }
}
