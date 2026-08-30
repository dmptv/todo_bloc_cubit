import 'package:flutter/material.dart';
import 'package:shared_preferences/shared_preferences.dart';

import 'core/app.dart';
import 'features/todo/services/todo_repository.dart';

export 'core/app.dart' show MyApp;

void main() async {
  WidgetsFlutterBinding.ensureInitialized();
  final prefs = await SharedPreferences.getInstance();
  runApp(MyApp(todoRepository: TodoRepository(prefs)));
}
