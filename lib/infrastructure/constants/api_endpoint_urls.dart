abstract class EndpointUrls {
  /// public
  static const String mobileAppSettings = "/mobile/test";
  static const String getFaqs = "/api/public/faqs";
  static const String getTermsAndConditions = "/api/public/terms";
  static const String getPrivacyPolicies = "/api/public/policies";
  static const String sendContactUs = "/api/public/contactus";

  /// Auth
  static const String individualSignup = "/auth/register";
  static const String phoneLogin = "/api/auth/login";
  static const String emailLogin = "/auth/login";
  static const String sendOtpCode = "/auth/send-code";
  static const String refreshTokens = "/api/auth/refresh-token";
  static const String logout = "/auth/logout";
  static const String googleLogin = "/auth/validate-google-token";
  static const String appleLogin = "/auth/validate-apple-token";
  static const String registerGoogleToken = "/auth/register-google-token";
  static const String registerAppleToken = "/auth/register-apple-token";
  static const String validateToken = "/auth/validate-token";
  // profile
  static const String getCurrentProfile = "/auth/me";
  static const String editProfileById = "/api/profiles/:profile_id";
  static const String updateUserSettings = "/auth/me/settings";
  // account
  static const String deleteAccount = "/api/auth/delete_user";
  // journey sharing
  static const String getInvitation = "/journey-share/token";
  static const String acceptInvitation = "/journey-share/accept";
  static const String rejectInvitation = "/journey-share/reject";

  //journey
  static const String submitJourneyShare = "/journey-share/create";
  static const String getPassengerCurrentJourney = "/journey/passenger/current";
  static const String getPassengerPreviousFlights = "/journey/previous";
  static const String getGreeterPreviousFlights = "/journey/greeter/previous";
  static const String getGreeterCurrentJourney = "/journey/greeter/current";
  static const String getGreeterSharedJourney = "/journey-share/token/:token";
  static const String getGreeters = "/journey-share/greeters";
  static const String revokeShare = "/journey-share/revoke/:id";
  static const String updateSharePermissions =
      "/journey-share/update-permissions/:id";

  //trip
  static const String addTrip = "/journey/create";

  //notifications
  static const String getNotifications = "/notification";
  static const String getUnseenNotificationsCounter = "/notification/count";

  //VisoMap
  static const String visioWebviewUrl = "/visioglobe/webview";
}
