import 'dart:io';

abstract class FileUploadRepository {
  /// Upload multiple images
  ///
  /// Returns a list of URLs for the uploaded images
  /// Throws [NetworkException] if request fails
  Future<List<String>> uploadImages(List<File> images);
}
