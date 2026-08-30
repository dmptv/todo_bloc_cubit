import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';

import '../../history/widgets/history_panel.dart';
import '../../world_clock/cubit/world_clock_cubit.dart';
import '../../world_clock/services/time_api_client.dart';
import '../../world_clock/widgets/world_clock_panel.dart';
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
            icon: const Icon(Icons.public),
            tooltip: 'World clock',
            onPressed: () => Navigator.of(context).push(
              MaterialPageRoute(
                builder: (_) => BlocProvider(
                  create: (_) => WorldClockCubit(TimeApiClient())
                    ..loadTimes(),
                  child: const WorldClockPanel(),
                ),
              ),
            ),
          ),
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
