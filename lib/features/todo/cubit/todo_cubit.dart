import 'dart:math';

import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:uuid/uuid.dart';

import '../models/todo.dart';
import '../services/todo_repository.dart';
import 'todo_state.dart';

/// Plain-method Cubit: no events, just direct calls that emit new state.
class TodoCubit extends Cubit<TodoState> {
  TodoCubit({required this.repository, required this.onAction})
    : super(TodoState(todos: repository.load()));

  final TodoRepository repository;

  /// Reports a human-readable description of every mutation, so the UI can
  /// forward it into [HistoryBloc] without coupling the two directly.
  final void Function(String action) onAction;

  final _uuid = const Uuid();
  final _random = Random();

  void addTodo(String title) {
    final trimmed = title.trim();
    if (trimmed.isEmpty) return;
    final category =
        TodoCategory.values[_random.nextInt(TodoCategory.values.length)];
    final todo = Todo(id: _uuid.v4(), title: trimmed, category: category);
    _emitAndPersist(state.copyWith(todos: [...state.todos, todo]));
    onAction('Added "${todo.title}"');
  }

  void toggleTodo(String id) {
    final todos = [
      for (final t in state.todos)
        if (t.id == id) t.copyWith(completed: !t.completed) else t,
    ];
    _emitAndPersist(state.copyWith(todos: todos));
    final todo = todos.firstWhere((t) => t.id == id);
    onAction('${todo.completed ? "Completed" : "Reopened"} "${todo.title}"');
  }

  void deleteTodo(String id) {
    final todo = state.todos.firstWhere((t) => t.id == id);
    _emitAndPersist(
      state.copyWith(todos: state.todos.where((t) => t.id != id).toList()),
    );
    onAction('Deleted "${todo.title}"');
  }

  void setFilter(TodoFilter filter) {
    emit(state.copyWith(filter: filter));
  }

  void _emitAndPersist(TodoState newState) {
    emit(newState);
    repository.save(newState.todos);
  }
}
