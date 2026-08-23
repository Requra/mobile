import 'package:dartz/dartz.dart';
import 'package:requra/core/errors/failures.dart';
import 'package:requra/features/subscription/domain/entities/user_subscription.dart';

abstract class SubscriptionRepository {
  Future<Either<Failure, UserSubscription>> getSubscriptionInfo();
  Future<Either<Failure, String>> createCheckoutSession({String interval = 'Monthly'});
  Future<Either<Failure, String>> createCustomerPortalSession();
  Future<Either<Failure, void>> activateStarterTier();
}
