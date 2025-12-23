import 'package:coffee_shop/models/coffee.dart';
import 'package:flutter/material.dart';

class CoffeeShop extends ChangeNotifier {
   // coffee for sale list
    final List<Coffee> _coffeeShop = [
      //black coffe
      Coffee(
          name: 'Black Coffee',
          price: '543',
          imagePath: 'asset/images/coffee-cup.png',
      ),
      //latte
      Coffee(
        name: 'Latte',
        price: '543',
        imagePath: 'asset/images/latte-art.png',
      ),
      //espresso
      Coffee(
        name: 'Espresso',
        price: '543',
        imagePath: 'asset/images/expresso.png',
      ),
      //iced
      Coffee(
        name: 'Iced Coffee',
        price: '543',
        imagePath: 'asset/images/cup.png',
      ),
    ];
   // user cart
   List<Coffee> _userCart = [];
   // get coffee list
   List<Coffee> get coffeeShop => _coffeeShop;
   // get user list
   List<Coffee> get userCart => _userCart;
   // add item to cart
   void addToCart(Coffee coffee){
     _userCart.add(coffee);
     notifyListeners();
   }
   // remove item from cart
   void removeItemFromCart(Coffee coffee){
     _userCart.remove(coffee);
     notifyListeners();
   }

}