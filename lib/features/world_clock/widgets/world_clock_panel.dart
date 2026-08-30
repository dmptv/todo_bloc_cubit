import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';

import '../cubit/world_clock_cubit.dart';
import '../cubit/world_clock_state.dart';

class WorldClockPanel extends StatelessWidget {
  const WorldClockPanel({super.key});

  String _formatTime(DateTime t) {
    String two(int n) => n.toString().padLeft(2, '0');
    return '${two(t.hour)}:${two(t.minute)}:${two(t.second)}';
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text('World clock'),
        actions: [
          IconButton(
            icon: const Icon(Icons.refresh),
            tooltip: 'Refresh',
            onPressed: () => context.read<WorldClockCubit>().loadTimes(),
          ),
        ],
      ),
      body: BlocBuilder<WorldClockCubit, WorldClockState>(
        builder: (context, state) {
          return switch (state) {
            WorldClockInitial() || WorldClockLoading() =>
              const Center(child: CircularProgressIndicator()),
            WorldClockFailure(:final message) => Center(
              child: Padding(
                padding: const EdgeInsets.all(24),
                child: Text('Failed to load times: $message'),
              ),
            ),
            WorldClockLoaded(:final times) => ListView(
              children: [
                for (final t in times)
                  ListTile(
                    leading: const Icon(Icons.public),
                    title: Text(t.label),
                    subtitle: Text(t.timeZone),
                    trailing: Text(
                      _formatTime(t.dateTime),
                      style: const TextStyle(
                        fontFeatures: [FontFeature.tabularFigures()],
                        fontSize: 18,
                      ),
                    ),
                  ),
              ],
            ),
          };
        },
      ),
    );
  }
}
