import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:requra/core/theme/color_manager.dart';
import 'package:requra/core/theme/font_manager.dart';
import 'package:requra/core/theme/style_manager.dart';
import 'package:requra/core/global_widgets/app_snackbar.dart';
import 'package:requra/features/subscription/presentation/cubit/subscription_cubit.dart';
import 'package:requra/features/subscription/presentation/pages/subscription_plans_screen.dart';

class PremiumBannerWidget extends StatelessWidget {
  const PremiumBannerWidget({super.key});

  @override
  Widget build(BuildContext context) {
    return BlocConsumer<SubscriptionCubit, SubscriptionState>(
      listener: (context, state) {
        if (state is SubscriptionError) {
          AppSnackbar.showError(context, state.message);
        } else if (state is SubscriptionActionSuccess) {
          AppSnackbar.showSuccess(context, state.message);
        }
      },
      builder: (context, state) {
        if (state is SubscriptionInitial || state is SubscriptionLoading) {
          return const SizedBox.shrink(); // or a shimmer if needed
        }

        if (state is SubscriptionLoaded) {
          final isPro = state.subscription.isPro;
          final isProcessing = state.isProcessing;

          return Container(
            margin: EdgeInsets.only(bottom: 16.h),
            padding: EdgeInsets.all(16.w),
            decoration: BoxDecoration(
              gradient: const LinearGradient(
                colors: [AppColors.primary, AppColors.darkPrimary],
                begin: Alignment.topLeft,
                end: Alignment.bottomRight,
              ),
              borderRadius: BorderRadius.circular(16.r),
              boxShadow: [
                BoxShadow(
                  color: AppColors.primary.withValues(alpha: 0.3),
                  blurRadius: 8,
                  offset: const Offset(0, 4),
                ),
              ],
            ),
            child: Row(
              children: [
                Container(
                  padding: EdgeInsets.all(10.w),
                  decoration: BoxDecoration(
                    color: Colors.white.withValues(alpha: 0.2),
                    shape: BoxShape.circle,
                  ),
                  child: Icon(
                    isPro ? Icons.star_rounded : Icons.workspace_premium_rounded,
                    color: Colors.white,
                    size: 28.sp,
                  ),
                ),
                SizedBox(width: 14.w),
                Expanded(
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Text(
                        isPro ? 'Professional Tier' : 'Upgrade to Pro',
                        style: boldStyle(
                          fontSize: FontSize.font16,
                          color: Colors.white,
                        ),
                      ),
                      SizedBox(height: 4.h),
                      Text(
                        isPro
                            ? 'You have unlimited access'
                            : 'Unlock unlimited potential with Professional',
                        style: regularStyle(
                          fontSize: FontSize.font12,
                          color: Colors.white.withValues(alpha: 0.9),
                        ),
                      ),
                    ],
                  ),
                ),
                SizedBox(width: 10.w),
                ElevatedButton(
                  onPressed: isProcessing
                      ? null
                      : () {
                          if (isPro) {
                            context.read<SubscriptionCubit>().manageSubscription();
                          } else {
                            Navigator.push(
                              context,
                              MaterialPageRoute(
                                builder: (_) => BlocProvider.value(
                                  value: context.read<SubscriptionCubit>(),
                                  child: const SubscriptionPlansScreen(),
                                ),
                              ),
                            );
                          }
                        },
                  style: ElevatedButton.styleFrom(
                    backgroundColor: Colors.white,
                    foregroundColor: AppColors.primary,
                    shape: RoundedRectangleBorder(
                      borderRadius: BorderRadius.circular(20.r),
                    ),
                    elevation: 0,
                    padding: EdgeInsets.symmetric(horizontal: 16.w, vertical: 8.h),
                    minimumSize: Size.zero,
                    tapTargetSize: MaterialTapTargetSize.shrinkWrap,
                  ),
                  child: isProcessing
                      ? SizedBox(
                          width: 16.w,
                          height: 16.w,
                          child: const CircularProgressIndicator(
                            strokeWidth: 2,
                            color: AppColors.primary,
                          ),
                        )
                      : Text(
                          isPro ? 'Manage' : 'Upgrade',
                          style: boldStyle(
                            fontSize: FontSize.font12,
                            color: AppColors.primary,
                          ),
                        ),
                ),
              ],
            ),
          );
        }

        return const SizedBox.shrink();
      },
    );
  }
}
