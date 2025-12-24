
import 'package:music_near_me/app/domain/repository/notification_repository.dart';

/// Use case for marking all notifications as read
class MarkAllNotificationsReadUseCase {
  final NotificationRepository _repository;

  MarkAllNotificationsReadUseCase(this._repository);

  /// Execute the mark all notifications as read use case
  ///
  /// Throws [Exception] if request fails
  Future<void> execute() async {
    await _repository.markAllNotificationsAsRead();
  }
}
