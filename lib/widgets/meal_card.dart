import 'package:flutter/material.dart';
import '../models/meal.dart';
import '../services/meal_api.dart';
import '../theme.dart';

class MealCard extends StatelessWidget {
  final Meal meal;
  final VoidCallback onTap;
  const MealCard({super.key, required this.meal, required this.onTap});

  Widget badges() => FutureBuilder<Meal>(
    key: ValueKey(meal.id),
    future: MealApi.details(meal.id),
    builder: (context, snapshot) {
      final details = snapshot.data;
      if (details == null) return const SizedBox.shrink();
      return Row(children: [
        Container(
          height: 30,
          padding: const EdgeInsets.symmetric(horizontal: 9),
          decoration: BoxDecoration(
              color: cream.withValues(alpha: .92),
              borderRadius: BorderRadius.circular(30)),
          child: Row(children: [
            const Icon(Icons.shopping_basket_outlined,
                size: 14, color: orange),
            const SizedBox(width: 4),
            Text('${details.ingredients.length} items',
                style: const TextStyle(
                    fontSize: 11, fontWeight: FontWeight.w700)),
          ]),
        ),
        const Spacer(),
        if (details.youtube.isNotEmpty)
          const CircleAvatar(
            radius: 15,
            backgroundColor: orange,
            child: Icon(Icons.videocam_rounded, size: 17, color: cream),
          ),
      ]);
    },
  );

  @override
  Widget build(BuildContext context) => Material(
    color: Colors.white.withValues(alpha: .55),
    borderRadius: BorderRadius.circular(26),
    clipBehavior: Clip.antiAlias,
    child: InkWell(
      onTap: onTap,
      child: Column(
          crossAxisAlignment: CrossAxisAlignment.stretch,
          children: [
            Expanded(
              child: Stack(fit: StackFit.expand, children: [
                Image.network(meal.image, fit: BoxFit.cover),
                Positioned(top: 8, left: 8, right: 8, child: badges()),
              ]),
            ),
            Padding(
              padding: const EdgeInsets.fromLTRB(12, 10, 12, 10),
              child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    SizedBox(
                      height: 36,
                      child: Text(meal.name,
                          maxLines: 2,
                          overflow: TextOverflow.ellipsis,
                          style: heading(14)),
                    ),
                    const SizedBox(height: 6),
                    const Row(children: [
                      Expanded(
                        child: Text('View recipe',
                            style: TextStyle(
                                fontSize: 11,
                                fontWeight: FontWeight.w700,
                                color: orange)),
                      ),
                      Icon(Icons.arrow_forward_rounded,
                          size: 16, color: orange),
                    ]),
                  ]),
            ),
          ]),
    ),
  );
}