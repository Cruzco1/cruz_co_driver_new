import 'package:dio/dio.dart' as dio;
import 'package:geolocator/geolocator.dart';
import 'package:get/get.dart';
import 'package:image_picker/image_picker.dart';
import 'package:permission_handler/permission_handler.dart';
import 'package:url_launcher/url_launcher.dart';

import '../../../Utils/app_imports/app_imports.dart';
import '../../../data/data_sources/logged_in_user_data.dart';
import '../../../data/data_sources/remote/api_manager.dart';
import '../../../utils/app_imports/app_imports.dart';
import '../../dashboard/view/order/model/cancel_reason_model.dart';
import '../../dashboard/view/order/model/user_order_model.dart';

class OrderDetailController extends GetxController {
  var isLoading = false.obs;
  var isDelivery = false.obs;
  var isAccept = 0.obs;
  var images = ''.obs;
  var foodOrderList = [].obs;
  var dropOffStatus = false.obs;
  var reasons = <CancelReason>[].obs;

  var reasonType = ''.obs;
  var additionalController = TextEditingController();

  updateReason(val) {
    reasonType.value = val;
    update();
  }

  // declineOrder({String orderId = '', String reason = ''}) async {
  //   debugPrint(
  //       '=========================Cancel Order=========================');
  //   isLoading(true);
  //   var response =
  //       await ApiManager().requestAPi(ApiConstant.reject_order_request, data: {
  //     "order_id": orderId,
  //     "driver_id": UserData.instance.userData!.driver.id,
  //     "order_type": 'food',
  //     "reason": reason,
  //   });
  //   var jsonData = jsonDecode(response.toString());
  //   if (response != null) {
  //     if (jsonData["status"] == 200) {
  //       Get.offAllNamed(Routes.dashBoard);
  //       appToastView(title: jsonData['message'].toString());
  //       update();
  //       isLoading(false);
  //     } else {
  //       appToastView(title: jsonData['message'].toString());
  //       isLoading(false);
  //     }
  //   } else {
  //     isLoading(false);
  //   }
  // }

  // getCancelReasons() async {
  //   debugPrint(
  //       '=========================Get Cancel Reasons=========================');
  //   isLoading(true);
  //   var response = await ApiManager()
  //       .requestAPi(ApiConstant.get_reason, method: APIMethod.get);
  //   var jsonData = jsonDecode(response.toString());
  //   if (response != null) {
  //     if (jsonData["status"] == 200) {
  //       var data = cancelReasonsFromJson(response);
  //       reasons.value = data.data;
  //       update();
  //       isLoading(false);
  //     } else {
  //       appToastView(title: jsonData['message'].toString());
  //       isLoading(false);
  //     }
  //   } else {
  //     isLoading(false);
  //   }
  // }

  var foodOrderData = Rxn<FoodOrder>();
  // getOrderDetails({String orderId = ''}) async {
  //   debugPrint(
  //       '=========================Payload Data=========================');
  //   isLoading(true);
  //   var response = await ApiManager().requestAPi(ApiConstant.get_order_details,
  //       data: {"order_id": orderId, "order_type": 'food'});
  //   var jsonData = jsonDecode(response.toString());
  //   if (response != null) {
  //     if (jsonData['status'] == 200) {
  //       var data = FoodOrder.fromJson(jsonData["food_orders"]);
  //       isLoading(false);
  //       foodOrderData.value = data;
  //       update();
  //     } else {
  //       isLoading(false);
  //       appToastView(title: jsonData['message'].toString());
  //     }
  //   } else {
  //     isLoading(false);
  //   }
  // }

