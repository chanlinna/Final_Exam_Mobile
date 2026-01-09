import 'package:flutter/material.dart';
import 'package:miam/models/restaurant_type.dart';
import 'package:miam/ui/screens/restaurant_comments_view.dart';
import 'package:miam/ui/widgets/restaurant_tile.dart';

import '../../models/restaurant.dart';
import '../theme.dart';

class RestaurantsView extends StatefulWidget {
  const RestaurantsView({super.key, required this.restaurants});

  final List<Restaurant> restaurants;

  @override
  State<RestaurantsView> createState() => _RestaurantsViewState();
}

class _RestaurantsViewState extends State<RestaurantsView> {
  bool isChecked = false;

  List<Restaurant> khmerRes = [];

  List<Restaurant> get filtered {
    for(Restaurant res in widget.restaurants){
      if(res.type.name.toLowerCase() == 'khmer'){
        khmerRes.add(res);
      }
    }
    return khmerRes;
  }
  
  @override
  Widget build(BuildContext context) {
    Widget content = const Center(child: Text('No items added yet.'));
    if(widget.restaurants.isNotEmpty){
      content = ListView.builder(
        itemCount: widget.restaurants.length,
        itemBuilder: (context, index){
          final restaurant = widget.restaurants[index];

          return RestaurantTile(restaurant: restaurant, 
            onTap: (){
              Navigator.of(context).push(
                MaterialPageRoute(builder: (_) => RestaurantCommentsView(restaurant: restaurant,)),
              );
            }
          );
        }
      );
    }
    return Scaffold(
      appBar: AppBar(
        backgroundColor: AppColors.main,
        title: const Text('Miam'),
      ),

      //body: Placeholder(),      // YOUR CODE

      body: Column(
        children: [
          Row(
            
            children: [
              
              Checkbox(
                value: isChecked, 
                onChanged: (bool? value){
                  setState(() {
                    isChecked = value!;
                  });
                }
              ),
              Text('Show only Khmer restaurants')
            ],
          ),
          isChecked?
          Expanded(child: ListView.builder(itemCount: filtered.length,
          itemBuilder: (context, index){
            final restaurant = filtered[index];

            return RestaurantTile(restaurant: restaurant, 
            onTap: (){
              Navigator.of(context).push(
                MaterialPageRoute(builder: (_) => RestaurantCommentsView(restaurant: restaurant,)),
              );
            }
          );

          })
          
          )
          :Expanded(child: content)
        ],
      )
    );
  }
}
 