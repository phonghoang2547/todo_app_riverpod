import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';

import '../../controllers/todo_controller.dart';
import '../../models/todo.dart';
import '../task_screen.dart';

class TodoCard extends ConsumerWidget {
  const TodoCard({super.key, required this.todo});

  final Todo todo;

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    return Column(
      children: [
        ListTile(
          contentPadding: const EdgeInsets.symmetric(
            horizontal: 20,
            vertical: 8,
          ),
          leading: Checkbox(
            value: todo.isDone,
            onChanged: (_) => ref.read(todoProvider.notifier).toggle(todo.id),
          ),
          title: Text(todo.title, style: TextStyle(fontSize: 16)),
          onTap: () => Navigator.push(
            context,
            MaterialPageRoute(builder: (_) => TaskScreen(todo: todo)),
          ),
        ),
        const Divider(height: 1, indent: 18, endIndent: 18),
      ],
    );
  }
}
