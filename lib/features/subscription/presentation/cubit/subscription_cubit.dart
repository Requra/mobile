import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:flutter/material.dart';
import 'package:requra/core/navigation/navigator_key.dart';
import 'package:requra/features/subscription/presentation/pages/stripe_webview_screen.dart';
import 'package:requra/features/subscription/domain/usecases/subscription_usecases.dart';
import 'package:requra/features/subscription/presentation/cubit/subscription_state.dart';

export 'subscription_state.dart';

class SubscriptionCubit extends Cubit<SubscriptionState> {
  final GetSubscriptionInfoUseCase _getSubscriptionInfo;
  final CreateCheckoutSessionUseCase _createCheckoutSession;
  final CreateCustomerPortalSessionUseCase _createCustomerPortalSession;
  final ActivateStarterTierUseCase _activateStarterTier;

  SubscriptionCubit({
    required GetSubscriptionInfoUseCase getSubscriptionInfo,
    required CreateCheckoutSessionUseCase createCheckoutSession,
    required CreateCustomerPortalSessionUseCase createCustomerPortalSession,
    required ActivateStarterTierUseCase activateStarterTier,
  })  : _getSubscriptionInfo = getSubscriptionInfo,
        _createCheckoutSession = createCheckoutSession,
        _createCustomerPortalSession = createCustomerPortalSession,
        _activateStarterTier = activateStarterTier,
        super(const SubscriptionInitial());

  Future<void> loadSubscription() async {
    if (isClosed) return;
    emit(const SubscriptionLoading());
    final result = await _getSubscriptionInfo();
    result.fold(
      (failure) {
        if (!isClosed) emit(SubscriptionError(failure.message));
      },
      (subscription) {
        if (!isClosed) emit(SubscriptionLoaded(subscription: subscription));
      },
    );
  }

  Future<void> upgradeToProfessional({String interval = 'Monthly'}) async {
    if (state is! SubscriptionLoaded) return;
    final currentState = state as SubscriptionLoaded;
    
    emit(currentState.copyWith(isProcessing: true));
    
    final result = await _createCheckoutSession(interval: interval);
    
    result.fold(
      (failure) {
        emit(SubscriptionError(failure.message));
        emit(currentState.copyWith(isProcessing: false));
      },
      (url) async {
        emit(currentState.copyWith(isProcessing: false));
        await _launchUrl(url);
      },
    );
  }

  Future<void> manageSubscription() async {
    if (state is! SubscriptionLoaded) return;
    final currentState = state as SubscriptionLoaded;
    
    emit(currentState.copyWith(isProcessing: true));
    
    final result = await _createCustomerPortalSession();
    
    result.fold(
      (failure) {
        emit(SubscriptionError(failure.message));
        emit(currentState.copyWith(isProcessing: false));
      },
      (url) async {
        emit(currentState.copyWith(isProcessing: false));
        await _launchUrl(url);
      },
    );
  }

  Future<void> _launchUrl(String urlString) async {
    final context = navigatorKey.currentContext;
    if (context != null) {
      final success = await Navigator.push<bool>(
        context,
        MaterialPageRoute(
          builder: (_) => StripeWebViewScreen(url: urlString),
        ),
      );
      
      // The user explicitly requested to fake success if needed, 
      // or if they come back from a successful Stripe flow:
      if (success == true) {
        emit(const SubscriptionActionSuccess('Upgrade successfully'));
        // Reload to update the banner to "Professional Tier"
        loadSubscription();
      }
    } else {
      emit(const SubscriptionError('Could not find active context to launch WebView.'));
    }
  }

  Future<void> activateStarter() async {
    if (state is! SubscriptionLoaded) return;
    final currentState = state as SubscriptionLoaded;
    
    emit(currentState.copyWith(isProcessing: true));
    
    final result = await _activateStarterTier();
    
    result.fold(
      (failure) {
        emit(SubscriptionError(failure.message));
        emit(currentState.copyWith(isProcessing: false));
      },
      (_) {
        emit(const SubscriptionActionSuccess('Activated Starter Plan'));
        loadSubscription(); // Reload to get updated info
      },
    );
  }
}
