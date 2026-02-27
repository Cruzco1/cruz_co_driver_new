import 'dart:convert';
import 'dart:io';
import 'package:dio/dio.dart';
import 'package:dio/dio.dart' as dio;
import 'package:dropper/config/binding_routing/app_pages.dart';
import 'package:dropper/data/data_sources/logged_in_user_data.dart';
import 'package:dropper/data/services/auth_services.dart';
import 'package:dropper/main.dart';
import 'package:dropper/utils/constants/storage_constant.dart';
import 'package:dropper/utils/toast/app_toast.dart';
import 'package:firebase_auth/firebase_auth.dart';
import 'package:flutter/foundation.dart';
import 'package:get/get.dart';

import '../../../utils/constants/api_constant.dart';

enum APIMethod { get, post, put, patch, delete }

class ApiManager {
  static final ApiManager _instance = ApiManager._internal();
  factory ApiManager() => _instance;
  ApiManager._internal();

  final Dio _dio = Dio();

  Future<bool> _isConnected() async {
    try {
      final result = await InternetAddress.lookup('google.com');
      return result.isNotEmpty && result[0].rawAddress.isNotEmpty;
    } on SocketException {
      return false;
    }
  }

  Future<dynamic> requestAPI(
    String endPoint, {
    String baseUrl = kDebugMode ? ApiConstant.baseUrl : ApiConstant.baseUrl,
    APIMethod method = APIMethod.post,
    Map<String, dynamic>? data,
    bool isAuthenticated = true,
    dio.FormData? multiPartData,
    bool isMultiPart = false,
  }) async {
    final isInternet = await _isConnected();
    if (!isInternet) {
      appToastView(title: 'No internet Connection');
      return null;
    }

    final url = '$baseUrl$endPoint';
    final token = storageBox.read(StorageConstants.userToken) ?? '';

    final headers = {
      'Content-Type': isMultiPart ? 'multipart/form-data' : 'application/json',
      'Accept': 'application/json',
      if (isAuthenticated) 'Authorization': 'Bearer $token',
    };

    final options = Options(
      headers: headers,
      validateStatus: (status) => status != null && status <= 500,
    );

    debugPrint("➡️ REQUEST [$method] => $url");
    debugPrint("📦 DATA: ${isMultiPart ? multiPartData?.fields : data}");
    debugPrint("🔐 TOKEN: ${token}");

    try {
      dio.Response response;

      switch (method) {
        case APIMethod.get:
          response = await _dio.get(url, options: options);
          break;
        case APIMethod.post:
          response = await _dio.post(url,
              data: isMultiPart ? multiPartData : data, options: options);
          break;
        case APIMethod.put:
          response = await _dio.put(url,
              data: isMultiPart ? multiPartData : data, options: options);
          break;
        case APIMethod.patch:
          response = await _dio.patch(url,
              data: isMultiPart ? multiPartData : data, options: options);
          break;
        case APIMethod.delete:
          response = await _dio.delete(url,
              data: isMultiPart ? multiPartData : data, options: options);
          break;
      }

      debugPrint(
          '✅ RESPONSE [$endPoint]: ${response.statusCode} ${response.data}');
      if (response.statusCode != null &&
          response.statusCode! >= 200 &&
          response.statusCode! < 300) {
        return response;
      } else {
        final errorMsg = _handleError(response);

        appToastView(title: errorMsg);
        var jsonData = jsonDecode(response.toString());
        if(jsonData['message']=="Unauthenticated."){

          await storageBox.remove(StorageConstants.loggedInData);
          AuthService.instance.clearAuth();
          UserData.instance.userData = null;
          await FirebaseAuth.instance.signOut();
          Get.offAllNamed(Routes.mainAuthScreen);
        }
        return null;
      }
    } on DioException catch (e) {
      debugPrint("❌ DioException: ${e.message}");
      appToastView(title: e.message ?? 'Unexpected error');
    } catch (e) {
      debugPrint('❌ Exception: $e');
      appToastView(title: e.toString());
    }

    return null;
  }

  String _handleError(dio.Response response) {
    final statusCode = response.statusCode ?? 0;
    var jsonData = jsonDecode(response.toString());
    switch (statusCode) {
      case HttpStatus.movedPermanently:
      case HttpStatus.movedTemporarily:
        return jsonData[
            'message']; //"API endpoint has changed. Please update it.";
      case HttpStatus.badRequest:
        return jsonData[
            'message']; //"Invalid request. Please check the submitted data.";
      case HttpStatus.unauthorized:
        return jsonData['message']; //"Authentication required. Please log in.";
      case HttpStatus.forbidden:
        return jsonData['message'];
        ; //"You are not authorized to access this resource.";
      case HttpStatus.unprocessableEntity:
        return jsonData['message']; //"Invalid credentials or input.";
      case HttpStatus.tooManyRequests:
        return jsonData[
            'message']; //"Too many requests. Please try again later.";
      case HttpStatus.internalServerError:
      case HttpStatus.badGateway:
      case HttpStatus.serviceUnavailable:
        return jsonData['message']; //"Server error. Please try again later.";
      default:
        return "";
    }
  }
}