  void launchGoogleMaps({
    String lat = '',
    String lng = '',
  }) async {
    var uri = Uri.parse("google.navigation:q=$lat,$lng&mode=d");
    if (!await launchUrl(uri)) {
      if (!await launchUrl(Uri.parse(
          'https://www.google.com/maps/search/?api=1&query=$lat,$lng'))) {
        throw 'Could not launch map url';
      }
      //throw 'Could not launch map url';
    }
    // if (!await launchUrl(Uri.parse(
    //     'https://www.google.com/maps/search/?api=1&query=${myOrderController.selectedPage.value == 1 ? widget.orderDetails.storeLat : widget.orderDetails.dLatitude},${myOrderController.selectedPage.value == 1 ? widget.orderDetails.storeLong : widget.orderDetails.dLongitude}')))
    //   throw 'Could not launch map url';
  }

  updateDropOffStatus(val) {
    dropOffStatus.value = val;
    update();
  }

  var dropOffImage = ''.obs;

  updateDropOffImage(val) {
    dropOffImage.value = val;
    update();
  }

  var completeOrderId = ''.obs;

  updateOrderId(val) {
    completeOrderId.value = val;
    update();
  }

  ImagePicker imagePicker = ImagePicker();

  updateDeliveryStatus(val) {
    isDelivery.value = val;
    update();
  }

  // pickImage(var isCamera) async {
  //   isLoading(true);
  //   var image = await imagePicker.pickImage(
  //       source: isCamera ? ImageSource.camera : ImageSource.gallery);
  //   if (image != null) {
  //     images.add(image);
  //   }
  //   isLoading(false);
  // }

  Future<String> pickImage(bool isCamera) async {
    final picker = ImagePicker();
    PermissionStatus cameraStatus = await Permission.camera.request();

    if (cameraStatus == PermissionStatus.granted) {
      final pickedImage = await picker.pickImage(
        source: isCamera ? ImageSource.camera : ImageSource.gallery,
      );

      if (pickedImage != null) {
        return pickedImage
            .path; // Use the null-aware operator to handle null path
      } else {
        return '';
      }
    } else {
      return '';
    }
  }

  removeImage(int index) {
    isLoading(true);
    images == '';
    isLoading(false);
  }

  updateAccept(val) {
    isAccept.value = val;
    update();
  }

