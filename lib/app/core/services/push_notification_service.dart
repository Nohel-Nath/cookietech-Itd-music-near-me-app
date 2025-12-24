import 'dart:async';
import 'dart:convert';
import 'dart:io';
import 'package:firebase_core/firebase_core.dart';
import 'package:firebase_messaging/firebase_messaging.dart';
import 'package:flutter_local_notifications/flutter_local_notifications.dart';
import '../../../firebase_options.dart';
import '../../di/service_locator.dart';
import '../../domain/model/notification_model.dart';
import '../../domain/use_case/send_fcm_token_use_case.dart';
import '../../utlis/log.dart';
import 'notification_handler.dart';

/// Push notification service that handles all notification states
/// (foreground, background, and killed state)
class PushNotificationService {
  PushNotificationService._internal();

  static final PushNotificationService _instance =
      PushNotificationService._internal();

  factory PushNotificationService() => _instance;

  final NotificationHandler _notificationHandler = NotificationHandler();
  final FlutterLocalNotificationsPlugin _localNotifications =
      FlutterLocalNotificationsPlugin();

  FirebaseMessaging? _messaging;
  bool _isInitialized = false;
  StreamSubscription<RemoteMessage>? _foregroundSubscription;
  StreamSubscription<RemoteMessage>? _backgroundSubscription;

  /// Check if service is initialized
  bool get isInitialized => _isInitialized;

  /// Initialize push notification service.
  /// Assumes Firebase Core has already been initialized.
  Future<void> initialize() async {
    try {
      if (_isInitialized) {
        Log.warning('Push notification service already initialized');
        return;
      }

      Log.info('Initializing push notification service...');

      // Initialize Firebase Messaging
      _messaging = FirebaseMessaging.instance;
      _isInitialized = true;

      // Initialize local notifications
      await _initializeLocalNotifications();

      // Request permissions
      // await _requestPermissions();

      // Set up message handlers, including the background one.
      await _setupMessageHandlers();

      // Get and log FCM token
      // final token = await getToken();
      // if (token != null) {
      //   Log.info('FCM Token: ${token.substring(0, 20)}...');
      //   // Don't send token to server on initialization, only on refresh
      // }

      Log.info('Push notification service initialized successfully');
    } catch (e) {
      Log.error('Failed to initialize push notification service: $e');
      // Don't rethrow to prevent app startup failure
      // The service will remain uninitialized but app can continue
    }
  }

  /// Initialize local notifications
  Future<void> _initializeLocalNotifications() async {
    try {
      // Android initialization settings
      const AndroidInitializationSettings androidSettings =
          AndroidInitializationSettings('park_sight_logo');

      // iOS initialization settings
      const DarwinInitializationSettings iosSettings =
          DarwinInitializationSettings(
            requestAlertPermission: true,
            requestBadgePermission: true,
            requestSoundPermission: true,
          );

      const InitializationSettings settings = InitializationSettings(
        android: androidSettings,
        iOS: iosSettings,
      );

      await _localNotifications.initialize(
        settings,
        onDidReceiveNotificationResponse: _onLocalNotificationTapped,
      );

      Log.info('Local notifications initialized successfully');
    } catch (e) {
      Log.error('Failed to initialize local notifications: $e');
    }
  }

  /// Request notification permissions
  Future<void> _requestPermissions() async {
    try {
      if (_messaging == null) {
        Log.error('Firebase messaging not initialized');
        return;
      }

      // Request Firebase messaging permissions
      final settings = await _messaging!.requestPermission(
        alert: true,
        announcement: false,
        badge: true,
        carPlay: false,
        criticalAlert: false,
        provisional: false,
        sound: true,
      );

      if (settings.authorizationStatus == AuthorizationStatus.authorized) {
        Log.info('Notification permissions granted');
      } else if (settings.authorizationStatus ==
          AuthorizationStatus.provisional) {
        Log.info('Provisional notification permissions granted');
      } else {
        Log.warning('Notification permissions denied');
      }

      // Request local notification permissions for Android
      if (Platform.isAndroid) {
        final androidPlugin = _localNotifications
            .resolvePlatformSpecificImplementation<
              AndroidFlutterLocalNotificationsPlugin
            >();
        await androidPlugin?.requestNotificationsPermission();
      }
    } catch (e) {
      Log.error('Failed to request notification permissions: $e');
    }
  }

