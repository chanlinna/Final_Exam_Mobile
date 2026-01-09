// YOUR CODE

import 'package:flutter/material.dart';
import 'package:miam/models/restaurant.dart';
import 'package:miam/models/restaurant_comment.dart';
import 'package:miam/ui/screens/restaurant_comments_form.dart';
import 'package:miam/ui/theme.dart';
import 'package:miam/ui/widgets/chip/restaurant_type_chip.dart';
import 'package:miam/ui/widgets/chip/stars_chip.dart';

class RestaurantCommentsView extends StatefulWidget{
  const RestaurantCommentsView({super.key, required this.restaurant});

  final Restaurant restaurant;

  @override
  State<RestaurantCommentsView> createState() => _RestaurantCommentsViewState();
}

class _RestaurantCommentsViewState extends State<RestaurantCommentsView> {
    void onCreate() async{
    final newComment = await Navigator.push<RestaurantComment>(
      context,
      MaterialPageRoute(builder: (_) => const RestaurantCommentsForm()),
    );
  }
  @override
  Widget build(BuildContext context) {
    return Center(
      child: Column(
        children: [
          //back icon
          Container(
            child: Row(
              mainAxisAlignment: MainAxisAlignment.start,
              children: [
                ElevatedButton(
                child: Icon(Icons.arrow_back),
                onPressed: () {
                  Navigator.pop(context);
                },
              ),
              ]
            ),
          ),
          //restaurant header
          Container(
            padding: EdgeInsets.all(40),
            width: 500,
            color: Colors.blue,
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.center,
              children: [
                Text(widget.restaurant.name,
                  style: TextStyle(fontSize: AppTexts.large, color: Colors.black),
                ),
                Text(widget.restaurant.address,
                  style: TextStyle(fontSize: AppTexts.normal, color: Colors.black),
                ),
                // Row(
                //     children: [
                //       RestaurantTypeChip(type: restaurant.type),
                //       const SizedBox(width: 10,),
                //       StarsChip(restaurant: restaurant),
                //     ],
                //   ),


              ],
            ),
          ),
          Expanded(
            child: ListView.builder(
              itemCount: widget.restaurant.comments.length,
              itemBuilder: (context, index){
                final comment = widget.restaurant.comments[index];

                return Container(
                  margin: EdgeInsets.all(10),
                  padding: EdgeInsets.all(20),
                  decoration: BoxDecoration(
                    color: Colors.grey.shade300,
                    borderRadius: BorderRadius.circular(15)
                  ),
                  child: Row(
                    mainAxisAlignment: MainAxisAlignment.spaceBetween,
                    children: [
                      Text(comment.feedback, 
                        style: TextStyle(fontSize: AppTexts.small, color: Colors.black),
                      ),
                      Text(comment.stars.toString(), 
                        style: TextStyle(fontSize: AppTexts.small, color: Colors.black),
                      ),
                    ],
                  ),
                );
              }
            )
          ),
          FloatingActionButton(onPressed: onCreate, child: Icon(Icons.add),)
        ],
      ),
    );
  }
}