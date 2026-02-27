import 'package:dio/dio.dart' as dio;
import 'package:dropper/data/data_sources/remote/api_manager.dart';

import '../../utils/constants/api_constant.dart';

class AuthRepository {
  // Access the singleton instance of ApiManager
  final ApiManager _apiManager = ApiManager();

  AuthRepository._internal();
  static final AuthRepository _instance = AuthRepository._internal();
  factory AuthRepository() => _instance;

  /// Register Driver
  Future<dynamic> registerRepo(Map<String, String> data) async {
    return await _apiManager.requestAPI(ApiConstant.driverSignUp, data: data);
  }

  /// login Driver
  Future<dynamic> loginRepo(Map<String, String> data) async {
    return await _apiManager.requestAPI(ApiConstant.login, data: data);
  }

  /// Add Additional Info
  Future<dynamic> addAdditionalInfoRepo(dio.FormData? data) async {
    return await _apiManager.requestAPI(ApiConstant.addAdditionalInfo,
        isMultiPart: true, multiPartData: data);
  }

  /// Get Driver Profile
  Future<dynamic> driverProfileRepo() async {
    return await _apiManager.requestAPI(ApiConstant.driverProfile,
        method: APIMethod.get);
  }

  /// Get Vehicle
  Future<dynamic> vehicleRepo() async {
    return await _apiManager.requestAPI(ApiConstant.getVehicle,
        method: APIMethod.get);
  }

  /// Add Driver Vehicle
  Future<dynamic> addVehicleRepo(dio.FormData? data) async {
    return await _apiManager.requestAPI(ApiConstant.addVehicle,
        isMultiPart: true, multiPartData: data);
  }

  Future<dynamic> updateVehicleRepo(dio.FormData? data) async {
    return await _apiManager.requestAPI(ApiConstant.updateVehicle,
        isMultiPart: true, multiPartData: data);
  }

  /// Add Driver Address
  Future<dynamic> addDriverAddress(Map<String, String> data) async {
    return await _apiManager.requestAPI(
      ApiConstant.addAddress,
      data: data,
    );
  }

  /// Verify OTP
  Future<dynamic> verifyOtpRepo(Map<String, String> data) async {
    return await _apiManager.requestAPI(ApiConstant.verifyOtp, data: data);
  }

  /// Update Email
  Future<dynamic> updateEmailRepo(Map<String, String> data) async {
    return await _apiManager.requestAPI(ApiConstant.updateEmail,
        data: data, method: APIMethod.post);
  }

  ///Send Email otp
  Future<dynamic> sendEmailOPT(Map<String, String> data) async {
    return await _apiManager.requestAPI(ApiConstant.driverOTP,
        data: data, method: APIMethod.post);
  }

  /// Update Phone
  Future<dynamic> updatePhoneRepo(Map<String, String> data) async {
    return await _apiManager.requestAPI(ApiConstant.updatePhone,
        data: data, method: APIMethod.post, isAuthenticated: true);
  }

  /// Update driver status
  Future<dynamic> updateDriverStatus(Map<String, String> data) async {
    return await _apiManager.requestAPI(ApiConstant.updateDriverStatus,
        data: data, method: APIMethod.post);
  }

  /// Forgot Password
  Future<dynamic> forgetPasswordRepo(Map<String, String> data) async {
    return await _apiManager.requestAPI(ApiConstant.forgetPassword,
        method: APIMethod.post, data: data);
  }

  /// Add Bank Detail
  Future<dynamic> addBankDetailRepo(Map<String, String> data) async {
    return await _apiManager.requestAPI(ApiConstant.addBankApi,
        method: APIMethod.post, data: data);
  }

  /// Default Bank Detail
  Future<dynamic> setDefaultBankRepo(String id) async {
    return await _apiManager.requestAPI(
      "${ApiConstant.makeDefault}/$id",
      method: APIMethod.get,
    );
  }

  /// Delete Bank Detail
  Future<dynamic> deleteBankRepo(String id) async {
    return await _apiManager.requestAPI(
      "${ApiConstant.deleteBank}/$id",
      method: APIMethod.get,
    );
  }

  /// Get Bank Detail
  Future<dynamic> getBankDetailRepo() async {
    return await _apiManager.requestAPI(
      ApiConstant.getBankApi,
      method: APIMethod.get,
    );
  }
}
