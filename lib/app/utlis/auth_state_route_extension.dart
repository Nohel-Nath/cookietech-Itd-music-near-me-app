import 'package:music_near_me/app/domain/model/auth_state.dart';
import 'package:music_near_me/app/routes/app_routes.dart';

extension AuthStateRouteExtension on AuthState {

  String? get routeName {
    return switch (this) {
      Initial() => null,
      Unauthenticated() || AuthError() => AppRoutes.login.name,
      AuthenticatedDriver() => AppRoutes.driverHome.name,
      AuthenticatedHost() => AppRoutes.hostHome.name,
      NotVerified() => AppRoutes.emailVerification.name,
      ProfileIncomplete() => AppRoutes.completeProfile.name,
      NotActive() => AppRoutes.login.name,
      NotAllPermissionGranted() => AppRoutes.permission.name,
      OnboardingRequired() => AppRoutes.onboarding.name,
    };
  }

  String? get extra {
    return switch (this) {
    NotActive() || OnboardingRequired() || NotAllPermissionGranted() || ProfileIncomplete()  ||Initial() || Unauthenticated() || AuthError() ||   AuthenticatedDriver() ||    AuthenticatedHost() => null,
      NotVerified() => (this as NotVerified).profile.email,
    };
  }
}
