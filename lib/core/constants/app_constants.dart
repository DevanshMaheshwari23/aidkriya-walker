class AppConstants {
  // App Info
  static const String appName = 'aidKRIYA Walker';
  static const String appVersion = '1.0.0';
  static const String supportEmail = 'support@aidkriya.com';
  
  // User Roles
  static const String roleWanderer = 'WANDERER';
  static const String roleWalker = 'WALKER';
  
  // Walk Duration Options (in minutes)
  static const List<int> walkDurations = [15, 30, 45, 60, 90, 120];
  
  // Walk Pace Options
  static const List<String> walkPaces = ['Slow', 'Moderate', 'Brisk'];
  
  // Conversation Level Options
  static const List<String> conversationLevels = ['Silent', 'Light', 'Chatty'];
  
  // Commission Rate
  static const double platformCommissionRate = 0.25; // 25%
  
  // Map Settings
  static const double defaultMapZoom = 15.0;
  static const double trackingMapZoom = 17.0;
  
  // Location Update Settings
  static const int locationUpdateIntervalMs = 5000; // 5 seconds
  static const double minDistanceFilterMeters = 10.0;
  
  // Pagination
  static const int defaultPageSize = 20;
  
  // Rating
  static const int maxRating = 5;
  static const int minRating = 1;
  
  // Image Limits
  static const int maxProfileImages = 5;
  static const int maxImageSizeKb = 2048; // 2MB
  
  // Notification Channels
  static const String notificationChannelId = 'aidkriya_walker_channel';
  static const String notificationChannelName = 'aidKRIYA Walker Notifications';
}
