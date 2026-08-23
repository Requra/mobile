import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:requra/core/theme/color_manager.dart';
import 'package:requra/core/theme/font_manager.dart';
import 'package:requra/core/theme/style_manager.dart';
import 'package:requra/core/global_widgets/app_snackbar.dart';
import 'package:requra/features/subscription/presentation/cubit/subscription_cubit.dart';

class SubscriptionPlansScreen extends StatefulWidget {
  const SubscriptionPlansScreen({super.key});

  @override
  State<SubscriptionPlansScreen> createState() => _SubscriptionPlansScreenState();
}

class _SubscriptionPlansScreenState extends State<SubscriptionPlansScreen> {
  bool _isAnnual = true;

  @override
  void initState() {
    super.initState();
  }

  @override
  void dispose() {
    super.dispose();
  }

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
        final isProcessing = state is SubscriptionLoaded && state.isProcessing;

        return Scaffold(
          backgroundColor: AppColors.backgroundHomeScreen,
          appBar: AppBar(
            backgroundColor: Colors.transparent,
            elevation: 0,
            iconTheme: const IconThemeData(color: AppColors.darkgrey),
          ),
          body: Stack(
            children: [
              SingleChildScrollView(
                physics: const BouncingScrollPhysics(),
                padding: EdgeInsets.symmetric(horizontal: 16.w, vertical: 10.h),
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.stretch,
                  children: [
                    SizedBox(height: 10.h),
                    Text(
                      'Choose the right plan\nfor your team',
                      textAlign: TextAlign.center,
                      style: boldStyle(
                        fontSize: FontSize.font24,
                        color: AppColors.darkgrey,
                      ),
                    ),
                    SizedBox(height: 30.h),
                    _buildToggle(),
                    SizedBox(height: 40.h),
                    LayoutBuilder(
                      builder: (context, constraints) {
                        if (constraints.maxWidth > 800) {
                          return Row(
                            crossAxisAlignment: CrossAxisAlignment.start,
                            mainAxisAlignment: MainAxisAlignment.center,
                            children: [
                              Expanded(child: _buildStarterCard(context)),
                              Expanded(child: _buildProfessionalCard(context)),
                              Expanded(child: _buildEnterpriseCard(context)),
                            ],
                          );
                        } else {
                          return Column(
                            children: [
                              _buildProfessionalCard(context),
                              SizedBox(height: 20.h),
                              _buildStarterCard(context),
                              SizedBox(height: 20.h),
                              _buildEnterpriseCard(context),
                            ],
                          );
                        }
                      },
                    ),
                    SizedBox(height: 40.h),
                  ],
                ),
              ),
              if (isProcessing)
                Container(
                  color: Colors.white.withValues(alpha: 0.6),
                  child: const Center(
                    child: CircularProgressIndicator(color: AppColors.primary),
                  ),
                ),
            ],
          ),
        );
      },
    );
  }

  Widget _buildToggle() {
    return Center(
      child: Container(
        height: 44.h,
        decoration: BoxDecoration(
          color: AppColors.IndicatorBG.withValues(alpha: 0.3),
          borderRadius: BorderRadius.circular(22.r),
        ),
        child: Row(
          mainAxisSize: MainAxisSize.min,
          children: [
            GestureDetector(
              onTap: () => setState(() => _isAnnual = false),
              child: AnimatedContainer(
                duration: const Duration(milliseconds: 200),
                padding: EdgeInsets.symmetric(horizontal: 24.w),
                alignment: Alignment.center,
                decoration: BoxDecoration(
                  color: !_isAnnual ? AppColors.white : Colors.transparent,
                  borderRadius: BorderRadius.circular(22.r),
                  boxShadow: !_isAnnual
                      ? [
                          BoxShadow(
                            color: Colors.black.withValues(alpha: 0.1),
                            blurRadius: 4,
                          )
                        ]
                      : null,
                ),
                child: Text(
                  'Monthly',
                  style: semiBoldStyle(
                    fontSize: FontSize.font14,
                    color: !_isAnnual ? AppColors.primary : AppColors.grey,
                  ),
                ),
              ),
            ),
            GestureDetector(
              onTap: () => setState(() => _isAnnual = true),
              child: AnimatedContainer(
                duration: const Duration(milliseconds: 200),
                padding: EdgeInsets.symmetric(horizontal: 16.w),
                alignment: Alignment.center,
                decoration: BoxDecoration(
                  color: _isAnnual ? AppColors.white : Colors.transparent,
                  borderRadius: BorderRadius.circular(22.r),
                  boxShadow: _isAnnual
                      ? [
                          BoxShadow(
                            color: Colors.black.withValues(alpha: 0.1),
                            blurRadius: 4,
                          )
                        ]
                      : null,
                ),
                child: Row(
                  children: [
                    Text(
                      'Annual',
                      style: semiBoldStyle(
                        fontSize: FontSize.font14,
                        color: _isAnnual ? AppColors.primary : AppColors.grey,
                      ),
                    ),
                    SizedBox(width: 8.w),
                    Container(
                      padding: EdgeInsets.symmetric(horizontal: 6.w, vertical: 4.h),
                      decoration: BoxDecoration(
                        color: AppColors.primary,
                        borderRadius: BorderRadius.circular(10.r),
                      ),
                      child: Text(
                        'SAVE 20%',
                        style: boldStyle(
                          fontSize: 10,
                          color: AppColors.white,
                        ),
                      ),
                    ),
                  ],
                ),
              ),
            ),
          ],
        ),
      ),
    );
  }

  Widget _buildStarterCard(BuildContext context) {
    return PricingCard(
      title: 'STARTER',
      price: '0',
      description: 'Perfect for freelance Business Analysts and small projects.',
      features: const [
        '5 projects per month',
        'FR/NFR classification',
        'Jira-ready CSV export',
        '3 stakeholder invites',
      ],
      disabledFeatures: const [
        'ClickUp delivery',
        'Extended stakeholder review',
      ],
      buttonText: 'Get Started Free',
      buttonSubtitle: 'No credit card required',
      isPopular: false,
      isDark: false,
      onTap: () {
        context.read<SubscriptionCubit>().activateStarter();
      },
    );
  }

  Widget _buildProfessionalCard(BuildContext context) {
    final price = _isAnnual ? '39' : '49';
    return PricingCard(
      title: 'PROFESSIONAL',
      price: price,
      description: 'For product teams shipping features regularly.',
      features: const [
        'Unlimited projects',
        'Full FR/NFR/US classification',
        'ClickUp delivery, Jira CSV & result JSON',
        'Project and meeting context',
        'Unlimited stakeholders',
        'AI-powered summaries, requirements, and stories',
      ],
      buttonText: 'Start 14-Day Free Trial',
      isPopular: true,
      isDark: false,
      onTap: () {
        final interval = _isAnnual ? 'Annual' : 'Monthly';
        context.read<SubscriptionCubit>().upgradeToProfessional(interval: interval);
      },
    );
  }

  Widget _buildEnterpriseCard(BuildContext context) {
    return PricingCard(
      title: 'ENTERPRISE',
      price: 'Custom',
      description: 'For organizations that need tailored collaboration and delivery workflows.',
      features: const [
        'Everything in Pro',
        'Custom workspace configuration',
        'Tailored review and approval workflow',
        'Custom API integrations',
        'Dedicated support team',
        'Priority onboarding and support',
      ],
      buttonText: 'Book a Demo',
      isPopular: false,
      isDark: true,
      onTap: () {
        AppSnackbar.showSuccess(context, 'Enterprise plan contact coming soon!');
      },
    );
  }
}

