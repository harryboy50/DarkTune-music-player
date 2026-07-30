import '../network/api_client.dart';
import 'api_endpoints.dart';
import '../../features/authentication/domain/models/user_entity.dart';

class UserApiService {
  final ApiClient _apiClient;

  UserApiService({ApiClient? apiClient}) : _apiClient = apiClient ?? ApiClient();

  Future<UserEntity> getUserProfile() async {
    final response = await _apiClient.get(ApiEndpoints.userProfile);
    return UserEntity.fromJson(response as Map<String, dynamic>);
  }

  Future<UserEntity> updateProfile(Map<String, dynamic> data) async {
    final response = await _apiClient.put(ApiEndpoints.updateProfile, data: data);
    return UserEntity.fromJson(response as Map<String, dynamic>);
  }

  Future<Map<String, dynamic>> getUserListeningStats() async {
    final response = await _apiClient.get(ApiEndpoints.userStats);
    return response as Map<String, dynamic>;
  }
}
