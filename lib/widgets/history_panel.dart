import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';

import '../bloc/history/history_bloc.dart';
import '../bloc/history/history_event.dart';
import '../bloc/history/history_state.dart';

class HistoryPanel extends StatelessWidget {
  const HistoryPanel({super.key});

  String _formatTime(DateTime t) {
    String two(int n) => n.toString().padLeft(2, '0');
    return '${two(t.hour)}:${two(t.minute)}:${two(t.second)}';
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text('Action history'),
        actions: [
          IconButton(
            icon: const Icon(Icons.delete_sweep),
            tooltip: 'Clear history',
            onPressed: () =>
                context.read<HistoryBloc>().add(const HistoryEvent.cleared()),
          ),
        ],
      ),
      body: BlocBuilder<HistoryBloc, HistoryState>(
        builder: (context, state) {
          if (state.entries.isEmpty) {
            return const Center(child: Text('No actions yet'));
          }
          return ListView.builder(
            itemCount: state.entries.length,
            itemBuilder: (context, index) {
              final entry = state.entries[index];
              return ListTile(
                dense: true,
                leading: Text(_formatTime(entry.timestamp)),
                title: Text(entry.description),
              );
            },
          );
        },
      ),
    );
  }
}
