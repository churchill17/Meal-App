import 'package:flutter/material.dart';
import 'package:meal_app/providers/meals.dart';
import 'package:meal_app/providers/meal.dart';
import 'package:meal_app/screens/tabs_screen.dart';
import 'package:provider/provider.dart';
import '../models/created_meal.dart';

class NewMealScreen extends StatefulWidget {
  static const routeName = '/new-meal-item';
  // final Function addNew;

  // NewMeal(this.addNew);

  @override
  _NewMealScreenState createState() => _NewMealScreenState();
}

class _NewMealScreenState extends State<NewMealScreen> {
  // String? selectedComplexity = 'Simple';
  // String complexity = '';
  // var complexityItems = ['Simple', 'Challenging', 'Hard'];

  // String? selectedAffordability = 'Affordable';
  // String affordability = '';
  // var affordablityItems = ['Affordable', 'Pricey', 'Luxurious'];

  // void _select() {
  //   if (selectedComplexity == 'Simple') {
  //     complexity = Complexity.Simple.toString();
  //   } else if (selectedComplexity == 'Hard') {
  //     complexity = Complexity.Hard.toString();
  //   } else if (selectedComplexity == 'Challenging') {
  //     complexity = Complexity.Challenging.toString();
  //   }

  //   if (selectedAffordability == 'Affordable') {
  //     affordability = Affordability.Affordable.toString();
  //   } else if (selectedAffordability == 'Pricey') {
  //     affordability = Affordability.Pricey.toString();
  //   } else if (selectedAffordability == 'Luxurious') {
  //     affordability = Affordability.Luxurious.toString();
  //   }
  // }

  //   final enteredComplexity =
  //       Complexity.values.firstWhere((e) => e.toString() == complexity);
  //   final enteredAffordability =
  //       Affordability.values.firstWhere((e) => e.toString() == affordability);

  // final _idFocusNode = FocusNode();
  final _categoriesFocusNode = FocusNode();
  final _titleFocusNode = FocusNode();
  final _ingredientsFocusNode = FocusNode();
  final _stepsFocusNode = FocusNode();
  final _durationFocusNode = FocusNode();
  final _complexityFocusNode = FocusNode();
  final _affordabilityFocusNode = FocusNode();
  final _isGlutenFreeFocusNode = FocusNode();
  final _isLactoseFreeFocusNode = FocusNode();
  final _isVeganFocusNode = FocusNode();
  final _isVegetarianFocusNode = FocusNode();
  final _imageUrlController = TextEditingController();
  final _imageUrlFocusNode = FocusNode();
  final _form = GlobalKey<FormState>();

  var _editedMeal = Meal(
    id: null,
    title: '',
    categories: '',
    imageUrl: '',
    ingredients: '',
    steps: '',
    duration: 0,
    complexity: '',
    affordability: '',
    isGlutenFree: true,
    isLactoseFree: false,
    isVegan: true,
    isVegetarian: false,
  );
  var _initValues = {
    'title': '',
    'categories': '',
    'imageUrl': '',
    'ingredients': '',
    'steps': '',
    'duration': '',
    'complexity': '',
    'affordability': '',
    'isGlutenFree': '',
    'isLactoseFree': '',
    'isVegan': '',
    'isVegetarian': '',
  };

  var _isInit = true;

  @override
  void initState() {
    _imageUrlFocusNode.addListener(_updateImageUrl);
    super.initState();
  }

  @override
  void didChangeDependencies() {
    if (_isInit) {
      final mealId = ModalRoute.of(context)!.settings.arguments as String?;
      if (mealId != null) {
        _editedMeal =
            Provider.of<Meals>(context, listen: false).findById(mealId);
        _initValues = {
          'id': _editedMeal.id.toString(),
          'title': _editedMeal.title,
          'imageUrl': '',
          'categories': _editedMeal.categories,
          'ingredients': _editedMeal.ingredients,
          'steps': _editedMeal.steps,
          'duration': _editedMeal.duration.toString(),
          'complexity': _editedMeal.complexity,
          'affordability': _editedMeal.affordability,
          'isGlutenFree': _editedMeal.isGlutenFree.toString(),
          'isLactoseFree': _editedMeal.isLactoseFree.toString(),
          'isVegan': _editedMeal.isVegan.toString(),
          'isVegetarian': _editedMeal.isVegetarian.toString(),
        };
        _imageUrlController.text = _editedMeal.imageUrl;
      }
    }
    _isInit = false;
    super.didChangeDependencies();
  }

