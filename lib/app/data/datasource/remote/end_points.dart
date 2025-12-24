/// API route paths organized by feature
class ApiRoutes {
  static const String baseUrl = String.fromEnvironment(
    'BASE_URL',
    defaultValue: 'https://api.parksightai.com', // Default development URL
  );

  const ApiRoutes._();

  /// Authentication related routes
  static const AuthApi auth = AuthApi._();

  /// User profile related routes
  static const ProfileAPi profile = ProfileAPi._();

  /// FCM tokens related routes
  static const FcmTokensApi fcmTokens = FcmTokensApi._();

  /// questions related routes
  /// Places API related routes uses google places API
  /// https://developers.google.com/maps/documentation/places/web-service/overview
  /// https://developers.google.com/maps/documentation/geocoding/start
  /// https://developers.google.com/maps/documentation/geocoding/overview
  static const PlacesApi placesApi = PlacesApi._();
  static const ReferenceApi referenceApi = ReferenceApi._();
  static const FilesApi files = FilesApi._();
  static const ListingsApi listings = ListingsApi._();
  static const ReviewsApi reviews = ReviewsApi._();
  static const BookingsApi bookings = BookingsApi._();
  static const VehiclesApi vehicles = VehiclesApi._();
  static const PaymentsApi payments = PaymentsApi._();
  static const PaymentMethodsApi paymentMethods = PaymentMethodsApi._();
  static const AiApi ai = AiApi._();
  static const UsersApi users = UsersApi._();
  static const NotificationsApi notifications = NotificationsApi._();
  static const HelpCenterApi helpCenter = HelpCenterApi._();
  
  /// Webview URLs for external navigation
  static const WebviewUrls webview = WebviewUrls._();
}

/// Authentication endpoints
class AuthApi {
  const AuthApi._();

  /// Base path for auth endpoints
  static const String _basePath = '/api/v1/auth';

  /// Login endpoint
  /// POST /auth/login
  String get login => '$_basePath/login';

  /// Register endpoint
  /// POST /auth/register
  String get register => '$_basePath/register';

  /// Email verification endpoint
  /// POST /auth/verify-email
  String get resendOtp => '$_basePath/resend-otp';

  /// Password reset request endpoint
  /// POST /auth/forgot-password
  String get forgotPassword => '$_basePath/forgot-password';

  /// Password reset confirmation endpoint
  /// POST /auth/reset-password
  String get resetPassword => '$_basePath/reset-password';

  /// Token refresh endpoint
  /// POST /auth/refresh
  String get refresh => '$_basePath/refresh';

  /// Social login endpoints
  String get googleLogin => '$_basePath/google';

  String get appleLogin => '$_basePath/apple';

  String get verifyOtp => '$_basePath/verify-otp';

  String get completeProfile => '$_basePath/complete-profile';

  String get switchRole => '$_basePath/switch-role';

  /// Get user profile
  /// GET /profile
  String get getProfile => '$_basePath/profile';
}

/// User profile endpoints
class ProfileAPi {
  const ProfileAPi._();

  /// Base path for profile endpoints
  static const String _basePath = '/api/v1/users';

  /// Update user profile
  /// PUT /profile

  /// Upload profile picture
  /// POST /profile/picture
  String get uploadImage => '$_basePath/upload-image';

  String get me => '$_basePath/me';
  String get updateProfile => '$_basePath/me/profile';
}

/// Example Usage:
/// ```dart
/// // Login endpoint
/// final loginUrl = ApiRoutes.auth.login;
///
/// // Profile endpoint
/// final profileUrl = ApiRoutes.profile.getProfile;
/// ```

/// Questions endpoints

class PlacesApi {
  const PlacesApi._();

  /// Base URL for Places API v1
  static const String _baseUrl = 'https://places.googleapis.com/v1';

  /// Base URL for Geocoding API
  static const String _geocodingBaseUrl =
      'https://maps.googleapis.com/maps/api';

  /// Autocomplete places
  String get autocomplete => '$_baseUrl/places:autocomplete';

  /// Get place details
  String placeDetails(String placeId) => '$_baseUrl/places/$placeId';

  /// Reverse geocode (lat/lng to address)
  String get geocode => '$_geocodingBaseUrl/geocode/json';
}

class ReferenceApi {
  const ReferenceApi._();

  /// Base path for reference data endpoints
  static const String _basePath = '/api/v1';

  String get amenities => '$_basePath/amenities';

  String get tags => '$_basePath/tags';

  String get accessibilityFeatures => '$_basePath/accessibility-features';

  String get vehicleTypes => '$_basePath/vehicle-types';
}

class FilesApi {
  const FilesApi._();

  /// Base path for file operations
  static const String _basePath = '/api/v1/uploads';

  /// Upload images endpoint
  /// POST /files/images
  String get uploadImages => '$_basePath/images';
}

