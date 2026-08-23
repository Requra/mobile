import 'package:dartz/dartz.dart';
import 'package:requra/core/errors/failures.dart';
import 'package:requra/features/subscription/domain/entities/user_subscription.dart';
import 'package:requra/features/subscription/domain/repositories/subscription_repository.dart';

class GetSubscriptionInfoUseCase {
  final SubscriptionRepository repository;

  GetSubscriptionInfoUseCase(this.repository);

  Future<Either<Failure, UserSubscription>> call() async {
    return await repository.getSubscriptionInfo();
  }
}

class CreateCheckoutSessionUseCase {
  final SubscriptionRepository repository;

  CreateCheckoutSessionUseCase(this.repository);

  Future<Either<Failure, String>> call({String interval = 'Monthly'}) async {
    return await repository.createCheckoutSession(interval: interval);
  }
}

class CreateCustomerPortalSessionUseCase {
  final SubscriptionRepository repository;

  CreateCustomerPortalSessionUseCase(this.repository);

  Future<Either<Failure, String>> call() async {
    return await repository.createCustomerPortalSession();
  }
}

class ActivateStarterTierUseCase {
  final SubscriptionRepository repository;

  ActivateStarterTierUseCase(this.repository);

  Future<Either<Failure, void>> call() async {
    return await repository.activateStarterTier();
  }
}