  @override
  void dispose() {
    _imageUrlFocusNode.removeListener(_updateImageUrl);
    // _idFocusNode.dispose();
    _categoriesFocusNode.dispose();
    _titleFocusNode.dispose();
    _ingredientsFocusNode.dispose();
    _stepsFocusNode.dispose();
    _durationFocusNode.dispose();
    _complexityFocusNode.dispose();
    _affordabilityFocusNode.dispose();
    _isGlutenFreeFocusNode.dispose();
    _isLactoseFreeFocusNode.dispose();
    _isVeganFocusNode.dispose();
    _isVegetarianFocusNode.dispose();
    _imageUrlController.dispose();

    _imageUrlFocusNode.dispose();
    super.dispose();
  }

  void _updateImageUrl() {
    if (!_imageUrlFocusNode.hasFocus) {
      if ((!_imageUrlController.text.startsWith('http') &&
              !_imageUrlController.text.startsWith('https')) ||
          (!_imageUrlController.text.endsWith('.png') &&
              !_imageUrlController.text.endsWith('.jpg') &&
              !_imageUrlController.text.endsWith('.jpeg'))) {
        return;
      }
      setState(() {});
    }
  }

  void _saveForm() {
    final isValid = _form.currentState?.validate();
    if (!isValid!) {
      return;
    }
    _form.currentState?.save();
    if (_editedMeal.id != null) {
      Provider.of<Meals>(context, listen: false)
          .updateProduct(_editedMeal.id!, _editedMeal);
    } else {
      Provider.of<Meals>(context, listen: false).addProduct(_editedMeal);
    }
    Navigator.of(context).pushReplacementNamed(TabsScreen.routeName);
  }

  // final _idController = TextEditingController();
  // final _categoryController = TextEditingController();
  // final _titleController = TextEditingController();
  // final _ingredientsController = TextEditingController();
  // final _stepsController = TextEditingController();
  // final _durationController = TextEditingController();
  // final _glutenFreeController = TextEditingController();
  // final _lactoseFreeController = TextEditingController();
  // final _veganController = TextEditingController();
  // final _vegetarianController = TextEditingController();

  //   final enteredId = _idController.text;
  //   final enteredCategory = _categoryController.text.split(',');
  //   final enteredTitle = _titleController.text;
  //   final enteredImage = _imageController.text;
  //   final enteredIngredients = _ingredientsController.text.split(',');
  //   final enteredSteps = _stepsController.text.split(',');
  //   final enteredDuration = int.parse(_durationController.text);
  //   final enteredComplexity =
  //       Complexity.values.firstWhere((e) => e.toString() == complexity);
  //   final enteredAffordability =
  //       Affordability.values.firstWhere((e) => e.toString() == affordability);
  //   final enteredGlutenFree =
  //       bool.parse(_glutenFreeController.text.toLowerCase());
  //   final enteredLactoseFree =
  //       bool.parse(_lactoseFreeController.text.toLowerCase());
  //   final enteredVegan = bool.parse(_veganController.text.toLowerCase());
  //   final enteredVegetarian =
  //       bool.parse(_vegetarianController.text.toLowerCase());

