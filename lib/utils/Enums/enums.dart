enum BoxType {
  accounts('accounts'),
  category('category'),
  settings('settings');

  final String name;

  const BoxType(this.name);
}

enum OtpRoute {
  signupEmail('signupEmail'),
  signupPhone('signupPhone'),
  loginWithPhone('loginWithPhone'),
  loginWithEmail('loginWithEmail'),
  changeEmail('changeEmail'),
  changePassword('changePassword'),
  forgetPasswordEmail("forgetPasswordEmail"),
  forgetPasswordPhone("forgetPasswordPhone"),
  updateEmail('updateEmail'),
  updatePhone('updatePhone'),
  forgetPassword('forgetPassword');

  final String name;

  const OtpRoute(this.name);
}
