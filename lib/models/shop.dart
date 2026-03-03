import 'package:flutter/material.dart';

import 'food.dart';

class Shop extends ChangeNotifier {
  final List<Food> _foodMenu = [
    //food menu

    //Makis Sushi
    Food(
      name: "Makis Sushi",
      price: "21.00",
      imagePath: "lib/images/makis_sushi.png",
      rating: "4.8",
    ),

    //nigiri Sushi
    Food(
      name: "nigiri Sushi",
      price: "23.00",
      imagePath: "lib/images/nigiri.png",
      rating: "4.8",
    ),
  ];

  //customer cart
  final List<Food> _cart = [];
  //getter methods
  List<Food> get foodMenu => _foodMenu;
  List<Food> get cart => _cart;

  //add to cart
  void addToCart(Food foodItem, int quantity) {
    for (int i = 0; i < quantity; i++) {
      _cart.add(foodItem);
    }
    notifyListeners();
  }

  //remove from cart
  void removeFromCart(Food foodItem) {
    _cart.remove(foodItem);
    notifyListeners();
  }
}
