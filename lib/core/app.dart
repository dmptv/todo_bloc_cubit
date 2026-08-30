import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';

import '../features/history/bloc/history_bloc.dart';
import '../features/history/bloc/history_event.dart';
import '../features/todo/bloc/search_bloc.dart';
import '../features/todo/cubit/todo_cubit.dart';
import '../features/todo/screens/todo_screen.dart';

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
