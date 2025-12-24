class FaqResponse {
  final FaqData data;
  final int totalFaqs;
  final int totalCategories;

  const FaqResponse({
    required this.data,
    required this.totalFaqs,
    required this.totalCategories,
  });

  factory FaqResponse.fromJson(dynamic json) {
    return FaqResponse(
      data: FaqData.fromJson(json['data'] ?? <String, dynamic>{}),
      totalFaqs: json['total_faqs'] as int? ?? 0,
      totalCategories: json['total_categories'] as int? ?? 0,
    );
  }
}

class FaqData {
  final FaqCategory all;
  final FaqCategory services;
  final FaqCategory general;
  final FaqCategory account;

  const FaqData({
    required this.all,
    required this.services,
    required this.general,
    required this.account,
  });

  factory FaqData.fromJson(dynamic json) {
    return FaqData(
      all: FaqCategory.fromJson(json['all'] ?? <String, dynamic>{}),
      services: FaqCategory.fromJson(json['services'] ?? <String, dynamic>{}),
      general: FaqCategory.fromJson(json['general'] ?? <String, dynamic>{}),
      account: FaqCategory.fromJson(json['account'] ?? <String, dynamic>{}),
    );
  }
}

class FaqCategory {
  final CategoryInfo category;
  final List<FaqItem> faqs;

  const FaqCategory({
    required this.category,
    required this.faqs,
  });

  factory FaqCategory.fromJson(dynamic json) {
    return FaqCategory(
      category: CategoryInfo.fromJson(json['category'] ?? <String, dynamic>{}),
      faqs: (json['faqs'] as List<dynamic>?)
          ?.map((faq) => FaqItem.fromJson(faq))
          .toList() ?? [],
    );
  }
}

class CategoryInfo {
  final String id;
  final String name;
  final int order;

  const CategoryInfo({
    required this.id,
    required this.name,
    required this.order,
  });

  factory CategoryInfo.fromJson(dynamic json) {
    return CategoryInfo(
      id: json['id'] as String? ?? '',
      name: json['name'] as String? ?? '',
      order: json['order'] as int? ?? 0,
    );
  }
}

class FaqItem {
  final String id;
  final String question;
  final String answer;
  final List<String> categories;
  final int order;

  const FaqItem({
    required this.id,
    required this.question,
    required this.answer,
    required this.categories,
    required this.order,
  });

  factory FaqItem.fromJson(dynamic json) {
    return FaqItem(
      id: json['id'] as String? ?? '',
      question: json['question'] as String? ?? '',
      answer: json['answer'] as String? ?? '',
      categories: (json['categories'] as List<dynamic>?)
          ?.map((category) => category as String)
          .toList() ?? [],
      order: json['order'] as int? ?? 0,
    );
  }
}
