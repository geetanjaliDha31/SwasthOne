class AppSession {
  bool isVerified = false;
  String registrationNo = '';
  String councilName = '';

  static final AppSession instance = AppSession._internal();
  AppSession._internal();
}
