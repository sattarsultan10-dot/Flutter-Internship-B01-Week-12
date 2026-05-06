import 'package:cloud_firestore/cloud_firestore.dart';
import 'package:payment_integration_e_commerce/reviews_app/model/reviews_model.dart';

class ReviewService {
  final FirebaseFirestore _firestore = FirebaseFirestore.instance;

  Stream<List<Review>> getReviews(String productId) {
    return _firestore
        .collection('products')
        .doc(productId)
        .collection('reviews')
        .snapshots()
        .map((snapshot) {
          return snapshot.docs
              .map((doc) => Review.fromMap(doc.id, doc.data()))
              .toList();
        });
  }

  Future<void> addReview(String productId, Review review) async {
    await _firestore
        .collection('products')
        .doc(productId)
        .collection('reviews')
        .add(review.toMap());
  }

  Future<void> updateHelpful(String productId, Review review) async {
    await _firestore
        .collection('products')
        .doc(productId)
        .collection('reviews')
        .doc(review.id)
        .update({'helpfulVotes': review.helpfulVotes + 1});
  }
}
