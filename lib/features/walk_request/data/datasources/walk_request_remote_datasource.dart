import 'package:dio/dio.dart';
import '../../../../core/network/dio_client.dart';
import '../../../../core/errors/exceptions.dart';
import '../models/walk_request_model.dart';

class WalkRequestRemoteDataSource {
  final DioClient _dioClient;

  WalkRequestRemoteDataSource({required DioClient dioClient})
      : _dioClient = dioClient;

  // Create walk request
  Future<WalkRequestModel> createWalkRequest(
    Map<String, dynamic> requestData,
  ) async {
    try {
      final response = await _dioClient.dio.post(
        '/walk-request/create',
        data: requestData,
      );

      if (response.statusCode == 200 || response.statusCode == 201) {
        return WalkRequestModel.fromJson(response.data);
      } else {
        throw ServerException('Failed to create walk request');
      }
    } catch (e) {
      throw ServerException('Error creating walk request: $e');
    }
  }

  // Get walk request by ID
  Future<WalkRequestModel> getWalkRequest(String requestId) async {
    try {
      final response = await _dioClient.dio.get(
        '/walk-request/$requestId',
      );

      if (response.statusCode == 200) {
        return WalkRequestModel.fromJson(response.data);
      } else {
        throw ServerException('Failed to fetch walk request');
      }
    } catch (e) {
      throw ServerException('Error fetching walk request: $e');
    }
  }

  // Cancel walk request
  Future<void> cancelWalkRequest(String requestId) async {
    try {
      final response = await _dioClient.dio.put(
        '/walk-request/$requestId/cancel',
      );

      if (response.statusCode != 200) {
        throw ServerException('Failed to cancel walk request');
      }
    } catch (e) {
      throw ServerException('Error cancelling walk request: $e');
    }
  }

  // Get walk history for user
  Future<List<WalkRequestModel>> getWalkHistory(String userId) async {
    try {
      final response = await _dioClient.dio.get(
        '/walk-request/history/$userId',
      );

      if (response.statusCode == 200) {
        final List<dynamic> data = response.data;
        return data.map((json) => WalkRequestModel.fromJson(json)).toList();
      } else {
        throw ServerException('Failed to fetch walk history');
      }
    } catch (e) {
      throw ServerException('Error fetching walk history: $e');
    }
  }

  // Get active walk request for user
  Future<WalkRequestModel?> getActiveWalkRequest(String userId) async {
    try {
      final response = await _dioClient.dio.get(
        '/walk-request/active/$userId',
      );

      if (response.statusCode == 200) {
        return WalkRequestModel.fromJson(response.data);
      } else if (response.statusCode == 404) {
        return null; // No active request
      } else {
        throw ServerException('Failed to fetch active walk request');
      }
    } catch (e) {
      throw ServerException('Error fetching active walk request: $e');
    }
  }
}