class ListingsApi {
  const ListingsApi._();

  /// Base path for listings operations
  static const String _basePath = '/api/v1/listings';

  /// Create listing endpoint
  /// POST /listings
  String get create => _basePath;

  /// Update listing endpoint
  /// PUT /listings/{id}
  String update(String listingId) => '$_basePath/$listingId';

  /// Update listing endpoint
  /// PUT /listings/{id}
  String get(String listingId) => '$_basePath/$listingId';

  /// Get listing host endpoint
  /// GET /listings/{id}/host
  String getHost(String listingId) => '$_basePath/$listingId/host';

  /// Get listings endpoint
  /// GET /listings?page=1&size=20
  String get myListings => '$_basePath/my-listings';

  /// Search listings endpoint
  /// GET /listings/search?page=1&size=20&latitude=...&longitude=...
  String get search => '$_basePath/search';

  /// Get host dashboard stats endpoint
  /// GET /listings/host/dashboard-stats
  String get hostDashboardStats => '$_basePath/host/dashboard-stats';
}

class ReviewsApi {
  const ReviewsApi._();

  /// Base path for reviews operations
  static const String _basePath = '/api/v1/reviews';

  /// Get reviews for a listing
  /// GET /reviews/listing/{listingId}?page=1&size=20
  String get listingReviews => '$_basePath/summary';

  /// Create review endpoint
  /// POST /reviews
  String get createReview => _basePath;
}

class BookingsApi {
  const BookingsApi._();

  /// Base path for bookings operations
  static const String _basePath = '/api/v1/bookings';

  /// Calculate booking price endpoint
  /// POST /bookings/calculate-price
  String get calculatePrice => '$_basePath/calculate-price';

  /// Create booking endpoint
  /// POST /bookings
  String get createBooking => _basePath;

  /// Create booking endpoint
  /// POST /bookings
  String get getMyBookings => '$_basePath/my-bookings';


  /// Create booking endpoint
  /// POST /bookings
  String get getDriversBookings => '$_basePath/renter-bookings';

  /// Get host bookings endpoint
  /// GET /bookings/host-bookings?page=1&size=20
  String get getHostBookings => '$_basePath/host-bookings';

  /// Get today's bookings endpoint
  /// GET /bookings/my-bookings/today?page=1&size=20
  String get getTodayBookings => '$_basePath/my-bookings/today';

  /// Get booking details endpoint
  /// GET /bookings/{bookingId}
  String getBookingDetails(String bookingId) => '$_basePath/$bookingId';

  /// Download invoice endpoint
  /// GET /bookings/{bookingId}/invoice
  String getInvoice(String bookingId) => '$_basePath/$bookingId/invoice';

  /// Complete booking endpoint
  /// POST /bookings/{bookingId}/complete
  String completeBooking(String bookingId) => '$_basePath/$bookingId/complete';

  /// Get booking reviews endpoint
  /// GET /bookings/{bookingId}/reviews?user_role={userRole}
  String getBookingReviews(String bookingId) => '$_basePath/$bookingId/reviews';
}

class VehiclesApi {
  const VehiclesApi._();

  /// Base path for vehicles operations
  static const String _basePath = '/api/v1/vehicles';

  String get getVehicles => _basePath;

  String get addVehicle => _basePath;

  /// Update vehicle endpoint
  /// PUT /vehicles/{vehicleId}
  String updateVehicle(String vehicleId) => '$_basePath/$vehicleId';
}

/// FCM tokens endpoints
class FcmTokensApi {
  const FcmTokensApi._();

  /// Base path for FCM tokens endpoints
  static const String _basePath = '/api/v1/fcm-tokens';

  /// Send FCM token endpoint
  /// POST /fcm-tokens
  String get sendToken => _basePath;
}

/// Payment endpoints
class PaymentsApi {
  const PaymentsApi._();

  /// Base path for payment endpoints
  static const String _basePath = '/api/v1/payments';

  /// Create checkout session endpoint
  /// POST /payments/create-checkout-session
  String get createCheckoutSession => '$_basePath/create-checkout-session';

  /// Create payment intent endpoint
  /// POST /payments/create-payment-intent
  String get createPaymentIntent => '$_basePath/create-payment-intent';

  /// Confirm payment endpoint
  /// POST /payments/confirm-payment
  String get confirmPayment => '$_basePath/confirm-payment';

  /// Create setup intent endpoint
  /// POST /payments/setup-intent
  String get setupIntent => '$_basePath/setup-intent';

  /// Charge payment method for booking endpoint
  /// POST /payments/charge-payment-method
  String get chargePaymentMethod => '$_basePath/charge-payment-method';

  /// Process refund endpoint
  /// POST /payments/refund
  String get refund => '$_basePath/refund';

  /// Get payment history endpoint
  /// GET /payments/payment-history
  String get paymentHistory => '$_basePath/payment-history';

