/// Represents a test in the domain layer
class Test {
  final String testId;
  final String testName;
  final String testSlug;
  final String testDescription;
  final String testType;
  final String status;

  const Test({
    required this.testId,
    required this.testName,
    required this.testSlug,
    required this.testDescription,
    required this.testType,
    required this.status,
  });

  @override
  String toString() {
    return 'Test(testName: $testName, testSlug: $testSlug, testDescription: $testDescription, '
        'testType: $testType, status: $status)';
  }
} 