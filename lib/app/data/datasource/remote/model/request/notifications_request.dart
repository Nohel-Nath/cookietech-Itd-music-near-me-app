class NotificationsRequest {
  final int page;
  final int size;
  final bool? unreadOnly;

  const NotificationsRequest({
    this.page = 1,
    this.size = 20,
    this.unreadOnly,
  });

  /// Convert to query parameters map
  Map<String, dynamic> toQueryParameters() {
    final Map<String, dynamic> params = {
      'page': page,
      'size': size,
    };

    if (unreadOnly != null) {
      params['unread_only'] = unreadOnly;
    }

    return params;
  }

  NotificationsRequest copyWith({
    int? page,
    int? size,
    bool? unreadOnly,
  }) {
    return NotificationsRequest(
      page: page ?? this.page,
      size: size ?? this.size,
      unreadOnly: unreadOnly ?? this.unreadOnly,
    );
  }

  @override
  bool operator ==(Object other) {
    if (identical(this, other)) return true;
    return other is NotificationsRequest &&
        other.page == page &&
        other.size == size &&
        other.unreadOnly == unreadOnly;
  }

  @override
  int get hashCode {
    return Object.hash(page, size, unreadOnly);
  }

  @override
  String toString() {
    return 'NotificationsRequest(page: $page, size: $size, unreadOnly: $unreadOnly)';
  }
}
