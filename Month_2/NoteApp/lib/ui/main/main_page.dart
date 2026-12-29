import 'package:auto_route/auto_route.dart';
import 'package:material_ui/material_ui.dart';

import 'package:homework10/data/local/note_database.dart';
import 'package:homework10/data/models/note_model.dart';
import 'package:homework10/router/app_router.gr.dart';
import 'package:homework10/core/ui/app_colors.dart';
import 'package:homework10/ui/main/widgets/add_button.dart';
import 'package:homework10/ui/main/widgets/empty_state.dart';
import 'package:homework10/ui/main/widgets/main_header.dart';
import 'package:homework10/ui/main/widgets/todo_card.dart';
import 'package:homework10/ui/widgets/error_message.dart';

@RoutePage()
class MainPage extends StatefulWidget {
  const MainPage({super.key});

  @override
  State<MainPage> createState() => _MainPageState();
}

class _MainPageState extends State<MainPage> {
  final List<NoteModel> notes = [];
  final NoteDatabase _database = NoteDatabase();

  static const List<Color> _stripeColors = [
    AppColors.accent,
    AppColors.coral,
    AppColors.mint,
  ];

  @override
  void initState() {
    super.initState();
    _loadNotes();
  }

  Future<void> _loadNotes() async {
    try {
      final notesDb = await _database.getNotes();
      if (!mounted) return;
      setState(() {
        notes.clear();
        notes.addAll(notesDb);
      });
    } catch (error) {
      debugPrint('$error');
      if (!mounted) return;
      showErrorMessage(context, 'Не удалось загрузить задачи');
    }
  }

  Future<void> _createNote() async {
    final result = await context.router.push(CreateTodoRoute());
    if (result != null) await _loadNotes();
  }

  Future<void> _openNote(NoteModel note) async {
    final isDeleted = await context.router.push(NoteDetailRoute(note: note));
    if (isDeleted == true) await _loadNotes();
  }

  Future<void> _editNote(NoteModel note) async {
    final isUpdated = await context.router.push(CreateTodoRoute(note: note));
    if (isUpdated == true) await _loadNotes();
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
                          onTap: () => _openNote(item),
                          onLongPress: () => _editNote(item),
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
