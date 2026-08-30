import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';

import '../cubit/category_section_cubit.dart';
import '../cubit/todo_cubit.dart';
import '../models/todo.dart';

extension on TodoCategory {
  String get label => switch (this) {
    TodoCategory.a => 'Category A',
    TodoCategory.b => 'Category B',
    TodoCategory.c => 'Category C',
  };
}

/// One category's block of todos. Each instance owns its own
/// [CategorySectionCubit] for the collapsed/expanded flag — three
/// [CategorySection]s on screen means three independent Cubits, none of them
/// visible to, or shared with, their siblings.
class CategorySection extends StatelessWidget {
  const CategorySection({required this.category, super.key});

  final TodoCategory category;

  @override
  Widget build(BuildContext context) {
    return BlocProvider(
      create: (_) => CategorySectionCubit(),
      child: _CategorySectionBody(category: category),
    );
  }
}

class _CategorySectionBody extends StatelessWidget {
  const _CategorySectionBody({required this.category});

  final TodoCategory category;

  @override
  Widget build(BuildContext context) {
    final todos = context
        .watch<TodoCubit>()
        .state
        .todos
        .where((t) => t.category == category)
        .toList();
    final collapsed = context.watch<CategorySectionCubit>().state;

    return Card(
      margin: const EdgeInsets.symmetric(horizontal: 12, vertical: 6),
      child: Column(
        children: [
          ListTile(
            onTap: () => context.read<CategorySectionCubit>().toggle(),
            title: Text(category.label),
            trailing: Row(
              mainAxisSize: MainAxisSize.min,
              children: [
                Chip(label: Text('${todos.length}')),
                Icon(collapsed ? Icons.expand_more : Icons.expand_less),
              ],
            ),
          ),
          if (!collapsed)
            if (todos.isEmpty)
              const Padding(
                padding: EdgeInsets.only(bottom: 16),
                child: Text('No todos in this category'),
              )
            else
              for (final todo in todos)
                CheckboxListTile(
                  value: todo.completed,
                  title: Text(
                    todo.title,
                    style: todo.completed
                        ? const TextStyle(
                            decoration: TextDecoration.lineThrough,
                          )
                        : null,
                  ),
                  onChanged: (_) =>
                      context.read<TodoCubit>().toggleTodo(todo.id),
                  secondary: IconButton(
                    icon: const Icon(Icons.delete_outline),
                    onPressed: () =>
                        context.read<TodoCubit>().deleteTodo(todo.id),
                  ),
                ),
        ],
      ),
    );
  }
}
