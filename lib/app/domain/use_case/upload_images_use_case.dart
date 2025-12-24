import 'dart:io';

  
import 'package:music_near_me/app/domain/repository/file_upload_repository.dart';

class UploadImagesUseCase {
  final FileUploadRepository _repository;

  UploadImagesUseCase(this._repository);

  /// Upload multiple images and return their URLs
  ///
  /// [images] - List of image files to upload
  /// Returns a list of URLs for the uploaded images
  /// Throws [NetworkException] if upload fails
  Future<List<String>> call(List<File> images) async {
    if (images.isEmpty) {
      throw ArgumentError('Images list cannot be empty');
    }

    return await _repository.uploadImages(images);
  }
}
