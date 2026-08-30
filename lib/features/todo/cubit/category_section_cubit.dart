import 'package:flutter_bloc/flutter_bloc.dart';

/// Purely local UI state — one instance per [CategorySection] widget, not
/// shared through [BlocProvider] the way [TodoCubit] is. Demonstrates that a
/// Cubit can be scoped as tightly as a single widget's collapsed/expanded
/// flag instead of always living at the app root.
class CategorySectionCubit extends Cubit<bool> {
  CategorySectionCubit() : super(false);

  void toggle() => emit(!state);
}
