# Firebase Messaging System

This messaging system provides real-time chat functionality for the Park Sight app, specifically designed for communication between hosts and drivers during active bookings.

## Features

- **Real-time messaging**: Instant message delivery using Firebase Firestore
- **Message status**: Sent, delivered, and seen indicators
- **Typing indicators**: Shows when the other user is typing
- **Unread message counts**: Track unread messages per chat room
- **Booking-based chat rooms**: Each active booking gets its own chat room
- **Clean UI**: Modern chat interface following the app's design patterns

## Architecture

### Models
- `Room`: Represents a chat room (created per booking)
- `Member`: Represents a user's membership in a room
- `Message`: Represents individual messages
- `MsgStatus`: Enum for message status (sent, delivered, seen)

### Repository Pattern
- `MessagingRepository`: Abstract interface for messaging operations
- `FirestoreMessagingRepository`: Firebase Firestore implementation

### Services
- `MessagingService`: Main service for messaging operations
- Integrated with existing `FirebaseService` for initialization

### ViewModels
- `MessagingListViewModel`: Manages the list of chat rooms
- `ChatRoomViewModel`: Manages individual chat room functionality

### UI Screens
- `MessagingListScreen`: Shows all chat rooms for a user
- `ChatRoomScreen`: Individual chat room interface

## Usage

### 1. Initialize Messaging Service

The messaging service is automatically initialized when the app starts through `FirebaseService`.

### 2. Create a Chat Room for a Booking

```dart
  
import 'package:music_near_me/app/presentation/modules/messaging/messaging_integration_helper.dart';
  
presentation/modules/messaging/messaging_integration_helper.dart';
  

// When a booking becomes active
await MessagingIntegrationHelper.createBookingChatRoom(
  bookingId: 'booking_123',
  hostId: 'host_456',
  driverId: 'driver_789',
  roomName: 'Downtown Plaza Parking',
);
```

### 3. Navigate to Messaging

```dart
// Open messaging list
MessagingIntegrationHelper.openMessagingList('user_id');

// Open specific booking chat
MessagingIntegrationHelper.openBookingChat(
  bookingId: 'booking_123',
  currentUserId: 'current_user_id',
  otherUserId: 'other_user_id',
  roomName: 'Downtown Plaza Parking',
);
```

### 4. Send Messages

```dart
// Send a message to a booking chat
await MessagingIntegrationHelper.sendBookingMessage(
  bookingId: 'booking_123',
  text: 'Hello! I\'m on my way to the parking spot.',
  senderId: 'current_user_id',
);
```

## Firebase Schema

### Rooms Collection
```
/rooms/{roomId}
├── type: "direct"
├── createdBy: string (uid)
├── createdAt: timestamp
├── name?: string
├── lastMessage?: string
├── lastMessageAt?: timestamp
├── lastMessageSender?: string (uid)
└── messageSeq?: number
```

### Members Subcollection
```
/rooms/{roomId}/members/{uid}
├── role: "member"
├── status: "active"
├── joinedAt: timestamp
├── lastDeliveredAt?: timestamp
├── lastReadAt?: timestamp
├── lastDeliveredSeq?: number
├── lastReadSeq?: number
└── roomId?: string (convenience field)
```

### Messages Subcollection
```
/rooms/{roomId}/messages/{messageId}
├── type: "text"
├── text: string
├── senderId: string (uid)
├── createdAt: timestamp
└── seq?: number
```

### Presence Subcollection (Typing Indicators)
```
/rooms/{roomId}/presence/{uid}
├── typing: boolean
└── updatedAt: timestamp
```

## Security Rules

The system includes Firestore security rules to ensure:
- Only room members can read messages
- Only active members can send messages
- Users can only update their own member status
- Messages are immutable from clients
- Typing updates are limited to own presence

## Integration with Booking System

1. **Room Creation**: When a booking becomes active, create a chat room using the booking ID
2. **User Management**: Add both host and driver as members to the room
3. **Room Cleanup**: When booking ends, you can close the room (set `closedAt` timestamp)
4. **Navigation**: Use the integration helper to navigate between booking details and chat

## Customization

### Adding New Message Types
Extend the `Message` model to support different message types:
```dart
enum MessageType { text, image, file, location }
```

### Custom UI Components
The UI components are built using the app's design system and can be customized by modifying the screen files.

### Push Notifications
Integrate with the existing push notification system to notify users of new messages.

## Testing

The messaging system can be tested by:
1. Creating test bookings
2. Opening chat rooms
3. Sending messages between users
4. Verifying real-time updates
5. Testing message status indicators

## Dependencies

- `cloud_firestore: ^6.0.0`: Firebase Firestore for real-time database
- `firebase_core: ^4.0.0`: Firebase core functionality
- Existing app dependencies for UI and state management

## Notes

- The system uses the booking ID as the room ID for simplicity
- Message status is calculated based on member read/delivered timestamps
- Typing indicators are debounced to avoid excessive updates
- The system follows the app's existing patterns for state management and UI
