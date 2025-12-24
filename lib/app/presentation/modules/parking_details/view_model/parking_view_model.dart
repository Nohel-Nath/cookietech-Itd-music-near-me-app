
import 'package:music_near_me/app/core/state_management/ViewModel.dart';
import 'package:music_near_me/app/core/state_management/state/state.dart';
import 'package:music_near_me/app/di/service_locator.dart';
import 'package:music_near_me/app/domain/model/calculate_price.dart';
import 'package:music_near_me/app/domain/model/host_profile.dart';
import 'package:music_near_me/app/domain/model/listing.dart';
import 'package:music_near_me/app/domain/repository/listing_repository.dart';
import 'package:music_near_me/app/domain/use_case/calculate_price_use_case.dart';
import 'package:music_near_me/app/presentation/modules/parking_details/models/booking_date.dart';

class ParkingViewModel extends ViewModel {
  final Listing _listing;

  late final MutableState<BookingDate?> _selectedBookingDate =
      createMutableState<BookingDate?>(initialValue: null);

  DataState<BookingDate?> get selectedBookingDate => _selectedBookingDate;

  late final CalculatePriceUseCase _calculatePriceUseCase =
      inject<CalculatePriceUseCase>();

  late final ListingRepository _listingRepository = 
      inject<ListingRepository>();

  late final CommandState<CalculatePrice> calculatePriceCommand =
      createCommandState<CalculatePrice>(action: _calculatePrice);

  late final CommandState<HostProfile> getHostProfileCommand =
      createCommandState<HostProfile>(action: _getHostProfile);

  Future<CalculatePrice> _calculatePrice() async {
    return await _calculatePriceUseCase.execute(
      listingId: _listing.id,
      startDateTime: _selectedBookingDate.value!.startDateTime,
      endDateTime: _selectedBookingDate.value!.endDateTime,
    );
  }

  void onBookingSelection(
    BookingDate bookingData,
  ) async {
    _selectedBookingDate.value = bookingData;
    final result = await calculatePriceCommand.execute();
    result?.when(onSuccess: (_) {

    }, onError: (e, _) {
      _selectedBookingDate.value = null;
    });
  }

  Future<HostProfile> _getHostProfile() async {
    return await _listingRepository.getListingHost(_listing.id);
  }

  /// Get the host profile for the listing
  void loadHostProfile() {
    getHostProfileCommand.execute();
  }

  ParkingViewModel({required Listing listing}) : _listing = listing {
    // Automatically load host profile when view model is created
    loadHostProfile();
  }
}
