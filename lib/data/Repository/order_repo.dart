import 'package:dio/dio.dart' as dio;
import 'package:dropper/data/data_sources/remote/api_manager.dart';
import 'package:dropper/utils/Widgets/customSnakbar.dart';
import 'package:dropper/utils/Widgets/premissioin_helper.dart';
import 'package:google_maps_flutter/google_maps_flutter.dart';

import '../../utils/constants/api_constant.dart';

class OrderRepository {
  // Access the singleton instance of ApiManager
  final ApiManager _apiManager = ApiManager();

  OrderRepository._internal();
  static final OrderRepository _instance = OrderRepository._internal();
  factory OrderRepository() => _instance;

  /// Get New Order
  Future<dynamic> getNewOrderRepo() async {
    final LatLng? latLng = await PermissionHelper.getCurrentLocationIfPermitted(
      onError: (msg) => customSnackBar(title: msg),
    );
    Map<String, String> location = {
      "lat": latLng!.latitude.toString(),
      "lng": latLng.longitude.toString(),
    };
    return await _apiManager.requestAPI(ApiConstant.getNewOrder,
        data: location);
  }

  /// Get New Order
  Future<dynamic> getOrderDetailRepo(int id) async {
    final LatLng? latLng = await PermissionHelper.getCurrentLocationIfPermitted(
      onError: (msg) => customSnackBar(title: msg),
    );
    Map<String, String> location = {
      "lat": latLng!.latitude.toString(),
      "lng": latLng.longitude.toString(),
      "id": id.toString(),
    };
    return await _apiManager.requestAPI(ApiConstant.getOrderDetail,
        data: location);
  }

  Future<dynamic> updateOrderStatus(Map<String, String> data) async {
    return await _apiManager.requestAPI(ApiConstant.updateOrderStatus,
        multiPartData: dio.FormData.fromMap(data), isMultiPart: true);
  }

  /// Add Additional Info
  Future<dynamic> addAdditionalInfoRepo(dio.FormData? data) async {
    return await _apiManager.requestAPI(ApiConstant.addAdditionalInfo,
        isMultiPart: true, multiPartData: data);
  }

  Future<dynamic> trackOrderRepo(int orderId) async {
    return await _apiManager.requestAPI("${ApiConstant.trackOrder}/$orderId",
        method: APIMethod.get);
  }

  //
  Future<dynamic> getActiveOrderRepo(dynamic data) async {
    return await _apiManager.requestAPI(
      ApiConstant.getActiveOrder,
      method: APIMethod.post,
      data: data,
    );
  }

  Future<dynamic> getOrderHistoryRepo(
    Map<String, dynamic> data,
  ) async {
    return await _apiManager.requestAPI(
      ApiConstant.getOrderHistory,
      method: APIMethod.post,
      data: data,
    );
  }

  Future<dynamic> getEarningRepo() async {
    return await _apiManager.requestAPI(
      ApiConstant.getEarning_history,
      method: APIMethod.get,
    );
  }
 
  Future<dynamic> policesRepo(){
    return _apiManager.requestAPI(
      ApiConstant.getPolicies,
      method: APIMethod.get,
    );
  }
}
