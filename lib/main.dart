import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';

import 'bloc/history/history_bloc.dart';
import 'bloc/history/history_event.dart';
import 'bloc/search/search_bloc.dart';
import 'cubit/todo_cubit.dart';
import 'widgets/filter_chips.dart';
import 'widgets/history_panel.dart';
import 'widgets/search_field.dart';
import 'widgets/todo_input.dart';
import 'widgets/todo_list.dart';

void main() {
  runApp(const MyApp());
}

class MyApp extends StatelessWidget {
  const MyApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MultiBlocProvider(
      providers: [
        BlocProvider<HistoryBloc>(create: (_) => HistoryBloc()),
        BlocProvider<SearchBloc>(create: (_) => SearchBloc()),
        // TodoCubit reports each mutation to HistoryBloc via a plain
        // callback — the two stay decoupled at the type level, but the
        // wiring shows how a Cubit and a BLoC compose in one app.
        BlocProvider<TodoCubit>(
          create: (context) => TodoCubit(
            onAction: (description) => context
                .read<HistoryBloc>()
                .add(HistoryEvent.entryAdded(description)),
          ),
        ),
      ],
      child: MaterialApp(
        title: 'Todo: Bloc + Cubit',
        theme: ThemeData(colorSchemeSeed: Colors.teal, useMaterial3: true),
        home: const TodoScreen(),
      ),
    );
  }
}

class TodoScreen extends StatelessWidget {
  const TodoScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text('Todo (Cubit) + History (Bloc)'),
        actions: [
          IconButton(
            icon: const Icon(Icons.history),
            tooltip: 'History',
            onPressed: () => Navigator.of(context).push(
              MaterialPageRoute(builder: (_) => const HistoryPanel()),
            ),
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