  /// Setup host account endpoint
  /// POST /payments/host/setup-account
  String get setupHostAccount => '$_basePath/host/setup-account';

  /// Get host account status endpoint
  /// GET /payments/host/account-status
  String get getHostAccountStatus => '$_basePath/host/account-status';

  /// Process host payout endpoint
  /// POST /payments/host/payout/{booking_id}
  String processHostPayout(String bookingId) =>
      '$_basePath/host/payout/$bookingId';

  /// Get host earnings endpoint
  /// GET /payments/host/earnings
  String get getHostEarnings => '$_basePath/host/earnings';

  /// Get host earnings for last 7 days endpoint
  /// GET /payments/host/earnings/last-7-days
  String get getHostEarningsLast7Days => '$_basePath/host/earnings/last-7-days';
}

/// Payment Methods endpoints
class PaymentMethodsApi {
  const PaymentMethodsApi._();

  /// Base path for payment methods endpoints
  static const String _basePath = '/api/v1/payment-methods';

  /// Get payment methods endpoint
  /// GET /api/v1/payment-methods
  String get getPaymentMethods => _basePath;

  /// Add payment method endpoint
  /// POST /api/v1/payment-methods
  String get addPaymentMethod => _basePath;

  /// Confirm setup intent endpoint
  /// POST /api/v1/payment-methods/confirm-setup
  String get confirmSetupIntent => '$_basePath/confirm-setup';

  /// Set default payment method endpoint
  /// PATCH /api/v1/payment-methods/{payment_method_id}/set-default
  String setDefaultPaymentMethod(String paymentMethodId) =>
      '$_basePath/$paymentMethodId/set-default';

  /// Delete payment method endpoint
  /// DELETE /api/v1/payment-methods/{payment_method_id}
  String deletePaymentMethod(String paymentMethodId) =>
      '$_basePath/$paymentMethodId';
}

/// AI generation endpoints
class AiApi {
  const AiApi._();

  /// Base path for AI endpoints
  static const String _basePath = '/api/v1/ai';

  /// Generate AI content endpoint
  /// POST /api/v1/ai/generate
  String get generate => '$_basePath/generate';
}

class NotificationsApi {
  const NotificationsApi._();

  /// Base path for notifications endpoints
  static const String _basePath = '/api/v1/notifications';

  /// Get notifications endpoint
  /// GET /api/v1/notifications
  String get getNotifications => _basePath;
  //read-all
  String get markAllAsRead => '$_basePath/read-all';
}

class UsersApi {
  const UsersApi._();

  /// Base path for users operations
  static const String _basePath = '/api/v1/users';

  /// Get user details endpoint
  /// GET /api/v1/users/{userId}
  String getUserDetails(String userId) => '$_basePath/$userId';
}

class HelpCenterApi {
  const HelpCenterApi._();

  /// Base path for help center operations
  static const String _basePath = '/api/v1';

  /// Get FAQs endpoint
  /// GET /api/v1/faq
  String get getFaqs => '$_basePath/faq';
}

/// Webview URLs for external navigation
class WebviewUrls {
  const WebviewUrls._();

  /// Base URL for staging environment
  static const String _stagingBaseUrl = 'https://staging.parksightai.com';
  
  /// Base URL for production environment
  static const String _productionBaseUrl = 'https://parksightai.com';

  /// Get base URL based on environment
  String get baseUrl => const String.fromEnvironment(
    'WEBVIEW_BASE_URL',
    defaultValue: _productionBaseUrl,
  );

  /// Host dashboard URLs
  String get hostDashboard => '$baseUrl/dashboard/host';
  
  /// Host earnings dashboard
  String get hostEarnings => '$baseUrl/dashboard/host?tab=earnings';
  
  /// Host wallet/payout dashboard (used in profile_screen.dart)
  String get hostWallet => '$baseUrl/dashboard/host?tab=wallet';
  
  /// Host listings dashboard
  String get hostListings => '$baseUrl/dashboard/host?tab=listings';
  
  /// Host bookings dashboard
  String get hostBookings => '$baseUrl/dashboard/host?tab=bookings';
  
  /// Driver dashboard URLs
  String get driverDashboard => '$baseUrl/dashboard/driver';
  
  /// Driver bookings dashboard
  String get driverBookings => '$baseUrl/dashboard/driver?tab=bookings';
  
  /// Driver payment methods dashboard
  String get driverPaymentMethods => '$baseUrl/dashboard/driver?tab=payment-methods';
  
  /// Help center URLs
  String get helpCenter => '$baseUrl/help';
  
  /// Terms of service (used in login_screen.dart and registration_screen.dart)
  String get termsOfService => '$baseUrl/terms/mobile';
  
  /// Privacy policy (used in login_screen.dart)
  String get privacyPolicy => '$baseUrl/privacy/mobile';
}
