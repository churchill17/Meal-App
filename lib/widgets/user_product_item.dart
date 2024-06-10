import 'package:flutter/material.dart';
import 'package:provider/provider.dart';

import '../screens/meal_screen.dart';
import '../providers/products.dart';

class UserProductItem extends StatelessWidget {
  final String id;
  final String title;
  final String description;
  final double price;
  final String imageUrl;

  UserProductItem(
    this.id,
    this.title,
    this.imageUrl,
    this.description,
    this.price,
  );

  @override
  Widget build(BuildContext context) {
    // return ListTile(
    //   title: Text(title),
    //   subtitle: Text(description),
    //   leading: Column(
    //     children: [
    //       CircleAvatar(
    //         backgroundImage: NetworkImage(imageUrl),
    //       ),
    //       Text(price.toString()),
    //     ],
    //   ),
    //   trailing: Container(
    //     width: 100,
    //     child: Row(
    //       children: <Widget>[
    //         IconButton(
    //           icon: Icon(Icons.edit),
    //           onPressed: () {
    //             Navigator.of(context)
    //                 .pushNamed(EditProductScreen.routeName, arguments: id);
    //           },
    //           color: Theme.of(context).primaryColor,
    //         ),
    //         IconButton(
    //           icon: Icon(Icons.delete),
    //           onPressed: () {
    //             Provider.of<Products>(context, listen: false).deleteProduct(id);
    //           },
    //           color: Theme.of(context).errorColor,
    //         ),
    //       ],
    //     ),
    //   ),
    // );
    return Container(
      child: Column(
        children: [
          Row(
            mainAxisAlignment: MainAxisAlignment.spaceBetween,
            children: [
              CircleAvatar(
                backgroundImage: NetworkImage(imageUrl),
              ),
              Text(title),
              Row(
                children: <Widget>[
                  IconButton(
                    icon: Icon(Icons.edit),
                    onPressed: () {
                      Navigator.of(context).pushNamed(
                          EditProductScreen.routeName,
                          arguments: id);
                    },
                    color: Theme.of(context).primaryColor,
                  ),
                  IconButton(
                    icon: Icon(Icons.delete),
                    onPressed: () {
                      Provider.of<Products>(context, listen: false)
                          .deleteProduct(id);
                    },
                    color: Theme.of(context).errorColor,
                  ),
                ],
              ),
            ],
          ),
          Align(
            alignment: Alignment.topLeft,
            child: Text(description),
          ),
        ],
      ),
    );
  }
}
