import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';

import '../controllers/todo_controller.dart';
import '../models/todo.dart';

class TaskScreen extends ConsumerStatefulWidget {
  const TaskScreen({super.key, required this.todo});

  final Todo todo;

  @override
  ConsumerState<TaskScreen> createState() => _TaskScreenState();
}

class _TaskScreenState extends ConsumerState<TaskScreen> {
  late final titleController = TextEditingController(text: widget.todo.title);
  final subtaskController = TextEditingController();
  late final List<Subtask> subtasks = [...widget.todo.subtasks];
  late final Set<String> tags = {...widget.todo.tags};
  late DateTime? reminder = widget.todo.reminder;

  @override
  void dispose() {
    titleController.dispose();
    subtaskController.dispose();
    super.dispose();
  }

  void addSubtask() {
    final text = subtaskController.text.trim();
    if (text.isEmpty) return;
    setState(() => subtasks.add(Subtask(text)));
    subtaskController.clear();
  }

  Future<void> pickReminder() async {
    final now = DateTime.now();
    final date = await showDatePicker(
      context: context,
      firstDate: now,
      lastDate: DateTime(now.year + 5),
    );
    if (date == null || !mounted) return;
    final time = await showTimePicker(
      context: context,
      initialTime: TimeOfDay.now(),
    );
    if (time == null || !mounted) return;
    setState(() {
      reminder = DateTime(
        date.year,
        date.month,
        date.day,
        time.hour,
        time.minute,
      );
    });
  }

  void save() {
    final title = titleController.text.trim();
    if (title.isEmpty) {
      ScaffoldMessenger.of(context).showSnackBar(
        const SnackBar(content: Text('Please enter a task title.')),
      );
      return;
    }
    addSubtask(); // giữ cả subtask đang gõ dở
    ref
        .read(todoProvider.notifier)
        .save(
          Todo(
            id: widget.todo.id,
            title: title,
            isDone: widget.todo.isDone,
            subtasks: subtasks,
            tags: tags,
            reminder: reminder,
          ),
        );
    Navigator.pop(context);
  }

  @override
  Widget build(BuildContext context) {
    final time = reminder;
    return Scaffold(
      body: SafeArea(
        child: Column(
          children: [
            Align(
              alignment: Alignment.centerRight,
              child: IconButton(
                icon: const Icon(Icons.close, size: 28),
                onPressed: () => Navigator.pop(context), // quay lại
              ),
            ),
            Expanded(
              child: ListView(
                padding: const EdgeInsets.all(32),
                children: [
                  TextField(
                    controller: titleController,
                    maxLines: null,
                    style: const TextStyle(fontSize: 30),
                    decoration: const InputDecoration(
                      border: InputBorder.none,
                      hintText: 'Task title',
                    ),
                  ),
                  for (var i = 0; i < subtasks.length; i++)
                    Row(
                      children: [
                        Checkbox(
                          value: subtasks[i].done,
                          onChanged: (value) => setState(() {
                            subtasks[i] = Subtask(
                              subtasks[i].title,
                              done: value ?? false,
                            );
                          }),
                        ),
                        Expanded(child: Text(subtasks[i].title)),
                        IconButton(
                          icon: const Icon(Icons.close, size: 18),
                          onPressed: () => setState(() => subtasks.removeAt(i)),
                        ),
                      ],
                    ),
                  TextField(
                    controller: subtaskController,
                    onSubmitted: (_) => addSubtask(),
                    decoration: const InputDecoration(
                      border: InputBorder.none,
                      icon: Icon(Icons.check_box_outline_blank),
                      hintText: 'Add subtask',
                    ),
                  ),
                ],
              ),
            ),
            Padding(
              padding: const EdgeInsets.all(18),
              child: Column(
                children: [
                  Wrap(
                    spacing: 10,
                    children: [
                      for (final tag in ['HEALTH', 'WORK', 'MENTAL HEALTH'])
                        FilterChip(
                          label: Text(tag),
                          selected: tags.contains(tag),
                          onSelected: (on) => setState(
                            () => on ? tags.add(tag) : tags.remove(tag),
                          ),
                        ),
                    ],
                  ),
                  if (time != null)
                    InputChip(
                      label: Text(
                        '${time.day}/${time.month}/${time.year} '
                        '${TimeOfDay.fromDateTime(time).format(context)}',
                      ),
                      onDeleted: () => setState(() => reminder = null),
                    ),
                  const SizedBox(height: 12),
                  Row(
                    children: [
                      IconButton.filledTonal(
                        icon: const Icon(Icons.more_time),
                        onPressed: pickReminder,
                      ),
                      const SizedBox(width: 12),
                      Expanded(
                        child: FilledButton(
                          onPressed: save,
                          child: const Text('Save'),
                        ),
                      ),
                    ],
                  ),
                ],
              ),
            ),
          ],
        ),
      ),
    );
  }
}
