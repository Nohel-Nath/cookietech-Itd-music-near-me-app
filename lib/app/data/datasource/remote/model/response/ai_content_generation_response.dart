import 'package:equatable/equatable.dart';

class AiContentGenerationResponse extends Equatable {
  final bool success;
  final String generationType;
  final AiContentData content;
  final String? providerUsed;
  final String? modelUsed;
  final int? tokensUsed;
  final double? costEstimate;
  final String? error;

  const AiContentGenerationResponse({
    required this.success,
    required this.generationType,
    required this.content,
    this.providerUsed,
    this.modelUsed,
    this.tokensUsed,
    this.costEstimate,
    this.error,
  });

  factory AiContentGenerationResponse.fromJson(Map<String, dynamic> json) {
    return AiContentGenerationResponse(
      success: json['success'] as bool,
      generationType: json['generation_type'] as String,
      content: AiContentData.fromJson(json['content'] as Map<String, dynamic>),
      providerUsed: json['provider_used'] as String?,
      modelUsed: json['model_used'] as String?,
      tokensUsed: json['tokens_used'] as int?,
      costEstimate: (json['cost_estimate'] as num?)?.toDouble(),
      error: json['error'] as String?,
    );
  }

  Map<String, dynamic> toJson() {
    return {
      'success': success,
      'generation_type': generationType,
      'content': content.toJson(),
      'provider_used': providerUsed,
      'model_used': modelUsed,
      'tokens_used': tokensUsed,
      'cost_estimate': costEstimate,
      'error': error,
    };
  }

  @override
  List<Object?> get props => [
        success,
        generationType,
        content,
        providerUsed,
        modelUsed,
        tokensUsed,
        costEstimate,
        error,
      ];
}

class AiContentData extends Equatable {
  final String title;
  final String description;
  final dynamic pricingSuggestions;
  final List<String> tags;
  final List<String> tips;

  const AiContentData({
    required this.title,
    required this.description,
    this.pricingSuggestions,
    required this.tags,
    required this.tips,
  });

  factory AiContentData.fromJson(Map<String, dynamic> json) {
    return AiContentData(
      title: json['title'] as String,
      description: json['description'] as String,
      pricingSuggestions: json['pricing_suggestions'],
      tags: (json['tags'] as List<dynamic>?)?.cast<String>() ?? [],
      tips: (json['tips'] as List<dynamic>?)?.cast<String>() ?? [],
    );
  }

  Map<String, dynamic> toJson() {
    return {
      'title': title,
      'description': description,
      'pricing_suggestions': pricingSuggestions,
      'tags': tags,
      'tips': tips,
    };
  }

  @override
  List<Object?> get props => [
        title,
        description,
        pricingSuggestions,
        tags,
        tips,
      ];
}
