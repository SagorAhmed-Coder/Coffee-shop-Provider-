import 'package:coffee_shop/models/coffee.dart';
import 'package:coffee_shop/models/coffee_shop.dart';
import 'package:coffee_shop/pages/coffe_tile.dart';
import 'package:coffee_shop/pages/const.dart';
import 'package:flutter/material.dart';
import 'package:provider/provider.dart';

class CoffeePage extends StatefulWidget {
  const CoffeePage({super.key});

  @override
  State<CoffeePage> createState() => _CoffeePageState();
}

class _CoffeePageState extends State<CoffeePage> {

   void addToCart(Coffee coffee){
     Provider.of<CoffeeShop>(context,listen: false).addToCart(coffee);
     showDialog(context: context, builder: (context) => AlertDialog(
       backgroundColor: Colors.brown,
       title: Text('Added Successfully',style: TextStyle(color: Colors.white),),
       ),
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
            children: [
              Text(
                'How would you like your coffee?',
                style: TextStyle(fontSize: 35, fontWeight: FontWeight.bold),
              ),
              Expanded(
                child: ListView.builder(
                  itemCount: value.coffeeShop.length,
                  itemBuilder: (context, index) {
                    Coffee eachCoffee = value.coffeeShop[index];
                    return CoffeeTile(
                        coffee: eachCoffee,
                        onPressed: () => addToCart(eachCoffee), 
                        icon: Icon(Icons.shopping_cart),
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
