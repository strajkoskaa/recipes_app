class Meal {
  final String id, name, image, category, area, instructions, youtube;
  final List<({String name, String measure})> ingredients;

  Meal.fromJson(Map<String, dynamic> json)
      : id = json['idMeal'] ?? '',
        name = json['strMeal'] ?? '',
        image = json['strMealThumb'] ?? '',
        category = json['strCategory'] ?? '',
        area = json['strArea'] ?? '',
        instructions = json['strInstructions'] ?? '',
        youtube = json['strYoutube'] ?? '',
        ingredients = [
          for (var i = 1; i <= 20; i++)
            if ('${json['strIngredient$i'] ?? ''}'.trim().isNotEmpty)
              (
              name: '${json['strIngredient$i']}'.trim(),
              measure: '${json['strMeasure$i'] ?? ''}'.trim()
              )
        ];
}