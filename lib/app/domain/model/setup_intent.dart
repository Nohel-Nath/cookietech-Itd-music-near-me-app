import 'package:equatable/equatable.dart';

class SetupIntent extends Equatable {
  final String clientSecret;
  final String setupIntentId;

  const SetupIntent({
    required this.clientSecret,
    required this.setupIntentId,
  });

  @override
  List<Object?> get props => [clientSecret, setupIntentId];

  @override
  String toString() {
    return 'SetupIntent(clientSecret: $clientSecret, setupIntentId: $setupIntentId)';
  }

  /// Creates a copy of this setup intent with the given fields replaced with new values
  SetupIntent copyWith({
    String? clientSecret,
    String? setupIntentId,
  }) {
    return SetupIntent(
      clientSecret: clientSecret ?? this.clientSecret,
      setupIntentId: setupIntentId ?? this.setupIntentId,
    );
  }
}
