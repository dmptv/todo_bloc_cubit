import 'package:flutter/material.dart';

import '../models/todo.dart';
import '../widgets/category_section.dart';

class CategoriesScreen extends StatelessWidget {
  const CategoriesScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text('Categories')),
      body: ListView(
        padding: const EdgeInsets.symmetric(vertical: 8),
        children: const [
          CategorySection(category: TodoCategory.a),
          CategorySection(category: TodoCategory.b),
          CategorySection(category: TodoCategory.c),
        ],
      ),
    );
  }
}