  // widget.addNew(
  //   enteredId,
  //   enteredCategory,
  //   enteredTitle,
  //   enteredImage,
  //   enteredIngredients,
  //   enteredSteps,
  //   enteredDuration,
  //   enteredComplexity,
  //   enteredAffordability,
  //   enteredGlutenFree,
  //   enteredLactoseFree,
  //   enteredVegan,
  //   enteredVegetarian,
  // );

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: Text("Add Meals"),
      ),
      body: SingleChildScrollView(
        child: Container(
          padding: EdgeInsets.only(
            top: 10,
            left: 10,
            right: 10,
            bottom: MediaQuery.of(context).viewInsets.bottom + 10,
          ),
          child: Form(
            key: _form,
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.end,
              children: <Widget>[
                // TextFormField(
                //   initialValue: _initValues['id'],
                //   decoration: InputDecoration(
                //       labelText: 'Id', hintText: 'The last id was m4'),
                //   textInputAction: TextInputAction.next,
                //   onFieldSubmitted: (_) {
                //     FocusScope.of(context).requestFocus(_categoriesFocusNode);
                //   },
                //   validator: (value) {
                //     if (value!.isEmpty) {
                //       return 'Please provide a value.';
                //     }
                //     return null;
                //   },
                //   onSaved: (value) {
                //     _editedMeal = Meal(
                //         id: value as String,
                //         title: _editedMeal.title,
                //         categories: _editedMeal.categories,
                //         imageUrl: _editedMeal.imageUrl,
                //         ingredients: _editedMeal.ingredients,
                //         steps: _editedMeal.steps,
                //         duration: _editedMeal.duration,
                //         complexity: _editedMeal.complexity,
                //         affordability: _editedMeal.affordability,
                //         isGlutenFree: _editedMeal.isGlutenFree,
                //         isLactoseFree: _editedMeal.isLactoseFree,
                //         isVegan: _editedMeal.isVegan,
                //         isVegetarian: _editedMeal.isVegetarian,
                //         isFavorite: _editedMeal.isFavorite);
                //   },
                //   // controller: _idController,
                // ),
                // SizedBox(
                //   height: 10,
                // ),
                TextFormField(
                  initialValue: _initValues['categories'],
                  decoration:
                      InputDecoration(labelText: 'Category', hintText: ''),
                  textInputAction: TextInputAction.next,
                  focusNode: _categoriesFocusNode,
                  onFieldSubmitted: (_) {
                    FocusScope.of(context).requestFocus(_titleFocusNode);
                  },
                  validator: (value) {
                    if (value!.isEmpty) {
                      return 'Please provide a value.';
                    }
                    return null;
                  },
                  onSaved: (value) {
                    _editedMeal = Meal(
                        id: _editedMeal.id,
                        title: _editedMeal.title,
                        categories: value as String,
                        imageUrl: _editedMeal.imageUrl,
                        ingredients: _editedMeal.ingredients,
                        steps: _editedMeal.steps,
                        duration: _editedMeal.duration,
                        complexity: _editedMeal.complexity,
                        affordability: _editedMeal.affordability,
                        isGlutenFree: _editedMeal.isGlutenFree,
                        isLactoseFree: _editedMeal.isLactoseFree,
                        isVegan: _editedMeal.isVegan,
                        isVegetarian: _editedMeal.isVegetarian,
                        isFavorite: _editedMeal.isFavorite);
                  },
                  // controller: _categoryController,
                ),
                SizedBox(
                  height: 10,
                ),
                TextFormField(
                  initialValue: _initValues['title'],
                  decoration: InputDecoration(labelText: 'Title'),
                  textInputAction: TextInputAction.next,
                  focusNode: _titleFocusNode,
                  onFieldSubmitted: (_) {
                    FocusScope.of(context).requestFocus(_imageUrlFocusNode);
                  },
                  validator: (value) {
                    if (value!.isEmpty) {
                      return 'Please provide a value.';
                    }
                    return null;
                  },
                  onSaved: (value) {
                    _editedMeal = Meal(
                        id: _editedMeal.id,
                        title: value as String,
                        categories: _editedMeal.categories,
                        imageUrl: _editedMeal.imageUrl,
                        ingredients: _editedMeal.ingredients,
                        steps: _editedMeal.steps,
                        duration: _editedMeal.duration,
                        complexity: _editedMeal.complexity,
                        affordability: _editedMeal.affordability,
                        isGlutenFree: _editedMeal.isGlutenFree,
                        isLactoseFree: _editedMeal.isLactoseFree,
                        isVegan: _editedMeal.isVegan,
                        isVegetarian: _editedMeal.isVegetarian,
                        isFavorite: _editedMeal.isFavorite);
                  },
                  // controller: _titleController,
                ),
                SizedBox(
                  height: 10,
                ),
                Row(
                  crossAxisAlignment: CrossAxisAlignment.end,
                  children: <Widget>[
                    Container(
                      width: 100,
                      height: 100,
                      margin: EdgeInsets.only(
                        top: 8,
                        right: 10,
                      ),
                      decoration: BoxDecoration(
                        border: Border.all(
                          width: 1,
                          color: Colors.grey,
                        ),
                      ),
                      child: _imageUrlController.text.isEmpty
                          ? Text('Enter a URL')
                          : FittedBox(
                              child: Image.network(
                                _imageUrlController.text,
                                fit: BoxFit.cover,
                              ),
                            ),
                    ),
                    SizedBox(
                      height: 10,
                    ),
                    Expanded(
                      child: TextFormField(
                        decoration: InputDecoration(labelText: 'Image URL'),
                        keyboardType: TextInputType.url,
                        textInputAction: TextInputAction.next,
                        controller: _imageUrlController,
                        focusNode: _imageUrlFocusNode,
                        onFieldSubmitted: (_) {
                          _saveForm();
                          FocusScope.of(context)
                              .requestFocus(_ingredientsFocusNode);
                        },
                        validator: (value) {
                          if (value!.isEmpty) {
                            return 'Please enter an image URL.';
                          }
                          if (!value.startsWith('http') &&
                              !value.startsWith('https')) {
                            return 'Please enter a valid URL.';
                          }
                          if (!value.endsWith('.png') &&
                              !value.endsWith('.jpg') &&
                              !value.endsWith('.jpeg')) {
                            return 'Please enter a valid image URL.';
                          }
                          return null;
                        },
                        onSaved: (value) {
                          _editedMeal = Meal(
                              id: _editedMeal.id,
                              title: _editedMeal.title,
                              categories: _editedMeal.categories,
                              imageUrl: value!,
                              ingredients: _editedMeal.ingredients,
                              steps: _editedMeal.steps,
                              duration: _editedMeal.duration,
                              complexity: _editedMeal.complexity,
                              affordability: _editedMeal.affordability,
                              isGlutenFree: _editedMeal.isGlutenFree,
                              isLactoseFree: _editedMeal.isLactoseFree,
                              isVegan: _editedMeal.isVegan,
                              isVegetarian: _editedMeal.isVegetarian,
                              isFavorite: _editedMeal.isFavorite);
                        },
                      ),
                    ),
                  ],
                ),
                SizedBox(
                  height: 10,
                ),
                TextFormField(
                  initialValue: _initValues['ingredients'],
                  decoration: InputDecoration(labelText: 'Ingredients'),
                  textInputAction: TextInputAction.next,
                  keyboardType: TextInputType.multiline,
                  focusNode: _ingredientsFocusNode,
                  onFieldSubmitted: (_) {
                    FocusScope.of(context).requestFocus(_stepsFocusNode);
                  },
                  validator: (value) {
                    if (value!.isEmpty) {
                      return 'Please enter a description.';
                    }
                    if (value.length < 10) {
                      return 'Should be at least 10 characters long.';
                    }
                    return null;
                  },
                  onSaved: (value) {
                    _editedMeal = Meal(
                        id: _editedMeal.id,
                        title: _editedMeal.title,
                        categories: _editedMeal.categories,
                        imageUrl: _editedMeal.imageUrl,
                        ingredients: value as String,
                        steps: _editedMeal.steps,
                        duration: _editedMeal.duration,
                        complexity: _editedMeal.complexity,
                        affordability: _editedMeal.affordability,
                        isGlutenFree: _editedMeal.isGlutenFree,
                        isLactoseFree: _editedMeal.isLactoseFree,
                        isVegan: _editedMeal.isVegan,
                        isVegetarian: _editedMeal.isVegetarian,
                        isFavorite: _editedMeal.isFavorite);
                  },
                  // controller: _ingredientsController,
                  maxLines: 3,
                ),
                SizedBox(
                  height: 10,
                ),
                TextFormField(
                  initialValue: _initValues['steps'],
                  decoration: InputDecoration(labelText: 'Steps'),
                  textInputAction: TextInputAction.next,
                  focusNode: _stepsFocusNode,
                  validator: (value) {
                    if (value!.isEmpty) {
                      return 'Please enter a description.';
                    }
                    if (value.length < 10) {
                      return 'Should be at least 10 characters long.';
                    }
                    return null;
                  },
                  onSaved: (value) {
                    _editedMeal = Meal(
                        id: _editedMeal.id,
                        title: _editedMeal.title,
                        categories: _editedMeal.categories,
                        imageUrl: _editedMeal.imageUrl,
                        ingredients: _editedMeal.ingredients,
                        steps: value as String,
                        duration: _editedMeal.duration,
                        complexity: _editedMeal.complexity,
                        affordability: _editedMeal.affordability,
                        isGlutenFree: _editedMeal.isGlutenFree,
                        isLactoseFree: _editedMeal.isLactoseFree,
                        isVegan: _editedMeal.isVegan,
                        isVegetarian: _editedMeal.isVegetarian,
                        isFavorite: _editedMeal.isFavorite);
                  },
                  // controller: _stepsController,
                  maxLines: 3,
                  keyboardType: TextInputType.multiline,
                ),
                SizedBox(
                  height: 10,
                ),
                TextFormField(
                  initialValue: _initValues['duration'],
                  decoration: InputDecoration(labelText: 'Duration'),
                  textInputAction: TextInputAction.next,
                  focusNode: _durationFocusNode,
                  onFieldSubmitted: (_) {
                    FocusScope.of(context).requestFocus(_durationFocusNode);
                  },
                  validator: (value) {
                    if (value!.isEmpty) {
                      return 'Please enter duration.';
                    }
                    if (double.tryParse(value) == null) {
                      return 'Please enter a valid number.';
                    }
                    if (double.parse(value) <= 0) {
                      return 'Please enter a number greater than zero.';
                    }
                    return null;
                  },
                  onSaved: (value) {
                    _editedMeal = Meal(
                        id: _editedMeal.id,
                        title: _editedMeal.title,
                        categories: _editedMeal.categories,
                        imageUrl: _editedMeal.imageUrl,
                        ingredients: _editedMeal.ingredients,
                        steps: _editedMeal.steps,
                        duration: int.parse(value!),
                        complexity: _editedMeal.complexity,
                        affordability: _editedMeal.affordability,
                        isGlutenFree: _editedMeal.isGlutenFree,
                        isLactoseFree: _editedMeal.isLactoseFree,
                        isVegan: _editedMeal.isVegan,
                        isVegetarian: _editedMeal.isVegetarian,
                        isFavorite: _editedMeal.isFavorite);
                  },
                  // controller: _durationController,
                  keyboardType: TextInputType.number,
                ),
                SizedBox(
                  height: 10,
                ),
                TextFormField(
                  initialValue: _initValues['affordability'],
                  decoration:
                      InputDecoration(labelText: 'Affordability', hintText: ''),
                  textInputAction: TextInputAction.next,
                  onFieldSubmitted: (_) {
                    FocusScope.of(context).requestFocus(_complexityFocusNode);
                  },
                  validator: (value) {
                    if (value!.isEmpty) {
                      return 'Please provide a value.';
                    }
                    return null;
                  },
                  onSaved: (value) {
                    _editedMeal = Meal(
                        id: _editedMeal.id,
                        title: _editedMeal.title,
                        categories: _editedMeal.categories,
                        imageUrl: _editedMeal.imageUrl,
                        ingredients: _editedMeal.ingredients,
                        steps: _editedMeal.steps,
                        duration: _editedMeal.duration,
                        complexity: _editedMeal.complexity,
                        affordability: value as String,
                        isGlutenFree: _editedMeal.isGlutenFree,
                        isLactoseFree: _editedMeal.isLactoseFree,
                        isVegan: _editedMeal.isVegan,
                        isVegetarian: _editedMeal.isVegetarian,
                        isFavorite: _editedMeal.isFavorite);
                  },
                ),
                SizedBox(
                  height: 10,
                ),
                TextFormField(
                  initialValue: _initValues['complexity'],
                  decoration:
                      InputDecoration(labelText: 'Complexity', hintText: ''),
                  textInputAction: TextInputAction.next,
                  onFieldSubmitted: (_) {
                    FocusScope.of(context).requestFocus(_isGlutenFreeFocusNode);
                  },
                  validator: (value) {
                    if (value!.isEmpty) {
                      return 'Please provide a value.';
                    }
                    return null;
                  },
                  onSaved: (value) {
                    _editedMeal = Meal(
                        id: _editedMeal.id,
                        title: _editedMeal.title,
                        categories: _editedMeal.categories,
                        imageUrl: _editedMeal.imageUrl,
                        ingredients: _editedMeal.ingredients,
                        steps: _editedMeal.steps,
                        duration: _editedMeal.duration,
                        complexity: value as String,
                        affordability: _editedMeal.affordability,
                        isGlutenFree: _editedMeal.isGlutenFree,
                        isLactoseFree: _editedMeal.isLactoseFree,
                        isVegan: _editedMeal.isVegan,
                        isVegetarian: _editedMeal.isVegetarian,
                        isFavorite: _editedMeal.isFavorite);
                  },
                  // controller: _idController,
                ),
                SizedBox(
                  height: 10,
                ),
                // SizedBox(
                //   height: 50,
                //   width: 370,
                //   child: DropdownButton(
                //     dropdownColor: Colors.white,
                //     // padding: EdgeInsets.symmetric(horizontal: 30),
                //     value: selectedComplexity,
                //     icon: const Icon(Icons.keyboard_arrow_down),
                //     items: complexityItems.map((String complexityItems) {
                //       return DropdownMenuItem(
                //         alignment: Alignment.center,
                //         value: complexityItems,
                //         child: Text(complexityItems),
                //         onTap: () => _select(),
                //       );
                //     }).toList(),
                //     onChanged: (String? newValue) {
                //       setState(() {
                //         selectedComplexity = newValue!;
                //       });
                //     },
                //   ),
                // ),
                // SizedBox(
                //   height: 10,
                // ),
                // SizedBox(
                //   height: 50,
                //   width: 370,
                //   child: DropdownButton(
                //     dropdownColor: Colors.white,
                //     // padding: EdgeInsets.symmetric(horizontal: 30),
                //     // Initial Value
                //     value: selectedAffordability,
                //     // Down Arrow Icon
                //     icon: const Icon(Icons.keyboard_arrow_down),

                //     // Array list of items
                //     items: affordablityItems.map((String affordablityItems) {
                //       return DropdownMenuItem(
                //         alignment: Alignment.center,
                //         value: affordablityItems,
                //         child: Text(affordablityItems),
                //         onTap: () => _select(),
                //       );
                //     }).toList(),
                //     onChanged: (String? newValue) {
                //       setState(() {
                //         selectedAffordability = newValue!;
                //       });
                //     },
                //   ),
                // ),
                SizedBox(
                  height: 10,
                ),
                TextFormField(
                  initialValue: _initValues['isGlutenFree'],
                  decoration: InputDecoration(labelText: 'Gluten Free'),
                  textInputAction: TextInputAction.next,
                  focusNode: _isGlutenFreeFocusNode,
                  onFieldSubmitted: (_) {
                    FocusScope.of(context)
                        .requestFocus(_isLactoseFreeFocusNode);
                  },
                  validator: (value) {
                    if (value!.isEmpty) {
                      return 'Please provide a value.';
                    }
                    return null;
                  },
                  onSaved: (value) {
                    _editedMeal = Meal(
                        id: _editedMeal.id,
                        title: _editedMeal.title,
                        categories: _editedMeal.categories,
                        imageUrl: _editedMeal.imageUrl,
                        ingredients: _editedMeal.ingredients,
                        steps: _editedMeal.steps,
                        duration: _editedMeal.duration,
                        complexity: _editedMeal.complexity,
                        affordability: _editedMeal.affordability,
                        isGlutenFree: bool.parse(value!.toLowerCase()),
                        isLactoseFree: _editedMeal.isLactoseFree,
                        isVegan: _editedMeal.isVegan,
                        isVegetarian: _editedMeal.isVegetarian,
                        isFavorite: _editedMeal.isFavorite);
                  },
                  // controller: _glutenFreeController,
                ),
                SizedBox(
                  height: 10,
                ),
                TextFormField(
                  initialValue: _initValues['isLactoseFree'],
                  decoration: InputDecoration(labelText: 'Lactose Free'),
                  textInputAction: TextInputAction.next,
                  focusNode: _isLactoseFreeFocusNode,
                  onFieldSubmitted: (_) {
                    FocusScope.of(context).requestFocus(_isVeganFocusNode);
                  },
                  validator: (value) {
                    if (value!.isEmpty) {
                      return 'Please provide a value.';
                    }
                    return null;
                  },
                  onSaved: (value) {
                    _editedMeal = Meal(
                        id: _editedMeal.id,
                        title: _editedMeal.title,
                        categories: _editedMeal.categories,
                        imageUrl: _editedMeal.imageUrl,
                        ingredients: _editedMeal.ingredients,
                        steps: _editedMeal.steps,
                        duration: _editedMeal.duration,
                        complexity: _editedMeal.complexity,
                        affordability: _editedMeal.affordability,
                        isGlutenFree: _editedMeal.isGlutenFree,
                        isLactoseFree: bool.parse(value!.toLowerCase()),
                        isVegan: _editedMeal.isVegan,
                        isVegetarian: _editedMeal.isVegetarian,
                        isFavorite: _editedMeal.isFavorite);
                  },
                  // controller: _lactoseFreeController,
                ),
                SizedBox(
                  height: 10,
                ),
                TextFormField(
                  initialValue: _initValues['isVegan'],
                  decoration: InputDecoration(labelText: 'Vegan'),
                  textInputAction: TextInputAction.next,
                  focusNode: _isVeganFocusNode,
                  onFieldSubmitted: (_) {
                    FocusScope.of(context).requestFocus(_isVegetarianFocusNode);
                  },
                  validator: (value) {
                    if (value!.isEmpty) {
                      return 'Please provide a value.';
                    }
                    return null;
                  },
                  onSaved: (value) {
                    _editedMeal = Meal(
                        id: _editedMeal.id,
                        title: _editedMeal.title,
                        categories: _editedMeal.categories,
                        imageUrl: _editedMeal.imageUrl,
                        ingredients: _editedMeal.ingredients,
                        steps: _editedMeal.steps,
                        duration: _editedMeal.duration,
                        complexity: _editedMeal.complexity,
                        affordability: _editedMeal.affordability,
                        isGlutenFree: _editedMeal.isGlutenFree,
                        isLactoseFree: _editedMeal.isLactoseFree,
                        isVegan: bool.parse(value!.toLowerCase()),
                        isVegetarian: _editedMeal.isVegetarian,
                        isFavorite: _editedMeal.isFavorite);
                  },
                  // controller: _veganController
                ),
                SizedBox(
                  height: 10,
                ),
                TextFormField(
                  initialValue: _initValues['isVegetarian'],
                  decoration: InputDecoration(labelText: 'Vegetarian'),
                  textInputAction: TextInputAction.done,
                  focusNode: _isVegetarianFocusNode,
                  validator: (value) {
                    if (value!.isEmpty) {
                      return 'Please provide a value.';
                    }
                    return null;
                  },
                  onSaved: (value) {
                    _editedMeal = Meal(
                        id: _editedMeal.id,
                        title: _editedMeal.title,
                        categories: _editedMeal.categories,
                        imageUrl: _editedMeal.imageUrl,
                        ingredients: _editedMeal.ingredients,
                        steps: _editedMeal.steps,
                        duration: _editedMeal.duration,
                        complexity: _editedMeal.complexity,
                        affordability: _editedMeal.affordability,
                        isGlutenFree: _editedMeal.isGlutenFree,
                        isLactoseFree: _editedMeal.isLactoseFree,
                        isVegan: _editedMeal.isVegan,
                        isVegetarian: bool.parse(value!.toLowerCase()),
                        isFavorite: _editedMeal.isFavorite);
                  },
                  // controller: _vegetarianController,
                ),
                SizedBox(
                  height: 20,
                ),
                SizedBox(
                  height: 50,
                  width: 370,
                  child: ElevatedButton(
                    onPressed: _saveForm,
                    style: ElevatedButton.styleFrom(
                      backgroundColor: Colors.blue,
                    ),
                    child: Text('Add Meal'),
                  ),
                ),
              ],
            ),
          ),
        ),
      ),
    );
  }
}
