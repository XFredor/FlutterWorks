import 'package:auto_route/auto_route.dart';
import 'package:material_ui/material_ui.dart';

import 'package:homework10/data/models/note_model.dart';
import 'package:homework10/router/app_router.gr.dart';
import 'package:homework10/core/ui/app_colors.dart';
import 'package:homework10/ui/main/widgets/add_button.dart';
import 'package:homework10/ui/main/widgets/empty_state.dart';
import 'package:homework10/ui/main/widgets/main_header.dart';
import 'package:homework10/ui/main/widgets/delete_todo_dialog.dart';
import 'package:homework10/ui/main/widgets/todo_card.dart';

@RoutePage()
class MainPage extends StatefulWidget {
  const MainPage({super.key});

  @override
  State<MainPage> createState() => _MainPageState();
}

class _MainPageState extends State<MainPage> {
  final List<NoteModel> notes = [];

  static const List<Color> _stripeColors = [
    AppColors.accent,
    AppColors.coral,
    AppColors.mint,
  ];

  Future<void> _createNote() async {
    final note = await context.router.push<NoteModel>(const CreateTodoRoute());
    if (note == null) return;
    setState(() {
      notes.add(note);
    });
  }

  Future<void> _deleteNote(NoteModel note) async {
    final confirmed = await showDeleteTodoDialog(context, note.title);
    if (!confirmed) return;
    setState(() {
      notes.remove(note);
    });
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      floatingActionButton: AddButton(onTap: _createNote),
      body: SafeArea(
        bottom: false,
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            MainHeader(count: notes.length),
            Expanded(
              child: notes.isEmpty
                  ? const EmptyState()
                  : ListView.separated(
                      padding: const EdgeInsets.fromLTRB(24, 16, 24, 112),
                      itemCount: notes.length,
                      separatorBuilder: (context, index) =>
                          const SizedBox(height: 12),
                      itemBuilder: (context, index) {
                        final item = notes[index];
                        return TodoCard(
                          note: item,
                          stripeColor:
                              _stripeColors[index % _stripeColors.length],
                          onLongPress: () => _deleteNote(item),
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
