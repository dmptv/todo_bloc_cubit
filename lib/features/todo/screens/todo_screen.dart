import 'package:flutter/material.dart';
import 'package:go_router/go_router.dart';

import '../widgets/filter_chips.dart';
import '../widgets/search_field.dart';
import '../widgets/todo_input.dart';
import '../widgets/todo_list.dart';

class TodoScreen extends StatelessWidget {
  const TodoScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text('Todo (Cubit) + History (Bloc)'),
        actions: [
          IconButton(
            icon: const Icon(Icons.category_outlined),
            tooltip: 'Categories',
            onPressed: () => context.push('/categories'),
          ),
          IconButton(
            icon: const Icon(Icons.public),
            tooltip: 'World clock',
            onPressed: () => context.push('/world-clock'),
          ),
          IconButton(
            icon: const Icon(Icons.history),
            tooltip: 'History',
            onPressed: () => context.push('/history'),
          ),
        ],
      ),
      body: const Column(
        children: [
          TodoInput(),
          SearchField(),
          FilterChipsRow(),
          Divider(height: 1),
          Expanded(child: SingleChildScrollView(child: TodoList())),
        ],
      ),
    );
  }
}
