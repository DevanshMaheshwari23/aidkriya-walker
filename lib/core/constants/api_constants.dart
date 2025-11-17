class ApiConstants {
  // Base URLs
  static const String baseUrl = 'https://api.aidkriya.com/v1';
  static const String firebaseStorageUrl = 'gs://aidkriya-walker.appspot.com';
  
  // Endpoints
  static const String authLogin = '/auth/login';
  static const String authSignup = '/auth/signup';
  static const String authVerifyOtp = '/auth/verify-otp';
  static const String authLogout = '/auth/logout';
  
  static const String profileCreate = '/profile/create';
  static const String profileUpdate = '/profile/update';
  static const String profileGet = '/profile';
  
  static const String walkRequestCreate = '/walk-request/create';
  static const String walkRequestCancel = '/walk-request/cancel';
  static const String walkRequestHistory = '/walk-request/history';
  
  static const String matchingFind = '/matching/find-walker';
  static const String matchingAccept = '/matching/accept';
  static const String matchingReject = '/matching/reject';
  
  static const String trackingStart = '/tracking/start';
  static const String trackingUpdate = '/tracking/update-location';
  static const String trackingEnd = '/tracking/end';
  
  static const String paymentInitiate = '/payment/initiate';
  static const String paymentVerify = '/payment/verify';
  static const String paymentHistory = '/payment/history';
  
  static const String ratingSubmit = '/rating/submit';
  static const String ratingGet = '/rating/get';
  
  // Timeouts
  static const int connectionTimeout = 30000; // 30 seconds
  static const int receiveTimeout = 30000; // 30 seconds
}
