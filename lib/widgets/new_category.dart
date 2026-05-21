import 'package:flutter/material.dart';
import 'package:meal_app/screens/admin-categories_screen.dart';
import 'package:meal_app/screens/categories_screen.dart';

class NewCategory extends StatefulWidget {
  static const routeName = '/new-category';
  final Function addCategory;

  NewCategory(this.addCategory);

  @override
  _NewCategory createState() => _NewCategory();
}

class _NewCategory extends State<NewCategory> {
  final _idController = TextEditingController();
  final _titleController = TextEditingController();
  final _imageController = TextEditingController();

  void _submitCategory() {
    final enteredId = _idController.text;
    final enteredTitle = _titleController.text;
    final enteredImage = _imageController.text;
    widget.addCategory(
      enteredId,
      enteredTitle,
      enteredImage,
    );

    Navigator.of(context).pop();
  }

  @override
  Widget build(BuildContext context) {
    return SingleChildScrollView(
      child: Container(
        padding: EdgeInsets.only(
          top: 10,
          left: 10,
          right: 10,
          bottom: MediaQuery.of(context).viewInsets.bottom + 10,
        ),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.end,
          children: <Widget>[
            TextField(
              decoration: InputDecoration(
                  labelText: 'Category Id', hintText: 'The last id was c10'),
              controller: _idController,
              onSubmitted: (_) => _submitCategory(),
            ),
            TextField(
              decoration: InputDecoration(labelText: 'Title'),
              controller: _titleController,
              onSubmitted: (_) => _submitCategory(),
            ),
            TextField(
              decoration: InputDecoration(
                  labelText: 'Image', hintText: 'Copy the Image URL'),
              controller: _imageController,
            ),
            ElevatedButton(
              onPressed: _submitCategory,
              child: Text('Add Category'),
            ),
          ],
        ),
      ),
    );
  }
}
