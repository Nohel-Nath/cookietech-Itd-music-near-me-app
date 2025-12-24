// domain/model/profile_complete.dart

import 'dart:io';
import 'package:music_near_me/app/domain/model/gender.dart';
import 'package:equatable/equatable.dart';

/// Represents all the data needed to complete a user's profile.
/// Note that `profileImage` is a File at the domain layer; your
/// data layer will convert it into multipart/form-data.
class ProfileComplete extends Equatable {
  final String name;
  final String phone;
  final Gender? gender;
  final File? profileImage;

  const ProfileComplete({
    this.name = '',
    this.phone = '',
    this.gender,
    this.profileImage,
  });

  /// Creates a copy of this ProfileComplete with the given fields replaced with the new values.
  ProfileComplete copyWith({
    String? name,
    String? phone,
    Gender? gender,
    File? profileImage,
  }) {
    return ProfileComplete(
      name: name ?? this.name,
      phone: phone ?? this.phone,
      gender: gender ?? this.gender,
      profileImage: profileImage ?? this.profileImage,
    );
  }

  /// Creates a copy of this ProfileComplete.
  ProfileComplete copy() {
    return ProfileComplete(
      name: name,
      phone: phone,
      gender: gender,
      profileImage: profileImage,
    );
  }

  @override
  String toString() {
    return 'ProfileComplete(name: $name, phone: $phone ,gender: $gender, profileImage: ${profileImage?.path},)';
  }

  @override
  List<Object?> get props => [name, phone, gender, profileImage];
}
