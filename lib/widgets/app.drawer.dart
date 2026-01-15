import 'package:first_app/src/screens/filters.screen.dart';
import 'package:first_app/src/screens/tabs.screen.dart';
import 'package:flutter/material.dart';

class AppDrawer extends StatelessWidget {
  const AppDrawer({super.key});

  Widget bulidListTile(String title, IconData icon, Function onTapLink) {
    return ListTile(
      leading: Icon(Icons.card_travel, size: 30, color: Colors.blueAccent),
      title: Text(
        "الرحلات",
        style: TextStyle(
          fontFamily: "ElMessiri",
          fontSize: 24,
          fontWeight: FontWeight.bold,
        ),
      ),
      onTap: () {},
    );
  }

  @override
  Widget build(BuildContext context) {
    return Drawer(
      child: Column(
        children: [
          Container(
            height: 100,
            width: double.infinity,
            padding: EdgeInsets.only(top: 40),
            alignment: Alignment.center,
            color: Theme.of(context).colorScheme.secondary,
            child: Text(
              'دليلك السياحي',
              style: Theme.of(context).textTheme.headlineMedium,
            ),
          ),
          SizedBox(height: 20),
          ListTile(
            leading: Icon(
              Icons.card_travel,
              size: 30,
              color: Colors.blueAccent,
            ),
            title: Text(
              "الرحلات",
              style: TextStyle(
                fontFamily: "ElMessiri",
                fontSize: 24,
                fontWeight: FontWeight.bold,
              ),
            ),
            onTap: () {
              Navigator.of(context).pushReplacementNamed(TabsScreen.routeName);
            },
          ),

          ListTile(
            leading: Icon(
              Icons.filter_list,
              size: 30,
              color: Colors.blueAccent,
            ),
            title: Text(
              'الفلترة',
              style: TextStyle(
                fontFamily: "ElMessiri",
                fontSize: 24,
                fontWeight: FontWeight.bold,
              ),
            ),
            onTap: () {
              Navigator.of(
                context,
              ).pushReplacementNamed(FiltersScreen.routeName);
            },
          ),
        ],
      ),
    );
  }
}
