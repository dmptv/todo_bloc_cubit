import 'package:freezed_annotation/freezed_annotation.dart';

part 'todo.freezed.dart';

@freezed
class Todo with _$Todo {
  const factory Todo({
    required String id,
    required String title,
    required TodoCategory category,
    @Default(false) bool completed,
  }) = _Todo;
}

enum TodoFilter { all, active, completed }

enum TodoCategory { a, b, c }
