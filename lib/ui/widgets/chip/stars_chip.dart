// Widget to disaply a restaurant stars chip

import 'package:flutter/material.dart';
import 'package:miam/models/restaurant.dart';

class StarsChip extends StatelessWidget {
  final Restaurant restaurant;
  const StarsChip({super.key, required this.restaurant});

  double get rate {
    double rateAvg = 0;

      for(final c in restaurant.comments){
        rateAvg += c.stars;
      }

    return rateAvg;
  }

  @override
  Widget build(BuildContext context) {
    return Chip(
      avatar: Icon(
        Icons.star,
        size: 18,
      ),
      label: Text(rate.toString())
    );
  }
}