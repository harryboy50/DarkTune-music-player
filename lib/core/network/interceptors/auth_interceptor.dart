import 'package:dio/dio.dart';

class AuthInterceptor extends Interceptor {
  String? _authToken;

  void setToken(String? token) {
    _authToken = token;
  }

  @override
  void onRequest(RequestOptions options, RequestInterceptorHandler handler) {
    if (_authToken != null && _authToken!.isNotEmpty) {
      options.headers['Authorization'] = 'Bearer $_authToken';
    }
    options.headers['Accept'] = 'application/json';
    options.headers['X-App-Platform'] = 'DarkTune-Flutter';
    handler.next(options);
  }
}
