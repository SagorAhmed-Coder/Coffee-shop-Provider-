import 'package:flutter/material.dart';
import 'package:google_nav_bar/google_nav_bar.dart';

class MyBottomNavBar extends StatelessWidget {
  final void Function(int)? onTabChange;
  const MyBottomNavBar({
    super.key,
    this.onTabChange,
  });

  @override
  Widget build(BuildContext context) {
    return Container(
      margin: EdgeInsets.all(30),
      child: GNav(
          onTabChange: (value) => onTabChange!(value),
          mainAxisAlignment: MainAxisAlignment.spaceEvenly,
          color: Colors.grey,  //unselected icon color
          activeColor: Colors.grey[800], //selected icon and text color
          tabActiveBorder: Border.all(color: Colors.white), //tab border
          tabBackgroundColor: Colors.purple.withOpacity(0.1),
          gap: 4, //gap with icon and text
          tabBorderRadius: 34,
          tabs: [
            GButton(icon: Icons.home,text: 'Home',),
            GButton(icon: Icons.shopping_cart,text: 'Cart',),
            GButton(icon: Icons.person,text: 'Person',),
          ]
      ),
    );
  }
}
