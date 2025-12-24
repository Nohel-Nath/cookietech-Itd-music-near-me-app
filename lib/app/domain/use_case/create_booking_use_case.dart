import 'package:music_near_me/app/domain/model/booking_data.dart';
import 'package:music_near_me/app/domain/model/booking_create_result.dart';
import 'package:music_near_me/app/domain/repository/booking_repository.dart';
import 'package:music_near_me/app/domain/repository/profile_repository.dart';
import 'package:music_near_me/app/domain/use_case/messaging/create_room_use_case.dart';


class CreateBookingUseCase {
  final BookingRepository _bookingRepository;
  final CreateRoomUseCase _createRoomUseCase;
  final ProfileRepository _profileRepository;


  CreateBookingUseCase(this._bookingRepository,this._createRoomUseCase,this._profileRepository);

  /// Execute the use case to create a booking
  ///
  /// Returns [BookingCreateResult] containing booking details and creation status
  /// Throws [NetworkException] if request fails
  Future<BookingCreateResult> execute(BookingData bookingData) async {



    final booking =  await _bookingRepository.createBooking(bookingData);

    final profile = await _profileRepository.getProfile();

    await _createRoomUseCase
        .call(
      roomId: booking.booking.id,
      createdBy:  booking.booking.renterId,
      hostId: bookingData.listing.hostId,
      driverId: booking.booking.renterId,
      hostName: 'Host',
      driverName: profile.name
    );

    return booking;
  }
}