import '../network/api_client.dart';
import 'api_endpoints.dart';

class NotificationApiService {
  final ApiClient _apiClient;

  NotificationApiService({ApiClient? apiClient}) : _apiClient = apiClient ?? ApiClient();

  Future<List<Map<String, dynamic>>> getNotifications() async {
    final response = await _apiClient.get(ApiEndpoints.notifications);
    return List<Map<String, dynamic>>.from(response as List);
  }

  Future<void> markAsRead(String notificationId) async {
    final path = ApiEndpoints.markNotificationRead.replaceAll('{id}', notificationId);
    await _apiClient.post(path);
  }
}
