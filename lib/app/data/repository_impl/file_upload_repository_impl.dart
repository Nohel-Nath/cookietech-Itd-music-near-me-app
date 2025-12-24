import 'dart:io';


import 'package:music_near_me/app/data/datasource/remote/file_upload_remote_datasource.dart';
import 'package:music_near_me/app/domain/repository/file_upload_repository.dart';

class FileUploadRepositoryImpl implements FileUploadRepository {
  final FileUploadRemoteDatasource _remoteDatasource;

  FileUploadRepositoryImpl(this._remoteDatasource);

  @override
  Future<List<String>> uploadImages(List<File> images) async {
    final response = await _remoteDatasource.uploadImages(images);
    
    if (response.success) {
      return response.urls;
    } else {
      throw Exception('Failed to upload images: ${response.message}');
    }
  }
}
