import 'package:auto_route/auto_route.dart';
import 'package:material_ui/material_ui.dart';

import '../models/note_model.dart';
import '../theme/app_colors.dart';
import '../theme/app_text_styles.dart';
import '../widgets/base_button.dart';
import '../widgets/todo_text_field.dart';

@RoutePage()
class CreateTodoPage extends StatefulWidget {
  const CreateTodoPage({super.key});

  @override
  State<CreateTodoPage> createState() => _CreateTodoPageState();
}

class _CreateTodoPageState extends State<CreateTodoPage> {
  final TextEditingController titleController = TextEditingController();
  final TextEditingController descriptionController = TextEditingController();
  final ValueNotifier<bool> isValid = ValueNotifier(false);

  void _validate() {
    isValid.value = titleController.text.trim().isNotEmpty &&
        descriptionController.text.trim().isNotEmpty;
  }

  void _submit() {
    context.router.pop(
      NoteModel(
        title: titleController.text.trim(),
        description: descriptionController.text.trim(),
      ),
    );
  }

  @override
  void dispose() {
    titleController.dispose();
    descriptionController.dispose();
    isValid.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: SafeArea(
        child: Column(
          children: [
            const _Header(),
            Expanded(
              child: SingleChildScrollView(
                padding: const EdgeInsets.fromLTRB(24, 16, 24, 16),
                child: Column(
                  children: [
                    TodoTextField(
                      label: 'Название',
                      hint: 'Введите название',
                      controller: titleController,
                      onChanged: (_) => _validate(),
                      textInputAction: TextInputAction.next,
                    ),
                    const SizedBox(height: 20),
                    TodoTextField(
                      label: 'Описание',
                      hint: 'Добавьте описание задачи',
                      controller: descriptionController,
                      onChanged: (_) => _validate(),
                      lines: 4,
                    ),
                  ],
                ),
              ),
            ),
            Padding(
              padding: const EdgeInsets.fromLTRB(24, 0, 24, 16),
              child: ValueListenableBuilder<bool>(
                valueListenable: isValid,
                builder: (context, value, _) {
                  return BaseButton(
                    title: 'Добавить',
                    isEnabled: value,
                    onTap: _submit,
                  );
                },
              ),
            ),
          ],
        ),
      ),
    );
  }
}

class _Header extends StatelessWidget {
  const _Header();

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
          Text('Новая задача', style: AppTextStyles.h2),
        ],
      ),
    );
  }
}
