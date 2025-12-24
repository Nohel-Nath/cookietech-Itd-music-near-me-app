import 'dart:io';


import 'package:music_near_me/app/domain/model/parking_type.dart';
import 'package:music_near_me/app/domain/model/listing_space.dart';
import 'package:music_near_me/app/domain/model/listing_availability.dart';
import 'package:music_near_me/app/domain/entities/place_entity.dart';
import 'package:equatable/equatable.dart';

class AddParkingUiModel extends Equatable {
  final PlaceEntity? parkingLocation;
  final ParkingType? parkingType;
  final String? title;
  final String? description;
  final List<String> amenities;
  final List<String> accessibilityFeatures;
  final ListingSpace? listingSpace;
  final List<File> images;
  final List<String> tags;
  final ListingAvailability? availability;

  const AddParkingUiModel({
    this.parkingLocation,
    this.parkingType,
    this.title,
    this.description,
    this.amenities = const [],
    this.accessibilityFeatures = const [],
    this.listingSpace,
    this.images = const [],
    this.tags = const [],
    this.availability,
  });

  AddParkingUiModel copyWith({
    PlaceEntity? parkingLocation,
    ParkingType? parkingType,
    String? title,
    String? description,
    List<String>? amenities,
    List<String>? accessibilityFeatures,
    ListingSpace? listingSpace,
    List<File>? images,
    List<String>? tags,
    ListingAvailability? availability,
  }) {
    return AddParkingUiModel(
      parkingLocation: parkingLocation ?? this.parkingLocation,
      parkingType: parkingType ?? this.parkingType,
      title: title ?? this.title,
      description: description ?? this.description,
      amenities: amenities ?? this.amenities,
      accessibilityFeatures: accessibilityFeatures ?? this.accessibilityFeatures,
      listingSpace: listingSpace ?? this.listingSpace,
      images: images ?? this.images,
      tags: tags ?? this.tags,
      availability: availability ?? this.availability,
    );
  }

  @override
  List<Object?> get props => [parkingLocation, parkingType, title, description, amenities, accessibilityFeatures, listingSpace, images, tags, availability];
}
