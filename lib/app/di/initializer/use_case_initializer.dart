
import 'package:music_near_me/app/di/initializer/initializer.dart';
import 'package:music_near_me/app/di/service_locator.dart';
import 'package:music_near_me/app/domain/repository/ai_repository.dart';
import 'package:music_near_me/app/domain/repository/booking_repository.dart';
import 'package:music_near_me/app/domain/repository/calculate_price_repository.dart';
import 'package:music_near_me/app/domain/repository/driver_location_repository.dart';
import 'package:music_near_me/app/domain/repository/file_upload_repository.dart';
import 'package:music_near_me/app/domain/repository/listing_repository.dart';
import 'package:music_near_me/app/domain/repository/payment_repository.dart';
import 'package:music_near_me/app/domain/repository/place_repository.dart';
import 'package:music_near_me/app/domain/repository/profile_repository.dart';
import 'package:music_near_me/app/domain/repository/reviews_repository.dart';
import 'package:music_near_me/app/domain/use_case/calculate_price_use_case.dart';
import 'package:music_near_me/app/domain/use_case/check_auth_status_use_case.dart';
import 'package:music_near_me/app/domain/use_case/complete_profile_use_case.dart';
import 'package:music_near_me/app/domain/use_case/complete_booking_use_case.dart';
import 'package:music_near_me/app/domain/use_case/create_booking_use_case.dart';
import 'package:music_near_me/app/domain/use_case/create_review_use_case.dart';
import 'package:music_near_me/app/domain/use_case/download_invoice_use_case.dart';
import 'package:music_near_me/app/domain/use_case/forgot_password_use_case.dart';
import 'package:music_near_me/app/domain/use_case/get_driver_location_use_case.dart';
import 'package:music_near_me/app/domain/use_case/get_listing_use_case.dart';
import 'package:music_near_me/app/domain/use_case/get_host_bookings_use_case.dart';
import 'package:music_near_me/app/domain/use_case/get_host_bookings_by_status_use_case.dart';
import 'package:music_near_me/app/domain/use_case/get_booking_details_use_case.dart';
import 'package:music_near_me/app/domain/use_case/get_user_details_use_case.dart';
import 'package:music_near_me/app/domain/use_case/get_host_earnings_use_case.dart';
import 'package:music_near_me/app/domain/use_case/get_dashboard_stats_use_case.dart';
import 'package:music_near_me/app/domain/use_case/get_today_bookings_use_case.dart';
import 'package:music_near_me/app/domain/use_case/get_my_bookings_use_case.dart';
import 'package:music_near_me/app/domain/use_case/host_listings_use_case.dart';
import 'package:music_near_me/app/domain/use_case/push_notification_use_case.dart';
import 'package:music_near_me/app/domain/use_case/select_driver_location_use_case.dart';
import 'package:music_near_me/app/domain/use_case/switch_role_use_case.dart';
import 'package:music_near_me/app/domain/use_case/update_current_location_use_case.dart';
import 'package:music_near_me/app/domain/use_case/update_onboarding_status_use_case.dart';
import 'package:music_near_me/app/domain/use_case/get_profile_use_case.dart';
import 'package:music_near_me/app/domain/use_case/google_login_use_case.dart';
import 'package:music_near_me/app/domain/use_case/apple_login_use_case.dart';
import 'package:music_near_me/app/domain/use_case/login_use_case.dart';
import 'package:music_near_me/app/domain/use_case/logout_use_case.dart';
import 'package:music_near_me/app/domain/use_case/register_use_case.dart';
import 'package:music_near_me/app/domain/use_case/reset_password_use_case.dart';
import 'package:music_near_me/app/domain/use_case/search_places_use_case.dart';
import 'package:music_near_me/app/domain/use_case/get_place_use_case.dart';
import 'package:music_near_me/app/domain/use_case/get_amenities_use_case.dart';
import 'package:music_near_me/app/domain/use_case/get_tags_use_case.dart';
import 'package:music_near_me/app/domain/use_case/get_accessibility_features_use_case.dart';
import 'package:music_near_me/app/domain/use_case/get_vehicle_types_use_case.dart';
import 'package:music_near_me/app/domain/use_case/search_listings_use_case.dart';
import 'package:music_near_me/app/domain/use_case/get_listing_reviews_use_case.dart';
import 'package:music_near_me/app/domain/use_case/update_profile_use_case.dart';
import 'package:music_near_me/app/domain/use_case/upload_images_use_case.dart';
import 'package:music_near_me/app/domain/use_case/create_or_update_use_case.dart';
import 'package:music_near_me/app/domain/use_case/get_vehicles_use_case.dart';
import 'package:music_near_me/app/domain/use_case/add_vehicle_use_case.dart';
import 'package:music_near_me/app/domain/use_case/update_vehicle_use_case.dart';
import 'package:music_near_me/app/domain/use_case/generate_ai_pricing_use_case.dart';
import 'package:music_near_me/app/domain/use_case/generate_ai_content_use_case.dart';
import 'package:music_near_me/app/domain/use_case/messaging/create_room_use_case.dart';
import 'package:music_near_me/app/domain/use_case/messaging/get_my_rooms_use_case.dart';
import 'package:music_near_me/app/domain/use_case/messaging/get_room_messages_use_case.dart';
import 'package:music_near_me/app/domain/use_case/messaging/mark_messages_read_use_case.dart';
import 'package:music_near_me/app/domain/use_case/messaging/send_message_use_case.dart';
import 'package:music_near_me/app/domain/use_case/send_fcm_token_use_case.dart';
import 'package:music_near_me/app/domain/use_case/confirm_setup_use_case.dart';
import 'package:music_near_me/app/domain/use_case/get_notifications_use_case.dart';
import 'package:music_near_me/app/domain/use_case/mark_all_notifications_read_use_case.dart';
import 'package:music_near_me/app/domain/repository/notification_repository.dart';
import 'package:music_near_me/app/domain/use_case/fetch_faq_use_case.dart';
import 'package:music_near_me/app/domain/use_case/delete_account_use_case.dart';
import 'package:music_near_me/app/domain/use_case/get_booking_reviews_use_case.dart';



