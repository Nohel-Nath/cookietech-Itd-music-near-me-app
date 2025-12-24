class NotificationDataResponse {
  final String? bookingId;
  final String? listingId;
  final String? listingTitle;
  final String? startDatetime;
  final String? endDatetime;
  final String? totalAmount;
  final String? status;
  final bool? canReview;
  final bool? isDriver;
  final String? event;
  final String? action;

  const NotificationDataResponse({
    this.bookingId,
    this.listingId,
    this.listingTitle,
    this.startDatetime,
    this.endDatetime,
    this.totalAmount,
    this.status,
    this.canReview,
    this.isDriver,
    this.event,
    this.action,
  });

  factory NotificationDataResponse.fromJson(dynamic json) {
    if (json is! Map<String, dynamic>) {
      throw ArgumentError('Expected Map<String, dynamic> but got ${json.runtimeType}');
    }
    
    return NotificationDataResponse(
      bookingId: json['booking_id'] as String?,
      listingId: json['listing_id'] as String?,
      listingTitle: json['listing_title'] as String?,
      startDatetime: json['start_datetime'] as String?,
      endDatetime: json['end_datetime'] as String?,
      totalAmount: json['total_amount'] as String?,
      status: json['status'] as String?,
      canReview: json['can_review'] as bool?,
      isDriver: json['is_driver'] as bool?,
      event: json['event'] as String?,
      action: json['action'] as String?,
    );
  }

  Map<String, dynamic> toJson() {
    return {
      'booking_id': bookingId,
      'listing_id': listingId,
      'listing_title': listingTitle,
      'start_datetime': startDatetime,
      'end_datetime': endDatetime,
      'total_amount': totalAmount,
      'status': status,
      'can_review': canReview,
      'is_driver': isDriver,
      'event': event,
      'action': action,
    };
  }
}

class NotificationItemResponse {
  final String title;
  final String body;
  final String type;
  final NotificationDataResponse? data;
  final String id;
  final String userId;
  final bool isRead;
  final bool sentViaPush;
  final bool sentViaEmail;
  final String createdAt;
  final String? readAt;

  const NotificationItemResponse({
    required this.title,
    required this.body,
    required this.type,
    this.data,
    required this.id,
    required this.userId,
    required this.isRead,
    required this.sentViaPush,
    required this.sentViaEmail,
    required this.createdAt,
    this.readAt,
  });

  factory NotificationItemResponse.fromJson(dynamic json) {
    if (json is! Map<String, dynamic>) {
      throw ArgumentError('Expected Map<String, dynamic> but got ${json.runtimeType}');
    }
    
    return NotificationItemResponse(
      title: json['title'] as String,
      body: json['body'] as String,
      type: json['type'] as String,
      data: json['data'] != null 
          ? NotificationDataResponse.fromJson(json['data'])
          : null,
      id: json['id'] as String,
      userId: json['user_id'] as String,
      isRead: json['is_read'] as bool,
      sentViaPush: json['sent_via_push'] as bool,
      sentViaEmail: json['sent_via_email'] as bool,
      createdAt: json['created_at'] as String,
      readAt: json['read_at'] as String?,
    );
  }

  Map<String, dynamic> toJson() {
    return {
      'title': title,
      'body': body,
      'type': type,
      'data': data?.toJson(),
      'id': id,
      'user_id': userId,
      'is_read': isRead,
      'sent_via_push': sentViaPush,
      'sent_via_email': sentViaEmail,
      'created_at': createdAt,
      'read_at': readAt,
    };
  }
}

class NotificationResponse {
  final List<NotificationItemResponse> notifications;
  final int unreadCount;
  final int total;
  final int page;
  final int size;
  final bool hasNext;
  final bool hasPrev;

  const NotificationResponse({
    required this.notifications,
    required this.unreadCount,
    required this.total,
    required this.page,
    required this.size,
    required this.hasNext,
    required this.hasPrev,
  });

  factory NotificationResponse.fromJson(dynamic json) {
    if (json is! Map<String, dynamic>) {
      throw ArgumentError('Expected Map<String, dynamic> but got ${json.runtimeType}');
    }
    
    return NotificationResponse(
      notifications: (json['notifications'] as List<dynamic>)
          .map((e) => NotificationItemResponse.fromJson(e))
          .toList(),
      unreadCount: json['unread_count'] as int,
      total: json['total'] as int,
      page: json['page'] as int,
      size: json['size'] as int,
      hasNext: json['has_next'] as bool,
      hasPrev: json['has_prev'] as bool,
    );
  }

  Map<String, dynamic> toJson() {
    return {
      'notifications': notifications.map((e) => e.toJson()).toList(),
      'unread_count': unreadCount,
      'total': total,
      'page': page,
      'size': size,
      'has_next': hasNext,
      'has_prev': hasPrev,
    };
  }
}
