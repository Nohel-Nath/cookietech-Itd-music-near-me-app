enum SetupIntentPurpose {
  payment,
  payout,
}

extension SetupIntentPurposeExtension on SetupIntentPurpose {
  String get value {
    switch (this) {
      case SetupIntentPurpose.payment:
        return 'payment';
      case SetupIntentPurpose.payout:
        return 'payout';
    }
  }
}
