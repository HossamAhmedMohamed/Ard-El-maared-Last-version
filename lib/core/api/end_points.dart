class EndPoints {
  static const String baseUrl =
      'http://ardelma3ared-baseurl.tajera.net/api/v1/';

  static String get register => 'auth/register/user';
  static String get login => 'auth/login';
  static String get forgetPassword => 'auth/forgot-password';
  static String get resetPassword => 'auth/reset-password';
  static String get verifyCode => 'auth/verify-reset-code';
  static String get googleSignIn => 'auth/google';
  static String get homeCategories => 'categories';
  static String get homeBrands => 'brands';
  static String get homeProducts => 'products';
   
}
