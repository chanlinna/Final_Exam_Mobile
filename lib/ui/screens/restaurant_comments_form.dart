// YOUR CODE

import 'package:flutter/material.dart';
import 'package:miam/models/restaurant_comment.dart';

class RestaurantCommentsForm extends StatefulWidget{
  const RestaurantCommentsForm({super.key});

  @override
  State<RestaurantCommentsForm> createState() => _RestaurantCommentsFormState();
}

class _RestaurantCommentsFormState extends State<RestaurantCommentsForm> {
  final _feedbackController = TextEditingController();

  int _selectedRate = 0;

  @override
  void dispose(){
    super.dispose();

    _feedbackController.dispose();
  }

  void onCreate() {
    final String feedback = _feedbackController.text.trim();
    final int rate = _selectedRate;

    final newComment = RestaurantComment(stars: rate, feedback: feedback);

    Navigator.pop<RestaurantComment>(context, newComment);
  }

  void onCancel() {
   
    // Close the modal
    Navigator.pop(context);
  }

  @override
  Widget build(BuildContext context) {
    List<int> numbers = [0, 1, 2, 3 , 4, 5];
    return Padding(
      padding: EdgeInsets.all(20),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.stretch,
        children: [
          Row(
            children: [
              DropdownMenu<int>(
                initialSelection: _selectedRate,
                onSelected: (int? value) {
                  setState(() {
                    _selectedRate = value!;
                  });
                },
                dropdownMenuEntries: numbers.map((num) {
                  return DropdownMenuEntry<int>(
                    value: num,
                    label: num.toString(),
                  );
                }).toList(),
              ),
            ],
          ),
          TextField(
            controller: _feedbackController,
            decoration: InputDecoration(label: Text("Any Feedback?")),
            maxLength: 50,
          ),
        ],
      ),
      
    );
  }
}