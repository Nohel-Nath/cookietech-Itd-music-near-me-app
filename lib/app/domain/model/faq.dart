class Faq {
  final String id;
  final String question;
  final String answer;
  final List<String> categories;
  final int order;

  const Faq({
    required this.id,
    required this.question,
    required this.answer,
    required this.categories,
    required this.order,
  });
}

class FaqCategoryData {
  final String id;
  final String name;
  final int order;
  final List<Faq> faqs;

  const FaqCategoryData({
    required this.id,
    required this.name,
    required this.order,
    required this.faqs,
  });
}

class HelpCenterFaqData {
  final FaqCategoryData all;
  final FaqCategoryData services;
  final FaqCategoryData general;
  final FaqCategoryData account;
  final int totalFaqs;
  final int totalCategories;

  const HelpCenterFaqData({
    required this.all,
    required this.services,
    required this.general,
    required this.account,
    required this.totalFaqs,
    required this.totalCategories,
  });
}
