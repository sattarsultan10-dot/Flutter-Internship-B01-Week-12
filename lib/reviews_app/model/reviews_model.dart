import 'package:cloud_firestore/cloud_firestore.dart';

class Review {
  final String id;
  final String userId;
  final int rating;
  final String comment;
  final int helpfulVotes;
  final DateTime createdAt;

  Review({
    required this.id,
    required this.userId,
    required this.rating,
    required this.comment,
    required this.helpfulVotes,
    required this.createdAt,
  });

  factory Review.fromMap(String id, Map<String, dynamic> data) {
    return Review(
      id: id,
      userId: data['userId'],
      rating: data['rating'],
      comment: data['comment'],
      helpfulVotes: data['helpfulVotes'] ?? 0,
      createdAt: (data['createdAt'] as Timestamp).toDate(),
    );
  }

  Map<String, dynamic> toMap() {
    return {
      'userId': userId,
      'rating': rating,
      'comment': comment,
      'helpfulVotes': helpfulVotes,
      'createdAt': createdAt,
    };
  }
}
