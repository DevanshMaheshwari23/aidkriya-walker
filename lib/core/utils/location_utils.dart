import 'dart:math' show cos, sqrt, asin, pi;

class LocationUtils {
  // Calculate distance between two coordinates (Haversine formula)
  // Returns distance in kilometers
  static double calculateDistance(
    double lat1, 
    double lon1, 
    double lat2, 
    double lon2,
  ) {
    const earthRadius = 6371; // Radius of earth in kilometers
    
    final dLat = _toRadians(lat2 - lat1);
    final dLon = _toRadians(lon2 - lon1);
    
    final a = (sin(dLat / 2) * sin(dLat / 2)) +
        (cos(_toRadians(lat1)) * 
         cos(_toRadians(lat2)) * 
         sin(dLon / 2) * 
         sin(dLon / 2));
    
    final c = 2 * asin(sqrt(a));
    
    return earthRadius * c;
  }
  
  // Convert degrees to radians
  static double _toRadians(double degree) {
    return degree * pi / 180;
  }
  
  // Format distance for display
  static String formatDistance(double distanceInKm) {
    if (distanceInKm < 1) {
      final meters = (distanceInKm * 1000).round();
      return '$meters m';
    } else {
      return '${distanceInKm.toStringAsFixed(1)} km';
    }
  }
  
  // Check if coordinates are valid
  static bool isValidCoordinates(double? lat, double? lon) {
    if (lat == null || lon == null) return false;
    return lat >= -90 && lat <= 90 && lon >= -180 && lon <= 180;
  }
  
  // Check if location is within radius (in km)
  static bool isWithinRadius(
    double lat1,
    double lon1,
    double lat2,
    double lon2,
    double radiusKm,
  ) {
    final distance = calculateDistance(lat1, lon1, lat2, lon2);
    return distance <= radiusKm;
  }
  
  // Format coordinates for display
  static String formatCoordinates(double lat, double lon) {
    return '${lat.toStringAsFixed(6)}, ${lon.toStringAsFixed(6)}';
  }
}

// Helper function (add sin if not imported from dart:math)
double sin(num value) => value.toDouble();
