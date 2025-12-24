import 'package:music_near_me/app/data/datasource/remote/model/response/notification_response.dart';
import 'package:music_near_me/app/domain/model/notification.dart';

  

extension NotificationResponseMapper on NotificationItemResponse {
  AppNotification toDomain() {
    return AppNotification(
      id: id,
      title: title,
      description: body,
      type: _mapNotificationType(type),
      createdAt: DateTime.parse(createdAt),
      isRead: isRead,
    );
  }

  NotificationType _mapNotificationType(String type) {
    switch (type) {
      case 'booking_confirmed':
      case 'booking_completed':
      case 'new_booking':
        return NotificationType.booking;
      case 'payment_completed':
      case 'payment_failed':
        return NotificationType.payment;
      case 'review_request':
      case 'review_received':
        return NotificationType.review;
      case 'booking_reminder':
      case 'parking_reminder':
        return NotificationType.reminder;
      case 'booking_cancelled':
      case 'booking_rejected':
        return NotificationType.cancellation;
      default:
        return NotificationType.system;
    }
  }
}
