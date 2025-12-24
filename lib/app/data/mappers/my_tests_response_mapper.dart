
import 'package:music_near_me/app/data/datasource/remote/model/response/my_tests_response.dart';
import 'package:music_near_me/app/domain/model/test.dart';



/// Mapper for converting MyTestsResponse to List<Test>
class MyTestsResponseMapper {
  /// Converts MyTestsResponse to List<Test>
  List<Test> toDomain(MyTestsResponse response) {
    return response.tests.map((test) => Test(
      testId: test.testId,
      testName: test.testName,
      testSlug: test.testSlug,
      testDescription: test.testDescription,
      testType: test.testType,
      status: test.status,
    )).toList();
  }
} 