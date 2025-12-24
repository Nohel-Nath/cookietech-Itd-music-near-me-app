
import 'package:music_near_me/app/core/state_management/ViewModel.dart';
import 'package:music_near_me/app/core/state_management/state/state.dart';
import 'package:music_near_me/app/di/service_locator.dart';
import 'package:music_near_me/app/domain/model/booking.dart';
import 'package:music_near_me/app/domain/model/listing.dart';
import 'package:music_near_me/app/domain/use_case/get_listing_use_case.dart';


class BookingCardViewModel extends ViewModel{

  late final GetListingUseCase _getListingUseCase = inject<GetListingUseCase>();
  late final Booking booking;

  BookingCardViewModel(this.booking) {
    getListingCommandState.execute();
  }

  late final CommandState<Listing> getListingCommandState = createCommandState<Listing>(
    action: _getListing,
  );

  Future<Listing> _getListing(){
    return _getListingUseCase.execute(booking.listingId);
  }

}