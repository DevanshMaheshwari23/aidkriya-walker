import 'dart:async';
import 'package:flutter/material.dart';
import 'package:google_maps_flutter/google_maps_flutter.dart';
import '../../domain/entities/location_entity.dart';
import '../../domain/entities/walk_session_entity.dart';
import '../../domain/usecases/start_tracking_usecase.dart';
import '../../domain/usecases/update_location_usecase.dart';
import '../../domain/usecases/end_tracking_usecase.dart';
import '../../domain/usecases/get_walk_session_usecase.dart';
import '../../domain/repositories/tracking_repository.dart';

class TrackingProvider with ChangeNotifier {
  final StartTrackingUseCase startTrackingUseCase;
  final UpdateLocationUseCase updateLocationUseCase;
  final EndTrackingUseCase endTrackingUseCase;
  final GetWalkSessionUseCase getWalkSessionUseCase;
  final TrackingRepository trackingRepository;

  TrackingProvider({
    required this.startTrackingUseCase,
    required this.updateLocationUseCase,
    required this.endTrackingUseCase,
    required this.getWalkSessionUseCase,
    required this.trackingRepository,
  });

  // State
  WalkSessionEntity? _currentSession;
  LocationEntity? _currentLocation;
  LocationEntity? _partnerLocation;
  List<LocationEntity> _routePoints = [];
  Set<Polyline> _polylines = {};
  Set<Marker> _markers = {};
  bool _isTracking = false;
  bool _isLoading = false;
  String? _error;
  double _totalDistance = 0.0;
  int _elapsedMinutes = 0;

  StreamSubscription<LocationEntity>? _locationSubscription;
  Timer? _durationTimer;
  Timer? _locationUpdateTimer;

  // Getters
  WalkSessionEntity? get currentSession => _currentSession;
  LocationEntity? get currentLocation => _currentLocation;
  LocationEntity? get partnerLocation => _partnerLocation;
  List<LocationEntity> get routePoints => _routePoints;
  Set<Polyline> get polylines => _polylines;
  Set<Marker> get markers => _markers;
  bool get isTracking => _isTracking;
  bool get isLoading => _isLoading;
  String? get error => _error;
  double get totalDistance => _totalDistance;
  int get elapsedMinutes => _elapsedMinutes;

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

  // Start walk tracking
  Future<bool> startTracking(String walkRequestId, String wandererId, String walkerId) async {
    _setLoading(true);
    _setError(null);

    final sessionData = {
      'walk_request_id': walkRequestId,
      'wanderer_id': wandererId,
      'walker_id': walkerId,
      'start_time': DateTime.now().toIso8601String(),
      'status': 'ACTIVE',
    };

    final result = await startTrackingUseCase.call(sessionData);

    return result.fold(
      (failure) {
        _setError(failure.message);
        _setLoading(false);
        return false;
      },
      (session) {
        _currentSession = session;
        _isTracking = true;
        _setLoading(false);
        
        // Start location tracking
        _startLocationTracking();
        
        // Start duration timer
        _startDurationTimer();
        
        // Start periodic location updates
        _startLocationUpdateTimer();
        
        return true;
      },
    );
  }

  // Start listening to location updates
  void _startLocationTracking() {
    _locationSubscription = trackingRepository.getLocationStream().listen(
      (location) {
        _currentLocation = location;
        _routePoints.add(location);
        
        // Calculate total distance
        if (_routePoints.length > 1) {
          final lastPoint = _routePoints[_routePoints.length - 2];
          final distance = trackingRepository.calculateDistance(lastPoint, location);
          _totalDistance += distance;
        }
        
        // Update polyline and markers
        _updateMapElements();
        
        notifyListeners();
      },
      onError: (error) {
        _setError('Location tracking error: $error');
      },
    );
  }

  // Start duration timer (updates every minute)
  void _startDurationTimer() {
    _durationTimer = Timer.periodic(const Duration(minutes: 1), (timer) {
      _elapsedMinutes++;
      notifyListeners();
    });
  }

  // Start periodic location updates to server
  void _startLocationUpdateTimer() {
    _locationUpdateTimer = Timer.periodic(const Duration(seconds: 10), (timer) async {
      if (_currentLocation != null && _currentSession != null) {
        await updateLocationUseCase.call(_currentSession!.id, _currentLocation!);
      }
    });
  }

