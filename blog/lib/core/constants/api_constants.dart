class ApiConstants {
  static const String baseUrl = 'http://localhost:3000';
  static const String signUpEndpoint = '/auth/signup';
  static const String signInEndpoint = '/auth/signin';
  static const String signOutEndpoint = '/auth/signout';
  static const String getCurrentUserEndpoint = '/auth/me';
  static const String verifyEmailEndpoint = '/auth/verify-email';
  static const String verifyEmailCodeEndpoint = '/auth/verify-email-code';
  static const String resendVerificationEndpoint = '/auth/resend-verification';
  
  static String getSignUpUrl() => '$baseUrl$signUpEndpoint';
  static String getSignInUrl() => '$baseUrl$signInEndpoint';
  static String getSignOutUrl() => '$baseUrl$signOutEndpoint';
  static String getCurrentUserUrl() => '$baseUrl$getCurrentUserEndpoint';
  static String getVerifyEmailUrl() => '$baseUrl$verifyEmailEndpoint';
  static String getVerifyEmailCodeUrl() => '$baseUrl$verifyEmailCodeEndpoint';
  static String getResendVerificationUrl() => '$baseUrl$resendVerificationEndpoint';
}

class StorageKeys {
  static const String accessToken = 'access_token';
  static const String user = 'user';
}

