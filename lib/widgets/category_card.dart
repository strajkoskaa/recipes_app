import 'dart:ui';
import 'package:flutter/material.dart';
import '../models/category.dart';
import '../theme.dart';
import 'common.dart';

class CategoryCard extends StatelessWidget {
  final Category category;
  final VoidCallback onTap;
  const CategoryCard({super.key, required this.category, required this.onTap});

  static const _round = ['Breakfast', 'Goat'];

  Widget picture() => _round.contains(category.name)
      ? Center(
    child: ClipOval(
      child: Image.network(category.image,
          width: 112, height: 112, fit: BoxFit.cover),
    ),
  )
      : Image.network(category.image, fit: BoxFit.contain);

  @override
  Widget build(BuildContext context) => GestureDetector(
    behavior: HitTestBehavior.opaque,
    onTap: onTap,
    child: Stack(children: [
      Positioned.fill(
        top: 26,
        left: 7,
        right: 7,
        child: Glass(
          child: Padding(
            padding: const EdgeInsets.fromLTRB(10, 96, 10, 8),
            child: Column(children: [
              Text(category.name,
                  maxLines: 1,
                  overflow: TextOverflow.ellipsis,
                  style: heading(17)),
              const SizedBox(height: 4),
              Flexible(
                child: Text(category.description,
                    maxLines: 2,
                    overflow: TextOverflow.ellipsis,
                    textAlign: TextAlign.center,
                    style: TextStyle(
                        fontSize: 11,
                        height: 1.4,
                        color: brown.withValues(alpha: .75))),
              ),
            ]),
          ),
        ),
      ),
      Positioned(
        top: 0,
        left: 0,
        right: 0,
        height: 118,
        child: Transform.rotate(
          angle: -0.05,
          child: Stack(fit: StackFit.expand, children: [
            Transform.translate(
              offset: const Offset(0, 8),
              child: ImageFiltered(
                imageFilter: ImageFilter.blur(
                    sigmaX: 6, sigmaY: 6, tileMode: TileMode.decal),
                child: ColorFiltered(
                  colorFilter: const ColorFilter.mode(
                      Color(0x44703010), BlendMode.srcIn),
                  child: picture(),
                ),
              ),
            ),
            picture(),
          ]),
        ),
      ),
    ]),
  );
}