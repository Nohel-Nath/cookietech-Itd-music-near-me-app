import 'dart:convert';
import 'package:equatable/equatable.dart';
import 'package:firebase_messaging/firebase_messaging.dart';

import 'package:music_near_me/app/utlis/log.dart';

  


/// Defines specific notification events/types
enum NotificationEvent {
  bookingConfirmed('booking_confirmed'),
  bookingCancelled('booking_cancelled'),
  bookingActive('booking_active'),
  bookingCompleted('booking_completed'),
  newBooking('new_booking'),
  paymentReceived('payment_received'),
  paymentFailed('payment_failed'),
  paymentRefunded('payment_refunded'),
  reviewReceived('review_received'),
  listingApproved('listing_approved'),
  messageReceived('message_received'),
  unknown('unknown');

  const NotificationEvent(this.value);
  final String value;
}

/// Defines notification actions that can be triggered
enum NotificationAction {
  openBookings('open_bookings'),
  openBookingDetails('open_booking_details'),
  openPayments('open_payments'),
  openEarnings('open_earnings'),
  openMessages('open_messages'),
  openProfile('open_profile'),
  openReviews('open_reviews'),
  openListings('open_listings'),
  openHome('open_home'),
  none('none');

  const NotificationAction(this.value);
  final String value;
}

/// A simplified model representing a push notification.
class NotificationModel extends Equatable {
  final String title;
  final String body;
  final NotificationEvent event;
  final dynamic meta;
  final String? userRole;
  final NotificationAction action;
  final String? notificationId;
  final String? timestamp;

  const NotificationModel({
    required this.title,
    required this.body,
    required this.event,
    required this.meta,
    this.userRole,
    this.action = NotificationAction.none,
    this.notificationId,
    this.timestamp,
  });

  @override
  List<Object?> get props => [
    title,
    body,
    event,
    meta,
    userRole,
    action,
    notificationId,
    timestamp,
  ];

  /// Creates a [NotificationModel] from a Firebase [RemoteMessage].
  /// It prioritizes the `notification` payload for title/body, and `data` for custom fields.
  factory NotificationModel.fromFirebaseMessage(RemoteMessage message) {
    final notification = message.notification;
    final data = message.data;

    // Parse meta field which can be a JSON string
    dynamic meta;
    try {
      final metaData = data['meta'];
      if (metaData != null && metaData is String) {
        meta = jsonDecode(metaData);
      } else {
        meta = metaData;
      }
    } catch (e) {
      Log.error('Failed to parse dynamic notification meta: $e');
      meta = <String, dynamic>{};
    }

    // Parse event and action enums from data
    final eventString = data['event'] as String?;
    final actionString = data['action'] as String?;

    final event = _parseNotificationEvent(eventString);
    final action = _parseNotificationAction(actionString);

    return NotificationModel(
      // Use notification payload for title and body, with fallback to data payload
      title: notification?.title ?? data['title'] as String? ?? 'No Title',
      body: notification?.body ?? data['body'] as String? ?? 'No Message',
      event: event,
      meta: meta,
      userRole: data['user_role'] as String?,
      action: action,
      notificationId: data['notification_id'] as String?,
      timestamp: data['timestamp'] as String?,
    );
  }

  /// Creates a [NotificationModel] from data payload.
  /// This handles the new data payload structure with user_role, action, etc.
  factory NotificationModel.fromDataPayload(Map<String, dynamic> data) {
    // Parse meta field - can be a JSON string or already parsed object
    dynamic meta;
    try {
      final metaData = data['meta'];
      if (metaData != null && metaData is String) {
        // If meta is a string, decode it as JSON
        meta = jsonDecode(metaData);
      } else {
        // Otherwise, take it as is
        meta = metaData;
      }
    } catch (e) {
      Log.error('Failed to parse dynamic notification meta: $e');
      meta = <String, dynamic>{};
    }

    // Parse event and action enums
    final eventString = data['event'] as String?;
    final actionString = data['action'] as String?;

    final event = _parseNotificationEvent(eventString);
    final action = _parseNotificationAction(actionString);

    return NotificationModel(
      title: data['title'] as String? ?? 'No Title',
      body: data['body'] as String? ?? 'No Message',
      event: event,
      meta: meta,
      userRole: data['user_role'] as String?,
      action: action,
      notificationId: data['notification_id'] as String?,
      timestamp: data['timestamp'] as String?,
    );
  }

  /// Creates a [NotificationModel] from a JSON map.
  factory NotificationModel.fromJson(Map<String, dynamic> json) {
    final eventString = json['event'] as String?;
    final actionString = json['action'] as String?;

    final event = _parseNotificationEvent(eventString);
    final action = _parseNotificationAction(actionString);

    return NotificationModel(
      title: json['title'] as String? ?? 'No Title',
      body: json['body'] as String? ?? 'No Message',
      event: event,
      meta: json['meta'],
      userRole: json['user_role'] as String?,
      action: action,
      notificationId: json['notification_id'] as String?,
      timestamp: json['timestamp'] as String?,
    );
  }

  /// Converts the [NotificationModel] to a JSON map.
  Map<String, dynamic> toJson() {
    return {
      'title': title,
      'body': body,
      'event': event.value,
      'meta': meta,
      'user_role': userRole,
      'action': action.value,
      'notification_id': notificationId,
      'timestamp': timestamp,
    };
  }

  /// Parse notification event from string
  static NotificationEvent _parseNotificationEvent(String? eventString) {
    if (eventString == null) return NotificationEvent.unknown;

    // Extract the event name from the full enum string (e.g., "NotificationEvent.PAYMENT_RECEIVED")
    final eventName =
        eventString.contains('.') ? eventString.split('.').last : eventString;

    // Try to find the enum by its value
    for (final event in NotificationEvent.values) {
      if (event.value == eventName.toLowerCase()) {
        return event;
      }
    }

    return NotificationEvent.unknown;
  }

  /// Parse notification action from string
  static NotificationAction _parseNotificationAction(String? actionString) {
    if (actionString == null) return NotificationAction.none;

    // Extract the action name from the full enum string (e.g., "NotificationAction.OPEN_EARNINGS")
    final actionName =
        actionString.contains('.')
            ? actionString.split('.').last
            : actionString;

    // Try to find the enum by its value
    for (final action in NotificationAction.values) {
      if (action.value == actionName.toLowerCase()) {
        return action;
      }
    }

    return NotificationAction.none;
  }
}
