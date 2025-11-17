import 'package:flutter/material.dart';
import 'package:google_maps_flutter/google_maps_flutter.dart';
import 'package:geolocator/geolocator.dart';
import 'package:provider/provider.dart';
import '../../../../core/theme/app_colors.dart';
import '../../../../core/services/location_service.dart';
import '../providers/walk_request_provider.dart';

class LocationPickerWidget extends StatefulWidget {
  const LocationPickerWidget({Key? key}) : super(key: key);

  @override
  State<LocationPickerWidget> createState() => _LocationPickerWidgetState();
}

class _LocationPickerWidgetState extends State<LocationPickerWidget> {
  GoogleMapController? _mapController;
  Position? _currentPosition;
  LatLng? _selectedPosition;
  String _selectedAddress = '';
  bool _isLoading = true;
  Set<Marker> _markers = {};

  @override
  void initState() {
    super.initState();
    _getCurrentLocation();
  }

  Future<void> _getCurrentLocation() async {
    try {
      final position = await LocationService.getCurrentLocation();
      setState(() {
        _currentPosition = position;
        _selectedPosition = LatLng(position.latitude, position.longitude);
        _isLoading = false;
      });

      _getAddressFromCoordinates(position.latitude, position.longitude);
      _addMarker(_selectedPosition!);
    } catch (e) {
      setState(() {
        _isLoading = false;
      });
      _showSnackBar('Error getting location: $e');
    }
  }

  Future<void> _getAddressFromCoordinates(double lat, double lon) async {
    try {
      final address = await LocationService.getAddressFromCoordinates(lat, lon);
      setState(() {
        _selectedAddress = address;
      });
    } catch (e) {
      _showSnackBar('Error getting address: $e');
    }
  }

  void _addMarker(LatLng position) {
    setState(() {
      _markers = {
        Marker(
          markerId: const MarkerId('selected_location'),
          position: position,
          icon: BitmapDescriptor.defaultMarkerWithHue(BitmapDescriptor.hueGreen),
          infoWindow: InfoWindow(
            title: 'Selected Location',
            snippet: _selectedAddress,
          ),
        ),
      };
    });
  }

  void _onMapTapped(LatLng position) {
    setState(() {
      _selectedPosition = position;
    });
    _getAddressFromCoordinates(position.latitude, position.longitude);
    _addMarker(position);
  }

  void _confirmLocation() {
    if (_selectedPosition != null && _currentPosition != null) {
      final position = Position(
        latitude: _selectedPosition!.latitude,
        longitude: _selectedPosition!.longitude,
        timestamp: DateTime.now(),
        accuracy: _currentPosition!.accuracy,
        altitude: _currentPosition!.altitude,
        altitudeAccuracy: _currentPosition!.altitudeAccuracy,
        heading: _currentPosition!.heading,
        headingAccuracy: _currentPosition!.headingAccuracy,
        speed: _currentPosition!.speed,
        speedAccuracy: _currentPosition!.speedAccuracy,
      );

      context.read<WalkRequestProvider>().setSelectedLocation(
            position,
            _selectedAddress,
          );
      Navigator.pop(context);
    }
  }

  void _showSnackBar(String message) {
    ScaffoldMessenger.of(context).showSnackBar(
      SnackBar(content: Text(message)),
    );
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text('Select Location'),
        actions: [
          TextButton(
            onPressed: _selectedPosition != null ? _confirmLocation : null,
            child: const Text('Confirm'),
          ),
        ],
      ),
      body: _isLoading
          ? const Center(child: CircularProgressIndicator())
          : Stack(
              children: [
                // Google Map
                GoogleMap(
                  initialCameraPosition: CameraPosition(
                    target: _selectedPosition ?? const LatLng(0, 0),
                    zoom: 15,
                  ),
                  onMapCreated: (controller) {
                    _mapController = controller;
                  },
                  onTap: _onMapTapped,
                  markers: _markers,
                  myLocationEnabled: true,
                  myLocationButtonEnabled: true,
                  zoomControlsEnabled: false,
                ),

                // Address display card
                Positioned(
                  top: 16,
                  left: 16,
                  right: 16,
                  child: Card(
                    child: Padding(
                      padding: const EdgeInsets.all(16),
                      child: Column(
                        crossAxisAlignment: CrossAxisAlignment.start,
                        mainAxisSize: MainAxisSize.min,
                        children: [
                          Text(
                            'Selected Location',
                            style: Theme.of(context).textTheme.titleSmall,
                          ),
                          const SizedBox(height: 8),
                          Text(
                            _selectedAddress.isNotEmpty
                                ? _selectedAddress
                                : 'Tap on map to select location',
                            style: Theme.of(context).textTheme.bodyMedium,
                          ),
                        ],
                      ),
                    ),
                  ),
                ),

                // Confirm button
                Positioned(
                  bottom: 24,
                  left: 16,
                  right: 16,
                  child: ElevatedButton(
                    onPressed: _selectedPosition != null ? _confirmLocation : null,
                    style: ElevatedButton.styleFrom(
                      padding: const EdgeInsets.symmetric(vertical: 16),
                    ),
                    child: const Text('Confirm Location'),
                  ),
                ),
              ],
            ),
    );
  }

  @override
  void dispose() {
    _mapController?.dispose();
    super.dispose();
  }
}
