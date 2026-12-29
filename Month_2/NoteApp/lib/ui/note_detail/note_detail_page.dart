import 'package:auto_route/auto_route.dart';
import 'package:material_ui/material_ui.dart';

import 'package:homework10/core/ui/app_colors.dart';
import 'package:homework10/core/ui/app_text_styles.dart';
import 'package:homework10/data/local/note_database.dart';
import 'package:homework10/data/models/note_model.dart';
import 'package:homework10/ui/create_todo/widgets/create_todo_header.dart';
import 'package:homework10/ui/main/widgets/delete_todo_dialog.dart';
import 'package:homework10/ui/widgets/base_button.dart';
import 'package:homework10/ui/widgets/error_message.dart';

@RoutePage()
class NoteDetailPage extends StatefulWidget {
  final NoteModel note;

  const NoteDetailPage({super.key, required this.note});

  @override
  State<NoteDetailPage> createState() => _NoteDetailPageState();
}

class _NoteDetailPageState extends State<NoteDetailPage> {
  final NoteDatabase _database = NoteDatabase();

  Future<void> _delete() async {
    final confirmed = await showDeleteTodoDialog(context, widget.note.title);
    if (!confirmed) return;
    try {
      await _database.deleteNote(widget.note.id!);
      if (!mounted) return;
      context.router.pop(true);
    } catch (error) {
      debugPrint('$error');
      if (!mounted) return;
      showErrorMessage(context, 'Не удалось удалить задачу');
    }
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: SafeArea(
        child: Column(
          children: [
            const CreateTodoHeader(title: 'Задача'),
            Expanded(
              child: SingleChildScrollView(
                padding: const EdgeInsets.fromLTRB(24, 16, 24, 16),
                child: SizedBox(
                  width: double.infinity,
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Text(widget.note.title, style: AppTextStyles.h1),
                      const SizedBox(height: 12),
                      Text(widget.note.description, style: AppTextStyles.input),
                    ],
                  ),
                ),
              ),
            ),
            Padding(
              padding: const EdgeInsets.fromLTRB(24, 0, 24, 16),
              child: BaseButton(
                title: 'Удалить',
                color: AppColors.danger,
                onTap: _delete,
              ),
            ),
          ],
        ),
      ),
    );
  }
}
