import 'package:dio/dio.dart';
import 'dio_client.dart';
import 'network_error_handler.dart';

class ApiClient {
  final DioClient _dioClient;

  ApiClient({DioClient? dioClient}) : _dioClient = dioClient ?? DioClient();

  Future<dynamic> get(String path, {Map<String, dynamic>? queryParameters}) async {
    try {
      final response = await _dioClient.dio.get(path, queryParameters: queryParameters);
      return response.data;
    } on DioException catch (e) {
      throw NetworkErrorHandler.handleDioError(e);
    }
  }

  Future<dynamic> post(String path, {dynamic data, Map<String, dynamic>? queryParameters}) async {
    try {
      final response = await _dioClient.dio.post(path, data: data, queryParameters: queryParameters);
      return response.data;
    } on DioException catch (e) {
      throw NetworkErrorHandler.handleDioError(e);
    }
  }

  Future<dynamic> put(String path, {dynamic data}) async {
    try {
      final response = await _dioClient.dio.put(path, data: data);
      return response.data;
    } on DioException catch (e) {
      throw NetworkErrorHandler.handleDioError(e);
    }
  }

  Future<dynamic> delete(String path, {dynamic data}) async {
    try {
      final response = await _dioClient.dio.delete(path, data: data);
      return response.data;
    } on DioException catch (e) {
      throw NetworkErrorHandler.handleDioError(e);
    }
  }

  Future<dynamic> patch(String path, {dynamic data}) async {
    try {
      final response = await _dioClient.dio.patch(path, data: data);
      return response.data;
    } on DioException catch (e) {
      throw NetworkErrorHandler.handleDioError(e);
    }
  }
}
