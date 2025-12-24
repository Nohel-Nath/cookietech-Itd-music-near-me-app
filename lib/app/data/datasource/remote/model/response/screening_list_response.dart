class ScreeningListResponse {
  final String message;
  final String patientId;
  final int answersProcessed;
  final List<String> subcategoriesWithPositiveAnswers;
  final List<TestCreated> testsCreated;
  final bool prescreeningCompleted;

  ScreeningListResponse({
    required this.message,
    required this.patientId,
    required this.answersProcessed,
    required this.subcategoriesWithPositiveAnswers,
    required this.testsCreated,
    required this.prescreeningCompleted,
  });

  factory ScreeningListResponse.fromJson(Map<String, dynamic> json) {
    return ScreeningListResponse(
      message: json['message'] as String,
      patientId: json['patient_id'] as String,
      answersProcessed: json['answers_processed'] as int,
      subcategoriesWithPositiveAnswers: (json['subcategories_with_positive_answers'] as List)
          .map((e) => e as String)
          .toList(),
      testsCreated: (json['tests_created'] as List)
          .map((e) => TestCreated.fromJson(e as Map<String, dynamic>))
          .toList(),
      prescreeningCompleted: json['prescreening_completed'] as bool,
    );
  }

  Map<String, dynamic> toJson() {
    return {
      'message': message,
      'patient_id': patientId,
      'answers_processed': answersProcessed,
      'subcategories_with_positive_answers': subcategoriesWithPositiveAnswers,
      'tests_created': testsCreated.map((e) => e.toJson()).toList(),
      'prescreening_completed': prescreeningCompleted,
    };
  }
}

class TestCreated {
  final String testId;
  final String testName;
  final String testSlug;
  final String patientId;

  TestCreated({
    required this.testId,
    required this.testName,
    required this.testSlug,
    required this.patientId,
  });

  factory TestCreated.fromJson(Map<String, dynamic> json) {
    return TestCreated(
      testId: json['test_id'] as String,
      testName: json['test_name'] as String,
      testSlug: json['test_slug'] as String,
      patientId: json['patient_id'] as String,
    );
  }

  Map<String, dynamic> toJson() {
    return {
      'test_id': testId,
      'test_name': testName,
      'test_slug': testSlug,
      'patient_id': patientId,
    };
  }
}