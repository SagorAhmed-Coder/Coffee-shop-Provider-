import 'package:coffee_shop/bottom%20bar%20page/cart_page.dart';
import 'package:coffee_shop/bottom%20bar%20page/coffe_page.dart';
import 'package:coffee_shop/bottom%20bar%20page/profile_page.dart';
import 'package:coffee_shop/pages/const.dart';
import 'package:flutter/material.dart';
import 'my_bottom_nav_bar.dart';



class HomePage extends StatefulWidget {
  const HomePage({super.key});

  @override
  State<HomePage> createState() => _HomePageState();
}

class _HomePageState extends State<HomePage> {

  int _selectedIndex = 0;

  void navigateBottomBar(int index){
     setState(() {
       _selectedIndex = index;
     });
   }

   final List<Widget> _pages =[
      CoffeePage(),
      CartPage(),
      ProfilePage(),
   ];

  @override
  Widget build(BuildContext context) {
    return Scaffold(
       backgroundColor: backGroundColor,
       bottomNavigationBar: MyBottomNavBar(
         onTabChange: (index) => navigateBottomBar(index) ,
       ),
      body: _pages[_selectedIndex],
    );
  }
}


