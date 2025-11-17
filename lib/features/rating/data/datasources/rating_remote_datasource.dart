import 'package:dio/dio.dart';
import '../../../../core/network/dio_client.dart';
import '../../../../core/errors/exceptions.dart';
import '../models/rating_model.dart';
import '../models/review_model.dart';

class RatingRemoteDataSource {
  final DioClient _dioClient;

  RatingRemoteDataSource({required DioClient dioClient})
      : _dioClient = dioClient;

  // Submit rating and review
  Future<RatingModel> submitRating(Map<String, dynamic> ratingData) async {
    try {
      final response = await _dioClient.dio.post(
        '/rating/submit',
        data: ratingData,
      );

      if (response.statusCode == 200 || response.statusCode == 201) {
        return RatingModel.fromJson(response.data);
      } else {
        throw ServerException('Failed to submit rating');
      }
    } catch (e) {
      throw ServerException('Error submitting rating: $e');
    }
  }

  // Get ratings for a user
  Future<List<ReviewModel>> getUserRatings(String userId) async {
    try {
      final response = await _dioClient.dio.get(
        '/rating/user/$userId',
      );

      if (response.statusCode == 200) {
        final List<dynamic> data = response.data;
        return data.map((json) => ReviewModel.fromJson(json)).toList();
      } else {
        throw ServerException('Failed to fetch user ratings');
      }
    } catch (e) {
      throw ServerException('Error fetching user ratings: $e');
    }
  }

  // Get average rating for a user
  Future<Map<String, dynamic>> getAverageRating(String userId) async {
    try {
      final response = await _dioClient.dio.get(
        '/rating/average/$userId',
      );

      if (response.statusCode == 200) {
        return response.data;
      } else {
        throw ServerException('Failed to fetch average rating');
      }
    } catch (e) {
      throw ServerException('Error fetching average rating: $e');
    }
  }

  // Check if user has already rated a walk session
  Future<bool> hasRatedSession(String walkSessionId, String userId) async {
    try {
      final response = await _dioClient.dio.get(
        '/rating/check/$walkSessionId/$userId',
      );

      if (response.statusCode == 200) {
        return response.data['has_rated'] as bool;
      } else {
        throw ServerException('Failed to check rating status');
      }
    } catch (e) {
      throw ServerException('Error checking rating status: $e');
    }
  }

  // Report a review
  Future<void> reportReview(String ratingId, String reason) async {
    try {
      final response = await _dioClient.dio.post(
        '/rating/report',
        data: {
          'rating_id': ratingId,
          'reason': reason,
        },
      );

      if (response.statusCode != 200) {
        throw ServerException('Failed to report review');
      }
    } catch (e) {
      throw ServerException('Error reporting review: $e');
    }
  }
}
