  


import 'package:music_near_me/app/data/datasource/remote/base_datasource_impl.dart';
import 'package:music_near_me/app/data/datasource/remote/end_points.dart';
import 'package:music_near_me/app/data/datasource/remote/model/request/ai_content_generation_request.dart';
import 'package:music_near_me/app/data/datasource/remote/model/request/ai_generation_request.dart';
import 'package:music_near_me/app/data/datasource/remote/model/response/ai_content_generation_response.dart';
import 'package:music_near_me/app/data/datasource/remote/model/response/ai_generation_response.dart';




abstract class AiRemoteDatasource {
  Future<AiGenerationResponse> generateContent(AiGenerationRequest request);
  Future<AiContentGenerationResponse> generateListingContent(AiContentGenerationRequest request);
}

class AiRemoteDatasourceImpl extends BaseDatasourceImpl implements AiRemoteDatasource {
  @override
  Future<AiGenerationResponse> generateContent(AiGenerationRequest request) async {
    return await client.post<AiGenerationResponse>(
      ApiRoutes.ai.generate,
      data: request.toJson(),
      parser: (data) => AiGenerationResponse.fromJson(data as Map<String, dynamic>),
    );
  }

  @override
  Future<AiContentGenerationResponse> generateListingContent(AiContentGenerationRequest request) async {
    return await client.post<AiContentGenerationResponse>(
      ApiRoutes.ai.generate,
      data: request.toJson(),
      parser: (data) => AiContentGenerationResponse.fromJson(data as Map<String, dynamic>),
    );
  }
}
