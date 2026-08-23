import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:requra/features/profile/presentation/screens/setNewPassword_screen.dart';
import 'package:requra/features/profile/presentation/screens/updatePassword_screen.dart';
import 'package:requra/features/auth/presentation/screens/create_new_password_screen.dart';
import 'package:requra/features/auth/presentation/screens/forgot_password_screen.dart';
import 'package:requra/features/Dashboard/presentation/screens/home_screen.dart';
import 'package:requra/features/profile/presentation/screens/profile_screen.dart';
import 'package:requra/features/auth/presentation/screens/login_screen.dart';
import 'package:requra/features/project_view/presentation/pages/project_view_screen.dart';
import 'package:requra/features/project_view/presentation/pages/edit_project_screen.dart';
import 'package:requra/features/project_view/domain/entities/project.dart';
import 'package:requra/features/result_view/presentation/pages/result_view_screen.dart';
import 'package:requra/features/result_view/presentation/cubit/result_view_cubit.dart';
import 'package:requra/features/meeting/presentation/cubit/meeting_cubit.dart';
import 'package:requra/core/di/di_project.dart';
import 'package:requra/features/auth/presentation/screens/signup_screen.dart';
import 'package:requra/features/auth/presentation/screens/verification_screen.dart';
import 'package:requra/features/meeting/presentation/pages/live_meeting_screen.dart';
import 'package:requra/features/meeting/presentation/pages/meeting_finished_screen.dart';
import 'package:requra/features/meeting/presentation/cubit/meeting_finished_cubit.dart';
import 'package:requra/features/meeting/domain/entities/meeting_summary.dart';
import 'package:requra/features/add_project/presentation/screens/add_project_screen.dart';
    
import 'package:requra/features/main_layout/presentation/pages/main_navigation.dart';
import 'package:requra/features/auth/presentation/screens/splash_screen.dart';
import 'package:requra/features/onboarding/presentation/screens/onboarding_screen.dart';
import 'package:requra/features/meeting/presentation/pages/pre_join_meeting_screen.dart';
import 'package:requra/features/meeting/domain/entities/meeting.dart';
import 'package:requra/features/meeting/presentation/pages/guest_thank_you_screen.dart';

class AppRoutes {
  static const String splash = '/';
  static const String onboarding = '/onboarding';
  static const String login = '/login';
  static const String signup = '/signup';
  static const String forgotPassword = '/forgotPassword';
  static const String verification = '/verification';
  static const String createPassword = '/createPassword';
  static const String home = '/home';
  static const String main = '/main';
  static const String profile = '/profile';
  static const String projectView = '/projectView';
  static const String resultView = '/resultView';
    
  static const String resetPassword = '/resetPassword';
  static const String passwordUpdated = '/passwordUpdated';
  static const String liveMeeting = '/liveMeeting';
  static const String meetingFinished = '/meetingFinished';
  static const String addProject = '/addProject';
  static const String editProject = '/editProject';
  static const String preJoinMeeting = '/preJoinMeeting';
  static const String guestThankYou = '/guestThankYou';

  static Map<String, WidgetBuilder> getRoutes() {
    return {
      splash: (_) => const SplashScreen(),
      onboarding: (_) => const OnboardingScreen(),
      login: (_) => const LoginScreen(),
      signup: (_) => const SignupScreen(),
      forgotPassword: (_) => const ForgotPasswordScreen(),
      verification: (_) => const VerificationScreen(),
      createPassword: (_) => const CreateNewPasswordScreen(),
      home: (_) => const HomeScreen(),
      main: (_) => const MainNavigation(),
      profile: (_) => const ProfileScreen(),
      projectView: (context) => ProjectViewScreen(
        onAddProject: () => Navigator.of(context, rootNavigator: true).pushNamed(AppRoutes.addProject),
      ),
      resultView: (context) {
        final args = ModalRoute.of(context)!.settings.arguments;
        Project project;
        int initialIndex = 0;
        if (args is Map<String, dynamic>) {
          project = args['project'] as Project;
          initialIndex = args['initialIndex'] as int? ?? 0;
        } else {
          project = args as Project;
        }
        return MultiBlocProvider(
          providers: [
            BlocProvider(create: (_) => sl<ResultViewCubit>()),
            BlocProvider(create: (_) => sl<MeetingCubit>()),
          ],
          child: ResultViewScreen(project: project, initialIndex: initialIndex),
        );
      },
    
      resetPassword: (_) => const setNewPasswordScreen(),
      passwordUpdated: (_) => const UpdatepasswordScreen(),
      liveMeeting: (_) => const LiveMeetingScreen(),
      meetingFinished: (context) {
        final summary = ModalRoute.of(context)!.settings.arguments as MeetingSummary;
        return BlocProvider(
          create: (_) => MeetingFinishedCubit()..init(summary),
          child: const MeetingFinishedScreen(),
        );
      },
      addProject: (_) => const AddProjectScreen(),
      editProject: (context) {
        final project = ModalRoute.of(context)!.settings.arguments as Project;
        return EditProjectScreen(project: project);
      },
      preJoinMeeting: (context) {
        final meeting = ModalRoute.of(context)!.settings.arguments as Meeting;
        return PreJoinMeetingScreen(meeting: meeting);
      },
      guestThankYou: (_) => const GuestThankYouScreen(),
    };
  }
}


