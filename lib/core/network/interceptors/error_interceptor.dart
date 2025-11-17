import 'package:dio/dio.dart';
import '../../errors/exceptions.dart';

class ErrorInterceptor extends Interceptor {
  @override
  void onError(DioError err, ErrorInterceptorHandler handler) {
    if (err.response != null) {
      switch (err.response?.statusCode) {
        case 401:
          handler.reject(AuthenticationException('Unauthorized'));
          break;
        case 404:
          handler.reject(ServerException('Not found'));
          break;
        case 500:
          handler.reject(ServerException('Internal server error'));
          break;
        default:
          handler.reject(ServerException('Unexpected error: ${err.response?.statusCode}'));
      }
    } else {
      handler.reject(NetworkException(err.message));
    }
  }
}
