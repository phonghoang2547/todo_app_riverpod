class Subtask {
  const Subtask(this.title, {this.done = false});

  final String title;
  final bool done;
}

class Todo {
  const Todo({
    required this.id,
    required this.title,
    this.isDone = false,
    this.subtasks = const [],
    this.tags = const {},
    this.reminder,
  });

  final String id;
  final String title;
  final bool isDone;
  final List<Subtask> subtasks;
  final Set<String> tags;
  final DateTime? reminder;

  Todo toggled() {
    return Todo(
      id: id,
      title: title,
      isDone: !isDone,
      subtasks: subtasks,
      tags: tags,
      reminder: reminder,
    );
  }
}