  // Update map polylines and markers
  void _updateMapElements() {
    if (_routePoints.isEmpty) return;

    // Create polyline from route points
    _polylines = {
      Polyline(
        polylineId: const PolylineId('walk_route'),
        points: _routePoints.map((loc) => LatLng(loc.latitude, loc.longitude)).toList(),
        color: Colors.blue,
        width: 5,
        startCap: Cap.roundCap,
        endCap: Cap.roundCap,
      ),
    };

    // Create markers
    _markers = {};
    
    // Start marker
    if (_routePoints.isNotEmpty) {
      final startPoint = _routePoints.first;
      _markers.add(
        Marker(
          markerId: const MarkerId('start'),
          position: LatLng(startPoint.latitude, startPoint.longitude),
          icon: BitmapDescriptor.defaultMarkerWithHue(BitmapDescriptor.hueGreen),
          infoWindow: const InfoWindow(title: 'Start'),
        ),
      );
    }

    // Current location marker
    if (_currentLocation != null) {
      _markers.add(
        Marker(
          markerId: const MarkerId('current'),
          position: LatLng(_currentLocation!.latitude, _currentLocation!.longitude),
          icon: BitmapDescriptor.defaultMarkerWithHue(BitmapDescriptor.hueBlue),
          infoWindow: const InfoWindow(title: 'Your Location'),
        ),
      );
    }

    // Partner location marker
    if (_partnerLocation != null) {
      _markers.add(
        Marker(
          markerId: const MarkerId('partner'),
          position: LatLng(_partnerLocation!.latitude, _partnerLocation!.longitude),
          icon: BitmapDescriptor.defaultMarkerWithHue(BitmapDescriptor.hueOrange),
          infoWindow: const InfoWindow(title: 'Partner Location'),
        ),
      );
    }
  }

  // Fetch partner location
  Future<void> fetchPartnerLocation() async {
    if (_currentSession == null) return;

    final result = await trackingRepository.getPartnerLocation(_currentSession!.id);

    result.fold(
      (failure) => _setError(failure.message),
      (location) {
        _partnerLocation = location;
        _updateMapElements();
        notifyListeners();
      },
    );
  }

  // End walk tracking
  Future<bool> endTracking() async {
    if (_currentSession == null) return false;

    _setLoading(true);
    _setError(null);

    final endData = {
      'end_time': DateTime.now().toIso8601String(),
      'total_distance': _totalDistance,
      'duration_minutes': _elapsedMinutes,
      'route': _routePoints.map((loc) => {
        'latitude': loc.latitude,
        'longitude': loc.longitude,
        'timestamp': loc.timestamp.toIso8601String(),
      }).toList(),
      'status': 'COMPLETED',
    };

    final result = await endTrackingUseCase.call(_currentSession!.id, endData);

    // Stop all tracking
    _stopTracking();

    return result.fold(
      (failure) {
        _setError(failure.message);
        _setLoading(false);
        return false;
      },
      (session) {
        _currentSession = session;
        _isTracking = false;
        _setLoading(false);
        return true;
      },
    );
  }

  // Stop all tracking subscriptions and timers
  void _stopTracking() {
    _locationSubscription?.cancel();
    _locationSubscription = null;
    
    _durationTimer?.cancel();
    _durationTimer = null;
    
    _locationUpdateTimer?.cancel();
    _locationUpdateTimer = null;
    
    trackingRepository.stopLocationTracking();
  }

  // Send SOS alert
  Future<bool> sendSOSAlert() async {
    if (_currentSession == null || _currentLocation == null) {
      _setError('Unable to send SOS: No active session or location');
      return false;
    }

    final result = await trackingRepository.sendSOSAlert(
      _currentSession!.id,
      _currentLocation!,
    );

    return result.fold(
      (failure) {
        _setError(failure.message);
        return false;
      },
      (_) {
        return true;
      },
    );
  }

  // Reset tracking state
  void resetTracking() {
    _stopTracking();
    _currentSession = null;
    _currentLocation = null;
    _partnerLocation = null;
    _routePoints.clear();
    _polylines.clear();
    _markers.clear();
    _isTracking = false;
    _totalDistance = 0.0;
    _elapsedMinutes = 0;
    _error = null;
    notifyListeners();
  }

  @override
  void dispose() {
    _stopTracking();
    super.dispose();
  }
}
