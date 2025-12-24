import 'package:music_near_me/app/domain/model/gender.dart';
import 'package:equatable/equatable.dart';

enum ProfileStatus {
  active,
  inactive,
  notFound,
}

enum UserRole {
  driver,
  host,
}

class Profile extends Equatable {
  final String id;
  final String email;
  final String name;
  final String? phoneNumber;
  final UserRole role;
  final String? profileImageUrl;
  final String? dateOfBirth;
  final ProfileStatus status;
  final String? driverLicenseNumber;
  final bool driverLicenseVerified;
  final bool hostVerified;
  final bool isEmailVerified;
  final bool isPhoneVerified;
  final bool isProfileComplete;
  final bool isOtpVerified;
  final String? stripeAccountId;
  final String? stripeCustomerId;
  final String averageDriverRating;
  final String averageHostRating;
  final int totalDriverReviews;
  final int totalHostReviews;
  final Gender gender;
  final int bookingCount;

  const Profile({
    required this.id,
    required this.email,
    required this.name,
    this.phoneNumber,
    required this.role,
    this.profileImageUrl,
    this.dateOfBirth,
    required this.status,
    this.driverLicenseNumber,
    required this.driverLicenseVerified,
    required this.hostVerified,
    required this.isEmailVerified,
    required this.isPhoneVerified,
    required this.isOtpVerified,
    required this.isProfileComplete,
    this.stripeAccountId,
    this.stripeCustomerId,
    required this.averageDriverRating,
    required this.averageHostRating,
    required this.totalDriverReviews,
    required this.totalHostReviews,
    required this.gender,
    required this.bookingCount,
  });

  @override
  List<Object?> get props => [
        id,
        email,
        name,
        phoneNumber,
        role,
        profileImageUrl,
        dateOfBirth,
        status,
        driverLicenseNumber,
        driverLicenseVerified,
        hostVerified,
        isEmailVerified,
        isPhoneVerified,
        isOtpVerified,
        isProfileComplete,
        stripeAccountId,
        stripeCustomerId,
        averageDriverRating,
        averageHostRating,
        totalDriverReviews,
        totalHostReviews,
        gender,
        bookingCount,
      ];

  bool get isActive => status == ProfileStatus.active;
  bool get isDriver => role == UserRole.driver;
  bool get isHost => role == UserRole.host;
}
