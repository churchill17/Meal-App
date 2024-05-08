import 'dart:convert';
import 'package:flutter/material.dart';
import 'package:http/http.dart' as http;
import 'package:meal_app/providers/meal.dart';
import 'package:meal_app/screens/new_meal_screen.dart';

class Meals with ChangeNotifier {
  List<Meal> _items = [
    Meal(
      id: 'm1',
      categories: 'c4',
      title: 'Spaghetti with Tomato Sauce',
      affordability: 'Affordable',
      complexity: 'Simple',
      imageUrl:
          'https://upload.wikimedia.org/wikipedia/commons/thumb/2/20/Spaghetti_Bolognese_mit_Parmesan_oder_Grana_Padano.jpg/800px-Spaghetti_Bolognese_mit_Parmesan_oder_Grana_Padano.jpg',
      duration: 20,
      ingredients: '300g Cattle Hack',
      steps: 'Form 2 patties',
      isGlutenFree: false,
      isVegan: true,
      isVegetarian: true,
      isLactoseFree: true,
    ),
    Meal(
      id: 'm2',
      categories: 'c4',
      title: 'Toast Hawaii',
      affordability: 'Affordable',
      complexity: 'Simple',
      imageUrl:
          'https://cdn.pixabay.com/photo/2018/07/11/21/51/toast-3532016_1280.jpg',
      duration: 10,
      ingredients: '300g Cattle Hack',
      steps: 'Form 2 patties',
      isGlutenFree: false,
      isVegan: false,
      isVegetarian: false,
      isLactoseFree: false,
    ),
    Meal(
      id: 'm3',
      categories: 'c4',
      title: 'Classic Hamburger',
      affordability: 'Pricey',
      complexity: 'Simple',
      imageUrl:
          'https://cdn.pixabay.com/photo/2014/10/23/18/05/burger-500054_1280.jpg',
      duration: 45,
      ingredients: '300g Cattle Hack',
      steps: 'Form 2 patties',
      isGlutenFree: false,
      isVegan: false,
      isVegetarian: false,
      isLactoseFree: true,
    ),
    Meal(
      id: 'm4',
      categories: 'c4',
      title: 'Wiener Schnitzel',
      affordability: 'Luxurious',
      complexity: 'Challenging',
      imageUrl:
          'https://cdn.pixabay.com/photo/2018/03/31/19/29/schnitzel-3279045_1280.jpg',
      duration: 60,
      ingredients: '300g Cattle Hack',
      steps: 'Form 2 patties',
      isGlutenFree: false,
      isVegan: false,
      isVegetarian: false,
      isLactoseFree: false,
    ),
  ];
  // var _showFavoritesOnly = false;

  List<Meal> get items {
    // if (_showFavoritesOnly) {
    //   return _items.where((prodItem) => prodItem.isFavorite).toList();
    // }
    return [..._items];
  }

  List<Meal> get favoriteItems {
    return _items.where((mealItem) => mealItem.isFavorite).toList();
  }

  Meal findById(String id) {
    return _items.firstWhere((meal) => meal.id == id);
  }

  // void showFavoritesOnly() {
  //   _showFavoritesOnly = true;
  //   notifyListeners();
  // }

  // void showAll() {
  //   _showFavoritesOnly = false;
  //   notifyListeners();
  // }

  void addProduct(Meal meal) {
    final url =
        Uri.https('meal-app-81558-default-rtdb.firebaseio.com', '/meals.json');

    http
        .post(
      url,
      body: json.encode({
        'title': meal.title,
        'categories': meal.categories,
        'imageUrl': meal.imageUrl,
        'ingredients': meal.ingredients,
        'steps': meal.steps,
        'duration': meal.duration,
        'complexity': meal.complexity,
        'affordability': meal.affordability,
        'isGlutenFree': true,
        'isLactoseFree': false,
        'isVegan': true,
        'isVegetarian': false,
      }),
    )
        .then((response) {
      final newMeal = Meal(
        title: meal.title,
        categories: meal.categories,
        imageUrl: meal.imageUrl,
        ingredients: meal.ingredients,
        steps: meal.steps,
        duration: meal.duration,
        complexity: meal.complexity,
        affordability: meal.affordability,
        isGlutenFree: meal.isGlutenFree,
        isLactoseFree: meal.isLactoseFree,
        isVegan: meal.isVegan,
        isVegetarian: meal.isVegetarian,
        id: DateTime.now().toString(),
      );
      _items.add(newMeal);
      // _items.insert(0, newProduct); // at the start of the list
      notifyListeners();
      print(json.decode(response.body));
    });
  }

  void updateProduct(String id, Meal newMeal) {
    final mealIndex = _items.indexWhere((meal) => meal.id == id);
    if (mealIndex >= 0) {
      _items[mealIndex] = newMeal;
      notifyListeners();
    } else {
      print('...');
    }
  }

  void deleteProduct(String id) {
    _items.removeWhere((meal) => meal.id == id);
    notifyListeners();
  }
}
