import 'package:music_near_me/app/di/service_locator.dart';
import 'package:music_near_me/app/domain/repository/booking_repository.dart';

class DownloadInvoiceUseCase {
  late final BookingRepository _bookingRepository;

  DownloadInvoiceUseCase() {
    _bookingRepository = inject<BookingRepository>();
  }

  /// Download booking invoice as PDF bytes
  ///
  /// [bookingId] The ID of the booking to download invoice for
  /// Returns [List<int>] containing PDF bytes
  /// Throws [NetworkException] if request fails
  Future<List<int>> execute(String bookingId) async {
    return await _bookingRepository.downloadInvoice(bookingId);
  }
}
