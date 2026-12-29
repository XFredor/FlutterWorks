import 'package:auto_route/auto_route.dart';
import 'package:material_ui/material_ui.dart';

import 'package:homework10/data/local/note_database.dart';
import 'package:homework10/data/models/note_model.dart';
import 'package:homework10/ui/widgets/base_button.dart';
import 'package:homework10/ui/widgets/error_message.dart';
import 'package:homework10/ui/create_todo/widgets/create_todo_header.dart';
import 'package:homework10/ui/create_todo/widgets/todo_text_field.dart';

@RoutePage()
class CreateTodoPage extends StatefulWidget {
  final NoteModel? note;

  const CreateTodoPage({super.key, this.note});

  @override
  State<CreateTodoPage> createState() => _CreateTodoPageState();
}

class _CreateTodoPageState extends State<CreateTodoPage> {
  final TextEditingController titleController = TextEditingController();
  final TextEditingController descriptionController = TextEditingController();
  final ValueNotifier<bool> isValid = ValueNotifier(false);

  final NoteDatabase _database = NoteDatabase();

  bool get _isEditing => widget.note != null;

  @override
  void initState() {
    super.initState();
    final note = widget.note;
    if (note != null) {
      titleController.text = note.title;
      descriptionController.text = note.description;
      _validate();
    }
  }

  void _validate() {
    isValid.value = titleController.text.trim().isNotEmpty;
  }

  Future<void> _submit() async {
    final note = NoteModel(
      id: widget.note?.id,
      title: titleController.text.trim(),
      description: descriptionController.text.trim(),
    );
    try {
      if (_isEditing) {
        await _database.updateNote(note);
      } else {
        await _database.addNote(note);
      }
      if (!mounted) return;
      context.router.pop(true);
    } catch (error) {
      debugPrint('$error');
      if (!mounted) return;
      showErrorMessage(context, 'Не удалось сохранить задачу');
    }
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
            CreateTodoHeader(
              title: _isEditing ? 'Изменить задачу' : 'Новая задача',
            ),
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
                    title: 'Сохранить',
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
