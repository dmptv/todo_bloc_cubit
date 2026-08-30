import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';

import '../cubit/todo_cubit.dart';
import '../models/todo.dart';

class FilterChipsRow extends StatelessWidget {
  const FilterChipsRow({super.key});

  @override
  Widget build(BuildContext context) {
    final filter = context.watch<TodoCubit>().state.filter;
    return Padding(
      padding: const EdgeInsets.symmetric(horizontal: 12, vertical: 8),
      child: Wrap(
        spacing: 8,
        children: TodoFilter.values.map((f) {
          return ChoiceChip(
            label: Text(f.name),
            selected: filter == f,
            onSelected: (_) => context.read<TodoCubit>().setFilter(f),
          );
        }).toList(),
      ),
    );
  }
}
