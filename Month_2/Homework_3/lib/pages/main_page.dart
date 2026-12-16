import 'package:auto_route/auto_route.dart';
import 'package:material_ui/material_ui.dart';

import '../models/note_model.dart';
import '../router/app_router.gr.dart';
import '../theme/app_colors.dart';
import '../theme/app_text_styles.dart';
import '../widgets/delete_todo_dialog.dart';
import '../widgets/todo_card.dart';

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
      floatingActionButton: _AddButton(onTap: _createNote),
      body: SafeArea(
        bottom: false,
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            _Header(count: notes.length),
            Expanded(
              child: notes.isEmpty
                  ? const _EmptyState()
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

class _Header extends StatelessWidget {
  final int count;

  const _Header({required this.count});

  static const List<String> _weekdays = [
    'понедельник',
    'вторник',
    'среда',
    'четверг',
    'пятница',
    'суббота',
    'воскресенье',
  ];

  static const List<String> _months = [
    'января',
    'февраля',
    'марта',
    'апреля',
    'мая',
    'июня',
    'июля',
    'августа',
    'сентября',
    'октября',
    'ноября',
    'декабря',
  ];

  String _formatDate(DateTime date) {
    final weekday = _weekdays[date.weekday - 1];
    final month = _months[date.month - 1];
    return '$weekday, ${date.day} $month'.toUpperCase();
  }

  String _formatCount(int count) {
    final mod10 = count % 10;
    final mod100 = count % 100;
    if (mod10 == 1 && mod100 != 11) return '$count задача';
    if (mod10 >= 2 && mod10 <= 4 && (mod100 < 12 || mod100 > 14)) {
      return '$count задачи';
    }
    return '$count задач';
  }

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: const EdgeInsets.fromLTRB(24, 24, 24, 8),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Text(_formatDate(DateTime.now()), style: AppTextStyles.caption),
          const SizedBox(height: 4),
          Row(
            children: [
              Expanded(child: Text('Мои задачи', style: AppTextStyles.h1)),
              if (count > 0)
                Container(
                  padding:
                      const EdgeInsets.symmetric(horizontal: 12, vertical: 4),
                  decoration: BoxDecoration(
                    color: AppColors.accentLight,
                    borderRadius: BorderRadius.circular(12),
                  ),
                  child: Text(
                    _formatCount(count),
                    style: AppTextStyles.caption
                        .copyWith(color: AppColors.accent),
                  ),
                ),
            ],
          ),
        ],
      ),
    );
  }
}

class _EmptyState extends StatelessWidget {
  const _EmptyState();

  @override
  Widget build(BuildContext context) {
    return Center(
      child: Padding(
        padding: const EdgeInsets.fromLTRB(24, 0, 24, 96),
        child: Column(
          mainAxisSize: MainAxisSize.min,
          children: [
            Container(
              width: 140,
              height: 140,
              decoration: const BoxDecoration(
                color: AppColors.accentLight,
                shape: BoxShape.circle,
              ),
              child: const Icon(
                Icons.assignment,
                color: AppColors.accent,
                size: 56,
              ),
            ),
            const SizedBox(height: 32),
            Text('Пока нет задач', style: AppTextStyles.h2),
            const SizedBox(height: 8),
            Text(
              'Нажмите +, чтобы добавить первую',
              style: AppTextStyles.body,
              textAlign: TextAlign.center,
            ),
          ],
        ),
      ),
    );
  }
}

class _AddButton extends StatelessWidget {
  final VoidCallback onTap;

  const _AddButton({required this.onTap});

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: const EdgeInsets.only(right: 8, bottom: 8),
      child: GestureDetector(
        onTap: onTap,
        child: Container(
          width: 64,
          height: 64,
          decoration: BoxDecoration(
            color: AppColors.accent,
            shape: BoxShape.circle,
            boxShadow: [
              BoxShadow(
                color: AppColors.accent.withValues(alpha: 0.4),
                blurRadius: 20,
                offset: const Offset(0, 8),
              ),
            ],
          ),
          child: const Icon(Icons.add, color: Colors.white, size: 32),
        ),
      ),
    );
  }
}
