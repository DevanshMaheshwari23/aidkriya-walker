import 'dart:async';
import 'package:flutter/material.dart';
import 'package:google_maps_flutter/google_maps_flutter.dart';
import 'package:provider/provider.dart';
import '../../../../core/theme/app_colors.dart';
import '../providers/tracking_provider.dart';
import '../widgets/sos_button.dart';
import '../widgets/tracking_info_card.dart';

class LiveTrackingScreen extends StatefulWidget {
  final String walkRequestId;
  final String wandererId;
  final String walkerId;

  const LiveTrackingScreen({
    Key? key,
    required this.walkRequestId,
    required this.wandererId,
    required this.walkerId,
  }) : super(key: key);

  @override
  State<LiveTrackingScreen> createState() => _LiveTrackingScreenState();
}

class _LiveTrackingScreenState extends State<LiveTrackingScreen> {
  GoogleMapController? _mapController;
  Timer? _partnerLocationTimer;

  @override
  void initState() {
    super.initState();
    _startTracking();
    _startPartnerLocationUpdates();
  }

  Future<void> _startTracking() async {
    final provider = context.read<TrackingProvider>();
    final success = await provider.startTracking(
      widget.walkRequestId,
      widget.wandererId,
      widget.walkerId,
    );

    if (!success) {
      _showSnackBar('Failed to start tracking: ${provider.error}');
    }
  }

  void _startPartnerLocationUpdates() {
    _partnerLocationTimer = Timer.periodic(const Duration(seconds: 5), (timer) {
      context.read<TrackingProvider>().fetchPartnerLocation();
    });
  }

  Future<void> _endWalk() async {
    final confirmed = await _showEndWalkConfirmation();
    if (!confirmed) return;

    final provider = context.read<TrackingProvider>();
    final success = await provider.endTracking();

    if (success) {
      Navigator.pushReplacementNamed(
        context,
        '/walk-summary',
        arguments: provider.currentSession,
      );
    } else {
      _showSnackBar('Failed to end walk: ${provider.error}');
    }
  }

  Future<bool> _showEndWalkConfirmation() async {
    return await showDialog<bool>(
          context: context,
          builder: (context) => AlertDialog(
            title: const Text('End Walk'),
            content: const Text('Are you sure you want to end this walk?'),
            actions: [
              TextButton(
                onPressed: () => Navigator.pop(context, false),
                child: const Text('Cancel'),
              ),
              ElevatedButton(
                onPressed: () => Navigator.pop(context, true),
                child: const Text('End Walk'),
              ),
            ],
          ),
        ) ??
        false;
  }

  Future<void> _sendSOS() async {
    final provider = context.read<TrackingProvider>();
    final success = await provider.sendSOSAlert();

    if (success) {
      _showSnackBar('SOS alert sent successfully!');
    } else {
      _showSnackBar('Failed to send SOS: ${provider.error}');
    }
  }

  void _showSnackBar(String message) {
    ScaffoldMessenger.of(context).showSnackBar(
      SnackBar(content: Text(message)),
    );
  }

  @override
  void dispose() {
    _mapController?.dispose();
    _partnerLocationTimer?.cancel();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return WillPopScope(
      onWillPop: () async {
        final shouldPop = await _showEndWalkConfirmation();
        if (shouldPop) {
          await _endWalk();
        }
        return false;
      },
      child: Scaffold(
        body: Consumer<TrackingProvider>(
          builder: (context, provider, child) {
            if (provider.isLoading) {
              return const Center(child: CircularProgressIndicator());
            }

            return Stack(
              children: [
                // Google Map with route
                GoogleMap(
                  initialCameraPosition: CameraPosition(
                    target: provider.currentLocation != null
                        ? LatLng(
                            provider.currentLocation!.latitude,
                            provider.currentLocation!.longitude,
                          )
                        : const LatLng(0, 0),
                    zoom: 17,
                  ),
                  onMapCreated: (controller) {
                    _mapController = controller;
                  },
                  markers: provider.markers,
                  polylines: provider.polylines,
                  myLocationEnabled: true,
                  myLocationButtonEnabled: true,
                  zoomControlsEnabled: false,
                  compassEnabled: true,
                  mapToolbarEnabled: false,
                ),

                // Top info card
                Positioned(
                  top: MediaQuery.of(context).padding.top + 16,
                  left: 16,
                  right: 16,
                  child: TrackingInfoCard(
                    distance: provider.totalDistance,
                    duration: provider.elapsedMinutes,
                    speed: provider.currentLocation?.speed,
                  ),
                ),

                // SOS Button
                Positioned(
                  right: 16,
                  bottom: 160,
                  child: SOSButton(
                    onPressed: _sendSOS,
                    isEnabled: provider.isTracking,
                  ),
                ),

                // Bottom controls
                Positioned(
                  bottom: 0,
                  left: 0,
                  right: 0,
                  child: Container(
                    decoration: BoxDecoration(
                      color: Colors.white,
                      borderRadius: const BorderRadius.vertical(
                        top: Radius.circular(24),
                      ),
                      boxShadow: [
                        BoxShadow(
                          color: Colors.black.withOpacity(0.1),
                          blurRadius: 10,
                          offset: const Offset(0, -5),
                        ),
                      ],
                    ),
                    padding: const EdgeInsets.all(20),
                    child: SafeArea(
                      child: Column(
                        mainAxisSize: MainAxisSize.min,
                        children: [
                          // Walk status
                          Container(
                            padding: const EdgeInsets.symmetric(
                              horizontal: 16,
                              vertical: 8,
                            ),
                            decoration: BoxDecoration(
                              color: AppColors.success.withOpacity(0.1),
                              borderRadius: BorderRadius.circular(20),
                            ),
                            child: Row(
                              mainAxisSize: MainAxisSize.min,
                              children: [
                                Container(
                                  width: 8,
                                  height: 8,
                                  decoration: const BoxDecoration(
                                    color: AppColors.success,
                                    shape: BoxShape.circle,
                                  ),
                                ),
                                const SizedBox(width: 8),
                                Text(
                                  'Walk in Progress',
                                  style: Theme.of(context)
                                      .textTheme
                                      .bodyMedium
                                      ?.copyWith(
                                        color: AppColors.success,
                                        fontWeight: FontWeight.w600,
                                      ),
                                ),
                              ],
                            ),
                          ),
                          const SizedBox(height: 16),

                          // End walk button
                          SizedBox(
                            width: double.infinity,
                            child: ElevatedButton(
                              onPressed: provider.isTracking ? _endWalk : null,
                              style: ElevatedButton.styleFrom(
                                padding: const EdgeInsets.symmetric(vertical: 16),
                                backgroundColor: AppColors.error,
                              ),
                              child: const Text('End Walk'),
                            ),
                          ),
                        ],
                      ),
                    ),
                  ),
                ),
              ],
            );
          },
        ),
      ),
    );
  }
}
