enum Environment { dev, staging, production }

class EnvironmentConfig {
  static Environment currentEnvironment = Environment.dev;
  
  static String get baseUrl {
    switch (currentEnvironment) {
      case Environment.dev:
        return 'https://dev-api.aidkriya.com';
      case Environment.staging:
        return 'https://staging-api.aidkriya.com';
      case Environment.production:
        return 'https://api.aidkriya.com';
    }
  }
  
  static String get razorpayKey {
    switch (currentEnvironment) {
      case Environment.dev:
        return 'rzp_test_YOUR_DEV_KEY';
      case Environment.staging:
        return 'rzp_test_YOUR_STAGING_KEY';
      case Environment.production:
        return 'rzp_live_YOUR_PRODUCTION_KEY';
    }
  }
  
  static String get googleMapsApiKey {
    return 'YOUR_GOOGLE_MAPS_API_KEY';
  }
  
  static bool get enableLogging {
    return currentEnvironment != Environment.production;
  }
}
