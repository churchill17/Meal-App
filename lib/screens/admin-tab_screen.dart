import 'package:flutter/material.dart';
import '../models/category.dart';
import '../widgets/new_category.dart';
import '/screens/admin-categories_screen.dart';
import 'new_meal_screen.dart';
import '../widgets/admin-main_drawer.dart';
import './admin-favorites_screen.dart';
import '../models/created_meal.dart';
// import '../widgets/meal_item.dart';
import '../dummy_data.dart';

class AdminTabsScreen extends StatefulWidget {
  static const routeName = '/admin-favorite-meals';

  final List<CreatedMeal> favoriteMeals;

  AdminTabsScreen(this.favoriteMeals);

  @override
  _AdminTabsScreenState createState() => _AdminTabsScreenState();
}

class _AdminTabsScreenState extends State<AdminTabsScreen> {
  void _addNewCategory(String id, String title, String imageUrl) {
    final addCat = Category(
      id: id,
      title: title,
      imageUrl: imageUrl,
    );
    setState(() {
      DUMMY_CATEGORIES.add(addCat);
    });
  }

  // void _addNewMeal(
  //   String id,
  //   List<String> categories,
  //   String title,
  //   String imageUrl,
  //   List<String> ingredients,
  //   List<String> steps,
  //   int duration,
  //   Complexity complexity,
  //   Affordability affordability,
  //   bool isGlutenFree,
  //   bool isLactoseFree,
  //   bool isVegan,
  //   bool isVegetarian,
  // ) {
  //   final addMeal = Meal(
  //     id: id,
  //     categories: categories,
  //     title: title,
  //     imageUrl: imageUrl,
  //     ingredients: ingredients,
  //     steps: steps,
  //     duration: duration,
  //     complexity: complexity,
  //     affordability: affordability,
  //     isGlutenFree: isGlutenFree,
  //     isLactoseFree: isLactoseFree,
  //     isVegan: isVegan,
  //     isVegetarian: isVegetarian,
  //   );

  //   setState(() {
  //     DUMMY_MEALS.add(addMeal);
  //   });
  // }

  List<Map<String, Object>>? _pages;
  int _selectedPageIndex = 0;

  @override
  void initState() {
    _pages = [
      {
        'page': AdminCategoriesScreen(),
        'title': 'Admin Categories Screen',
      },
      {
        'page': AdminFavoritesScreen(widget.favoriteMeals),
        'title': 'Your Favorite',
      },
      // {
      //   'page': NewMeal(_addNewMeal),
      //   'title': 'New Meal Items',
      // },
    ];
    super.initState();
  }

  void _selectPage(int index) {
    setState(() {
      _selectedPageIndex = index;
    });
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: Text(_pages![_selectedPageIndex]['title'] as String),
        actions: <Widget>[IconButton(onPressed: () {}, icon: Icon(Icons.add))],
      ),
      drawer: AdminMainDrawer(),
      body: _pages![_selectedPageIndex]['page'] as Widget,
      bottomNavigationBar: BottomNavigationBar(
        onTap: _selectPage,
        backgroundColor: Theme.of(context).primaryColor,
        unselectedItemColor: Colors.white,
        // selectedItemColor: Theme.of(context).accentColor,
        currentIndex: _selectedPageIndex,
        // type: BottomNavigationBarType.fixed,
        items: [
          BottomNavigationBarItem(
            backgroundColor: Theme.of(context).primaryColor,
            icon: Icon(Icons.category),
            // title: Text('Categories'),
            label: 'Categories',
          ),
          BottomNavigationBarItem(
            backgroundColor: Theme.of(context).primaryColor,
            icon: Icon(Icons.star),
            // title: Text('Favorites'),
            label: 'Favorites',
          ),
          BottomNavigationBarItem(
            backgroundColor: Theme.of(context).primaryColor,
            icon: IconButton(
              onPressed: () {
                // showModalBottomSheet(
                //   context: context,
                //   builder: (BuildContext context) {
                //     return NewMeal(_addNewMeal);
                //   },
                // );
              },
              icon: Icon(Icons.add),
            ),
            // title: Text('Categories'),
            label: 'Add',
          ),
        ],
      ),
      floatingActionButton: FloatingActionButton(
        onPressed: () {
          // showModalBottomSheet(
          //     context: context,
          //     builder: (BuildContext context) {
          //       return NewCategory(_addNewCategory);
          //     });
        },
        child: Icon(Icons.add),
      ),
    );
  }
}
