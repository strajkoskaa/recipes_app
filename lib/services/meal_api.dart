import 'dart:convert';
import 'package:http/http.dart' as http;
import '../models/category.dart';
import '../models/meal.dart';

class MealApi {
  static final Map<String, Future<Meal>> _details = {};

  static Future<List<dynamic>> _get(String path, String key,
      [Map<String, String>? query]) async {
    final uri = Uri.https('www.themealdb.com', '/api/json/v1/1/$path', query);
    final response = await http.get(uri).timeout(const Duration(seconds: 15));
    if (response.statusCode != 200) {
      throw Exception('HTTP ${response.statusCode}');
    }
    return jsonDecode(response.body)[key] ?? [];
  }

  static Future<List<Category>> categories() async =>
      (await _get('categories.php', 'categories'))
          .map((e) => Category.fromJson(e))
          .toList();

  static Future<List<Meal>> _meals(String path,
      [Map<String, String>? query]) async =>
      (await _get(path, 'meals', query)).map((e) => Meal.fromJson(e)).toList();

  static Future<List<Meal>> byCategory(String category) =>
      _meals('filter.php', {'c': category});

  static Future<List<Meal>> search(String text, String category) async =>
      (await _meals('search.php', {'s': text}))
          .where((m) => m.category == category)
          .toList();

  static Future<Meal> lookup(String id) async =>
      (await _meals('lookup.php', {'i': id})).first;

  static Future<Meal> details(String id) => _details.putIfAbsent(
      id,
          () => lookup(id).catchError((Object error) {
        _details.remove(id);
        throw error;
      }));

  static Future<Meal> random() async => (await _meals('random.php')).first;
}