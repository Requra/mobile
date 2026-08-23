class ApiConstants {
  ApiConstants._();

  static const String baseUrl = 'https://requra-ai.runasp.net';

  static const String login = '$baseUrl/api/Auth/login';
  static const String signup = '$baseUrl/api/Auth/register';
  static const String forgotPassword = '$baseUrl/api/Auth/password/forgot';
  static const String verifyOtp = '$baseUrl/api/Auth/password/verifyotp';
  static const String resetPassword = '$baseUrl/api/Auth/password/reset';
  static const String changePassword = '$baseUrl/api/profile/change-password';
  static const String uploadAvatar = '$baseUrl/api/profile/avatar';
  static const String updateProfile = '$baseUrl/api/profile';
  static const String deleteAccount = '$baseUrl/api/profile';
  static const String refreshToken = '$baseUrl/api/Auth/refresh-token';
  static const String googleLogin = '$baseUrl/api/Auth/google-login';
  static const String changeRole = '$baseUrl/api/Auth/change-role';
  static const String confirmAccount = '$baseUrl/api/Auth/confirm-account';
  static const String resendOtp = '$baseUrl/api/Auth/otp/resend';
  static const String logout = '$baseUrl/api/Auth/logout';

  // ── Billing & Subscriptions ──
  static const String stripeBase = '$baseUrl/api/stripe';
  static const String checkoutSession = '$stripeBase/checkout-session';
  static const String customerPortal = '$stripeBase/customer-portal';

  static const String subscriptionsBase = '$baseUrl/api/subscriptions';
  static const String subscriptionMe = '$subscriptionsBase/me';
  static const String ensureSubscription = '$subscriptionsBase/me/ensure';
  static const String activateStarter = '$subscriptionsBase/me/starter';
  static const String hasProfessionalAccess = '$subscriptionsBase/me/has-professional-access';
  static const String canCreateProject = '$subscriptionsBase/me/can-create-project';

  // ── Meetings ──
  static const String meetings = '$baseUrl/api/Meetings';

  /// GET /api/meetings/{meetingId}
  static String meetingDetails(String meetingId) =>
      '$baseUrl/api/meetings/$meetingId';

  /// POST /api/meetings/{meetingId}/agora-token
  static String agoraToken(String meetingId) =>
      '$baseUrl/api/meetings/$meetingId/agora-token';

  /// POST /api/meetings/{meetingId}/join
  static String joinMeeting(String meetingId) =>
      '$baseUrl/api/meetings/$meetingId/join';

  /// POST /api/meetings/{meetingId}/leave
  static String leaveMeeting(String meetingId) =>
      '$baseUrl/api/meetings/$meetingId/leave';

  /// POST /api/meetings/{meetingId}/end
  static String endMeeting(String meetingId) =>
      '$baseUrl/api/meetings/$meetingId/end';

  /// GET /api/meeting-invitations/{token}
  static String previewInvitation(String token) =>
      '$baseUrl/api/meeting-invitations/$token';

  /// POST /api/meeting-invitations/{token}/accept
  static String acceptInvitation(String token) =>
      '$baseUrl/api/meeting-invitations/$token/accept';

  /// GET /api/meetings/{meetingId}/participants
  static String meetingParticipants(String meetingId) =>
      '$baseUrl/api/meetings/$meetingId/participants';

  /// POST /api/meetings/{meetingId}/participants/{participantId}/consent
  static String participantConsent(String meetingId, String participantId) =>
      '$baseUrl/api/meetings/$meetingId/participants/$participantId/consent';

  /// POST /api/meetings/{meetingId}/recordings/start
  static String startRecording(String meetingId) =>
      '$baseUrl/api/meetings/$meetingId/recordings/start';

  /// POST /api/recordings/{recordingId}/stop
  static String stopRecording(String recordingId) =>
      '$baseUrl/api/recordings/$recordingId/stop';

  /// GET /api/recordings/{recordingId}
  static String getRecording(String recordingId) =>
      '$baseUrl/api/recordings/$recordingId';

  /// POST /api/recordings/{recordingId}/chunks
  static String uploadChunk(String recordingId) =>
      '$baseUrl/api/recordings/$recordingId/chunks';

  // ── Projects ──
  static const String projects = '$baseUrl/api/projects';

  static String projectById(String id) =>
      '$baseUrl/api/Projects/$id';

  static String projectMembers(String id) =>
      '$baseUrl/api/projects/$id/members';

  static const String documents = '$baseUrl/api/Documents';

  static String aiResultsDashboard(String projectId) =>
      '$baseUrl/api/projects/$projectId/ai/results-dashboard';

  static String startAiRun(String projectId) =>
      '$baseUrl/api/projects/$projectId/ai/runs';

  static String getAiRunProgress(String projectId, String runId) =>
      '$baseUrl/api/projects/$projectId/ai/runs/$runId';

  static String feedback(String projectId) =>
      '$baseUrl/api/project-review/$projectId/feedback';

  static String resolveFeedback(String projectId, String feedbackId) =>
      '$baseUrl/api/project-review/$projectId/feedback/$feedbackId';

  // ── Review Invitations ──
  static String reviewInvitations(String projectId) =>
      '$baseUrl/api/projects/$projectId/review-invitations';

  static String resendInvitation(String projectId, String invitationId) =>
      '$baseUrl/api/projects/$projectId/review-invitations/$invitationId/resend';

  // ── Requirements ──
  static String requirementsList(String projectId) =>
      '$baseUrl/api/requirements/projects/$projectId/requirements';

  static String requirementStatus(String projectId, String requirementId) =>
      '$baseUrl/api/Requirements/$projectId/requirements/$requirementId/status';

  static String requirementById(String projectId, String requirementId) =>
      '$baseUrl/api/Requirements/$projectId/requirements/$requirementId';

  // ── User Stories ──
  static String userStoriesList(String projectId) =>
      '$baseUrl/api/projects/$projectId/results/user-stories';

  static String userStoryStatus(String projectId, String storyId) =>
      '$baseUrl/api/projects/$projectId/user-stories/$storyId/status';

  static String userStoryById(String projectId, String storyId) =>
      '$baseUrl/api/projects/$projectId/user-stories/$storyId';

  static String userStoryRegenerate(String projectId, String storyId) =>
      '$baseUrl/api/projects/$projectId/user-stories/$storyId/regenerate';

  // ── ClickUp Integration ──
  static const String _clickUpBase = '$baseUrl/api/ClickUp';

  /// GET /api/ClickUp/auth/authorize?projectId={projectId}&platform=Mobile
  static String clickUpAuthorize(String projectId) =>
      '$_clickUpBase/auth/authorize?projectId=$projectId&platform=Mobile';

  /// POST /api/ClickUp/auth/callback
  static const String clickUpCallback = '$_clickUpBase/auth/callback';

  /// GET /api/ClickUp/status/{projectId}
  static String clickUpStatus(String projectId) =>
      '$_clickUpBase/status/$projectId';

  /// POST /api/ClickUp/disconnect/{projectId}
  static String clickUpDisconnect(String projectId) =>
      '$_clickUpBase/disconnect/$projectId';

  /// POST /api/ClickUp/push/{projectId}/approved
  static String clickUpPushApproved(String projectId) =>
      '$_clickUpBase/push/$projectId/approved';
}
