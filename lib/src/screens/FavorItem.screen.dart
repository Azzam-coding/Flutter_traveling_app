import 'package:first_app/models/trip.dart';
import 'package:first_app/widgets/trip.item.dart';
import 'package:flutter/material.dart';

class FavorItemscreen extends StatelessWidget {
  const FavorItemscreen(@required this.favoriteTrips);
  final List<Trip> favoriteTrips;
  static String routeName = "/FavorItemscreen";

  @override
  Widget build(BuildContext context) {
    if (favoriteTrips.isEmpty) {
      return Center(child: Text(""));
    } else {
      return ListView.builder(
        itemCount: favoriteTrips.length,
        itemBuilder: (ctx, i) {
          return TripItem(
            id: favoriteTrips[i].id,
            tetle: favoriteTrips[i].title,
            imageUel: favoriteTrips[i].imageUrl,
            duration: favoriteTrips[i].duration,
            season: favoriteTrips[i].season,
            tripType: favoriteTrips[i].tripType,
          );
        },
      );
    }
  }
}
