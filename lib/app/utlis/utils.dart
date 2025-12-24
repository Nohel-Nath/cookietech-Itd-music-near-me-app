import 'package:music_near_me/app/domain/model/auth_state.dart';
import 'package:music_near_me/app/domain/model/profile.dart';

AuthState profileToAuthState(Profile? profile) {
  if (profile == null) {
    return const Unauthenticated();
  }

  if (!profile.isEmailVerified) {
    return NotVerified(profile);
  }

  if (!profile.isActive) {
    return NotActive(profile);
  }

  if (!profile.isProfileComplete) {
    return ProfileIncomplete(profile);
  }

  if (profile.isHost) {
    return AuthenticatedHost(profile);
  } else {
    return AuthenticatedDriver(profile);
  }
}
