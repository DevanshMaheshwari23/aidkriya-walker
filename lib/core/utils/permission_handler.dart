import 'package:permission_handler/permission_handler.dart';
import '../errors/exceptions.dart';

class AppPermissionHandler {
  // Request location permission
  static Future<bool> requestLocationPermission() async {
    try {
      // Check current status
      final status = await Permission.location.status;
      
      if (status.isGranted) {
        return true;
      }
      
      if (status.isDenied) {
        // Request permission
        final result = await Permission.location.request();
        return result.isGranted;
      }
      
      if (status.isPermanentlyDenied) {
        // Open app settings
        await openAppSettings();
        return false;
      }
      
      return false;
    } catch (e) {
      throw PermissionException('Failed to request location permission: $e');
    }
  }
  
  // Request background location permission (Android 10+)
  static Future<bool> requestBackgroundLocationPermission() async {
    try {
      // First ensure we have foreground location permission
      final foregroundGranted = await requestLocationPermission();
      
      if (!foregroundGranted) {
        return false;
      }
      
      // Request background location
      final status = await Permission.locationAlways.status;
      
      if (status.isGranted) {
        return true;
      }
      
      if (status.isDenied) {
        final result = await Permission.locationAlways.request();
        return result.isGranted;
      }
      
      if (status.isPermanentlyDenied) {
        await openAppSettings();
        return false;
      }
      
      return false;
    } catch (e) {
      throw PermissionException(
        'Failed to request background location permission: $e'
      );
    }
  }
  
  // Request camera permission
  static Future<bool> requestCameraPermission() async {
    try {
      final status = await Permission.camera.status;
      
      if (status.isGranted) {
        return true;
      }
      
      if (status.isDenied) {
        final result = await Permission.camera.request();
        return result.isGranted;
      }
      
      if (status.isPermanentlyDenied) {
        await openAppSettings();
        return false;
      }
      
      return false;
    } catch (e) {
      throw PermissionException('Failed to request camera permission: $e');
    }
  }
  
  // Request storage permission
  static Future<bool> requestStoragePermission() async {
    try {
      final status = await Permission.storage.status;
      
      if (status.isGranted) {
        return true;
      }
      
      if (status.isDenied) {
        final result = await Permission.storage.request();
        return result.isGranted;
      }
      
      if (status.isPermanentlyDenied) {
        await openAppSettings();
        return false;
      }
      
      return false;
    } catch (e) {
      throw PermissionException('Failed to request storage permission: $e');
    }
  }
  
  // Request notification permission (Android 13+)
  static Future<bool> requestNotificationPermission() async {
    try {
      final status = await Permission.notification.status;
      
      if (status.isGranted) {
        return true;
      }
      
      if (status.isDenied) {
        final result = await Permission.notification.request();
        return result.isGranted;
      }
      
      if (status.isPermanentlyDenied) {
        await openAppSettings();
        return false;
      }
      
      return false;
    } catch (e) {
      throw PermissionException('Failed to request notification permission: $e');
    }
  }
  
  // Check if location services are enabled
  static Future<bool> isLocationServiceEnabled() async {
    try {
      return await Permission.location.serviceStatus.isEnabled;
    } catch (e) {
      return false;
    }
  }
  
  // Request multiple permissions at once
  static Future<Map<Permission, PermissionStatus>> requestMultiplePermissions(
    List<Permission> permissions,
  ) async {
    try {
      return await permissions.request();
    } catch (e) {
      throw PermissionException('Failed to request permissions: $e');
    }
  }
}
