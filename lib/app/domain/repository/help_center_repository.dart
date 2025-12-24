import 'package:music_near_me/app/domain/model/faq.dart';

abstract class HelpCenterRepository {
  /// Get FAQs data organized by categories
  ///
  /// Returns [HelpCenterFaqData] containing all FAQ information
  /// Throws [NetworkException] if request fails
  Future<HelpCenterFaqData> getFaqs();
}
