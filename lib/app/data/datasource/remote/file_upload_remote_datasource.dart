import 'dart:io';


import 'package:music_near_me/app/data/datasource/remote/base_datasource_impl.dart';
import 'package:music_near_me/app/data/datasource/remote/end_points.dart';
import 'package:music_near_me/app/data/datasource/remote/model/response/file_upload_response.dart';
import 'package:dio/dio.dart';
import 'package:http_parser/http_parser.dart';

abstract class FileUploadRemoteDatasource {
  /// Upload multiple images
  ///
  /// Returns [FileUploadResponse] containing upload status and URLs
  /// Throws [NetworkException] if request fails
  Future<FileUploadResponse> uploadImages(List<File> images);
}

class FileUploadRemoteDatasourceImpl extends BaseDatasourceImpl implements FileUploadRemoteDatasource {
  @override
  Future<FileUploadResponse> uploadImages(List<File> images) async {
    // Create FormData and add each file with the same field name 'files'
    // This allows multiple files to be uploaded with the same field name
    final formData = FormData();
    
    for (int i = 0; i < images.length; i++) {
      final file = images[i];
      formData.files.add(MapEntry(
        'files',
        await MultipartFile.fromFile(
          file.path,
          filename: 'image_$i.${_getFileExtension(file.path)}',
          contentType: MediaType('image', _getFileExtension(file.path)),
        ),
      ));
    }

    return await client.post<FileUploadResponse>(
      ApiRoutes.files.uploadImages,
      data: formData,
      options: Options(
        contentType: 'multipart/form-data',
      ),
      parser: (data) => FileUploadResponse.fromJson(data),
    );
  }

  String _getFileExtension(String filePath) {
    final extension = filePath.split('.').last.toLowerCase();
    // Default to jpg if extension is not recognized
    if (['jpg', 'jpeg', 'png', 'webp'].contains(extension)) {
      return extension;
    }
    return 'jpg';
  }
}
