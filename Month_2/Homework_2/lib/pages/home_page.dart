import 'package:auto_route/auto_route.dart';
import 'package:material_ui/material_ui.dart';

import '../data/notes.dart';
import '../router/app_router.gr.dart';

@RoutePage()
class HomePage extends StatelessWidget {
  const HomePage({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text('Заметки')),
      body: ListView.separated(
        itemCount: notes.length,
        separatorBuilder: (_, _) => const Divider(height: 1),
        itemBuilder: (context, index) {
          final note = notes[index];
          return ListTile(
            title: Text(note.title),
            subtitle: Text(formatDate(note.date)),
            trailing: const Icon(Icons.chevron_right),
            onTap: () => context.router.push(NoteDetailRoute(note: note)),
          );
        },
      ),
    );
  }
}
