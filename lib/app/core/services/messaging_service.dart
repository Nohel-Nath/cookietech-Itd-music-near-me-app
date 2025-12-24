import 'package:cloud_firestore/cloud_firestore.dart';
  

import '../../utlis/log.dart';

  

/// A service to manage the Firebase Firestore instance for messaging.
/// Acts as a remote client, similar to Dio for REST APIs.
class MessagingService {
  MessagingService._internal();
  static final MessagingService _instance = MessagingService._internal();
  factory MessagingService() => _instance;

  late final FirebaseFirestore firestore;

  /// Initializes the messaging service with Firestore.
  Future<void> initialize() async {
    try {
      Log.info('Initializing Messaging Service...');
      firestore = FirebaseFirestore.instance;
      Log.info('Messaging Service initialized successfully.');
    } catch (e) {
      Log.error('Failed to initialize Messaging Service: $e');
      rethrow;
    }
  }
}
