import 'package:equatable/equatable.dart';

class UserSubscription extends Equatable {
  final String id;
  final String userId;
  final String plan;
  final String status;
  final DateTime? currentPeriodEnd;

  const UserSubscription({
    required this.id,
    required this.userId,
    required this.plan,
    required this.status,
    this.currentPeriodEnd,
  });

  bool get isPro => plan.toLowerCase() == 'professional' && status.toLowerCase() == 'active';

  @override
  List<Object?> get props => [id, userId, plan, status, currentPeriodEnd];
}