class UseCaseInitializer implements Initializer {
  @override
  Future<void> init() async {
    // Register use cases
    getIt.registerFactory(() => RegisterUseCase());
    getIt.registerFactory(() => LoginUseCase());
    getIt.registerFactory(() => CheckAuthStatusUseCase());
    getIt.registerFactory(() => LogoutUseCase());
    getIt.registerFactory(() => ForgotPasswordUseCase());
    getIt.registerFactory(() => ResetPasswordUseCase());
    getIt.registerFactory(() => GoogleLoginUseCase());
    getIt.registerFactory(() => AppleLoginUseCase());
    getIt.registerFactory(() => CompleteProfileUseCase());
    getIt.registerFactory(() => GetProfileUseCase());
    getIt.registerFactory(() => SearchPlacesUseCase(inject<PlaceRepository>()));
    getIt.registerFactory(
      () => GetPlaceUseCase(placeRepository: inject<PlaceRepository>()),
    );
    getIt.registerFactory(
      () => SelectDriverLocationUseCase(
        placeRepository: inject<PlaceRepository>(),
        driverLocationRepository: inject<DriverLocationRepository>(),
      ),
    );
    getIt.registerFactory(
      () => UpdateCurrentLocationUseCase(
        placeRepository: inject<PlaceRepository>(),
        driverLocationRepository: inject<DriverLocationRepository>(),
      ),
    );

    getIt.registerFactory(
      () => GetDriverLocationUseCase(
        driverLocationRepository: inject<DriverLocationRepository>(),
      ),
    );
    getIt.registerFactory(
      () => UpdateOnboardingStatusUseCase(
        profileRepository: inject<ProfileRepository>(),
      ),
    );
    getIt.registerFactory(
      () => SwitchRoleUseCase(profileRepository: inject<ProfileRepository>()),
    );

    // Reference data use cases
    getIt.registerFactory(() => GetAmenitiesUseCase());
    getIt.registerFactory(() => GetTagsUseCase());
    getIt.registerFactory(() => GetAccessibilityFeaturesUseCase());
    getIt.registerFactory(() => GetVehicleTypesUseCase());

    // File upload use cases
    getIt.registerFactory(
      () => UploadImagesUseCase(inject<FileUploadRepository>()),
    );

    // Listing use cases
    getIt.registerFactory(() => CreateOrUpdateListingUseCase());
    getIt.registerFactory(() => HostListingsUseCase());
    getIt.registerFactory(
      () => SearchListingsUseCase(
        inject<ListingRepository>(),
        inject<ProfileRepository>(),
      ),
    );

    // Vehicle use cases
    getIt.registerFactory(() => GetVehiclesUseCase());
    getIt.registerFactory(() => AddVehicleUseCase());
    getIt.registerFactory(() => UpdateVehicleUseCase());
    getIt.registerFactory(
      () => GenerateAiPricingUseCase(inject<AiRepository>()),
    );
    getIt.registerFactory(() => GenerateAiContentUseCase());

    // Reviews use cases
    getIt.registerFactory(
      () => GetListingReviewsUseCase(inject<ReviewsRepository>()),
    );

    getIt.registerFactory(
      () => CalculatePriceUseCase(inject<CalculatePriceRepository>()),
    );

    getIt.registerFactory(
      () => CreateBookingUseCase(
        inject<BookingRepository>(),
        inject<CreateRoomUseCase>(),
        inject<ProfileRepository>(),
      ),
    );

    getIt.registerFactory(
      () => GetMyBookingsUseCase(inject<BookingRepository>()),
    );
    getIt.registerFactory(() => GetHostBookingsUseCase());
    getIt.registerFactory(() => GetHostBookingsByStatusUseCase());
    getIt.registerFactory(() => GetBookingDetailsUseCase());
    getIt.registerFactory(() => GetUserDetailsUseCase());
    getIt.registerFactory(() => GetHostEarningsUseCase());
    getIt.registerFactory(() => GetDashboardStatsUseCase());
    getIt.registerFactory(() => GetTodayBookingsUseCase());
    getIt.registerFactory(() => DownloadInvoiceUseCase());

    getIt.registerFactory(() => CompleteBookingUseCase());

    getIt.registerFactory(() => GetBookingReviewsUseCase());

    getIt.registerFactory(() => GetListingUseCase(inject<ListingRepository>()));
    getIt.registerFactory(() => PushNotificationUseCase());
    getIt.registerFactory(() => SendFcmTokenUseCase());

    // Payment use cases
    getIt.registerFactory(
      () => ConfirmSetupUseCase(inject<PaymentRepository>()),
    );

    // Messaging
    getIt.registerFactory(() => CreateRoomUseCase(inject()));
    getIt.registerFactory(() => GetMyRoomsUseCase(inject()));
    getIt.registerFactory(() => GetRoomMessagesUseCase(inject()));
    getIt.registerFactory(() => MarkMessagesReadUseCase(inject()));
    getIt.registerFactory(() => SendMessageUseCase(inject()));

    // Notifications
    getIt.registerFactory(
      () => GetNotificationsUseCase(inject<NotificationRepository>()),
    );
    getIt.registerFactory(
      () => MarkAllNotificationsReadUseCase(inject<NotificationRepository>()),
    );

    // Help Center
    getIt.registerFactory(() => FetchFaqUseCase());

    // Profile
    getIt.registerFactory(() => DeleteAccountUseCase());

    getIt.registerFactory(() => UpdateProfileUseCase());
    getIt.registerFactory(
      () => CreateReviewUseCase(inject<ReviewsRepository>()),
    );
  }
}
