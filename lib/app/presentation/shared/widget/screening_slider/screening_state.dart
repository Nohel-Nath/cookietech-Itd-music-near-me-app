import 'package:music_near_me/app/presentation/styles/assets.dart';



enum ScreeningState {

  /// Asymptomatic / no symptoms
  none(iconPath: AppAssets.emojiOverjoyed),

  /// Mild
  mild(iconPath: AppAssets.emojiHappy),

  /// Moderate
  moderate(iconPath: AppAssets.emojiNeutral),

  /// Severe
  severe(iconPath: AppAssets.emojiSad),

  /// Very severe / almost constant
  verySevere(iconPath: AppAssets.emojiDepressed);

  /// SVG asset path for this state's emoji
  final String iconPath;

  const ScreeningState({ required this.iconPath});

  /// Retrieves the enum from its index (0-based) or defaults to `none` if out of range.
  static ScreeningState fromIndex(int index) {
    return values.asMap()[index] ?? none;
  }
}