import 'package:freezed_annotation/freezed_annotation.dart';

import '../models/todo.dart';

part 'todo_state.freezed.dart';

@freezed
class TodoState with _$TodoState {
  const factory TodoState({
    @Default(<Todo>[]) List<Todo> todos,
    @Default(TodoFilter.all) TodoFilter filter,
  }) = _TodoState;
}

extension TodoStateX on TodoState {
  List<Todo> get visibleTodos {
    switch (filter) {
      case TodoFilter.active:
        return todos.where((t) => !t.completed).toList();
      case TodoFilter.completed:
        return todos.where((t) => t.completed).toList();
      case TodoFilter.all:
        return todos;
    }
  }
}
