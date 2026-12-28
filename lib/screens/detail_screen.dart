import 'package:flutter/material.dart';
import 'package:url_launcher/url_launcher.dart';
import '../models/meal.dart';
import '../services/meal_api.dart';
import '../theme.dart';
import '../widgets/common.dart';
import '../widgets/ingredient_checklist.dart';

const _countries = {
  'Algerian': 'dz', 'American': 'us', 'Argentinian': 'ar',
  'Australian': 'au', 'British': 'gb', 'Canadian': 'ca',
  'Chinese': 'cn', 'Croatian': 'hr', 'Dutch': 'nl', 'Egyptian': 'eg',
  'Filipino': 'ph', 'French': 'fr', 'Greek': 'gr', 'Indian': 'in',
  'Irish': 'ie', 'Italian': 'it', 'Jamaican': 'jm', 'Japanese': 'jp',
  'Kenyan': 'ke', 'Malaysian': 'my', 'Mexican': 'mx', 'Moroccan': 'ma',
  'Norwegian': 'no', 'Polish': 'pl', 'Portuguese': 'pt', 'Russian': 'ru',
  'Saudi Arabian': 'sa', 'Slovakian': 'sk', 'Spanish': 'es',
  'Syrian': 'sy', 'Thai': 'th', 'Tunisian': 'tn', 'Turkish': 'tr',
  'Ukrainian': 'ua', 'Uruguayan': 'uy', 'Venezuelan': 've',
  'Vietnamese': 'vn',
};

class DetailScreen extends StatefulWidget {
  final String? id;
  const DetailScreen({super.key, this.id});

  @override
  State<DetailScreen> createState() => _State();
}

class _State extends State<DetailScreen> {
  late Future<Meal> future = fetch();
  bool steps = false;

  Future<Meal> fetch() =>
      widget.id == null ? MealApi.random() : MealApi.lookup(widget.id!);

  Widget photo(Meal meal) {
    final code = _countries[meal.area];
    return Center(
      child: SizedBox(
        width: 290,
        height: 290,
        child: Stack(children: [
          Container(
            decoration: BoxDecoration(
              shape: BoxShape.circle,
              boxShadow: const [
                BoxShadow(
                    color: Color(0x55804020),
                    blurRadius: 32,
                    offset: Offset(0, 16))
              ],
              image: DecorationImage(
                  image: NetworkImage(meal.image), fit: BoxFit.cover),
            ),
          ),
          if (code != null)
            Positioned(
              top: 8,
              right: 8,
              child: Container(
                width: 60,
                height: 60,
                decoration: BoxDecoration(
                  shape: BoxShape.circle,
                  boxShadow: softShadow,
                  image: DecorationImage(
                    image: NetworkImage('https://flagcdn.com/w160/$code.png'),
                    fit: BoxFit.cover,
                  ),
                ),
              ),
            ),
        ]),
      ),
    );
  }

  @override
  Widget build(BuildContext context) => MenuPage(
    title: 'Recipe',
    child: AsyncView<Meal>(
      future: future,
      onRetry: () => setState(() {
        future = fetch();
      }),
      builder: (meal) => ListView(
        padding: const EdgeInsets.fromLTRB(20, 8, 20, 32),
        children: [
          photo(meal),
          const SizedBox(height: 28),
          Text(meal.name,
              textAlign: TextAlign.center, style: heading(28)),
          const SizedBox(height: 20),
          SegmentedButton<bool>(
            showSelectedIcon: false,
            segments: const [
              ButtonSegment(value: false, label: Text('Ingredients')),
              ButtonSegment(value: true, label: Text('Method')),
            ],
            selected: {steps},
            onSelectionChanged: (s) => setState(() => steps = s.first),
          ),
          const SizedBox(height: 20),
          if (steps)
            Text(meal.instructions, style: const TextStyle(height: 1.8))
          else
            IngredientChecklist(
                key: ValueKey(meal.id),
                mealId: meal.id,
                items: meal.ingredients),
          if (meal.youtube.isNotEmpty) ...[
            const SizedBox(height: 24),
            FilledButton.icon(
              icon: const Icon(Icons.play_arrow_rounded),
              label: const Text('Watch on YouTube'),
              onPressed: () => launchUrl(Uri.parse(meal.youtube),
                  mode: LaunchMode.externalApplication),
            ),
          ],
        ],
      ),
    ),
  );
}