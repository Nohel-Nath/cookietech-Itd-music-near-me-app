/// Response model for a single test
class TestResponse {
  final String testId;
  final String testName;
  final String testSlug;
  final String testDescription;
  final String testType;
  final String status;
  final String assignedReason;
  final DateTime assignedAt;
  final DateTime? completedAt;
  final String assignedByDoctor;

  TestResponse({
    required this.testId,
    required this.testName,
    required this.testSlug,
    required this.testDescription,
    required this.testType,
    required this.status,
    required this.assignedReason,
    required this.assignedAt,
    this.completedAt,
    required this.assignedByDoctor,
  });

  factory TestResponse.fromJson(Map<String, dynamic> json) {
    return TestResponse(
      testId: json['test_id'] as String,
      testName: json['test_name'] as String,
      testSlug: json['test_slug'] as String,
      testDescription: json['test_description'] as String,
      testType: json['test_type'] as String,
      status: json['status'] as String,
      assignedReason: json['assigned_reason'] as String,
      assignedAt: DateTime.parse(json['assigned_at'] as String),
      completedAt: json['completed_at'] != null 
          ? DateTime.parse(json['completed_at'] as String)
          : null,
      assignedByDoctor: json['assigned_by_doctor'] as String,
    );
  }

  Map<String, dynamic> toJson() => {
    'test_id': testId,
    'test_name': testName,
    'test_slug': testSlug,
    'test_description': testDescription,
    'test_type': testType,
    'status': status,
    'assigned_reason': assignedReason,
    'assigned_at': assignedAt.toIso8601String(),
    if (completedAt != null) 'completed_at': completedAt!.toIso8601String(),
    'assigned_by_doctor': assignedByDoctor,
  };
}

/// Response model for list of tests
class MyTestsResponse {
  final String patientId;
  final String testTypeFilter;
  final int totalTests;
  final List<TestResponse> tests;

  MyTestsResponse({
    required this.patientId,
    required this.testTypeFilter,
    required this.totalTests,
    required this.tests,
  });

  factory MyTestsResponse.fromJson(Map<String, dynamic> json) {
    return MyTestsResponse(
      patientId: json['patient_id'] as String,
      testTypeFilter: json['test_type_filter'] as String,
      totalTests: json['total_tests'] as int,
      tests: (json['tests'] as List<dynamic>)
          .map((e) => TestResponse.fromJson(e as Map<String, dynamic>))
          .toList(),
    );
  }

  Map<String, dynamic> toJson() => {
    'patient_id': patientId,
    'test_type_filter': testTypeFilter,
    'total_tests': totalTests,
    'tests': tests.map((e) => e.toJson()).toList(),
  };
} 