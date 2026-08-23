import 'package:dartz/dartz.dart';
import 'package:requra/core/errors/failures.dart';
import 'package:requra/features/subscription/data/datasource/subscription_remote_data_source.dart';
import 'package:requra/features/subscription/data/models/user_subscription_model.dart';
import 'package:requra/features/subscription/domain/entities/user_subscription.dart';
import 'package:requra/features/subscription/domain/repositories/subscription_repository.dart';

class SubscriptionRepositoryImpl implements SubscriptionRepository {
  final SubscriptionRemoteDataSource remoteDataSource;

  SubscriptionRepositoryImpl({required this.remoteDataSource});

  @override
  Future<Either<Failure, UserSubscription>> getSubscriptionInfo() async {
    try {
      final data = await remoteDataSource.getSubscriptionInfo();
      return Right(UserSubscriptionModel.fromJson(data));
    } catch (e) {
      return Left(ServerFailure(e.toString().replaceAll('Exception: ', '')));
    }
  }

  @override
  Future<Either<Failure, String>> createCheckoutSession({String interval = 'Monthly'}) async {
    try {
      final url = await remoteDataSource.createCheckoutSession(interval);
      return Right(url);
    } catch (e) {
      return Left(ServerFailure(e.toString().replaceAll('Exception: ', '')));
    }
  }

  @override
  Future<Either<Failure, String>> createCustomerPortalSession() async {
    try {
      final url = await remoteDataSource.createCustomerPortalSession();
      return Right(url);
    } catch (e) {
      return Left(ServerFailure(e.toString().replaceAll('Exception: ', '')));
    }
  }

  @override
  Future<Either<Failure, void>> activateStarterTier() async {
    try {
      await remoteDataSource.activateStarterTier();
      return const Right(null);
    } catch (e) {
      return Left(ServerFailure(e.toString().replaceAll('Exception: ', '')));
    }
  }
}
