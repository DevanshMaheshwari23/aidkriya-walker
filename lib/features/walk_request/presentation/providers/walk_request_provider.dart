import 'package:flutter/material.dart';
import 'package:geolocator/geolocator.dart';
import '../../domain/entities/walk_request_entity.dart';
import '../../domain/usecases/create_walk_request_usecase.dart';
import '../../domain/usecases/cancel_walk_request_usecase.dart';
import '../../domain/usecases/get_walk_history_usecase.dart';

class WalkRequestProvider with ChangeNotifier {
  final CreateWalkRequestUseCase createWalkRequestUseCase;
  final CancelWalkRequestUseCase cancelWalkRequestUseCase;
  final GetWalkHistoryUseCase getWalkHistoryUseCase;

  WalkRequestProvider({
    required this.createWalkRequestUseCase,
    required this.cancelWalkRequestUseCase,
    required this.getWalkHistoryUseCase,
  });

  // State
  WalkRequestEntity? _currentRequest;
  List<WalkRequestEntity> _walkHistory = [];
  bool _isLoading = false;
  String? _error;

  // Selected location for request
  Position? _selectedLocation;
  String? _selectedAddress;

  // Selected preferences
  int _selectedDuration = 30; // minutes
  String _selectedPace = 'Moderate';
  String _selectedConversationLevel = 'Light';
  List<String> _selectedLanguages = [];
  String _specialRequirements = '';

  // Getters
  WalkRequestEntity? get currentRequest => _currentRequest;
  List<WalkRequestEntity> get walkHistory => _walkHistory;
  bool get isLoading => _isLoading;
  String? get error => _error;
  Position? get selectedLocation => _selectedLocation;
  String? get selectedAddress => _selectedAddress;
  int get selectedDuration => _selectedDuration;
  String get selectedPace => _selectedPace;
  String get selectedConversationLevel => _selectedConversationLevel;
  List<String> get selectedLanguages => _selectedLanguages;
  String get specialRequirements => _specialRequirements;

  // Setters
  void setSelectedLocation(Position position, String address) {
    _selectedLocation = position;
    _selectedAddress = address;
    notifyListeners();
  }

  void setDuration(int minutes) {
    _selectedDuration = minutes;
    notifyListeners();
  }

  void setPace(String pace) {
    _selectedPace = pace;
    notifyListeners();
  }

  void setConversationLevel(String level) {
    _selectedConversationLevel = level;
    notifyListeners();
  }

  void setLanguages(List<String> languages) {
    _selectedLanguages = languages;
    notifyListeners();
  }

  void setSpecialRequirements(String requirements) {
    _specialRequirements = requirements;
    notifyListeners();
  }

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

  // Create walk request
  Future<bool> createWalkRequest(String wandererId) async {
    if (_selectedLocation == null) {
      _setError('Please select a location');
      return false;
    }

    _setLoading(true);
    _setError(null);

    final requestData = {
      'wanderer_id': wandererId,
      'latitude': _selectedLocation!.latitude,
      'longitude': _selectedLocation!.longitude,
      'address': _selectedAddress ?? 'Unknown location',
      'duration_minutes': _selectedDuration,
      'pace': _selectedPace,
      'conversation_level': _selectedConversationLevel,
      'languages': _selectedLanguages,
      'special_requirements': _specialRequirements.isNotEmpty
          ? _specialRequirements
          : null,
      'status': 'PENDING',
    };

    final result = await createWalkRequestUseCase.call(requestData);

    return result.fold(
      (failure) {
        _setError(failure.message);
        _setLoading(false);
        return false;
      },
      (walkRequest) {
        _currentRequest = walkRequest;
        _setLoading(false);
        return true;
      },
    );
  }

  // Cancel walk request
  Future<bool> cancelWalkRequest(String requestId) async {
    _setLoading(true);
    _setError(null);

    final result = await cancelWalkRequestUseCase.call(requestId);

    return result.fold(
      (failure) {
        _setError(failure.message);
        _setLoading(false);
        return false;
      },
      (_) {
        _currentRequest = null;
        _setLoading(false);
        return true;
      },
    );
  }

  // Get walk history
  Future<void> fetchWalkHistory(String userId) async {
    _setLoading(true);
    _setError(null);

    final result = await getWalkHistoryUseCase.call(userId);

    result.fold(
      (failure) {
        _setError(failure.message);
        _setLoading(false);
      },
      (history) {
        _walkHistory = history;
        _setLoading(false);
      },
    );
  }

  // Reset preferences
  void resetPreferences() {
    _selectedLocation = null;
    _selectedAddress = null;
    _selectedDuration = 30;
    _selectedPace = 'Moderate';
    _selectedConversationLevel = 'Light';
    _selectedLanguages = [];
    _specialRequirements = '';
    notifyListeners();
  }
}
