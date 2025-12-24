
import 'package:music_near_me/app/data/datasource/local/storage/storable.dart';
import 'package:music_near_me/app/data/datasource/local/storage/storage_key.dart';

abstract class StorageService {
  Future<void> save<T extends Storable>(StorageKey key, T value);

  Future<T?> read<T extends Storable>(
    StorageKey key,
    T Function(Map<String, dynamic>) fromJson,
  );

  Future<void> clear(StorageKey key);
}

