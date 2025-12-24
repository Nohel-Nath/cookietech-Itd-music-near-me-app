class ImageUploadResponse {
  final bool success;
  final String filePath;
  final String message;

  const ImageUploadResponse({
    required this.success,
    required this.filePath,
    required this.message,
  });

  factory ImageUploadResponse.fromJson(dynamic json) {
    return ImageUploadResponse(
      success: json['success'] as bool,
      filePath: json['file_path'] as String,
      message: json['message'] as String,
    );
  }

  Map<String, dynamic> toJson() {
    return {
      'success': success,
      'file_path': filePath,
      'message': message,
    };
  }
}
