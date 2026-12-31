import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';

import 'views/todo_page.dart';

void main() {
  runApp(const ProviderScope(child: TaskApp()));
}

class TaskApp extends StatelessWidget {
  const TaskApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      debugShowCheckedModeBanner: false,
      theme: ThemeData(
        colorScheme: const ColorScheme.light(primary: Color(0xFF353432)),
        scaffoldBackgroundColor: Colors.white,
      ),
      home: const TodoPage(),
    );
  }
}
