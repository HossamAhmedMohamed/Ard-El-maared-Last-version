class EndPoints {
  static const String baseUrl =
      'https://ardelma3ared-baseurl.tajera.net/api/v1/';

  static String get register => 'auth/register/user';
  static String get login => 'auth/login';
  static String get forgetPassword => 'auth/forgot-password';
  static String get resetPassword => 'auth/reset-password';
  static String get verifyCode => 'auth/verify-reset-code';
  static String get googleSignIn => 'auth/google';
  static String get homeCategories => 'categories';
  static String get homeBrands => 'brands';
  static String get homeProducts => 'products';
  static String get addToWishList => 'wishlist/add';
  static String get removeFromWishList => 'wishlist/';
  static String get wishList => 'wishlist';
  static String get checkWishList => 'wishlist/check';
  static String get subCategories => 'sub-categories/category';

  static String get addToCart => 'cart/add';
  static String get removeFromCart => 'cart/';
  static String get getCartItems => 'cart';

  static String get registerPromoter => 'auth/register/celebrity';

  static String get getPromotersReportsEarining =>
      'celebrities/reports/earnings';

  static String get getPromotedProducts => 'celebrities/promoted-products';

  static String get orders => 'orders';
  static String get realEstate => 'real-estate';
  static String get myProfile => 'users/me';
  static String get uploadProfilePicture => 'users/me/profile-picture';
  static String get contests => 'contests';

  static String get ads => 'announcements';
  static String get auctions => 'auctions/items';
  static String get registerMerchant => 'auth/register/merchant';

  static String get shippingCompanies => 'shipping/companies';

  static String get createStore => 'admin/merchants/stores';

  static String get merchantOnboarding => 'merchants/onboarding';

  static String get homeSubCategories => 'sub-categories';

  static String get merchantProducts => 'merchant/products';
}
