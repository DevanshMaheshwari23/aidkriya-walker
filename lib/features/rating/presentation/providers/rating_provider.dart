import 'package:flutter/material.dart';
import '../../domain/entities/rating_entity.dart';
import '../../domain/entities/review_entity.dart';
import '../../domain/usecases/submit_rating_usecase.dart';
import '../../domain/usecases/get_user_ratings_usecase.dart';
import '../../domain/usecases/get_average_rating_usecase.dart';
import '../../domain/repositories/rating_repository.dart';

class RatingProvider with ChangeNotifier {
  final SubmitRatingUseCase submitRatingUseCase;
  final GetUserRatingsUseCase getUserRatingsUseCase;
  final GetAverageRatingUseCase getAverageRatingUseCase;
  final RatingRepository ratingRepository;

  RatingProvider({
    required this.submitRatingUseCase,
    required this.getUserRatingsUseCase,
    required this.getAverageRatingUseCase,
    required this.ratingRepository,
  });

  // State
  RatingEntity? _submittedRating;
  List<ReviewEntity> _userReviews = [];
  double _averageRating = 0.0;
  int _totalRatings = 0;
  Map<int, int> _ratingDistribution = {};
  bool _isLoading = false;
  String? _error;

  // Rating input state
  double _selectedRating = 0.0;
  String _reviewText = '';
  List<String> _selectedTags = [];

  // Getters
  RatingEntity? get submittedRating => _submittedRating;
  List<ReviewEntity> get userReviews => _userReviews;
  double get averageRating => _averageRating;
  int get totalRatings => _totalRatings;
  Map<int, int> get ratingDistribution => _ratingDistribution;
  bool get isLoading => _isLoading;
  String? get error => _error;
  double get selectedRating => _selectedRating;
  String get reviewText => _reviewText;
  List<String> get selectedTags => _selectedTags;

  // Loading & error management
  void _setLoading(bool value) {
    _isLoading = value;
    notifyListeners();
  }

  void _setError(String? message) {
    _error = message;
    notifyListeners();
  }

  void clearError() {
    _error = null;
    notifyListeners();
  }

  // Set rating
  void setRating(double rating) {
    _selectedRating = rating;
    notifyListeners();
  }

  // Set review text
  void setReviewText(String text) {
    _reviewText = text;
    notifyListeners();
  }

  // Toggle tag
  void toggleTag(String tag) {
    if (_selectedTags.contains(tag)) {
      _selectedTags.remove(tag);
    } else {
      _selectedTags.add(tag);
    }
    notifyListeners();
  }

  // Submit rating
  Future<bool> submitRating({
    required String walkSessionId,
    required String reviewerId,
    required String reviewedUserId,
  }) async {
    if (_selectedRating == 0.0) {
      _setError('Please select a rating');
      return false;
    }

    _setLoading(true);
    _setError(null);

    final ratingData = {
      'walk_session_id': walkSessionId,
      'reviewer_id': reviewerId,
      'reviewed_user_id': reviewedUserId,
      'rating': _selectedRating,
      'review_text': _reviewText.isNotEmpty ? _reviewText : null,
      'tags': _selectedTags.isNotEmpty ? _selectedTags : null,
    };

    final result = await submitRatingUseCase.call(ratingData);

    return result.fold(
      (failure) {
        _setError(failure.message);
        _setLoading(false);
        return false;
      },
      (rating) {
        _submittedRating = rating;
        _setLoading(false);
        // Reset input state
        resetRatingInput();
        return true;
      },
    );
  }

  // Fetch user ratings
  Future<void> fetchUserRatings(String userId) async {
    _setLoading(true);
    _setError(null);

    final result = await getUserRatingsUseCase.call(userId);

    result.fold(
      (failure) {
        _setError(failure.message);
        _setLoading(false);
      },
      (reviews) {
        _userReviews = reviews;
        _setLoading(false);
      },
    );
  }

  // Fetch average rating
  Future<void> fetchAverageRating(String userId) async {
    final result = await getAverageRatingUseCase.call(userId);

    result.fold(
      (failure) => _setError(failure.message),
      (data) {
        _averageRating = (data['average_rating'] as num).toDouble();
        _totalRatings = data['total_ratings'] as int;
        
        // Parse rating distribution
        final distribution = data['rating_distribution'] as Map<String, dynamic>;
        _ratingDistribution = distribution.map(
          (key, value) => MapEntry(int.parse(key), value as int),
        );
        
        notifyListeners();
      },
    );
  }

  // Check if session has been rated
  Future<bool> checkIfRated(String walkSessionId, String userId) async {
    final result = await ratingRepository.hasRatedSession(walkSessionId, userId);
    
    return result.fold(
      (failure) {
        _setError(failure.message);
        return false;
      },
      (hasRated) => hasRated,
    );
  }

  // Report review
  Future<bool> reportReview(String ratingId, String reason) async {
    _setLoading(true);
    _setError(null);

    final result = await ratingRepository.reportReview(ratingId, reason);

    return result.fold(
      (failure) {
        _setError(failure.message);
        _setLoading(false);
        return false;
      },
      (_) {
        _setLoading(false);
        return true;
      },
    );
  }

  // Reset rating input
  void resetRatingInput() {
    _selectedRating = 0.0;
    _reviewText = '';
    _selectedTags.clear();
    notifyListeners();
  }
}
