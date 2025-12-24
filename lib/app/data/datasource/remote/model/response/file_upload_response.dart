import 'package:equatable/equatable.dart';

class FileUploadResponse extends Equatable {
  final bool success;
  final String message;
  final List<String> urls;

  const FileUploadResponse({
    required this.success,
    required this.message,
    required this.urls,
  });

  factory FileUploadResponse.fromJson(dynamic json) {
    return FileUploadResponse(
      success: json['success'] as bool? ?? false,
      message: json['message'] as String? ?? '',
      urls: (json['urls'] as List<dynamic>?)
              ?.map((url) => url.toString())
              .toList() ??
          [],
    );
  }

  Map<String, dynamic> toJson() {
    return {
      'success': success,
      'message': message,
      'urls': urls,
    };
  }

  @override
  List<Object?> get props => [success, message, urls];

  @override
  String toString() {
    return 'FileUploadResponse(success: $success, message: $message, urls: $urls)';
  }
}
