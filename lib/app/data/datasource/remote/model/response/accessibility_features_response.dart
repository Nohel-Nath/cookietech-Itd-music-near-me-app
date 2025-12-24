class AccessibilityFeatureResponse {
  final String id;
  final String name;
  final String icon;

  AccessibilityFeatureResponse({
    required this.id,
    required this.name,
    required this.icon,
  });

  factory AccessibilityFeatureResponse.fromJson(Map<String, dynamic> json) {
    return AccessibilityFeatureResponse(
      id: json['id'] as String,
      name: json['name'] as String,
      icon: json['icon'] as String,
    );
  }

  Map<String, dynamic> toJson() => {
    'id': id,
    'name': name,
    'icon': icon,
  };
}

class AccessibilityFeaturesResponse {
  final List<AccessibilityFeatureResponse> accessibilityFeatures;

  AccessibilityFeaturesResponse({
    required this.accessibilityFeatures,
  });

  factory AccessibilityFeaturesResponse.fromJson(dynamic json) {
    final jsonList = json as List<dynamic>;
    return AccessibilityFeaturesResponse(
      accessibilityFeatures: jsonList
          .map((item) => AccessibilityFeatureResponse.fromJson(item as Map<String, dynamic>))
          .toList(),
    );
  }

  List<Map<String, dynamic>> toJson() {
    return accessibilityFeatures.map((feature) => feature.toJson()).toList();
  }
}
