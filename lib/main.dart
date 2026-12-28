import 'package:flutter/material.dart';
import 'screens/categories_screen.dart';
import 'theme.dart';

void main() => runApp(MaterialApp(
  debugShowCheckedModeBanner: false,
  theme: appTheme(),
  scrollBehavior: const MaterialScrollBehavior().copyWith(overscroll: true),
  home: const CategoriesScreen(),
));