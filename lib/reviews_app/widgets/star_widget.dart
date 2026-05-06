import 'package:flutter/material.dart';

class StarWidget extends StatelessWidget {
  final int rating;
  final Function(int) onRating;
  const StarWidget({super.key, required this.rating, required this.onRating});

  @override
  Widget build(BuildContext context) {
    return Row(
      children: List.generate(5, (index) {
        return IconButton(
          onPressed: () => onRating(index + 1),
          icon: Icon(index < rating ? Icons.star : Icons.star_border),
        );
      }),
    );
  }
}
