import 'package:first_app/models/trip.dart';
import 'package:first_app/src/screens/Categories.screan.dart';
import 'package:first_app/src/screens/FavorItem.screen.dart';
import 'package:first_app/widgets/app.drawer.dart';
import 'package:flutter/material.dart';

class TabsScreen extends StatefulWidget {
  const TabsScreen({super.key, required this.favoriteTrips});
  static const String routeName = "/TabsScreen";
  final List<Trip> favoriteTrips;

  @override
  State<TabsScreen> createState() => _TabsScreenState();
}

class _TabsScreenState extends State<TabsScreen> {
  void _selectScreen(int index) {
    setState(() {
      _selectedScreenIndex = index;
    });
  }

  int _selectedScreenIndex = 0;

  late List<Map<String, Object>> _screens;

  @override
  void initState() {
    _screens = [
      {'screen': CategoriesScrean(), 'title': "تصنيفات الرحلات"},
      {
        'screen': FavorItemscreen(widget.favoriteTrips),
        'title': "الرحلات المفضلة",
      },
      // FavoritesScreen(), // Assuming you have a FavoritesScreen defined
    ];
    super.initState();
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: Center(
          child: Text(
            _screens[_selectedScreenIndex]['title'] as String,
            style: Theme.of(context).textTheme.headlineMedium,
          ),
        ),
      ),
      drawer: AppDrawer(),
      body: _screens[_selectedScreenIndex]['screen'] as Widget,
      bottomNavigationBar: BottomNavigationBar(
        onTap: _selectScreen,
        backgroundColor: Colors.blueAccent,
        selectedItemColor: Theme.of(context).colorScheme.secondary,
        unselectedItemColor: Colors.white,
        currentIndex: _selectedScreenIndex,
        items: [
          BottomNavigationBarItem(
            icon: Icon(Icons.dashboard),
            label: "التصنيفات",
          ),
          BottomNavigationBarItem(icon: Icon(Icons.star), label: "المفضلة"),
        ],
      ),
    );
  }
}
