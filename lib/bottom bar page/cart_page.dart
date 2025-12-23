import 'package:coffee_shop/models/coffee.dart';
import 'package:coffee_shop/models/coffee_shop.dart';
import 'package:coffee_shop/pages/coffe_tile.dart';
import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import '../pages/const.dart';

class CartPage extends StatefulWidget {
  const CartPage({super.key});

  @override
  State<CartPage> createState() => _CartPageState();
}

class _CartPageState extends State<CartPage> {
  
   void deleteFromCart(Coffee coffee){
     Provider.of<CoffeeShop>(context,listen: false).removeItemFromCart(coffee);
     showDialog(context: context, builder: (context) => AlertDialog(
         backgroundColor: Colors.red.shade400,
         title: Text('Deleted Successfully',style: TextStyle(color: Colors.white))
      )
     );
   }


  @override
  Widget build(BuildContext context) {
    return Consumer<CoffeeShop>(
      builder: (context, value, child) {
        return Scaffold(
          backgroundColor: backGroundColor,
          body: Padding(
            padding: const EdgeInsets.all(25.0),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text('Your Cart', style: TextStyle(fontSize: 40,fontWeight: FontWeight.bold)),
                Expanded(
                  child: ListView.builder(
                    itemCount:  value.userCart.length,
                      itemBuilder: (context, index) {
                        Coffee eachCoffee = value.userCart[index];
                        return CoffeeTile(
                          coffee: eachCoffee,
                          onPressed: () => deleteFromCart(eachCoffee),
                          icon: Icon(Icons.delete_forever_outlined),
                        );
                      },
                  ),
                ),
              ],
            ),
          ),
        );
      },
    );
  }
}


// title:Text(eachCoffee.name),
// leading: Image.asset(eachCoffee.imagePath),
// trailing: IconButton(onPressed:  () => deleteFromCart(eachCoffee), icon: Icon(Icons.delete_forever)),