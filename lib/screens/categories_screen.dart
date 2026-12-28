import 'package:flutter/material.dart';
import '../models/category.dart';
import '../services/meal_api.dart';
import '../theme.dart';
import '../widgets/category_card.dart';
import '../widgets/common.dart';
import 'detail_screen.dart';
import 'meals_screen.dart';

class CategoriesScreen extends StatefulWidget {
  const CategoriesScreen({super.key});

  @override
  State<CategoriesScreen> createState() => _State();
}

class _State extends State<CategoriesScreen> {
  late Future<List<Category>> future = MealApi.categories();
  String query = '';

  void open(Widget screen) =>
      Navigator.push(context, MaterialPageRoute(builder: (_) => screen));

  @override
  Widget build(BuildContext context) => MenuPage(
    title: 'What’s cooking?',
    actions: [
      TextButton.icon(
        onPressed: () => open(const DetailScreen()),
        icon: const Icon(Icons.casino_outlined, color: brown),
        label: const Text('Random\nrecipe',
            style: TextStyle(
                fontSize: 11,
                height: 1.2,
                fontWeight: FontWeight.w700)),
      ),
      const SizedBox(width: 8),
    ],
    child: Column(children: [
      SearchField(
          hint: 'Search categories',
          onChanged: (v) => setState(() => query = v.trim().toLowerCase())),
      Expanded(
        child: AsyncView<List<Category>>(
          future: future,
          onRetry: () => setState(() {
            future = MealApi.categories();
          }),
          builder: (all) {
            final list = all
                .where((c) => c.name.toLowerCase().contains(query))
                .toList();
            return GridView.builder(
              padding: const EdgeInsets.fromLTRB(16, 8, 16, 24),
              gridDelegate:
              const SliverGridDelegateWithFixedCrossAxisCount(
                  crossAxisCount: 2,
                  mainAxisExtent: 200,
                  mainAxisSpacing: 16,
                  crossAxisSpacing: 12),
              itemCount: list.length,
              itemBuilder: (_, i) => CategoryCard(
                category: list[i],
                onTap: () => open(MealsScreen(category: list[i].name)),
              ),
            );
          },
        ),
      ),
    ]),
  );
}