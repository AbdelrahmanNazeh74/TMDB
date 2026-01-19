import 'package:dio/dio.dart';
import '../secrets/api_config.dart';

class DioInterceptors extends Interceptor {
  @override
  void onRequest(RequestOptions options, RequestInterceptorHandler handler) {
    options.queryParameters.addAll({
      'api_key': ApiConfig.apiKey,
    });
    return super.onRequest(options, handler);
  }

  @override
  void onError(DioException err, ErrorInterceptorHandler handler) {
    // Handle global errors here if needed
    super.onError(err, handler);
  }
}
