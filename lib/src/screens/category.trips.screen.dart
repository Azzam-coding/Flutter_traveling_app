import 'package:first_app/models/trip.dart';
import 'package:first_app/widgets/trip.item.dart';
import 'package:flutter/material.dart';
import 'package:first_app/app_data.dart';

class CategoryTripsScreen extends StatefulWidget {
  static const ScreenRoute = "/category-trips";
  final List<Trip> availableTrips;
  CategoryTripsScreen(@required this.availableTrips);

  @override
  State<CategoryTripsScreen> createState() => _CategoryTripsScreenState();
}

class _CategoryTripsScreenState extends State<CategoryTripsScreen> {
  String? categoryTitle;
  late List<Trip> displayTrips;

  @override
  void initState() {
    // TODO: implement initState
    super.initState();
  }

  void _removeTrip(String tripId) {
    setState(() {
      displayTrips.removeWhere((trip) => trip.id == tripId);
    });
  }

  bool _loadedInitData = false; // 1. متغير للتأكد من التحميل لأول مرة

  @override
  void didChangeDependencies() {
    if (!_loadedInitData) {
      final touteArgs =
          ModalRoute.of(context)?.settings.arguments as Map<String, String>;
      categoryTitle = touteArgs['title'];
      final categoryId = touteArgs['id'];
      displayTrips =
          widget.availableTrips.where((trip) {
            return trip.categories.contains(categoryId);
          }).toList();
      _loadedInitData = true;
    }
    // TODO: implement didChangeDependencies
    super.didChangeDependencies();
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: Center(child: Text(categoryTitle!))),
      body: ListView.builder(
        itemCount: displayTrips.length,
        itemBuilder: (ctx, i) {
          return TripItem(
            id: displayTrips[i].id,
            tetle: displayTrips[i].title,
            imageUel: displayTrips[i].imageUrl,
            duration: displayTrips[i].duration,
            season: displayTrips[i].season,
            tripType: displayTrips[i].tripType,
          );
        },
      ),
    );
  }
}