  /// Set up Firebase message handlers
  Future<void> _setupMessageHandlers() async {
    try {
      // FIRST: Handle the initial message (if app was opened from notification)
      // This must be done before setting up listeners to avoid race conditions
      final initialMessage = await FirebaseMessaging.instance
          .getInitialMessage();
      if (initialMessage != null) {
        Log.info('Processing initial message that launched the app');
        _handleKilledStateMessage(initialMessage);
      }

      // THEN: Set up listeners for new incoming messages
      // Handle foreground messages
      _foregroundSubscription = FirebaseMessaging.onMessage.listen(
        _handleForegroundMessage,
      );

      // Handle background messages (when app is in background but not terminated)
      _backgroundSubscription = FirebaseMessaging.onMessageOpenedApp.listen(
        _handleBackgroundMessage,
      );

      // Set up the background message handler.
      // This requires a top-level function, which is defined in main.dart
      // and delegates back to the static handler in this service.
      FirebaseMessaging.onBackgroundMessage(
        PushNotificationService.firebaseMessagingBackgroundHandler,
      );

      // Set up token refresh listener
      FirebaseMessaging.instance.onTokenRefresh.listen(_onTokenRefresh);

      Log.info('Firebase message handlers set up successfully');
    } catch (e) {
      Log.error('Failed to set up message handlers: $e');
    }
  }

  /// Handle foreground messages
  Future<void> _handleForegroundMessage(RemoteMessage message) async {
    try {
      Log.info('Received foreground message: ${message.messageId}');
      Log.info('Message data: ${message.data}');

      // Parse notification from the combined notification and data payloads
      final notification = NotificationModel.fromFirebaseMessage(message);

      // In the foreground, we must always show a local notification manually.
      if (!(_notificationHandler.shouldSuppressNavigation(notification))) {
        // DO NOT AWAIT: Awaiting this call can block the main thread and cause an ANR crash.
        // This is a "fire-and-forget" call.
        _showLocalNotification(notification);
      } else {
        Log.info(
          'Local notification display suppressed for foreground message.',
        );
      }
    } catch (e) {
      Log.error('Failed to handle foreground message: $e');
    }
  }

  /// Handle background messages (app in background but not terminated)
  Future<void> _handleBackgroundMessage(RemoteMessage message) async {
    try {
      Log.info(
        'Received background message (user tapped notification): ${message.messageId}',
      );
      Log.info('Message data: ${message.data}');

      // The user tapped the notification, so we parse it and navigate.
      // We do not show another notification here because the OS already did.
      final notification = NotificationModel.fromFirebaseMessage(message);
      await _notificationHandler.handleNotificationTap(notification);
    } catch (e) {
      Log.error('Failed to handle background message: $e');
    }
  }

  /// Handle killed state messages (app terminated)
  Future<void> _handleKilledStateMessage(RemoteMessage message) async {
    try {
      Log.info(
        'Received killed state message (user tapped notification): ${message.messageId}',
      );
      Log.info('Message data: ${message.data}');

      // The user tapped the notification, so we parse it and navigate.
      final notification = NotificationModel.fromFirebaseMessage(message);
      //delay 200ms
      await Future<void>.delayed(const Duration(milliseconds: 300));
      await _notificationHandler.handleNotificationTap(notification);
    } catch (e) {
      Log.error('Failed to handle killed state message: $e');
    }
  }

  /// Show local notification
  Future<void> _showLocalNotification(NotificationModel notification) async {
    try {
      // Define rich notification details for Android.
      final AndroidNotificationDetails
      androidDetails = AndroidNotificationDetails(
        'music_near_me_channel',

        'music_near_me_notifications',

        channelDescription: 'Channel for Park Sight app notifications.',
        importance: Importance.max,
        priority: Priority.high,
        ticker: 'ticker',
        showWhen: true,
        enableVibration: true,
        playSound: true,

        icon: 'park_sight_logo',

        // largeIcon: const DrawableResourceAndroidBitmap('park_sight_logo'),
        styleInformation: BigTextStyleInformation(
          notification.body,
          htmlFormatBigText: true,
          contentTitle: notification.title,
          htmlFormatContentTitle: true,
        ),
      );

      const DarwinNotificationDetails iosDetails = DarwinNotificationDetails(
        presentAlert: true,
        presentBadge: true,
        presentSound: true,
      );

      final NotificationDetails details = NotificationDetails(
        android: androidDetails,
        iOS: iosDetails,
      );

      await _localNotifications.show(
        notification.hashCode,
        notification.title,
        notification.body,
        details,
        payload: jsonEncode(notification.toJson()),
      );

      Log.info(
        'Local notification shown for notification event: ${notification.event.name}',
      );
    } catch (e) {
      Log.error('Failed to show local notification: $e');
    }
  }

