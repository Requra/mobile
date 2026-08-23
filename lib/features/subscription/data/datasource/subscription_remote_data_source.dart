import 'package:requra/core/api/api_client.dart';
import 'package:requra/core/network/api_constants.dart';

abstract class SubscriptionRemoteDataSource {
  Future<Map<String, dynamic>> getSubscriptionInfo();
  Future<String> createCheckoutSession(String interval);
  Future<String> createCustomerPortalSession();
  Future<void> activateStarterTier();
}

class SubscriptionRemoteDataSourceImpl implements SubscriptionRemoteDataSource {
  final ApiClient apiClient;

  SubscriptionRemoteDataSourceImpl({required this.apiClient});

  @override
  Future<Map<String, dynamic>> getSubscriptionInfo() async {
    final response = await apiClient.dio.get(ApiConstants.subscriptionMe);
    final data = response.data;
    if (data['isSuccess'] == true) {
      final responseData = data['data'];
      if (responseData is Map<String, dynamic>) {
        return responseData;
      } else if (responseData is String || responseData == null) {
        return {
          'id': '',
          'userId': '',
          'plan': 'None',
          'status': 'inactive',
        };
      }
    }
    throw Exception(data['message'] ?? 'Failed to get subscription info');
  }

  @override
  Future<String> createCheckoutSession(String interval) async {
    final response = await apiClient.dio.post(
      ApiConstants.checkoutSession,
      data: {'interval': interval},
    );
    final data = response.data;
    if (data['isSuccess'] == true && data['data'] != null) {
      final responseData = data['data'];
      if (responseData is String) {
        return responseData;
      } else if (responseData is Map<String, dynamic>) {
        final url = responseData['url'] ?? responseData['checkoutUrl'] ?? responseData['portalUrl'];
        if (url != null) {
          return url.toString();
        }
      }
    }
    throw Exception(data['message'] ?? 'Failed to create checkout session');
  }

  @override
  Future<String> createCustomerPortalSession() async {
    final response = await apiClient.dio.post(ApiConstants.customerPortal);
    final data = response.data;
    if (data['isSuccess'] == true && data['data'] != null) {
      final responseData = data['data'];
      if (responseData is String) {
        return responseData;
      } else if (responseData is Map<String, dynamic>) {
        final url = responseData['url'] ?? responseData['portalUrl'];
        if (url != null) {
          return url.toString();
        }
      }
    }
    throw Exception(data['message'] ?? 'Failed to create customer portal session');
  }

  @override
  Future<void> activateStarterTier() async {
    final response = await apiClient.dio.post(ApiConstants.activateStarter);
    final data = response.data;
    if (data['isSuccess'] != true) {
      throw Exception(data['message'] ?? 'Failed to activate starter tier');
    }
  }
}
