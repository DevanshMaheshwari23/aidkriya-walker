import 'package:dio/dio.dart';
import '../../../../core/network/dio_client.dart';
import '../../../../core/errors/exceptions.dart';
import '../models/match_model.dart';

class MatchingRemoteDataSource {
  final DioClient _dioClient;

  MatchingRemoteDataSource({required DioClient dioClient})
      : _dioClient = dioClient;

  // Find available walkers for a walk request
  Future<List<MatchModel>> findWalkers(String walkRequestId) async {
    try {
      final response = await _dioClient.dio.post(
        '/matching/find-walkers',
        data: {'walk_request_id': walkRequestId},
      );

      if (response.statusCode == 200) {
        final List<dynamic> data = response.data;
        return data.map((json) => MatchModel.fromJson(json)).toList();
      } else {
        throw ServerException('Failed to find walkers');
      }
    } catch (e) {
      throw ServerException('Error finding walkers: $e');
    }
  }

  // Accept walk request (Walker side)
  Future<MatchModel> acceptWalkRequest(String matchId) async {
    try {
      final response = await _dioClient.dio.post(
        '/matching/accept',
        data: {'match_id': matchId},
      );

      if (response.statusCode == 200) {
        return MatchModel.fromJson(response.data);
      } else {
        throw ServerException('Failed to accept walk request');
      }
    } catch (e) {
      throw ServerException('Error accepting walk request: $e');
    }
  }

  // Reject walk request (Walker side)
  Future<void> rejectWalkRequest(String matchId) async {
    try {
      final response = await _dioClient.dio.post(
        '/matching/reject',
        data: {'match_id': matchId},
      );

      if (response.statusCode != 200) {
        throw ServerException('Failed to reject walk request');
      }
    } catch (e) {
      throw ServerException('Error rejecting walk request: $e');
    }
  }

  // Get pending requests for walker
  Future<List<MatchModel>> getPendingRequests(String walkerId) async {
    try {
      final response = await _dioClient.dio.get(
        '/matching/pending-requests/$walkerId',
      );

      if (response.statusCode == 200) {
        final List<dynamic> data = response.data;
        return data.map((json) => MatchModel.fromJson(json)).toList();
      } else {
        throw ServerException('Failed to fetch pending requests');
      }
    } catch (e) {
      throw ServerException('Error fetching pending requests: $e');
    }
  }
}
