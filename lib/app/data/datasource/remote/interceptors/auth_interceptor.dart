// auth_interceptor.dartimport 'dart:async';
import 'dart:async';
import 'dart:io';
import 'package:dio/dio.dart';
import 'package:music_near_me/app/data/datasource/remote/end_points.dart';
import 'package:music_near_me/app/utlis/log.dart';
import 'package:dio/dio.dart';
import '../../../session_service/session_service.dart';
import '../token_refresher.dart';

/// A Dio interceptor that handles authentication, token refresh, and request queuing.
class AuthInterceptor extends InterceptorsWrapper {
  final Dio _dio;
  final SessionService _sessionService;
  final TokenRefresher _refresher;
  
  /// Endpoints or path suffixes that should NOT trigger token refresh on 401
  final Set<String> _refreshExclusionPaths;

  /// Header/extra key to explicitly skip refresh for a specific request
  static const String _skipRefreshKey = 'X-Skip-Auth-Refresh';

  /// Default endpoints that should not attempt token refresh on 401
  static Set<String> get _defaultRefreshExclusionPaths => {
        ApiRoutes.auth.login,
        ApiRoutes.auth.register,
        ApiRoutes.auth.forgotPassword,
        ApiRoutes.auth.resetPassword,
        ApiRoutes.auth.resendOtp,
        ApiRoutes.auth.verifyOtp,
        ApiRoutes.auth.googleLogin,
        ApiRoutes.auth.appleLogin,
        ApiRoutes.auth.refresh,
      };

  /// Queue for failed requests awaiting token refresh
  final List<_QueueItem> _requestQueue = [];

  /// Completer for token refresh operation
  Completer<void>? _refreshCompleter;

  /// Timestamp of last token refresh
  DateTime? _lastTokenRefresh;

  /// Maximum number of retry attempts per request
  static const _maxRetryAttempts = 3;

  /// Maximum queue size to prevent memory issues
  static const _maxQueueSize = 50;

  /// Minimum interval between token refreshes
  static const _minRefreshInterval = Duration(seconds: 5);

  /// Timeout for token refresh operation
  static const _refreshTimeout = Duration(seconds: 30);

  /// Timeout for retry attempts
  static const _retryTimeout = Duration(seconds: 10);

  /// Connection timeout
  static const _connectTimeout = Duration(seconds: 30);

  /// Send timeout
  static const _sendTimeout = Duration(seconds: 30);

  /// Receive timeout
  static const _receiveTimeout = Duration(seconds: 30);

  AuthInterceptor({
    required Dio dio,
    required SessionService sessionService,
    required TokenRefresher refresher,
    Set<String>? refreshExclusionPaths,
  }) : _dio = dio,
       _sessionService = sessionService,
       _refresher = refresher,
       _refreshExclusionPaths = {
         ..._defaultRefreshExclusionPaths,
         ...?refreshExclusionPaths,
       } {
    // Configure timeouts
    _dio.options.connectTimeout = _connectTimeout;
    _dio.options.sendTimeout = _sendTimeout;
    _dio.options.receiveTimeout = _receiveTimeout;

    // Configure validation
    _dio.options.validateStatus = (status) {
      return status != null && status >= 200 && status < 300;
    };
  }

  @override
  void onRequest(RequestOptions options, RequestInterceptorHandler handler) {
    final token = _sessionService.accessToken;
    if (token?.isNotEmpty == true) {
      options.headers['Authorization'] = 'Bearer $token';
      options.headers['accept'] = 'application/json';
      options.headers['X-Request-ID'] = _generateRequestId();
      Log.info('Request: Adding auth header for ${options.path}');
    }

    handler.next(options);
  }

