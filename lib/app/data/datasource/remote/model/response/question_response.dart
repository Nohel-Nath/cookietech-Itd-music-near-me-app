/// Option model used by Question
class OptionResponse {
  final String? value;
  final String? label;
  final int? score;
  final String? color;
  final bool? isTextArea;

  OptionResponse({
    required this.value,
    required this.label,
    required this.score,
    required this.color,
    required this.isTextArea,
  });

  factory OptionResponse.fromJson(Map<String, dynamic> json) {
    return OptionResponse(
      value: json['value'] as String?,
      label: json['label'] as String?,
      score: json['score'] as int?,
      color: json['color'] as String?,
      isTextArea: json['is_textArea'] as bool?,
    );
  }

  Map<String, dynamic> toJson() => {
    'value': value,
    'label': label,
    'score': score,
    'color': color,
    'is_textArea': isTextArea,
  };
}

/// Question model (standalone)
class QuestionResponse {
  final String? id;
  final String? questionText;
  final String? questionDescription;
  final String? questionType;
  final List<OptionResponse>? options;
  final bool? isActive;
  final bool? isRequired;
  final DateTime? createdAt;
  final DateTime? updatedAt;

  QuestionResponse({
    required this.id,
    required this.questionText,
    required this.questionDescription,
    required this.questionType,
    required this.options,
    required this.isActive,
    required this.isRequired,
    required this.createdAt,
    required this.updatedAt,
  });

  factory QuestionResponse.fromJson(Map<String, dynamic> json) {
    return QuestionResponse(
      id: json['id'] as String?,
      questionText: json['question_text'] as String?,
      questionDescription: json['question_description'] as String?,
      questionType: json['question_type'] as String?,
      options: (json['options'] as List<dynamic>?)
          ?.map((e) => OptionResponse.fromJson(e as Map<String, dynamic>))
          .toList(),
      isActive: json['is_active'] as bool?,
      isRequired: json['is_required'] as bool?,
      createdAt: DateTime.parse(json['created_at'] as String),
      updatedAt: DateTime.parse(json['updated_at'] as String),
    );
  }

  Map<String, dynamic> toJson() => {
    'id': id,
    'question_text': questionText,
    'question_type': questionType,
    'options': options?.map((e) => e.toJson()).toList(),
    'is_active': isActive,
    'is_required': isRequired,
    'created_at': createdAt?.toIso8601String(),
    'updated_at': updatedAt?.toIso8601String(),
  };
}