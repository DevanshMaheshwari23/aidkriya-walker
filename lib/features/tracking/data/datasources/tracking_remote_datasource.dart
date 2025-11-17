import 'package:dio/dio.dart';
import '../../../../core/network/dio_client.dart';
import '../../../../core/errors/exceptions.dart';
import '../models/walk_session_model.dart';
import '../models/location_model.dart';

class TrackingRemoteDataSource {
  final DioClient _dioClient;

  TrackingRemoteDataSource({required DioClient dioClient})
      : _dioClient = dioClient;

  // Start walk session
  Future<WalkSessionModel> startWalkSession(
    Map<String, dynamic> sessionData,
  ) async {
    try {
      final response = await _dioClient.dio.post(
        '/tracking/start',
        data: sessionData,
      );

      if (response.statusCode == 200 || response.statusCode == 201) {
        return WalkSessionModel.fromJson(response.data);
      } else {
        throw ServerException('Failed to start walk session');
      }
    } catch (e) {
      throw ServerException('Error starting walk session: $e');
    }
  }

  // Update location during walk
  Future<void> updateLocation(
    String sessionId,
    LocationModel location,
  ) async {
    try {
      final response = await _dioClient.dio.post(
        '/tracking/update-location',
        data: {
          'session_id': sessionId,
          'location': location.toJson(),
        },
      );

      if (response.statusCode != 200) {
        throw ServerException('Failed to update location');
      }
    } catch (e) {
      throw ServerException('Error updating location: $e');
    }
  }

  // End walk session
  Future<WalkSessionModel> endWalkSession(
    String sessionId,
    Map<String, dynamic> endData,
  ) async {
    try {
      final response = await _dioClient.dio.post(
        '/tracking/end',
        data: {
          'session_id': sessionId,
          ...endData,
        },
      );

      if (response.statusCode == 200) {
        return WalkSessionModel.fromJson(response.data);
      } else {
        throw ServerException('Failed to end walk session');
      }
    } catch (e) {
      throw ServerException('Error ending walk session: $e');
    }
  }

  // Get walk session details
  Future<WalkSessionModel> getWalkSession(String sessionId) async {
    try {
      final response = await _dioClient.dio.get(
        '/tracking/session/$sessionId',
      );

      if (response.statusCode == 200) {
        return WalkSessionModel.fromJson(response.data);
      } else {
        throw ServerException('Failed to fetch walk session');
      }
    } catch (e) {
      throw ServerException('Error fetching walk session: $e');
    }
  }

  // Get partner's real-time location (Walker or Wanderer)
  Future<LocationModel> getPartnerLocation(String sessionId) async {
    try {
      final response = await _dioClient.dio.get(
        '/tracking/partner-location/$sessionId',
      );

      if (response.statusCode == 200) {
        return LocationModel.fromJson(response.data);
      } else {
        throw ServerException('Failed to fetch partner location');
      }
    } catch (e) {
      throw ServerException('Error fetching partner location: $e');
    }
  }

  // Send SOS alert
  Future<void> sendSOSAlert(String sessionId, LocationModel location) async {
    try {
      final response = await _dioClient.dio.post(
        '/tracking/sos-alert',
        data: {
          'session_id': sessionId,
          'location': location.toJson(),
          'timestamp': DateTime.now().toIso8601String(),
        },
      );

      if (response.statusCode != 200) {
        throw ServerException('Failed to send SOS alert');
      }
    } catch (e) {
      throw ServerException('Error sending SOS alert: $e');
    }
  }
}
