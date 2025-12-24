import 'dart:convert';
import 'package:shared_preferences/shared_preferences.dart';
import '../storage_service.dart';
import '../storage_key.dart';
import '../storable.dart';

class SharedPrefsStorageService implements StorageService {
  @override
  Future<void> save<T extends Storable>(StorageKey key, T value) async {
    final prefs = await SharedPreferences.getInstance();
    final jsonString = jsonEncode(value.toJson());
    await prefs.setString(key.name, jsonString);
  }

  @override
  Future<T?> read<T extends Storable>(
      StorageKey key, T Function(Map<String, dynamic>) fromJson) async {
    final prefs = await SharedPreferences.getInstance();
    final jsonString = prefs.getString(key.name);
    if (jsonString == null) return null;

    try {
      final map = jsonDecode(jsonString) as Map<String, dynamic>;
      return fromJson(map);
    } catch (_) {
      return null;
    }
  }

  @override
  Future<void> clear(StorageKey key) async {
    final prefs = await SharedPreferences.getInstance();
    await prefs.remove(key.name);
  }
}
