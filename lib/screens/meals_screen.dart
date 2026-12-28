import 'dart:async';
import 'package:flutter/material.dart';
import '../models/meal.dart';
import '../services/meal_api.dart';
import '../theme.dart';
import '../widgets/common.dart';
import '../widgets/meal_card.dart';
import 'detail_screen.dart';

enum Sort { az, few, many }

class MealsScreen extends StatefulWidget {
  final String category;
  const MealsScreen({super.key, required this.category});

  @override
  State<MealsScreen> createState() => _State();
}

class _State extends State<MealsScreen> {
  String query = '';
  Sort? sort;
  Timer? debounce;
  late Future<List<Meal>> future = fetch();

  @override
  void dispose() {
    debounce?.cancel();
    super.dispose();
  }

  Future<List<Meal>> fetch() async {
    final order = sort;
    final list = query.isEmpty
        ? await MealApi.byCategory(widget.category)
        : await MealApi.search(query, widget.category);

    if (order == Sort.az) {
      list.sort(
              (a, b) => a.name.toLowerCase().compareTo(b.name.toLowerCase()));
    } else if (order != null) {
      final counts = <String, int>{};
      for (var i = 0; i < list.length; i += 8) {
        await Future.wait(list.skip(i).take(8).map((m) async {
          try {
            counts[m.id] =
                (await MealApi.details(m.id)).ingredients.length;
          } catch (_) {}
        }));
      }
      final missing = order == Sort.few ? 99 : 0;
      list.sort((a, b) {
        final x = counts[a.id] ?? missing, y = counts[b.id] ?? missing;
        return order == Sort.few ? x.compareTo(y) : y.compareTo(x);
      });
    }
    return list;
  }

  void load() => setState(() {
    future = fetch();
  });

  void onSearch(String value) {
    debounce?.cancel();
    debounce = Timer(const Duration(milliseconds: 400), () {
      query = value.trim();
      load();
    });
  }

  Widget chip(Sort value, IconData icon, String label) => Padding(
    padding: const EdgeInsets.only(right: 8),
    child: ChoiceChip(
      avatar: Icon(icon, size: 16, color: orange),
      label: Text(label),
      showCheckmark: false,
      selected: sort == value,
      backgroundColor: Colors.white.withValues(alpha: .55),
      selectedColor: peach,
      side: BorderSide.none,
      shape: const StadiumBorder(),
      onSelected: (selected) {
        sort = selected ? value : null;
        load();
      },
    ),
  );

  @override
  Widget build(BuildContext context) => MenuPage(
    title: widget.category,
    child: Column(children: [
      SearchField(hint: 'Search meals', onChanged: onSearch),
      SingleChildScrollView(
        scrollDirection: Axis.horizontal,
        padding: const EdgeInsets.symmetric(horizontal: 20),
        child: Row(children: [
          chip(Sort.az, Icons.sort_by_alpha, 'A–Z'),
          chip(Sort.few, Icons.arrow_upward, 'Fewest items'),
          chip(Sort.many, Icons.arrow_downward, 'Most items'),
        ]),
      ),
      Expanded(
        child: AsyncView<List<Meal>>(
          future: future,
          onRetry: load,
          builder: (meals) => meals.isEmpty
              ? const Center(child: Text('No meals found.'))
              : GridView.builder(
            padding: const EdgeInsets.fromLTRB(18, 10, 18, 24),
            gridDelegate:
            const SliverGridDelegateWithFixedCrossAxisCount(
                crossAxisCount: 2,
                mainAxisExtent: 250,
                mainAxisSpacing: 14,
                crossAxisSpacing: 14),
            itemCount: meals.length,
            itemBuilder: (_, i) => MealCard(
              meal: meals[i],
              onTap: () => Navigator.push(
                  context,
                  MaterialPageRoute(
                      builder: (_) =>
                          DetailScreen(id: meals[i].id))),
            ),
          ),
        ),
      ),
    ]),
  );
}