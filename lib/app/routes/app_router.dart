
import 'package:music_near_me/app/domain/entities/place_entity.dart';
import 'package:music_near_me/app/domain/model/booking_data.dart';
import 'package:music_near_me/app/domain/model/listing.dart';
import 'package:music_near_me/app/domain/model/listing_category.dart';
import 'package:music_near_me/app/domain/model/parking_type.dart';
import 'package:music_near_me/app/domain/model/profile.dart';
import 'package:music_near_me/app/domain/model/test.dart';
import 'package:music_near_me/app/presentation/modules/add_parking/add_parking_screen.dart';
import 'package:music_near_me/app/presentation/modules/bookings/bookings_screen.dart';
import 'package:music_near_me/app/presentation/modules/complete_profile/complete_profile_screen.dart';
import 'package:music_near_me/app/presentation/modules/driver_home/driver_home_screen.dart';
import 'package:music_near_me/app/presentation/modules/email_verification/email_verification_screen.dart';
import 'package:music_near_me/app/presentation/modules/explore/explore_screen.dart';
import 'package:music_near_me/app/presentation/modules/forgot_password/forgot_password_screen.dart';
import 'package:music_near_me/app/presentation/modules/host_home/host_home_screen.dart';
import 'package:music_near_me/app/presentation/modules/landing/landing_screen.dart';
import 'package:music_near_me/app/presentation/modules/landing/models/nav_item_data.dart';
import 'package:music_near_me/app/presentation/modules/listings/listings_screen.dart';
import 'package:music_near_me/app/presentation/modules/listing_details/listing_details_screen.dart';
import 'package:music_near_me/app/presentation/modules/login/login_screen.dart';
import 'package:music_near_me/app/presentation/modules/parking_details/parking_details_screen.dart';
import 'package:music_near_me/app/presentation/modules/notification/notification_screen.dart';
import 'package:music_near_me/app/presentation/modules/onboarding/onboarding_screen.dart';
import 'package:music_near_me/app/presentation/modules/permission/permission_screen.dart';
import 'package:music_near_me/app/presentation/modules/profile/profile_screen.dart';
import 'package:music_near_me/app/presentation/modules/registration/registration_screen.dart';
import 'package:music_near_me/app/presentation/modules/reservations/reservations_screen.dart';
import 'package:music_near_me/app/presentation/modules/reset_password/reset_password_screen.dart';
import 'package:music_near_me/app/presentation/modules/test/test_screen.dart';
import 'package:music_near_me/app/presentation/modules/vehicles/vehicles_screen.dart';
import 'package:music_near_me/app/presentation/modules/webview/webview_screen.dart';
import 'package:music_near_me/app/presentation/shared/models/reset_password_extra.dart';
import 'package:music_near_me/app/presentation/styles/assets.dart';
import 'package:flutter/material.dart';
import 'package:go_router/go_router.dart';
import 'package:music_near_me/app/core/base/screen_builder.dart';
import 'package:music_near_me/app/presentation/modules/order/order_screen.dart';
import 'package:music_near_me/app/presentation/modules/splash/splash_screen.dart';
import 'package:music_near_me/app/presentation/modules/select_vehicle/select_vehicle_screen.dart';
import 'package:music_near_me/app/presentation/modules/payment_method/payment_method_screen.dart';
import 'package:music_near_me/app/presentation/modules/add_card/add_card_screen.dart';
import 'package:music_near_me/app/presentation/modules/booking_summary/booking_summary_screen.dart';
import 'package:music_near_me/app/presentation/modules/booking_successful/booking_successful_screen.dart';
import 'package:music_near_me/app/presentation/modules/booking_details/booking_details_screen.dart';
import 'package:music_near_me/app/presentation/modules/reservations/reservation_details_screen.dart';
import 'package:music_near_me/app/presentation/modules/parking_seeall/parking_seeall_screen.dart';
import 'package:music_near_me/app/presentation/modules/e_ticket/e_ticket_screen.dart';
import 'package:music_near_me/app/presentation/modules/e_receipt/e_receipt_screen.dart';
import 'package:music_near_me/app/presentation/modules/add_vehicle/add_vehicle_screen.dart';
import 'package:music_near_me/app/domain/model/vehicle.dart';
import 'package:music_near_me/app/presentation/modules/edit_profile/edit_profile_screen.dart';
import 'package:music_near_me/app/presentation/modules/settings/settings_screen.dart';
import 'package:music_near_me/app/presentation/modules/help_center/help_center_screen.dart';
import 'package:music_near_me/app/presentation/modules/booking/booking_bottom_sheet.dart';
import 'package:music_near_me/app/presentation/modules/messaging/messaging_list_screen.dart';
import 'package:music_near_me/app/presentation/modules/messaging/chat_room_screen.dart';
import 'package:music_near_me/app/routes/app_routes.dart';
import 'package:music_near_me/app/core/state_management/ViewModel.dart';
import 'package:music_near_me/app/domain/model/setup_intent.dart' as payment;
import 'package:music_near_me/app/presentation/modules/explore/model/explore_arg_model.dart';
  

