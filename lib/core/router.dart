import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:go_router/go_router.dart';

import '../features/history/widgets/history_panel.dart';
import '../features/todo/screens/categories_screen.dart';
import '../features/todo/screens/todo_screen.dart';
import '../features/world_clock/cubit/world_clock_cubit.dart';
import '../features/world_clock/services/time_api_client.dart';
import '../features/world_clock/widgets/world_clock_panel.dart';

final appRouter = GoRouter(
  routes: [
    GoRoute(
      path: '/',
      builder: (context, state) => const TodoScreen(),
      routes: [
        GoRoute(
          path: 'history',
          builder: (context, state) => const HistoryPanel(),
        ),
        GoRoute(
          path: 'categories',
          builder: (context, state) => const CategoriesScreen(),
        ),
        GoRoute(
          path: 'world-clock',
          builder: (context, state) => BlocProvider(
            create: (_) => WorldClockCubit(TimeApiClient())..loadTimes(),
            child: const WorldClockPanel(),
          ),
        ),
      ],
    ),
  ],
);
