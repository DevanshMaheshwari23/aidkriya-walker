import 'package:equatable/equatable.dart';

class LocationEntity extends Equatable {
  final double latitude;
  final double longitude;
  final DateTime timestamp;
  final double? accuracy;
  final double? altitude;
  final double? speed;
  final double? heading;

  const LocationEntity({
    required this.latitude,
    required this.longitude,
    required this.timestamp,
    this.accuracy,
    this.altitude,
    this.speed,
    this.heading,
  });

  @override
  List<Object?> get props => [
        latitude,
        longitude,
        timestamp,
        accuracy,
        altitude,
        speed,
        heading,
      ];
}
