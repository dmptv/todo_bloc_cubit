import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';

import '../bloc/search/search_bloc.dart';
import '../cubit/todo_cubit.dart';
import '../cubit/todo_state.dart';

class TodoList extends StatelessWidget {
  const TodoList({super.key});

  @override
  Widget build(BuildContext context) {
    return BlocBuilder<TodoCubit, TodoState>(
      builder: (context, todoState) {
        return BlocBuilder<SearchBloc, String>(
          builder: (context, query) {
            final todos = todoState.visibleTodos.where((t) {
              return query.isEmpty ||
                  t.title.toLowerCase().contains(query.toLowerCase());
            }).toList();

            if (todos.isEmpty) {
              return const Padding(
                padding: EdgeInsets.all(24),
                child: Center(child: Text('No todos')),
              );
            }

            return ListView.builder(
              shrinkWrap: true,
              physics: const NeverScrollableScrollPhysics(),
              itemCount: todos.length,
              itemBuilder: (context, index) {
                final todo = todos[index];
                return CheckboxListTile(
                  value: todo.completed,
                  title: Text(
                    todo.title,
                    style: todo.completed
                        ? const TextStyle(decoration: TextDecoration.lineThrough)
                        : null,
                  ),
                  onChanged: (_) =>
                      context.read<TodoCubit>().toggleTodo(todo.id),
                  secondary: IconButton(
                    icon: const Icon(Icons.delete_outline),
                    onPressed: () =>
                        context.read<TodoCubit>().deleteTodo(todo.id),
                  ),
                );
              },
            );
          },
        );
      },
    );
  }
}
