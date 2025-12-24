import 'package:music_near_me/app/data/datasource/remote/model/request/notifications_request.dart';
import 'package:music_near_me/app/data/datasource/remote/notifications_remote_data_source.dart';
import 'package:music_near_me/app/data/mappers/notification_response_mapper.dart';
import 'package:music_near_me/app/domain/model/notification.dart';
import 'package:music_near_me/app/domain/repository/notification_repository.dart';



class NotificationRepositoryImpl implements NotificationRepository {
  final NotificationsRemoteDataSource _dataSource;

  NotificationRepositoryImpl(this._dataSource);

  @override
  Future<List<AppNotification>> getNotifications({
    required int page,
    required int size,
    bool? unreadOnly,
  }) async {
    final request = NotificationsRequest(
      page: page,
      size: size,
      unreadOnly: unreadOnly,
    );

    final response = await _dataSource.getNotifications(request);
    
    return response.notifications
        .map((notification) => notification.toDomain())
        .toList();
  }

  @override
  Future<void> markAllNotificationsAsRead() async {
    await _dataSource.markAllNotificationsAsRead();
  }
}