  Future<Position> getCurrentLocation() async {
    bool serviceEnabled = await Geolocator.isLocationServiceEnabled();
    if (!serviceEnabled) {
      throw Exception('Location services are disabled.');
    }

    LocationPermission permission = await Geolocator.checkPermission();
    if (permission == LocationPermission.denied) {
      permission = await Geolocator.requestPermission();
      if (permission == LocationPermission.denied) {
        throw Exception('Location permission denied');
      }
    }

    if (permission == LocationPermission.deniedForever) {
      throw Exception('Location permissions are permanently denied.');
    }

    return await Geolocator.getCurrentPosition(
        desiredAccuracy: LocationAccuracy.high);
  }
//
//   updateOrderStatus(
//     context,
//     String status,
//     String orderId,
//     String orderType, {
//     String paymentMode = '',
//     bool noContact = false,
//     // Delivery? deliveryOrderData,
//     FoodOrder? foodOrderData,
//   }) async {
//     debugPrint(
//         '=========================Update Order Status $status =========================');
//     if (status == 'dropped_off') {
//       Get.toNamed(Routes.foodCompleteOrder, arguments: foodOrderData);
//       return;
//     }
//     isLoading(true);
//     var currentLocation = await getCurrentLocation();
//     var response =
//         await ApiManager().requestAPi(ApiConstant.update_order_status,
//             isMultiPart: true,
//             multiPartData: dropOffImage.value == ''
//                 ? dio.FormData.fromMap({
//                     "order_id": orderId,
//                     "status": status,
//                     "order_type": orderType,
//                     "driver_id": UserData.instance.userData!.driver.id,
//                     "d_lat": currentLocation.latitude.toString(),
//                     'd_lng': currentLocation.longitude.toString(),
//                     'extra_instruction': additionalController.text
//                   })
//                 : dio.FormData.fromMap({
//                     "order_id": orderId,
//                     "status": status,
//                     "order_type": orderType,
//                     "driver_id": UserData.instance.userData!.driver.id,
//                     "dropoff_order_image":
//                         await dio.MultipartFile.fromFile(dropOffImage.value),
//                     "d_lng": currentLocation.latitude.toString(),
//                     'd_lat': currentLocation.longitude.toString(),
//                     'extra_instruction': additionalController.text
//                   }));
//     var jsonData = jsonDecode(response.toString());
//     if (response != null) {
//       if (jsonData['status'] == 200) {
//         if (status == 'picked_up') {
//           Future.delayed(const Duration(microseconds: 15000), () {
//             updateAccept(2);
//           });
//         } else if (status == 'completed') {
//           images.value = '';
//           dropOffImage.value = '';
//           Get.offAllNamed(Routes.dashBoard);
//           if (paymentMode == "cash" || paymentMode == "pos" || noContact) {
//             // appDialog(
//             //   context,
//             //   widget: Padding(
//             //     padding: const EdgeInsets.all(16.0),
//             //     child: Container(
//             //       decoration: BoxDecoration(
//             //         borderRadius: AppBorderRadius.BORDER_RADIUS_10,
//             //         color: AppColors.WHITE_COLOR,
//             //       ),
//             //       child: Padding(
//             //         padding: const EdgeInsets.all(16.0),
//             //         child: Column(
//             //           mainAxisSize: MainAxisSize.min,
//             //           mainAxisAlignment: MainAxisAlignment.start,
//             //           crossAxisAlignment: CrossAxisAlignment.center,
//             //           children: [
//             //             AppText(
//             //                 textAlign: TextAlign.center,
//             //                 text: noContact
//             //                     ? 'instruction'.tr
//             //                     : paymentMode == "cash"
//             //                         ? 'cash_on_delivery'.tr
//             //                         : "pos_delivery".tr,
//             //                 size: AppDimensions.FONT_SIZE_20,
//             //                 color: AppColors.BLACK,
//             //                 fontWeight: FontWeight.w600),
//
//             //             ///TODO: no contact
//             //             // if (foodOrderData!.extraInstructions.toString() ==
//             //             //     "true") ...{
//             //             //   AppText(text: ""),
//             //             // },
//             //             SizedBox(
//             //               height: Get.height * 0.02,
//             //             ),
//             //             AppText(
//             //               textAlign: TextAlign.center,
//             //               text: noContact
//             //                   ? "no_contact_des".tr
//             //                   : paymentMode == "cash"
//             //                       ? 'collect_cash'.tr
//             //                       : "scan_pos".tr,
//             //               size: AppDimensions.FONT_SIZE_18,
//             //               color: AppColors.BLACK,
//             //             ),
//             //             SizedBox(
//             //               height: Get.height * 0.02,
//             //             ),
//             //             AppButton(
//             //                 buttonName: 'Okay'.tr,
//             //                 buttonColor: AppColors.PRIMARY_COLOR,
//             //                 textColor: AppColors.WHITE_COLOR,
//             //                 onTap: () {
//             //                   debugPrint(
//             //                       "-------------------driverId--------${UserData.instance.userData!.driver.id}");
//             //                   Get.back();
//             //                   // appToastView(title: 'order_comp_toast'.tr);
//             //                 })
//             //           ],
//             //         ),
//             //       ),
//             //     ),
//             //   ),
//             // );
//           } else {
//             debugPrint(
//                 "-------------------driverId--------${UserData.instance.userData!.driver.id}");
//             Get.offAllNamed(Routes.dashBoard);
//             appToastView(title: 'order_comp_toast'.tr);
//           }
//         }
//         update();
//       } else {
//         appToastView(title: jsonData['message'].toString());
//       }
//     } else {}
//     isLoading(false);
//   }
}

Future appDialog(
  context, {
  Widget? widget,
}) {
  return showDialog(
      context: context,
      builder: (BuildContext context) {
        return StatefulBuilder(builder: (context, setState) {
          return Dialog(
              elevation: 0,
              backgroundColor: AppColors.TRANSPARENT_COLOR,
              shape: RoundedRectangleBorder(
                  borderRadius: BorderRadius.circular(30)),
              //this right here
              child: widget);
        });
      });
}
