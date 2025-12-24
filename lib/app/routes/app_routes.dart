final class Route {
  final String name;
  final String path;

  const Route({
    required this.name,
    required this.path,
  });
}

abstract class AppRoutes {
  AppRoutes._();

  static const Route splash = Route(name: 'splash', path: '/splash');
  static const Route landing = Route(name: 'landing', path: '/landing');
  static const Route order = Route(name: 'order', path: '/order');
  static const Route mainHome = Route(name: 'mainHome', path: '/main_home');
  
  // Shell route paths
  static const Route driverHome = Route(name: 'driver_home', path: '/driver-home');
  static const Route hostHome = Route(name: 'host_home', path: '/host-home');
  static const Route explore = Route(name: 'explore', path: '/explore');
  static const Route vehicles = Route(name: 'vehicles', path: '/vehicles');
  static const Route bookings = Route(name: 'bookings', path: '/bookings');
  static const Route listings = Route(name: 'listings', path: '/listings');
  static const Route reservations = Route(name: 'reservations', path: '/reservations');
  static const Route reservationDetails = Route(name: 'reservation_details', path: '/reservation-details/:bookingId');
  static const Route driverProfile = Route(name: 'driver_profile', path: '/driver-profile');
  static const Route hostProfile = Route(name: 'host_profile', path: '/host-profile');
  static const Route login = Route(name: 'login', path: '/login');
  static const Route registration = Route(name: 'registration', path: '/registration');
  static const Route forgotPassword = Route(name: 'forgot_password', path: '/forgot-password');
  static const Route otpVerification = Route(name: 'otp_verification', path: '/otp-verification');
  static const Route resetPassword = Route(name: 'reset_password', path: '/reset-password');
  static const Route completeProfile = Route(name: 'complete_profile', path: '/complete-profile');
  static const Route test = Route(name: 'test', path: '/test');
  static const Route booking = Route(name: 'booking', path: '/booking');
  static const Route onboardingInfo = Route(name: 'onboardingInfo', path: '/onboardingInfo');
  static const Route error = Route(name: 'error', path: '/error');
  static const Route emailVerification = Route(name: 'email-verification', path: '/email-verification');
  static const Route notification = Route(name: 'notification', path: '/notification');
  static const Route onboarding = Route(name: 'onboarding', path: '/onboarding');
  static const Route permission = Route(name: 'permission', path: '/permission');
  static const Route locationSearch = Route(name: 'location_search', path: '/location-search');
  static const Route listingPrerequisites = Route(name: 'listing_prerequisites', path: '/listing-prerequisites');
  static const Route parkingTypeSelection = Route(name: 'parking_type_selection', path: '/parking-type-selection');
  static const Route addParking = Route(name: 'add_parking', path: '/add-parking');
  static const Route parkingDetails = Route(name: 'parking-details', path: '/parking-details');
  static const Route parkingSeeAll = Route(name: 'parking-seeall', path: '/parking-seeall');
  static const Route listingDetails = Route(name: 'listing-details', path: '/listing-details');
  static const Route selectVehicle = Route(name: 'select_vehicle', path: '/select-vehicle');
  static const Route paymentMethod = Route(name: 'payment_method', path: '/payment-method');
  static const Route paymentMethodFromSetting = Route(name: 'payment_method_from_setting', path: '/payment-method-setting');
  static const Route addCard = Route(name: 'add_card', path: '/add-card');
  static const Route bookingSummary = Route(name: 'booking_summary', path: '/booking-summary');
  static const Route bookingSuccessful = Route(name: 'booking_successful', path: '/booking-successful');
  static const Route bookingDetails = Route(name: 'booking_details', path: '/booking-details');
  static const Route eTicket = Route(name: 'e_ticket', path: '/e-ticket');
  static const Route eReceipt = Route(name: 'e_receipt', path: '/e-receipt');
  static const Route addVehicle = Route(name: 'add_vehicle', path: '/add-vehicle');
  static const Route editProfile = Route(name: 'edit_profile', path: '/edit-profile');
  static const Route settings = Route(name: 'settings', path: '/settings');
  static const Route exploreFilter = Route(name: 'explore_filter', path: '/explore-filter');

  // Messaging routes
  static const Route messagingList = Route(name: 'messaging_list', path: '/messaging-list');
  static const Route chatRoom = Route(name: 'chat_room', path: '/chat-room');
  static const Route helpCenter = Route(name: 'help_center', path: '/help-center');
  
  // WebView routes
  static const Route webView = Route(name: 'web_view', path: '/web-view');
  static const Route giveReview = Route(name: 'give_review', path: '/give-review');
}
