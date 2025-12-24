
import 'package:music_near_me/app/domain/model/profile.dart';


sealed class AuthState {
  const AuthState();
}

class Initial extends AuthState {
  const Initial();

  @override
  String toString() => 'Initial()';
}

class AuthenticatedDriver extends AuthState {
  final Profile profile;

  const AuthenticatedDriver(this.profile);

  @override
  String toString() => 'AuthenticatedDriver(profile: ${profile.toString()})';
}

class AuthenticatedHost extends AuthState {
  final Profile profile;

  const AuthenticatedHost(this.profile);

  @override
  String toString() => 'AuthenticatedHost(profile: ${profile.toString()})';
}

class NotVerified extends AuthState {
  final Profile profile;

  const NotVerified(this.profile);

  @override
  String toString() => 'NotVerified(profile: $profile)';
}

class ProfileIncomplete extends AuthState {
  final Profile profile;

  const ProfileIncomplete(this.profile);

  @override
  String toString() => 'ProfileIncomplete(profile: $profile)';
}

class NotActive extends AuthState {
  final Profile profile;

  const NotActive(this.profile);

  @override
  String toString() => 'NotActive(profile: $profile)';
}

class Unauthenticated extends AuthState {
  const Unauthenticated();

  @override
  String toString() => 'Unauthenticated()';
}

class OnboardingRequired extends AuthState {
  const OnboardingRequired();

  @override
  String toString() => 'OnboardingRequired()';
}

class NotAllPermissionGranted extends AuthState {
  const NotAllPermissionGranted();

  @override
  String toString() => 'NotAllPermissionGranted()';
}

class AuthError extends AuthState {
  final String message;

  const AuthError(this.message);

  @override
  String toString() => 'AuthError(message: $message)';
}
