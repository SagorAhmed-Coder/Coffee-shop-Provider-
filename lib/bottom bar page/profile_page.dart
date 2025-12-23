import 'package:flutter/material.dart';
import '../pages/const.dart';
import 'package:flutter/cupertino.dart';

class ProfilePage extends StatelessWidget {
  const ProfilePage({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: backGroundColor,
      body: Center(
        child: Padding(
          padding: const EdgeInsets.all(30.0),
          child: Column(
            mainAxisAlignment: MainAxisAlignment.center,
            spacing: 16,
            children: [
              CircleAvatar(radius: 60,
                backgroundImage: NetworkImage('https://images.pexels.com/photos/1043474/pexels-photo-1043474.jpeg?cs=srgb&dl=pexels-chloekalaartist-1043474.jpg&fm=jpg'),),
              Text(
                'Sana Afzal',
                style: TextStyle(fontWeight: FontWeight.w400, fontSize: 35),
              ),
              CupertinoListSection.insetGrouped(
                backgroundColor: CupertinoColors.systemBackground,
                children: [
                  CupertinoListTile(
                    leading: Icon(Icons.edit),
                    title: Text('Name'),
                    trailing: Icon(Icons.arrow_forward),
                  ),
                  CupertinoListTile(
                    leading: Icon(Icons.lock),
                    title: Text('Add pin'),
                    trailing: Icon(Icons.arrow_forward),
                  ),
                  CupertinoListTile(
                    leading: Icon(Icons.settings),
                    title: Text('Settings'),
                    trailing: Icon(Icons.arrow_forward),
                  ),
                  CupertinoListTile(
                    leading: Icon(Icons.group_add_rounded),
                    title: Text('Invite a friend'),
                    trailing: Icon(Icons.arrow_forward),
                  ),
                  CupertinoListTile(
                    leading: Icon(Icons.logout,color: Colors.red,),
                    title: Text('Log out'),
                    trailing: Icon(Icons.arrow_forward),
                  ),
                ],
              ),
            ],
          ),
        ),
      ),
    );
  }
}