  @override
  Future<void> onError(DioException err, ErrorInterceptorHandler handler) async {

    Log.error(err.toString());

    // Handle connection errors separately
    if (_isConnectionError(err)) {
      return handler.reject(_handleConnectionError(err));
    }

    // Only handle 401 errors
    if (err.response?.statusCode != 401) {
      return handler.next(err);
    }

    // Skip refresh for excluded endpoints or explicitly opted-out requests
    if (_isExcludedFromRefresh(err.requestOptions)) {
      Log.info('Skipping token refresh for: ${err.requestOptions.path}');
      return handler.reject(err);
    }

    // Check if request was already retried too many times
    final retryCount = _getRetryCount(err.requestOptions);
    if (retryCount >= _maxRetryAttempts) {
      Log.error('Max retry attempts reached for ${err.requestOptions.path}');
      return handler.reject(_createMaxRetriesError(err.requestOptions));
    }

    try {
      final response = await _handleTokenRefresh(err.requestOptions, handler);
      return handler.resolve(response);
    } catch (e) {
      Log.error('Token refresh failed: $e');
      return handler.reject(_wrapError(e, err.requestOptions));
    }
  }

  Future<Response<dynamic>>  _handleTokenRefresh(
    RequestOptions failedRequest,
    ErrorInterceptorHandler handler,
  ) async {
    // Prevent queue overflow
    if (_requestQueue.length >= _maxQueueSize) {
      throw StateError('Request queue overflow');
    }

    // Check if we can reuse existing token
    if (_canReuseExistingToken) {
      return _retryRequest(failedRequest);
    }

    final queueItem = _QueueItem(
      options: _cloneRequestOptions(failedRequest),
      handler: handler,
      retryCount: _getRetryCount(failedRequest) + 1,
      cancelToken: CancelToken(),
    );

    // Add to queue and get position for logging
    final queuePosition = _requestQueue.length;
    _requestQueue.add(queueItem);

    try {
      Log.info('Request queued at position $queuePosition: ${failedRequest.path}');
      await _refreshTokenIfNeeded();

      // Check if request was cancelled while waiting
      if (queueItem.cancelToken.isCancelled) {
        throw DioException(
          requestOptions: failedRequest,
          type: DioExceptionType.cancel,
          error: 'Request cancelled while waiting for token refresh',
        );
      }

      return await _retryRequest(
        queueItem.options,
        cancelToken: queueItem.cancelToken,
        retryCount: queueItem.retryCount,
      );
    } finally {
      _requestQueue.remove(queueItem);
    }
  }

  Future<void> _refreshTokenIfNeeded() async {
    // If refresh is already in progress, wait for it
    if (_refreshCompleter != null) {
      try {
        await _refreshCompleter!.future.timeout(_refreshTimeout);
        return;
      } catch (e) {
        _refreshCompleter = null;
        throw _wrapError(e, RequestOptions(path: 'Token refresh'));
      }
    }

    // Start new refresh operation
    _refreshCompleter = Completer<void>();
    try {
      final refreshToken = _sessionService.refreshToken;
      final accessToken = _sessionService.accessToken;
      if (accessToken == null || accessToken.isEmpty) {
        throw StateError('No access token available $accessToken isEmpty ${accessToken?.isEmpty}');
      }
      if (refreshToken == null || refreshToken.isEmpty) {
        throw StateError('No refresh token available $refreshToken isEmpty ${refreshToken?.isEmpty}');
      }

      Log.info('Starting token refresh...');


      final refreshResponse = await _refresher
          .refresh(refreshToken,_sessionService.email,_sessionService.provider)
          .timeout(_refreshTimeout);

      await _sessionService.updateAccessToken(refreshResponse.accessToken);
      _lastTokenRefresh = DateTime.now();

      Log.info('Token refresh successful');
      _refreshCompleter!.complete();
    } catch (e) {
      _refreshCompleter!.completeError(e);
      throw e;
    } finally {
      _refreshCompleter = null;
    }
  }

  Future<Response<dynamic>> _retryRequest(
    RequestOptions request, {
    CancelToken? cancelToken,
    int retryCount = 0,
  }) async {
    final token = _sessionService.accessToken;
    if (token == null || token.isEmpty) {
      throw StateError('No access token available');
    }

    final opts = _cloneRequestOptions(request);
    opts.headers['Authorization'] = 'Bearer $token';
    opts.headers['X-Retry-Count'] = retryCount.toString();
    opts.headers['X-Request-ID'] = _generateRequestId();

    Log.info('Retrying request (attempt $retryCount): ${opts.path}');

    try {
      // Create a new Dio instance for the retry to avoid interceptor loop
      final retryDio = Dio()
        ..options = _dio.options.copyWith(
          validateStatus: (status) => status != null && status >= 200 && status < 300,
        );

      return await retryDio
          .fetch(opts)
          .timeout(_retryTimeout, onTimeout: () {
            throw TimeoutException('Request timeout during retry');
          });
    } on DioException catch (e) {
      if (_isConnectionError(e)) {
        throw _handleConnectionError(e);
      }
      throw e;
    } catch (e) {
      throw _wrapError(e, request);
    }
  }

