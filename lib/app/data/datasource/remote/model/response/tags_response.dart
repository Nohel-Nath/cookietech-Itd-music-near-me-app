class TagResponse {
  final String id;
  final String name;

  TagResponse({
    required this.id,
    required this.name,
  });

  factory TagResponse.fromJson(Map<String, dynamic> json) {
    return TagResponse(
      id: json['id'] as String,
      name: json['name'] as String,
    );
  }

  Map<String, dynamic> toJson() => {
    'id': id,
    'name': name,
  };
}

class TagsResponse {
  final List<TagResponse> tags;

  TagsResponse({
    required this.tags,
  });

  factory TagsResponse.fromJson(dynamic json) {
    final jsonList = json as List<dynamic>;
    return TagsResponse(
      tags: jsonList
          .map((item) => TagResponse.fromJson(item as Map<String, dynamic>))
          .toList(),
    );
  }

  List<Map<String, dynamic>> toJson() {
    return tags.map((tag) => tag.toJson()).toList();
  }
}
