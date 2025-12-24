import 'package:dio/dio.dart';
import '../../../../core/exceptions/network_exception.dart';

typedef JsonParser<T> = T Function(dynamic json);

abstract class NetworkClient {
  Future<T> get<T>(
      String path, {
        Map<String, dynamic>? queryParameters,
        Options? options,
        required JsonParser<T> parser,
      });

  Future<T> post<T>(
      String path, {
        dynamic data,
        Map<String, dynamic>? queryParameters,
        Options? options,
        required JsonParser<T> parser,
      });

  Future<T> put<T>(
      String path, {
        dynamic data,
        Map<String, dynamic>? queryParameters,
        Options? options,
        required JsonParser<T> parser,
      });

  Future<T> patch<T>(
      String path, {
        dynamic data,
        Map<String, dynamic>? queryParameters,
        Options? options,
        required JsonParser<T> parser,
      });

  Future<T> delete<T>(
      String path, {
        dynamic data,
        Map<String, dynamic>? queryParameters,
        Options? options,
        required JsonParser<T> parser,
      });

  /// Download binary data (like PDF files)
  Future<List<int>> downloadFile(
      String path, {
        Map<String, dynamic>? queryParameters,
        Options? options,
      });
}

class DioClient implements NetworkClient {
  final Dio dio;

  DioClient({
    required String baseUrl,
    Duration? connectTimeout =  const Duration(seconds: 10),
    Duration? receiveTimeout = const Duration(seconds: 10),
    Duration? sendTimeout = const Duration(seconds: 10),
    required List<Interceptor> Function(Dio) interceptors,
  }) : dio = Dio(BaseOptions(
    baseUrl: baseUrl,
    connectTimeout: connectTimeout,
    receiveTimeout: receiveTimeout,
    sendTimeout: sendTimeout,
    contentType: 'application/json',
    responseType: ResponseType.json,
  )) {

    dio.interceptors.addAll(
      interceptors(dio)
    );

  }

  T _handleResponse<T>(
      Response<dynamic> response,
      JsonParser<T> parser,
      ) {
    if (response.data == null) {
      throw NetworkException(
        message: 'Response data is null',
        type: NetworkErrorType.unknown,
        requestUrl: response.requestOptions.uri,
      );
    }
    return parser(response.data!);
  }

  /// Executes the given [apiCall] with unified error handling.
  Future<T> _performRequest<T>(
      Future<Response<dynamic>> Function() apiCall,
      JsonParser<T> parser,
      ) async {
    try {
      final response = await apiCall();
      return _handleResponse(response, parser);
    } on DioException catch (err) {
      throw NetworkException.fromDioException(err);
    }
  }

  @override
  Future<T> get<T>(
      String path, {
        Map<String, dynamic>? queryParameters,
        Options? options,
        required JsonParser<T> parser,
      }) {
    return _performRequest(
          () => dio.get<dynamic>(
        path,
        queryParameters: queryParameters,
        options: options?.copyWith(responseType: ResponseType.json)
            ?? Options(responseType: ResponseType.json),
      ),
      parser,
    );
  }

  @override
  Future<T> post<T>(
      String path, {
        dynamic data,
        Map<String, dynamic>? queryParameters,
        Options? options,
        required JsonParser<T> parser,
      }) {
    return _performRequest(
          () => dio.post<dynamic>(
        path,
        data: data,
        queryParameters: queryParameters,
        options: options?.copyWith(responseType: ResponseType.json)
            ?? Options(responseType: ResponseType.json),
      ),
      parser,
    );
  }

  @override
  Future<T> put<T>(
      String path, {
        dynamic data,
        Map<String, dynamic>? queryParameters,
        Options? options,
        required JsonParser<T> parser,
      }) {
    return _performRequest(
          () => dio.put<dynamic>(
        path,
        data: data,
        queryParameters: queryParameters,
        options: options?.copyWith(responseType: ResponseType.json)
            ?? Options(responseType: ResponseType.json),
      ),
      parser,
    );
  }

  @override
  Future<T> patch<T>(
      String path, {
        dynamic data,
        Map<String, dynamic>? queryParameters,
        Options? options,
        required JsonParser<T> parser,
      }) {
    return _performRequest(
          () => dio.patch<dynamic>(
        path,
        data: data,
        queryParameters: queryParameters,
        options: options?.copyWith(responseType: ResponseType.json)
            ?? Options(responseType: ResponseType.json),
      ),
      parser,
    );
  }

  @override
  Future<T> delete<T>(
      String path, {
        dynamic data,
        Map<String, dynamic>? queryParameters,
        Options? options,
        required JsonParser<T> parser,
      }) {
    return _performRequest(
          () => dio.delete<dynamic>(
        path,
        data: data,
        queryParameters: queryParameters,
        options: options?.copyWith(responseType: ResponseType.json)
            ?? Options(responseType: ResponseType.json),
      ),
      parser,
    );
  }

  @override
  Future<List<int>> downloadFile(
      String path, {
        Map<String, dynamic>? queryParameters,
        Options? options,
      }) async {
    try {
      final response = await dio.get<List<int>>(
        path,
        queryParameters: queryParameters,
        options: options?.copyWith(responseType: ResponseType.bytes)
            ?? Options(responseType: ResponseType.bytes),
      );
      
      if (response.data == null) {
        throw NetworkException(
          message: 'Downloaded file is empty',
          type: NetworkErrorType.unknown,
          requestUrl: response.requestOptions.uri,
        );
      }
      
      return response.data!;
    } on DioException catch (err) {
      throw NetworkException.fromDioException(err);
    }
  }
}
