import 'package:flutter/material.dart';
import 'package:payment_integration_e_commerce/reviews_app/model/reviews_model.dart';
import 'package:payment_integration_e_commerce/reviews_app/services/firestore_services.dart';
import 'package:payment_integration_e_commerce/reviews_app/widgets/star_widget.dart';

class ReviewForm extends StatefulWidget {
  final String productId;

  const ReviewForm({super.key, required this.productId});

  @override
  State<ReviewForm> createState() => _ReviewFormState();
}

class _ReviewFormState extends State<ReviewForm> {
  int rating = 0;
  TextEditingController controller = TextEditingController();
  final service = ReviewService();

  void submit() {
    final review = Review(
      id: '',
      userId: 'user1',
      rating: rating,
      comment: controller.text,
      helpfulVotes: 0,
      createdAt: DateTime.now(),
    );

    service.addReview(widget.productId, review);

    controller.clear();
    setState(() => rating = 0);
  }

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: const EdgeInsets.all(8.0),
      child: Column(
        children: [
          StarWidget(
            rating: rating,
            onRating: (val) {
              setState(() => rating = val);
            },
          ),
          TextField(
            controller: controller,
            decoration: InputDecoration(
              hintText: "Write review",
              border: OutlineInputBorder(),
            ),
          ),
          const SizedBox(height: 8),
          ElevatedButton(onPressed: submit, child: Text("Submit")),
        ],
      ),
    );
  }
}
