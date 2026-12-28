import 'package:flutter/material.dart';
import '../theme.dart';
import 'common.dart';

class IngredientChecklist extends StatefulWidget {
  final String mealId;
  final List<({String name, String measure})> items;
  const IngredientChecklist(
      {super.key, required this.mealId, required this.items});

  @override
  State<IngredientChecklist> createState() => _State();
}

class _State extends State<IngredientChecklist> {
  // 0 = none, 1 = bought, 2 = measured
  static final Map<String, List<int>> saved = {};
  late final levels = saved.putIfAbsent(
      widget.mealId, () => List.filled(widget.items.length, 0));

  Widget half(IconData icon, String text, bool done, VoidCallback? onTap) {
    final color = done
        ? cream
        : onTap == null
        ? Colors.black26
        : orange;
    return InkWell(
      onTap: onTap,
      child: Container(
        height: 30,
        padding: const EdgeInsets.symmetric(horizontal: 8),
        color: done ? orange.withValues(alpha: .85) : Colors.transparent,
        child: Row(mainAxisSize: MainAxisSize.min, children: [
          Icon(done ? Icons.check : icon, size: 13, color: color),
          const SizedBox(width: 4),
          Text(text,
              style: TextStyle(
                  fontSize: 10, fontWeight: FontWeight.w700, color: color)),
        ]),
      ),
    );
  }

  Widget capsule(int i) => Glass(
    radius: 30,
    child: Material(
      color: Colors.transparent,
      child: Row(mainAxisSize: MainAxisSize.min, children: [
        half(
            Icons.shopping_basket_outlined,
            'Bought',
            levels[i] > 0,
                () => setState(() => levels[i] = levels[i] > 0 ? 0 : 1)),
        Container(width: 1, height: 30, color: orange),
        half(
            Icons.scale_outlined,
            'Measured',
            levels[i] == 2,
            levels[i] == 0
                ? null
                : () =>
                setState(() => levels[i] = levels[i] == 2 ? 1 : 2)),
      ]),
    ),
  );

  @override
  Widget build(BuildContext context) {
    final total = levels.length;
    final ready = levels.where((l) => l == 2).length;
    final points = levels.fold(0, (a, b) => a + b);
    return Column(crossAxisAlignment: CrossAxisAlignment.stretch, children: [
      const Text('First mark what you’ve bought, then what you’ve measured.',
          textAlign: TextAlign.center, style: TextStyle(fontSize: 12)),
      const SizedBox(height: 10),
      LinearProgressIndicator(
          value: total == 0 ? 0 : points / (total * 2),
          minHeight: 6,
          color: orange,
          backgroundColor: peach,
          borderRadius: BorderRadius.circular(6)),
      const SizedBox(height: 6),
      Text('$ready of $total ready', textAlign: TextAlign.center),
      const SizedBox(height: 4),
      for (var i = 0; i < total; i++) ...[
        Padding(
          padding: const EdgeInsets.symmetric(vertical: 6),
          child: Row(children: [
            Expanded(
              child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Text(widget.items[i].name, style: heading(14)),
                    Text(widget.items[i].measure,
                        style: const TextStyle(fontSize: 12, color: orange)),
                  ]),
            ),
            const SizedBox(width: 8),
            capsule(i),
          ]),
        ),
        if (i < total - 1) const Divider(height: 1, color: peach),
      ],
    ]);
  }
}