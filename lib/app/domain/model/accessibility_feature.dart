import 'package:music_near_me/app/domain/model/accessibility_feature_icon.dart';
import 'package:equatable/equatable.dart';

class AccessibilityFeature extends Equatable {
  final String id;
  final String name;
  final AccessibilityFeatureIcon icon;

  const AccessibilityFeature({
    required this.id,
    required this.name,
    required this.icon,
  });

  @override
  List<Object?> get props => [id, name, icon];

  @override
  String toString() {
    return 'AccessibilityFeature(id: $id, name: $name, icon: $icon)';
  }
}