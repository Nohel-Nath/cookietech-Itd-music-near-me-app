  
import 'package:music_near_me/app/domain/model/notification.dart';
import 'package:music_near_me/app/domain/repository/notification_repository.dart';


/// Parameters for getting notifications
class GetNotificationsParams {
  final int page;
  final int size;
  final bool? unreadOnly;

  const GetNotificationsParams({
    this.page = 1,
    this.size = 20,
    this.unreadOnly,
  });
}

/// Use case for getting notifications with pagination
class GetNotificationsUseCase {
  final NotificationRepository _repository;

  GetNotificationsUseCase(this._repository);

  /// Execute the get notifications use case
  ///
  /// Returns [List<AppNotification>] containing notifications
  /// Throws [Exception] if request fails
  Future<List<AppNotification>> execute(GetNotificationsParams params) async {
    return await _repository.getNotifications(
      page: params.page,
      size: params.size,
      unreadOnly: params.unreadOnly,
    );
  }
}
