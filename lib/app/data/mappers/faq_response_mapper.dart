
import 'package:music_near_me/app/data/datasource/remote/model/response/faq_response.dart';
import 'package:music_near_me/app/domain/model/faq.dart';



extension FaqItemMapper on FaqItem {
  Faq toDomain() {
    return Faq(
      id: id,
      question: question,
      answer: answer,
      categories: categories,
      order: order,
    );
  }
}

extension FaqCategoryMapper on FaqCategory {
  FaqCategoryData toDomain() {
    return FaqCategoryData(
      id: category.id,
      name: category.name,
      order: category.order,
      faqs: faqs.map((faq) => faq.toDomain()).toList(),
    );
  }
}

extension FaqResponseMapper on FaqResponse {
  HelpCenterFaqData toDomain() {
    return HelpCenterFaqData(
      all: data.all.toDomain(),
      services: data.services.toDomain(),
      general: data.general.toDomain(),
      account: data.account.toDomain(),
      totalFaqs: totalFaqs,
      totalCategories: totalCategories,
    );
  }
}