  bool get _canReuseExistingToken {
    return _lastTokenRefresh != null &&
           DateTime.now().difference(_lastTokenRefresh!) < _minRefreshInterval &&
           _sessionService.accessToken?.isNotEmpty == true;
  }

  int _getRetryCount(RequestOptions request) {
    return int.tryParse(request.headers['X-Retry-Count']?.toString() ?? '0') ?? 0;
  }

  bool _isExcludedFromRefresh(RequestOptions requestOptions) {
    // Explicit per-request opt-out via extra or header
    final dynamic extraSkip = requestOptions.extra[_skipRefreshKey];
    final dynamic headerSkip = requestOptions.headers[_skipRefreshKey];
    if (extraSkip == true || '$headerSkip' == 'true') {
      return true;
    }

    // Never refresh against the refresh endpoint itself
    if (requestOptions.path == ApiRoutes.auth.refresh) {
      return true;
    }

    final String path = requestOptions.path;
    // Check if the current request path matches any excluded path suffix
    for (final String excluded in _refreshExclusionPaths) {
      if (path == excluded || path.endsWith(excluded) || path.contains(excluded)) {
        return true;
      }
    }
    return false;
  }

  String _generateRequestId() {
    return DateTime.now().microsecondsSinceEpoch.toString();
  }

  bool _isConnectionError(DioException error) {
    return error.type == DioExceptionType.connectionError ||
           error.error is SocketException;
  }

  DioException _handleConnectionError(DioException error) {
    final message = error.error is SocketException
        ? 'Network connection error'
        : 'Connection failed';

    return DioException(
      requestOptions: error.requestOptions,
      error: message,
      type: DioExceptionType.connectionError,
    );
  }

  RequestOptions _cloneRequestOptions(RequestOptions original) {
    return RequestOptions(
      path: original.path,
      method: original.method,
      headers: Map<String, dynamic>.from(original.headers),
      queryParameters: Map<String, dynamic>.from(original.queryParameters),
      data: original.data,
      baseUrl: original.baseUrl,
      connectTimeout: original.connectTimeout,
      receiveTimeout: original.receiveTimeout,
      sendTimeout: original.sendTimeout,
      responseType: original.responseType,
      contentType: original.contentType,
      validateStatus: original.validateStatus,
      receiveDataWhenStatusError: original.receiveDataWhenStatusError,
      followRedirects: original.followRedirects,
      maxRedirects: original.maxRedirects,
      persistentConnection: original.persistentConnection,
      requestEncoder: original.requestEncoder,
      responseDecoder: original.responseDecoder,
      listFormat: original.listFormat,
    );
  }

  DioException _createMaxRetriesError(RequestOptions request) {
    return DioException(
      requestOptions: request,
      error: 'Max retry attempts reached',
      type: DioExceptionType.unknown,
    );
  }

  DioException _wrapError(Object error, RequestOptions request) {
    if (error is DioException) return error;

    return DioException(
      requestOptions: request,
      error: error.toString(),
      type: DioExceptionType.unknown,
    );
  }

  /// Cleanup method to be called when the interceptor is no longer needed
  void dispose() {
    // Cancel all pending requests
    for (final item in _requestQueue) {
      item.cancelToken.cancel('Interceptor disposed');
    }
    _requestQueue.clear();
    _refreshCompleter = null;
  }
}

/// Represents a queued request with its metadata
class _QueueItem {
  final RequestOptions options;
  final ErrorInterceptorHandler handler;
  final int retryCount;
  final CancelToken cancelToken;

  _QueueItem({
    required this.options,
    required this.handler,
    required this.retryCount,
    required this.cancelToken,
  });
}

