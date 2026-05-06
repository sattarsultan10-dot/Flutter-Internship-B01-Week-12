import 'package:flutter/material.dart';
import 'package:payment_integration_e_commerce/reviews_app/model/reviews_model.dart';
import 'package:payment_integration_e_commerce/reviews_app/services/firestore_services.dart';

class ReviewList extends StatefulWidget {
  final String productId;

  const ReviewList({super.key, required this.productId});

  @override
  State<ReviewList> createState() => _ReviewListState();
}

class _ReviewListState extends State<ReviewList> {
  final service = ReviewService();
  String sortType = "recent";

  double average(List<Review> reviews) {
    if (reviews.isEmpty) return 0;
    return reviews.map((e) => e.rating).reduce((a, b) => a + b) /
        reviews.length;
  }

  List<Review> sortReviews(List<Review> reviews) {
    if (sortType == "recent") {
      reviews.sort((a, b) => b.createdAt.compareTo(a.createdAt));
    } else if (sortType == "helpful") {
      reviews.sort((a, b) => b.helpfulVotes.compareTo(a.helpfulVotes));
    } else if (sortType == "high") {
      reviews.sort((a, b) => b.rating.compareTo(a.rating));
    } else if (sortType == "low") {
      reviews.sort((a, b) => a.rating.compareTo(b.rating));
    }
    return reviews;
  }

  @override
  Widget build(BuildContext context) {
    return StreamBuilder<List<Review>>(
      stream: service.getReviews(widget.productId),
      builder: (context, snapshot) {
        if (!snapshot.hasData) return CircularProgressIndicator();

        final reviews = sortReviews(snapshot.data!);
        final avg = average(reviews);

        return Column(
          children: [
            Text("Average Rating: ${avg.toStringAsFixed(1)} ⭐"),

            DropdownButton(
              value: sortType,
              items: ["recent", "helpful", "high", "low"].map((e) {
                return DropdownMenuItem(value: e, child: Text(e));
              }).toList(),
              onChanged: (val) {
                setState(() => sortType = val!);
              },
            ),

            ListView.builder(
              shrinkWrap: true,
              itemCount: reviews.length,
              itemBuilder: (context, index) {
                final r = reviews[index];

                return ListTile(
                  title: Text(r.comment),
                  subtitle: Text("${r.rating} ⭐"),
                  trailing: Row(
                    mainAxisSize: MainAxisSize.min,
                    children: [
                      Text("${r.helpfulVotes}"),
                      IconButton(
                        icon: Icon(Icons.thumb_up),
                        onPressed: () {
                          service.updateHelpful(widget.productId, r);
                        },
                      ),
                    ],
                  ),
                );
              },
            ),
          ],
        );
      },
    );
  }
}