  /// Handle local notification tap
  void _onLocalNotificationTapped(NotificationResponse response) {
    try {
      Log.info('Local notification tapped: ${response.id}');

      if (response.payload != null && response.payload!.isNotEmpty) {
        final notificationData =
            jsonDecode(response.payload!) as Map<String, dynamic>;
        Log.info('Decoded notification payload: $notificationData');

        // Parse notification from the stored data payload
        final notification = _parseNotificationFromData(notificationData);

        if (notification != null) {
          // Handle notification tap action
          _notificationHandler.handleNotificationTap(notification);
        } else {
          Log.warning('Failed to parse notification from tap payload');
        }
      }
    } catch (e) {
      Log.error('Failed to handle local notification tap: $e');
    }
  }

  /// Get FCM token
  Future<String?> getToken() async {
    try {
      if (!_isInitialized || _messaging == null) {
        Log.error('Push notification service not initialized');
        return null;
      }
      return await _messaging!.getToken();
    } catch (e) {
      Log.error('Failed to get FCM token: $e');
      return null;
    }
  }

  /// Delete FCM token
  Future<void> deleteToken() async {
    try {
      if (!_isInitialized || _messaging == null) {
        Log.error('Push notification service not initialized');
        return;
      }
      await _messaging!.deleteToken();
      Log.info('FCM token deleted successfully');
    } catch (e) {
      Log.error('Failed to delete FCM token: $e');
    }
  }

  /// Cancel all notifications
  Future<void> cancelAllNotifications() async {
    try {
      await _localNotifications.cancelAll();
      Log.info('All notifications cancelled');
    } catch (e) {
      Log.error('Failed to cancel all notifications: $e');
    }
  }

  /// Cancel specific notification
  Future<void> cancelNotification(int id) async {
    try {
      await _localNotifications.cancel(id);
      Log.info('Notification cancelled: $id');
    } catch (e) {
      Log.error('Failed to cancel notification $id: $e');
    }
  }

  /// Reset service (useful for logout)
  Future<void> reset() async {
    try {
      Log.info('Resetting push notification service...');

      // Cancel subscriptions
      await _foregroundSubscription?.cancel();
      await _backgroundSubscription?.cancel();

      // Delete FCM token
      await deleteToken();

      // Cancel all local notifications
      await cancelAllNotifications();

      _messaging = null;
      _isInitialized = false;
      Log.info('Push notification service reset successfully');
    } catch (e) {
      Log.error('Failed to reset push notification service: $e');
    }
  }

  /// Dispose resources
  void dispose() {
    _foregroundSubscription?.cancel();
    _backgroundSubscription?.cancel();
  }

  /// Background message handler for terminated/background app state.
  /// This must be a static method to be called from the top-level background handler.
  @pragma('vm:entry-point')
  static Future<void> firebaseMessagingBackgroundHandler(
    RemoteMessage message,
  ) async {
    // This log is crucial for debugging background message delivery.
    Log.info('!!! BACKGROUND MESSAGE HANDLER TRIGGERED !!!');
    try {
      // Per Firebase requirements, the core app must be initialized in this
      // separate isolate before it can be used.
      await Firebase.initializeApp(
        options: DefaultFirebaseOptions.currentPlatform,
      );
      Log.info('Handling background message: ${message.messageId}');

      // With a `notification` payload, the OS displays the notification automatically.
      // This handler is now only needed if you want to perform a background task
      // with the data payload, such as pre-fetching data. We will not show a
      // duplicate local notification from here.

      // Example: you could parse the data and save something to SharedPreferences
      // final notification = _parseNotificationFromDataStatic(message.data);
      // await someBackgroundTask(notification);

      Log.info('Background message processing complete.');
    } catch (e) {
      Log.error('Failed to handle background message: $e');
    }
  }

  /// Token refresh listener handler
  void _onTokenRefresh(String token) {
    Log.info('Token refreshed: $token');
    // Send the new token to backend asynchronously
    _sendNewTokenToBackend(token);
  }

  /// Send new token to backend asynchronously
  Future<void> _sendNewTokenToBackend(String token) async {
    try {
      final sendFcmTokenUseCase = inject<SendFcmTokenUseCase>();
      await sendFcmTokenUseCase.execute(token);
      Log.info('New FCM token sent to backend successfully');
    } catch (e) {
      Log.error('Failed to send new FCM token to backend: $e');
    }
  }

  /// Parse notification from data payload
  NotificationModel? _parseNotificationFromData(Map<String, dynamic> data) {
    try {
      // For local notification payloads, use fromJson since we stored the complete JSON
      return NotificationModel.fromJson(data);
    } catch (e) {
      Log.error('Failed to parse notification from data: $e');
      Log.error('Data was: $data');
      return null;
    }
  }

  /// Static version for background message handler
}
