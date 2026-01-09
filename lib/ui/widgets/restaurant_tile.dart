import 'package:flutter/material.dart';
import 'package:miam/models/restaurant.dart';
import 'package:miam/ui/theme.dart';
import 'package:miam/ui/widgets/chip/restaurant_type_chip.dart';
import 'package:miam/ui/widgets/chip/stars_chip.dart';

class RestaurantTile extends StatelessWidget{
  final Restaurant restaurant;
  final VoidCallback onTap;


  const RestaurantTile({super.key, required this.restaurant, required this.onTap});

  @override
  Widget build(BuildContext context) {
    final content = Container(
      padding: EdgeInsets.all(20),
      margin: EdgeInsets.only(bottom: 10),
      decoration: BoxDecoration(
        color: Colors.grey.shade300,
        borderRadius: BorderRadius.circular(15)
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Text(restaurant.name, style: TextStyle(fontSize: AppTexts.normal),),
          Row(
            children: [
              StarsChip(restaurant: restaurant),
              const SizedBox(width: 10,),
              RestaurantTypeChip(type: restaurant.type),
            ],
          ),
        ],
      ),
    );

    return InkWell(
      onTap: onTap,
      child: content,
    );
  }
}