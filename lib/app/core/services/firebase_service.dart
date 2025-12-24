import 'package:firebase_core/firebase_core.dart';

import 'package:music_near_me/app/core/services/push_notification_service.dart';

import '../../../firebase_options.dart';
import '../../utlis/log.dart';
import 'messaging_service.dart';

  

/// A service to manage core Firebase initialization and orchestrate other Firebase sub-services.
class FirebaseService {
  FirebaseService._internal();
  static final FirebaseService _instance = FirebaseService._internal();
  factory FirebaseService() => _instance;

  bool _isInitialized = false;

  /// Initializes the core Firebase App and any dependent sub-services.
  /// This should be called once on app startup.
  Future<void> initialize() async {
    if (_isInitialized) {
      Log.warning('Firebase service is already initialized.');
      return;
    }

    try {
      Log.info('Initializing Firebase Core...');
      await Firebase.initializeApp(
        options: DefaultFirebaseOptions.currentPlatform,
      );
      Log.info('Firebase Core initialized successfully.');

      // After initializing core Firebase, initialize all other Firebase-related services.
      await _initializeSubServices();

      _isInitialized = true;
      Log.info('Firebase service and all sub-services initialized successfully.');
    } catch (e) {
      Log.error('Failed to initialize Firebase service: $e');
      // We don't rethrow here to prevent the app from crashing on startup
      // if Firebase fails to initialize.
    }
  }

  /// Initializes all pluggable Firebase services.
  Future<void> _initializeSubServices() async {
    Log.info('Initializing Firebase sub-services...');

    // Initialize Push Notification Service
    await PushNotificationService().initialize();

    // Initialize Messaging Service
    await MessagingService().initialize();
    
    Log.info('Firebase sub-services initialized.');
  }

  /// Resets the Firebase service and all its sub-services.
  /// Useful for user logout or testing scenarios.
  Future<void> reset() async {
    Log.info('Resetting Firebase service...');
    await PushNotificationService().reset();
    
    // Reset other services here if they exist in the future.
    
    _isInitialized = false;
    Log.info('Firebase service reset complete.');
  }
}
