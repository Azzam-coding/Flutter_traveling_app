import 'dart:math';

import 'package:first_app/app_data.dart';
import 'package:first_app/models/trip.dart';
import 'package:first_app/src/screens/Categories.screan.dart';
import 'package:first_app/src/screens/FavorItem.screen.dart';
import 'package:first_app/src/screens/category.trips.screen.dart';
import 'package:first_app/src/screens/filters.screen.dart';
import 'package:first_app/src/screens/tabs.screen.dart';
import 'package:first_app/src/screens/trip.detail.dart';
import 'package:flutter/material.dart';
import 'package:flutter_localizations/flutter_localizations.dart';

void main() {
  runApp(MyApp());
}

class MyApp extends StatefulWidget {
  @override
  State<MyApp> createState() => _MyAppState();
}

class _MyAppState extends State<MyApp> {
  Map<String, bool> _filter = {
    'summer': false,
    'winter': false,
    'family': false,
  };

  List<Trip> _availableTrips = Trips_data;
  List<Trip> _favoriteTrips = [];

  void _changeFilters(Map<String, bool> filterData) {
    setState(() {
      _filter = filterData;

      _availableTrips =
          Trips_data.where((trip) {
            if (_filter['summer'] == true && trip.isInSummer != true) {
              return false;
            }
            if (_filter['winter'] == true && trip.isInWinter != true) {
              return false;
            }
            if (_filter['family'] == true && trip.isForFamilies != true) {
              return false;
            }
            return true;
          }).toList();
    });
  }

  bool _isFavorite(String tripId) {
    return _favoriteTrips.any((trip) => trip.id == tripId);
  }

  void _manageFavorite(String tripId) {
    final existingIndex = _favoriteTrips.indexWhere(
      (trip) => trip.id == tripId,
    );
    if (existingIndex >= 0) {
      setState(() {
        _favoriteTrips.removeAt(existingIndex);
      });
    } else {
      setState(() {
        _favoriteTrips.add(Trips_data.firstWhere((trip) => trip.id == tripId));
      });
    }
  }

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      title: ' travel App',
      localizationsDelegates: [
        GlobalMaterialLocalizations.delegate,
        GlobalWidgetsLocalizations.delegate,
        GlobalCupertinoLocalizations.delegate,
      ],
      supportedLocales: [
        Locale('ar', 'AE'), // Arabic
      ],
      theme: ThemeData(
        appBarTheme: AppBarTheme(
          backgroundColor: Colors.blueAccent,
          foregroundColor: Colors.white, // لون العنوان والأيقونات
          // للتحكم في ظل الـ AppBar
        ),
        useMaterial3: true,
        colorScheme: ColorScheme.fromSeed(
          seedColor: Colors.blue,
          secondary: Colors.amber, // هذا هو البديل لـ accentColor
        ),
        fontFamily: 'ElMessiri',
        textTheme: ThemeData.light().textTheme.copyWith(
          headlineSmall: TextStyle(
            color: Colors.blue,
            fontSize: 24,
            fontFamily: 'ElMessiri',
            fontWeight: FontWeight.bold,
          ),
          headlineMedium: TextStyle(
            color: Colors.white,
            fontSize: 26,
            fontFamily: 'ElMessiri',
            fontWeight: FontWeight.bold,
          ),
        ),
      ),
      initialRoute: TabsScreen.routeName,
      routes: {
        FiltersScreen.routeName:
            (context) => FiltersScreen(_filter, _changeFilters),
        TabsScreen.routeName:
            (context) => TabsScreen(favoriteTrips: _favoriteTrips),
        "/CategoriesScrean": (context) => CategoriesScrean(),
        CategoryTripsScreen.ScreenRoute:
            (context) => CategoryTripsScreen(_availableTrips),
        TripDetail.routeName:
            (context) => TripDetail(_manageFavorite, _isFavorite),
      },
    );
  }
}