final GlobalKey<NavigatorState> parentNavigatorKey =
    GlobalKey<NavigatorState>();

final GoRouter appRouter = GoRouter(
  navigatorKey: parentNavigatorKey,
  initialLocation: AppRoutes.splash.path,
  observers: <NavigatorObserver>[ViewModelRouteObserver()],
  routes: <RouteBase>[
    ScreenBuilder<SplashScreen>(
      path: AppRoutes.splash.path,
      name: AppRoutes.splash.name,
      screenBuilder: (BuildContext context, GoRouterState state) {
        return const SplashScreen();
      },
    ),

    // StatefulShellRoute for bottom navigation with state preservation
    StatefulShellRoute.indexedStack(
      builder: (
        BuildContext context,
        GoRouterState state,
        StatefulNavigationShell navigationShell,
      ) {
        final List<NavItemData> items = [
          NavItemData(iconAsset: AppAssets.icHome, label: 'Home'),
          NavItemData(iconAsset: AppAssets.icBookings, label: 'Bookings'),
          NavItemData(iconAsset: AppAssets.icVehicle, label: 'Vehicles'),
          NavItemData(iconAsset: AppAssets.icProfile, label: 'Profile'),
        ];
        return LandingScreen(navigationShell: navigationShell, navItems: items);
      },
      branches: [
        // Home tab branch
        StatefulShellBranch(
          routes: [
            ScreenBuilder<DriverHomeScreen>(
              path: AppRoutes.driverHome.path,
              name: AppRoutes.driverHome.name,
              screenBuilder: (BuildContext context, GoRouterState state) {
                // Create a new instance each time with UniqueKey
                return DriverHomeScreen(key: UniqueKey());
              },
            ),
          ],
        ),

        // Bookings tab branch
        StatefulShellBranch(
          routes: [
            ScreenBuilder<BookingsScreen>(
              path: AppRoutes.bookings.path,
              name: AppRoutes.bookings.name,
              screenBuilder: (BuildContext context, GoRouterState state) {
                // Create a new instance each time with UniqueKey
                return BookingsScreen(key: UniqueKey());
              },
            ),
          ],
        ),

        // Favorite tab branch
        StatefulShellBranch(
          routes: [
            ScreenBuilder<VehiclesScreen>(
              path: AppRoutes.vehicles.path,
              name: AppRoutes.vehicles.name,
              screenBuilder: (BuildContext context, GoRouterState state) {
                // Create a new instance each time with UniqueKey
                return VehiclesScreen(key: UniqueKey());
              },
            ),
          ],
        ),

        // Profile tab branch - static key for caching
        StatefulShellBranch(
          routes: [
            ScreenBuilder<ProfileScreen>(
              path: AppRoutes.driverProfile.path,
              name: AppRoutes.driverProfile.name,
              screenBuilder: (BuildContext context, GoRouterState state) {
                // Use ValueKey for profile to ensure it's cached
                return const ProfileScreen(key: ValueKey('profile'));
              },
            ),
          ],
        ),
      ],
    ),

    StatefulShellRoute.indexedStack(
      builder: (
        BuildContext context,
        GoRouterState state,
        StatefulNavigationShell navigationShell,
      ) {
        final List<NavItemData> items = [
          NavItemData(iconAsset: AppAssets.icHome, label: 'Home'),
          NavItemData(iconAsset: AppAssets.icParking, label: 'Listings'),
          NavItemData(
            iconAsset: AppAssets.icReservation,
            label: 'Reservations',
          ),
          NavItemData(iconAsset: AppAssets.icProfile, label: 'Profile'),
        ];
        return LandingScreen(navigationShell: navigationShell, navItems: items);
      },
      branches: [
        // Home tab branch
        StatefulShellBranch(
          routes: [
            ScreenBuilder<HostHomeScreen>(
              path: AppRoutes.hostHome.path,
              name: AppRoutes.hostHome.name,
              screenBuilder: (BuildContext context, GoRouterState state) {
                // Create a new instance each time with UniqueKey
                return HostHomeScreen(key: UniqueKey());
              },
            ),
          ],
        ),

        // Bookings tab branch
        StatefulShellBranch(
          routes: [
            ScreenBuilder<ListingsScreen>(
              path: AppRoutes.listings.path,
              name: AppRoutes.listings.name,
              screenBuilder: (BuildContext context, GoRouterState state) {
                // Create a new instance each time with UniqueKey
                return ListingsScreen(key: UniqueKey());
              },
            ),
          ],
        ),

        // Favorite tab branch
        StatefulShellBranch(
          routes: [
            ScreenBuilder<ReservationsScreen>(
              path: AppRoutes.reservations.path,
              name: AppRoutes.reservations.name,
              screenBuilder: (BuildContext context, GoRouterState state) {
                // Create a new instance each time with UniqueKey
                return ReservationsScreen(key: UniqueKey());
              },
            ),
          ],
        ),

        // Profile tab branch - static key for caching
        StatefulShellBranch(
          routes: [
            ScreenBuilder<ProfileScreen>(
              path: AppRoutes.hostProfile.path,
              name: AppRoutes.hostProfile.name,
              screenBuilder: (BuildContext context, GoRouterState state) {
                // Use ValueKey for profile to ensure it's cached
                return const ProfileScreen(key: ValueKey('profile'));
              },
            ),
          ],
        ),
      ],
    ),

    ScreenBuilder<OrderScreen>(
      path: AppRoutes.order.path,
      name: AppRoutes.order.name,
      screenBuilder: (BuildContext context, GoRouterState state) {
        return const OrderScreen();
      },
    ),

    ScreenBuilder<LoginScreen>(
      path: AppRoutes.login.path,
      name: AppRoutes.login.name,
      screenBuilder: (BuildContext context, GoRouterState state) {
        return const LoginScreen();
      },
    ),

    ScreenBuilder<ForgotPasswordScreen>(
      path: AppRoutes.forgotPassword.path,
      name: AppRoutes.forgotPassword.name,
      screenBuilder: (BuildContext context, GoRouterState state) {
        return const ForgotPasswordScreen();
      },
    ),

    ScreenBuilder<RegistrationScreen>(
      path: AppRoutes.registration.path,
      name: AppRoutes.registration.name,
      screenBuilder: (BuildContext context, GoRouterState state) {
        return const RegistrationScreen();
      },
    ),

    ScreenBuilder<ResetPasswordScreen>(
      path: AppRoutes.resetPassword.path,
      name: AppRoutes.resetPassword.name,
      screenBuilder: (BuildContext context, GoRouterState state) {
        final extra = state.extra as ResetPasswordExtra;
        return ResetPasswordScreen(extra: extra);
      },
    ),

    ScreenBuilder<ResetPasswordScreen>(
      path: AppRoutes.completeProfile.path,
      name: AppRoutes.completeProfile.name,
      screenBuilder: (BuildContext context, GoRouterState state) {
        return const CompleteProfileScreen();
      },
    ),

    ScreenBuilder<ResetPasswordScreen>(
      path: AppRoutes.emailVerification.path,
      name: AppRoutes.emailVerification.name,
      screenBuilder: (BuildContext context, GoRouterState state) {
        final email = state.extra as String;
        return EmailVerificationScreen(email: email);
      },
    ),

    ScreenBuilder<TestScreen>(
      path: AppRoutes.test.path,
      name: AppRoutes.test.name,
      screenBuilder: (BuildContext context, GoRouterState state) {
        final test = state.extra as Test;
        return TestScreen(test: test);
      },
    ),

    // ScreenBuilder<BookingPage>(
    //   path: AppRoutes.booking.path,
    //   name: AppRoutes.booking.name,
    //   screenBuilder: (BuildContext context, GoRouterState state) {
    //     return const BookingPage(parking: null,);
    //   },
    // ),
    ScreenBuilder<NotificationScreen>(
      path: AppRoutes.notification.path,
      name: AppRoutes.notification.name,
      screenBuilder: (BuildContext context, GoRouterState state) {
        return const NotificationScreen();
      },
    ),

    ScreenBuilder<OnboardingScreen>(
      path: AppRoutes.onboarding.path,
      name: AppRoutes.onboarding.name,
      screenBuilder: (BuildContext context, GoRouterState state) {
        return const OnboardingScreen();
      },
    ),
    ScreenBuilder<PermissionScreen>(
      path: AppRoutes.permission.path,
      name: AppRoutes.permission.name,
      screenBuilder: (BuildContext context, GoRouterState state) {
        return const PermissionScreen();
      },
    ),

    ScreenBuilder<AddParkingScreen>(
      path: AppRoutes.addParking.path,
      name: AppRoutes.addParking.name,
      screenBuilder: (BuildContext context, GoRouterState state) {
        final extra = state.extra;

        if (extra is Map<String, dynamic>) {
          // Edit mode - contains both parkingType and listing
          final parkingType = extra['parkingType'] as ParkingType;
          final listing = extra['listing'] as Listing?;
          return AddParkingScreen(parkingType: parkingType, listing: listing);
        } else {
          // Create mode - only parkingType
          final parkingType = extra as ParkingType;
          return AddParkingScreen(parkingType: parkingType);
        }
      },
    ),

    ScreenBuilder<ParkingDetailsScreen>(
      path: AppRoutes.parkingDetails.path,
      name: AppRoutes.parkingDetails.name,
      screenBuilder: (BuildContext context, GoRouterState state) {
        final listing = state.extra as Listing;
        return ParkingDetailsScreen(listing: listing);
      },
    ),

    ScreenBuilder<ParkingSeeAllScreen>(
      path: AppRoutes.parkingSeeAll.path,
      name: AppRoutes.parkingSeeAll.name,
      screenBuilder: (BuildContext context, GoRouterState state) {
        final params = state.extra as Map<String, dynamic>;
        final category = params['category'] as ListingCategory;
        final userLocation = params['userLocation'] as PlaceEntity?;
        return ParkingSeeAllScreen(
          category: category,
          userLocation: userLocation,
        );
      },
    ),

    ScreenBuilder<ListingDetailsScreen>(
      path: AppRoutes.listingDetails.path,
      name: AppRoutes.listingDetails.name,
      screenBuilder: (BuildContext context, GoRouterState state) {
        final listing = state.extra as Listing;
        return ListingDetailsScreen(listing: listing);
      },
    ),

    ScreenBuilder<SelectVehicleScreen>(
      path: AppRoutes.selectVehicle.path,
      name: AppRoutes.selectVehicle.name,
      screenBuilder: (BuildContext context, GoRouterState state) {
        final bookingData = state.extra as BookingData;
        return SelectVehicleScreen(bookingData: bookingData);
      },
    ),

    ScreenBuilder<PaymentMethodScreen>(
      path: AppRoutes.paymentMethod.path,
      name: AppRoutes.paymentMethod.name,
      screenBuilder: (BuildContext context, GoRouterState state) {
        final bookingData = state.extra as BookingData;
        return PaymentMethodScreen(bookingData: bookingData);
      },
    ),

    ScreenBuilder<PaymentMethodScreen>(
      path: AppRoutes.paymentMethodFromSetting.path,
      name: AppRoutes.paymentMethodFromSetting.name,
      screenBuilder: (BuildContext context, GoRouterState state) {
        final extra = state.extra as Map<String, dynamic>?;
        return PaymentMethodScreen(extra: extra);
      },
    ),

    ScreenBuilder<AddCardScreen>(
      path: AppRoutes.addCard.path,
      name: AppRoutes.addCard.name,
      screenBuilder: (BuildContext context, GoRouterState state) {
        final intent = state.extra as payment.SetupIntent;
        return AddCardScreen(setupIntent: intent);
      },
    ),

    ScreenBuilder<BookingSummaryScreen>(
      path: AppRoutes.bookingSummary.path,
      name: AppRoutes.bookingSummary.name,
      screenBuilder: (BuildContext context, GoRouterState state) {
        final bookingData = state.extra as BookingData;
        return BookingSummaryScreen(bookingData: bookingData);
      },
    ),

    ScreenBuilder<BookingSuccessfulScreen>(
      path: AppRoutes.bookingSuccessful.path,
      name: AppRoutes.bookingSuccessful.name,
      screenBuilder: (BuildContext context, GoRouterState state) {
        final bookingId = state.extra as String?;
        return BookingSuccessfulScreen(bookingId: bookingId);
      },
    ),

    ScreenBuilder<BookingDetailsScreen>(
      path: AppRoutes.bookingDetails.path,
      name: AppRoutes.bookingDetails.name,
      screenBuilder: (BuildContext context, GoRouterState state) {
        final bookingId = state.extra as String;
        return BookingDetailsScreen(bookingId: bookingId);
      },
    ),

    ScreenBuilder<ReservationDetailsScreen>(
      path: AppRoutes.reservationDetails.path,
      name: AppRoutes.reservationDetails.name,
      screenBuilder: (BuildContext context, GoRouterState state) {
        final bookingId = state.pathParameters['bookingId']!;
        return ReservationDetailsScreen(bookingId: bookingId);
      },
    ),

    ScreenBuilder<ETicketScreen>(
      path: AppRoutes.eTicket.path,
      name: AppRoutes.eTicket.name,
      screenBuilder: (BuildContext context, GoRouterState state) {
        return const ETicketScreen();
      },
    ),

    ScreenBuilder<EReceiptScreen>(
      path: AppRoutes.eReceipt.path,
      name: AppRoutes.eReceipt.name,
      screenBuilder: (BuildContext context, GoRouterState state) {
        return const EReceiptScreen();
      },
    ),

    ScreenBuilder<AddVehicleScreen>(
      path: AppRoutes.addVehicle.path,
      name: AppRoutes.addVehicle.name,
      screenBuilder: (BuildContext context, GoRouterState state) {
        final vehicle = state.extra as Vehicle?;
        return AddVehicleScreen(vehicle: vehicle);
      },
    ),

    ScreenBuilder<EditProfileScreen>(
      path: AppRoutes.editProfile.path,
      name: AppRoutes.editProfile.name,
      screenBuilder: (BuildContext context, GoRouterState state) {
        final profile = state.extra as Profile?;
        return EditProfileScreen(profile: profile);
      },
    ),

    ScreenBuilder<SettingsScreen>(
      path: AppRoutes.settings.path,
      name: AppRoutes.settings.name,
      screenBuilder: (BuildContext context, GoRouterState state) {
        return const SettingsScreen();
      },
    ),

    ScreenBuilder<HelpCenterScreen>(
      path: AppRoutes.helpCenter.path,
      name: AppRoutes.helpCenter.name,
      screenBuilder: (BuildContext context, GoRouterState state) {
        return const HelpCenterScreen();
      },
    ),

    ScreenBuilder<BookingBottomSheet>(
      path: AppRoutes.booking.path,
      name: AppRoutes.booking.name,
      screenBuilder: (BuildContext context, GoRouterState state) {
        return const BookingBottomSheet();
      },
    ),

    // Messaging routes
    ScreenBuilder<MessagingListScreen>(
      path: AppRoutes.messagingList.path,
      name: AppRoutes.messagingList.name,
      screenBuilder: (BuildContext context, GoRouterState state) {
        final userId = state.extra as String? ?? '';
        return MessagingListScreen(userId: userId);
      },
    ),

    ScreenBuilder<ExploreScreen>(
      path: AppRoutes.explore.path,
      name: AppRoutes.explore.name,
      screenBuilder: (BuildContext context, GoRouterState state) {
        final args = state.extra as ExploreArgModel?;
        return ExploreScreen(args: args);
      },
    ),

    ScreenBuilder<ChatRoomScreen>(
      path: AppRoutes.chatRoom.path,
      name: AppRoutes.chatRoom.name,
      screenBuilder: (BuildContext context, GoRouterState state) {
        final extra = state.extra as Map<String, dynamic>? ?? {};
        return ChatRoomScreen(
          roomId: extra['roomId'] as String? ?? '',
          currentUserId: extra['currentUserId'] as String? ?? '',
        );
      },
    ),

    ScreenBuilder<WebViewScreen>(
      path: AppRoutes.webView.path,
      name: AppRoutes.webView.name,
      screenBuilder: (BuildContext context, GoRouterState state) {
        final extra = state.extra as Map<String, dynamic>? ?? {};
        return WebViewScreen(
          url: extra['url'] as String? ?? '',
          title: extra['title'] as String? ?? 'Web Page',
        );
      },
    ),
  ],
);
