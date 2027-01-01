import 'dart:io';

import 'package:dio/dio.dart';
import 'package:dio/io.dart';
import 'package:zeina_seller/features/region/repository/region_repo.dart';
import 'package:zeina_seller/main.export.dart';
import 'package:zeina_seller/routes/routes.dart';

import 'retry_interceptor.dart';

export 'package:dio/dio.dart' show DioException;

class DioClient {
  DioClient({this.useEvent = true}) {
    _dio = Dio(_options)..httpClientAdapter = _adapter;

    _dio.interceptors.add(RetryInterceptor(_dio));
    _dio.interceptors.add(_interceptorsWrapper());

    _dio.interceptors.add(Logger.dioLogger());
  }

  /// One adapter for the whole app. Each caller makes its own [DioClient], and
  /// a new adapter each time meant a new secure connection for every request.
  static final _adapter = IOHttpClientAdapter(
    createHttpClient: () =>
        HttpClient()..idleTimeout = const Duration(seconds: 30),
  );

  final bool useEvent;

  late Dio _dio;
  final _ls = locate<LocalDB>();
  final _options = BaseOptions(
    baseUrl: Endpoints.api,
    connectTimeout: Endpoints.connectionTimeout,
    receiveTimeout: Endpoints.receiveTimeout,
    responseType: ResponseType.json,
    headers: {'Accept': 'application/json'},
  );

  Future<Map<String, String?>> header() async {
    final token = _ls.getString(PrefKeys.accessToken);
    final lang = locate<RegionRepo>().getLanguage();
    final cur = locate<RegionRepo>().getCurrency()?.uid;

    return {
      'Authorization': 'Bearer $token',
      'currency-uid': cur,
      'api-lang': lang,
    };
  }

  // Get:-----------------------------------------------------------------------
  Future<Response> get(
    String url, {
    Map<String, dynamic>? data,
    Map<String, dynamic>? queryParameters,
    Options? options,
    CancelToken? cancelToken,
    ProgressCallback? onReceiveProgress,
  }) async {
    try {
      final response = await _dio.get(
        url,
        data: data,
        queryParameters: queryParameters,
        options: options,
        cancelToken: cancelToken,
        onReceiveProgress: onReceiveProgress,
      );
      return response;
    } on DioException {
      rethrow;
    } catch (e) {
      rethrow;
    }
  }

  // Post:----------------------------------------------------------------------
  Future<Response> post(
    String url, {
    Map<String, dynamic>? data,
    Map<String, dynamic>? queryParameters,
    Options? options,
    CancelToken? cancelToken,
    ProgressCallback? onSendProgress,
    ProgressCallback? onReceiveProgress,
  }) async {
    try {
      final formData = data == null
          ? null
          : FormData.fromMap(data, ListFormat.multiCompatible);

      final Response response = await _dio.post(
        url,
        data: formData,
        queryParameters: queryParameters,
        options: options,
        cancelToken: cancelToken,
        onSendProgress: onSendProgress,
        onReceiveProgress: onReceiveProgress,
      );

      return response;
    } on DioException {
      rethrow;
    } catch (e) {
      rethrow;
    }
  }

  Future<Response> download(
    String url,
    String savePath, {
    void Function(int, int)? onReceiveProgress,
  }) async {
    try {
      final Response response = await _dio.get(
        url,
        onReceiveProgress: onReceiveProgress,
        options: Options(
          headers: {},
          responseType: ResponseType.bytes,
          followRedirects: false,
          validateStatus: (status) {
            return (status ?? 0) < 500;
          },
        ),
      );
      Logger(response.data, 'download');
      return response;
    } on DioException {
      rethrow;
    } catch (e) {
      rethrow;
    }
  }

  final _eventStreamer = locate<EventStreamer>();
  // Interceptors :----------------------------------------------------------------------
  _interceptorsWrapper() => InterceptorsWrapper(
        onRequest: (options, handler) async {
          final headers = await header();
          options.headers.addAll(headers);
          return handler.next(options);
        },
        onResponse: (res, handler) async {
          final regionRepo = locate<RegionRepo>();
          await regionRepo.setFromResponse(res);

          final Map<String, dynamic> response = res.data ?? {};

          if (response.isNotEmpty && useEvent) {
            _eventStreamer.addEvent(Event('server_status', payload: response));
          }

          return handler.next(res);
        },
        onError: (error, handler) async {
          final response = error.response;
          final data = response?.data ?? {};

          // A server fault can answer with a web page instead of data.
          if (data is Map && data.isNotEmpty && response != null) {
            // Only a signed-in seller can be signed out. A refused login or
            // sign-up also says "not authenticated" and must stay on its page.
            final wasSignedIn =
                (_ls.getString(PrefKeys.accessToken) ?? '').isNotEmpty;
            final isUnAuth = wasSignedIn &&
                (data['is_seller_authenticate'] == false ||
                    '${data['message']}'
                        .toLowerCase()
                        .contains('unauthenticated'));

            if (isUnAuth) {
              if (Get.context != null) {
                RouteNames.login.goNamed(
                  Get.context!,
                  query: {'logout': 'true', 'msg': 'Unauthenticated'},
                );
              }
            }
            if (data['is_seller_authenticate'] != false && useEvent) {
              _eventStreamer.addEvent(Event('server_status', payload: {...data}));
            }
          }

          return handler.next(error);
        },
      );
}
