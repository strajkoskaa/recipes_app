# Апликација за рецепти

**Лабораториска вежба бр. 2** по предметот **Мобилни информациски системи**  
Индекс: **236048**

### Опис
Flutter апликација за прегледување рецепти со податоци од [TheMealDB API](https://www.themealdb.com/api.php). Овозможува пребарување на категории и јадења, подредување на рецептите, детален приказ на рецепт, следење на купени и измерени намирници и приказ на рандом рецепт.

### Екрани
<table>
  <tr>
    <th colspan="2" align="center">Категории</th>
    <th colspan="2" align="center">Јадења по категорија</th>
    <th align="center">Детален приказ</th>
  </tr>
  <tr>
    <td width="20%" align="center"><img src="screenshots/categories.jpg" width="135" alt="Листа на категории"></td>
    <td width="20%" align="center"><img src="screenshots/category_search.jpg" width="135" alt="Пребарување категории"></td>
    <td width="20%" align="center"><img src="screenshots/meals.jpg" width="135" alt="Јадења по категорија"></td>
    <td width="20%" align="center"><img src="screenshots/meal_search.jpg" width="135" alt="Пребарување јадења"></td>
    <td width="20%" align="center"><img src="screenshots/detail.jpg" width="135" alt="Детален приказ на рецепт"></td>
  </tr>
</table>

### Функционалности
- Картички со сите категории (слика, име и краток опис) и пребарување
- Grid приказ на јадењата, со број на намирници и ознака за видео
- Пребарување јадења во избраната категорија
- Подредување по азбучен ред или по број на намирници
- Рецепт со слика, знаме на земјата, намирници, постапка и YouTube линк
- Означување на купени и измерени намирници
- Рандом рецепт преку копчето во AppBar

### API повици

| Намена | Endpoint |
|---|---|
| Категории | `categories.php` |
| Јадења по категорија | `filter.php?c={category}` |
| Пребарување | `search.php?s={query}` |
| Детален рецепт | `lookup.php?i={id}` |
| Рандом рецепт | `random.php` |

### Структура

```
lib/
├── main.dart
├── theme.dart   (боите и фонтовите)
├── models/      (Category, Meal)
├── services/    (повици кон API)
├── screens/     (категории, јадења и детален екран)
└── widgets/     (картички, листа на намирници и други компоненти)
```

### Стартување

```
flutter doctor
flutter pub get
flutter run
```
