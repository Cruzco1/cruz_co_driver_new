import '../../app_modules/auth/model/logged_in_user_response_model.dart';

class UserData {
  LoggedInUserData? userData;
  String? baseUrl;
  String? popularRestaurantBaseUrl;
  String? productBaseUrl;
  String? restLogoBaseUrl;
  String? latitude;
  String? longitude;
  String? address;

  UserData._privateConstructor();
  static UserData get instance => _instance;
  static final UserData _instance = UserData._privateConstructor();
  factory UserData() {
    return _instance;
  }
}

