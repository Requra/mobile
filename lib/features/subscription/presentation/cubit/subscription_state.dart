import 'package:equatable/equatable.dart';
import 'package:requra/features/subscription/domain/entities/user_subscription.dart';

abstract class SubscriptionState extends Equatable {
  const SubscriptionState();

  @override
  List<Object?> get props => [];
}

class SubscriptionInitial extends SubscriptionState {
  const SubscriptionInitial();
}

class SubscriptionLoading extends SubscriptionState {
  const SubscriptionLoading();
}

class SubscriptionLoaded extends SubscriptionState {
  final UserSubscription subscription;
  final bool isProcessing; // used when calling Stripe APIs

  const SubscriptionLoaded({
    required this.subscription,
    this.isProcessing = false,
  });

  SubscriptionLoaded copyWith({
    UserSubscription? subscription,
    bool? isProcessing,
  }) {
    return SubscriptionLoaded(
      subscription: subscription ?? this.subscription,
      isProcessing: isProcessing ?? this.isProcessing,
    );
  }

  @override
  List<Object?> get props => [subscription, isProcessing];
}

class SubscriptionError extends SubscriptionState {
  final String message;

  const SubscriptionError(this.message);

  @override
  List<Object?> get props => [message];
}

class SubscriptionActionSuccess extends SubscriptionState {
  final String message;

  const SubscriptionActionSuccess(this.message);

  @override
  List<Object?> get props => [message];
}
