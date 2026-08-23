import 'package:requra/features/subscription/domain/entities/user_subscription.dart';

class UserSubscriptionModel extends UserSubscription {
  const UserSubscriptionModel({
    required super.id,
    required super.userId,
    required super.plan,
    required super.status,
    super.currentPeriodEnd,
  });

  factory UserSubscriptionModel.fromJson(Map<String, dynamic> json) {
    return UserSubscriptionModel(
      id: (json['id'] ?? '').toString().trim(),
      userId: (json['userId'] ?? '').toString().trim(),
      plan: (json['plan'] ?? 'None').toString().trim(),
      status: (json['status'] ?? 'inactive').toString().trim(),
      currentPeriodEnd: json['currentPeriodEnd'] != null
          ? DateTime.tryParse(json['currentPeriodEnd'].toString())
          : null,
    );
  }
}