class PricingCard extends StatelessWidget {
  final String title;
  final String price;
  final String description;
  final List<String> features;
  final List<String> disabledFeatures;
  final String buttonText;
  final String? buttonSubtitle;
  final bool isPopular;
  final bool isDark;
  final VoidCallback onTap;

  const PricingCard({
    super.key,
    required this.title,
    required this.price,
    required this.description,
    required this.features,
    this.disabledFeatures = const [],
    required this.buttonText,
    this.buttonSubtitle,
    required this.isPopular,
    required this.isDark,
    required this.onTap,
  });

  @override
  Widget build(BuildContext context) {
    final bgColor = isDark ? AppColors.meetingCard : AppColors.white;
    final textColor = isDark ? AppColors.white : AppColors.darkgrey;
    final subtitleColor = isDark ? AppColors.white.withValues(alpha: 0.7) : AppColors.lightgrey;

    return Container(
      margin: EdgeInsets.symmetric(horizontal: 4.w, vertical: isPopular ? 10.h : 8.h),
      padding: EdgeInsets.fromLTRB(20.w, 30.h, 20.w, 24.h),
      decoration: BoxDecoration(
        color: bgColor,
        borderRadius: BorderRadius.circular(24.r),
        border: isPopular ? Border.all(color: AppColors.primary, width: 2) : Border.all(color: AppColors.IndicatorBG.withValues(alpha: 0.3)),
        boxShadow: [
          BoxShadow(
            color: Colors.black.withValues(alpha: 0.05),
            blurRadius: 15,
            offset: const Offset(0, 5),
          )
        ],
      ),
      child: Stack(
        clipBehavior: Clip.none,
        children: [
          if (isPopular)
            Positioned(
              top: -44.h,
              left: 0,
              right: 0,
              child: Center(
                child: Container(
                  padding: EdgeInsets.symmetric(horizontal: 16.w, vertical: 6.h),
                  decoration: BoxDecoration(
                    color: AppColors.primary,
                    borderRadius: BorderRadius.circular(20.r),
                  ),
                  child: Row(
                    mainAxisSize: MainAxisSize.min,
                    children: [
                      Icon(Icons.star, color: AppColors.white, size: 14.sp),
                      SizedBox(width: 4.w),
                      Text(
                        'MOST POPULAR',
                        style: boldStyle(fontSize: 10, color: AppColors.white),
                      ),
                    ],
                  ),
                ),
              ),
            ),
          Column(
            crossAxisAlignment: CrossAxisAlignment.stretch,
            children: [
              Text(
                title,
                style: boldStyle(
                  fontSize: FontSize.font14,
                  color: isPopular ? AppColors.primaryText : subtitleColor,
                ),
              ),
              SizedBox(height: 12.h),
              Row(
                crossAxisAlignment: CrossAxisAlignment.end,
                children: [
                  if (price != 'Custom')
                    Text(
                      '\$',
                      style: boldStyle(fontSize: 24, color: textColor),
                    ),
                  Text(
                    price,
                    style: boldStyle(fontSize: 48, color: textColor).copyWith(height: 1),
                  ),
                  if (price != 'Custom')
                    Padding(
                      padding: EdgeInsets.only(bottom: 6.h, left: 4.w),
                      child: Text(
                        '/ mo',
                        style: semiBoldStyle(fontSize: FontSize.font14, color: subtitleColor),
                      ),
                    ),
                ],
              ),
              SizedBox(height: 16.h),
              Text(
                description,
                style: regularStyle(fontSize: FontSize.font12, color: subtitleColor),
              ),
              SizedBox(height: 20.h),
              Divider(color: subtitleColor.withValues(alpha: 0.2)),
              SizedBox(height: 20.h),
              ...features.map((f) => _buildFeatureRow(f, true, subtitleColor, textColor)),
              ...disabledFeatures.map((f) => _buildFeatureRow(f, false, subtitleColor, textColor)),
              SizedBox(height: 24.h),
              ElevatedButton(
                onPressed: onTap,
                style: ElevatedButton.styleFrom(
                  backgroundColor: isPopular
                      ? AppColors.primaryText
                      : isDark
                          ? AppColors.white
                          : AppColors.white,
                  foregroundColor: isPopular
                      ? AppColors.white
                      : isDark
                          ? AppColors.black
                          : AppColors.primaryText,
                  side: isPopular || isDark ? null : BorderSide(color: AppColors.primaryText.withValues(alpha: 0.5)),
                  padding: EdgeInsets.symmetric(vertical: 14.h),
                  shape: RoundedRectangleBorder(
                    borderRadius: BorderRadius.circular(12.r),
                  ),
                  elevation: 0,
                ),
                child: Text(
                  buttonText,
                  style: boldStyle(
                    fontSize: FontSize.font14,
                    color: isPopular
                        ? AppColors.white
                        : isDark
                            ? AppColors.black
                            : AppColors.primaryText,
                  ),
                ),
              ),
              if (buttonSubtitle != null) ...[
                SizedBox(height: 8.h),
                Text(
                  buttonSubtitle!,
                  textAlign: TextAlign.center,
                  style: regularStyle(fontSize: 10, color: subtitleColor),
                ),
              ]
            ],
          ),
        ],
      ),
    );
  }

  Widget _buildFeatureRow(String feature, bool isEnabled, Color subtitleColor, Color textColor) {
    return Padding(
      padding: EdgeInsets.only(bottom: 12.h),
      child: Row(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Icon(
            isEnabled ? Icons.check : Icons.close,
            size: 18.sp,
            color: isEnabled
                ? (isDark ? AppColors.lightPrimary : AppColors.statusFinished)
                : subtitleColor.withValues(alpha: 0.5),
          ),
          SizedBox(width: 12.w),
          Expanded(
            child: Text(
              feature,
              style: (isEnabled ? semiBoldStyle : regularStyle)(
                fontSize: FontSize.font12,
                color: isEnabled ? textColor : subtitleColor.withValues(alpha: 0.5),
              ).copyWith(
                decoration: isEnabled ? null : TextDecoration.lineThrough,
              ),
            ),
          ),
        ],
      ),
    );
  }
}
