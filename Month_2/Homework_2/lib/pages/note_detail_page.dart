import 'package:auto_route/auto_route.dart';
import 'package:material_ui/material_ui.dart';

import '../data/notes.dart';
import '../models/note.dart';

@RoutePage()
class NoteDetailPage extends StatefulWidget {
  final Note note;

  const NoteDetailPage({super.key, required this.note});

  @override
  State<NoteDetailPage> createState() => _NoteDetailPageState();
}

class _NoteDetailPageState extends State<NoteDetailPage> {
  final ValueNotifier<bool> _isPinned = ValueNotifier(false);

  @override
  void dispose() {
    _isPinned.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    final note = widget.note;
    return Scaffold(
      appBar: AppBar(
        title: const Text('Заметка'),
        leading: IconButton(
          icon: const Icon(Icons.arrow_back),
          onPressed: () => context.router.maybePop(),
        ),
      ),
      body: SingleChildScrollView(
        padding: const EdgeInsets.all(16),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Text(note.title, style: Theme.of(context).textTheme.headlineSmall),
            const SizedBox(height: 8),
            Text(
              formatDate(note.date),
              style: const TextStyle(color: Colors.grey),
            ),
            const SizedBox(height: 16),
            Text(note.text, style: const TextStyle(fontSize: 16)),
            const SizedBox(height: 24),
            ValueListenableBuilder<bool>(
              valueListenable: _isPinned,
              builder: (context, pinned, _) {
                return ElevatedButton.icon(
                  onPressed: () => _isPinned.value = !_isPinned.value,
                  icon: Icon(pinned ? Icons.push_pin : Icons.push_pin_outlined),
                  label: Text(pinned ? 'Закреплена' : 'Закрепить'),
                );
              },
            ),
          ],
        ),
      ),
    );
  }
}
