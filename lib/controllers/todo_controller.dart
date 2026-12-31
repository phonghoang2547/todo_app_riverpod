import 'package:flutter_riverpod/flutter_riverpod.dart';

import '../models/todo.dart';

class TodoController extends Notifier<List<Todo>> {
  @override
  List<Todo> build() {
    return const [
      Todo(id: '1', title: 'Uống 8 ly nước'),
      Todo(id: '2', title: 'Sửa file PDF'),
      Todo(id: '3', title: 'Đi bộ 30 phút'),
      Todo(id: '4', title: 'Ngủ đủ 8 tiếng'),
    ];
  }

  void toggle(String id) {
    state = [
      for (final todo in state)
        if (todo.id == id) todo.toggled() else todo,
    ];
  }

  void add(String title) {
    if (title.trim().isEmpty) return;
    final id = DateTime.now().microsecondsSinceEpoch.toString();
    state = [...state, Todo(id: id, title: title.trim())];
  }

  void save(Todo edited) {
    state = [
      for (final todo in state)
        if (todo.id == edited.id) edited else todo,
    ];
  }
}

final todoProvider = NotifierProvider<TodoController, List<Todo>>(
  TodoController.new,
);
