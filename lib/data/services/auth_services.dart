import 'package:dropper/app_modules/auth/model/auth_model.dart';
import 'package:get_storage/get_storage.dart';
import 'dart:convert';

class AuthService {
  static final AuthService _instance = AuthService._privateConstructor();
  static AuthService get instance => _instance;
  AuthService._privateConstructor();

  final GetStorage _storage = GetStorage();
  final String _authKey = 'auth_model';

  AuthModel? _authModel;

  // Set and save AuthModel
  void setAuthModel(AuthModel model) {
    _authModel = model;
    _storage.write(_authKey, authModelToJson(model));
  }

  // Load AuthModel from GetStorage
  void loadAuthModel() {
    final jsonString = _storage.read(_authKey);
    if (jsonString != null) {
      _authModel = authModelFromJson(jsonString);
    }
  }

  // Clear AuthModel
  void clearAuth() {
    _authModel = null;
    _storage.remove(_authKey);
  }

  // Getter for full model
  AuthModel? get authModel => _authModel;

  // Sample individual getters
  String? get userToken => _authModel?.data?.token;
  String? get driverEmail => _authModel?.data?.email;
  String? get driverPhone => _authModel?.data?.phone;
  String? get driverImage => _authModel?.data?.image ?? "";
  String? get driverFirstName => _authModel?.data!.firstName;
  String? get driverMiddleName => _authModel?.data!.middleName;
  String? get driverLastName => _authModel?.data!.lastName;
  String? get userName =>
      "${_authModel?.data!.firstName} ${_authModel?.data!.middleName ?? ''} ${_authModel?.data?.lastName}";
  int? get userId => _authModel?.data?.id;
  bool? get profileStatus => _authModel?.data?.status!;
}
