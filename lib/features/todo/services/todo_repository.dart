import 'dart:convert';

import 'package:shared_preferences/shared_preferences.dart';

import '../models/todo.dart';

/// Reads/writes the todo list as JSON under one key — the simplest
/// persistence that survives an app restart, backed by UserDefaults on iOS
/// and SharedPreferences on Android.
class TodoRepository {
  TodoRepository(this._prefs);

  static const _key = 'todos';

  final SharedPreferences _prefs;

  List<Todo> load() {
    final raw = _prefs.getString(_key);
    if (raw == null) return [];
    final decoded = jsonDecode(raw) as List<dynamic>;
    return decoded
        .map(
          (e) => Todo(
            id: e['id'] as String,
            title: e['title'] as String,
            completed: e['completed'] as bool,
            category: TodoCategory.values.byName(
              e['category'] as String? ?? TodoCategory.a.name,
            ),
          ),
        )
        .toList();
  }

  Future<void> save(List<Todo> todos) {
    final encoded = jsonEncode([
      for (final t in todos)
        {
          'id': t.id,
          'title': t.title,
          'completed': t.completed,
          'category': t.category.name,
        },
    ]);
    return _prefs.setString(_key, encoded);
  }
}
