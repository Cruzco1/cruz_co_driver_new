// ignore_for_file: avoid_print, prefer_interpolation_to_compose_strings

import 'dart:io';

// import 'package:cloud_firestore/cloud_firestore.dart';
// import 'package:flutter_native_image/flutter_native_image.dart';
import 'package:firebase_auth/firebase_auth.dart';
import 'package:get/get.dart';
import 'package:http/http.dart' as http;

import '../../../../Utils/app_imports/app_imports.dart';
import '../../../../data/data_sources/logged_in_user_data.dart';
import '../../../../utils/app_imports/app_imports.dart';
import '../../../personal_info/controller/personal_info_controller.dart';

class ChatController extends GetxController {
  static String FirebaseServerKey =
      'AAAAFHk8Qzw:APA91bHIMJi2aPe7zPOfI_jvhgWOHilV4EYVZATfuIsVS0wQ7Czjl4DBEVt3WtAUeQsI9AhWolo7sdu-A4Feoase8u5LxgaKZc0XyQOQAR1U4dNGpWVPrp3u9XFO1DTSgn51ozBJZIxT';
  // FirebaseFirestore db = FirebaseFirestore.instance;
  var isLoading = false.obs;
  var reportReson = ''.obs;
  var isCalling = false.obs;
  updateIsCalling(bool status) {
    isCalling.value = status;
    update();
  }

  final controller = Get.put(PersonalInfoController());

  // Future<File> compressFile(String file) async {
  //   File compressedFile = await FlutterNativeImage.compressImage(
  //     file,
  //     quality: 70,
  //   );
  //   return compressedFile;
  // }
  Future compressFile(String filePath) async {
    final file = File(filePath);

    // Target path for compressed file
    final targetPath =
        "${file.parent.path}/compressed_${file.uri.pathSegments.last}";

    // Compress the image
    final result = '';

    if (result != null) {
      return result; // Return the compressed file
    } else {
      throw Exception("Image compression failed");
    }
  }

  Future<String> uploadChatImage(String image) async {
    return Future.value("");
    // print(
    //     '=========================start upload Gallery $image=========================');
    // try {
    //   isLoading(true);
    //   File? img;
    //   // List<dio.MultipartFile> multiPartPics = [];
    //   if (image.contains('.aac')) {
    //     img = File(image);
    //   } else {
    //     img = await compressFile(image);
    //   }
    //   var response = await ApiManager().requestAPi(ApiConstant.upload_image_url,
    //       isMultiPart: true,
    //       multiPartData: dio.FormData.fromMap({
    //         'image': image.contains('cache')
    //             ? await dio.MultipartFile.fromFile(
    //                 img.path,
    //               )
    //             : '',
    //       }));
    //   var jsonData = jsonDecode(response.toString());
    //   if (kDebugMode) {
    //     print('response from controller $response');
    //   }
    //   if (response != null) {
    //     if (jsonData['statusCode'] == 200) {
    //       return jsonData['data'].toString();
    //     } else {
    //       appToastView(title: jsonData['message'].toString());
    //       // Get.back();
    //     }
    //   } else {}
    //   isLoading(false);
    //   return '';
    // } catch (e) {
    //   isLoading(false);
    //   if (kDebugMode) {
    //     print(e.toString());
    //   }
    //   return '';
    // }
  }

  updateReportReason(var reason) {
    reportReson.value = reason;
    update();
  }

  Future<String> reportUser(
      {String? image, String? reportById, String? reportToId}) async {
    return Future.value("");
    // print(
    //     '=========================start upload Gallery $image=========================');
    // // try {
    // isLoading(true);
    //
    // // List<dio.MultipartFile> multiPartPics = [];
    //
    // var response =
    //     await ApiManager().requestAPi(ApiConstant.report_user_url, data: {
    //   'reported_by_type': '2',
    //   'image': image,
    //   'reported_by': reportById,
    //   'reported_to': reportToId,
    //   'reported_to_type': '1',
    //   'message': reportReson.value
    // });
    // var jsonData = jsonDecode(response.toString());
    // if (kDebugMode) {
    //   print('response from controller $response');
    // }
    // if (response != null) {
    //   if (jsonData['statusCode'] == 200) {
    //     appToastView(title: jsonData['message'].toString());
    //   } else {
    //     appToastView(title: jsonData['message'].toString());
    //     // Get.back();
    //   }
    // } else {}
    // isLoading(false);
    // return '';
    // // } catch (e) {
    // //   isLoading(false);
    // //   if (kDebugMode) {
    // //     print(e.toString());
    // //   }
    // //   return '';
    // // }
  }

  var documentId = ''.obs;
  updateDocid(String id) {
    documentId.value = id;
    update();
  }

  Future<void> addMessage({
    String? targetId,
    String? currentId,
    String? message,
    String? messageType,
    String? fcmToken,
    String? myFcm,
    String? orderId,
    String? userImage,
    String? roomIdForCall,
    String? userName,
    bool isCalling = false,
  }) async {
    print('------------------->>>>>>>>>>>>>> Target ID====' + targetId!);
    print('------------------->>>>>>>>>>>>>> Current ID====' + currentId!);
    try {
      // Fetch receiver data (this could be Firestore or other methods)
      // var receiverData = await FirebaseFirestore.instance
      //     .collection('Users')
      //     .where('id', isEqualTo: targetId)
      //     .get();
      // var status = 'send';
      // try {
      //   status = receiverData.docs.first.data()['onlineStatus'] == 'online'
      //       ? 'received'
      //       : 'send';
      // } catch (e) {
      //   print(e.toString());
      // }

      // // Random document ID generation (for Realtime Database)
      // Random rand = Random();
      // var docId = rand.nextInt(999999);
      // updateDocid(docId.toString());

      // if (messageType == "Voice" || messageType == 'image') {
      //   // If message type is voice or image, upload it (adjust accordingly)
      //   message = await uploadChatImage(message!);
      // }

      // // Get a reference to the Realtime Database location
      // final messageRef = FirebaseDatabase.instance
      //     .ref("FireChatFire/OrderChat/Order_No_$orderId");

      // // Push a new message under the order ID
      // final newMessageRef = messageRef.push();

      // // Set the data for the new message
      // await newMessageRef.set({
      //   'receiver_id': targetId,
      //   'sender_id': currentId,
      //   'message': message,
      //   'dateandtime': DateTime.now().toString(),
      //   'image_name': messageType,
      //   // 'status': status,
      //   // 'seen': false,
      //   'is_image': isCalling,
      //   // 'isTimerStart': false,
      //   // 'callStatus': '0', // 0 => calling, 1 => pick
      // }).then((_) {
      //   print('Data posted to Realtime Database');

      //   // Optionally send a push notification (adjust based on your logic)
      //   sendPushMessage(
      //     'Message from ${UserData.instance.userData!.driver.firstName}',
      //     '${UserData.instance.userData!.driver.firstName}',
      //     message!,
      //     fcmToken!,
      //     myFcm!,
      //     currentId,
      //     targetId,
      //     orderId!,
      //     UserData.instance.userData!.driver.profileImage,
      //     // profileController.profileImage.value,
      //     'message',
      //     messageType == 'video_call' ? roomIdForCall! : roomIdForCall!,
      //     docId,
      //   );
      // });
    } on FirebaseException catch (e) {
      print('Error: ${e.message}');
      appToastView(title: e.message.toString());
    }
  }

  // addMessage(
  //     {String? targetId,
  //     String? currentId,
  //     String? messaege,
  //     String? messageType,
  //     String? fcmToken,
  //     String? myFcm,
  //     String? orderId,
  //     String? userImage,
  //     String? roomIdForCall,
  //     String? userName,
  //     bool isCalling = false,
  //     bool}) async {
  //   print('------------------->>>>>>>>>>>>>> Target ID====' + targetId!);
  //   print('------------------->>>>>>>>>>>>>> Current ID====' + currentId!);
  //   try {
  //     var receiverdata = await FirebaseFirestore.instance
  //         .collection('Users')
  //         .where('id', isEqualTo: targetId)
  //         .get();
  //     var status = 'send';
  //     try {
  //       status = receiverdata.docs.first.data()['onlineStatus'] == 'online'
  //           ? 'received'
  //           : 'send';
  //     } catch (e) {
  //       print(e.toString());
  //     }
  //     Random rand = Random();
  //     var docId = rand.nextInt(999999);
  //     updateDocid(docId.toString());

  //     if (messageType == "Voice") {
  //       messaege = await uploadChatImage(messaege!);
  //     }

  //     if (messageType == 'image') {
  //       messaege = await uploadChatImage(messaege!);
  //     }

  //     db
  //         .collection("ChatRoom")
  //         .doc('$currentId-$targetId-$orderId')
  //         .collection('messages')
  //         .doc(docId.toString())
  //         .set({
  //       'receiver': targetId,
  //       'sender': currentId,
  //       'message': messaege,
  //       'messageTime': DateTime.now().toString(),
  //       'messageType': messageType,
  //       'status': status,
  //       'seen': false,
  //       'isCalling': isCalling,
  //       'isTimerStart': false,
  //       'callStatus': '0' //0 => calling , 1 => pick
  //     }).then((value) {
  //       print('Data post:- $targetId-$currentId');
  //       print('------');
  //       db
  //           .collection("ChatRoom")
  //           .doc('$targetId-$currentId-$orderId')
  //           .collection('messages')
  //           .doc(docId.toString())
  //           .set({
  //         'receiver': targetId,
  //         'sender': currentId,
  //         'message': messaege,
  //         'messageType': messageType,
  //         'status': status,
  //         'messageTime': DateTime.now().toString(),
  //         'seen': false,
  //         'isCalling': isCalling,
  //         'isTimerStart': false,
  //         'callStatus': '0' //0 => calling , 1 => pick
  //       }).then((value) async {
  //         await sendPushMessage(
  //             'Message from ${UserData.instance.userData!.driver.firstName}',
  //             '${UserData.instance.userData!.driver.firstName}',
  //             messaege!,
  //             fcmToken!,
  //             myFcm!,
  //             currentId,
  //             targetId,
  //             orderId!,
  //             UserData.instance.userData!.driver.profileImage,
  //             // profileController.profileImage.value,
  //             'message',
  //             messageType == 'video_call' ? roomIdForCall! : roomIdForCall!,
  //             docId);
  //       });
  //     });
  //   } on FirebaseException catch (e) {
  //     appToastView(title: e.message.toString());
  //   }
  // }

  // updateCallingStatusForCurrentUser(
  //     {String? currentId,
  //     String? targetId,
  //     String? orderId,
  //     String? docId,
  //     bool status = false,
  //     String? callStatus}) {
  //   db
  //       .collection("ChatRoom")
  //       .doc('$currentId-$targetId-$orderId')
  //       .collection('messages')
  //       .doc(docId.toString())
  //       .update({
  //     'isCalling': status,
  //     if (callStatus != null) 'callStatus': callStatus
  //   }).then((value) => {
  //             db
  //                 .collection("ChatRoom")
  //                 .doc('$targetId-$currentId-$orderId')
  //                 .collection('messages')
  //                 .doc(docId.toString())
  //                 .update({
  //               'isCalling': status,
  //               if (callStatus != null) 'callStatus': callStatus
  //             })
  //           });
  // }

  // updateTimerStatusFirebase(
  //     {String? currentId,
  //     String? targetId,
  //     String? orderId,
  //     String? docId,
  //     bool status = false}) {
  //   db
  //       .collection("ChatRoom")
  //       .doc('$currentId-$targetId-$orderId')
  //       .collection('messages')
  //       .doc(docId.toString())
  //       .update({
  //     'isTimerStart': status,
  //   }).then((value) => {
  //             db
  //                 .collection("ChatRoom")
  //                 .doc('$targetId-$currentId-$orderId')
  //                 .collection('messages')
  //                 .doc(docId.toString())
  //                 .update({
  //               'isTimerStart': status,
  //             })
  //           });
  // }

  static sendPushMessage(
    String body,
    String name,
    String message,
    String fcmToken,
    String myFcmToken,
    String senderId,
    String receiverId,
    String orderId,
    String image,
    String notificationType,
    String roomIdForCall,
    var docId,
  ) async {
    print("notification called");
    print('this is tokenfcm $fcmToken');
    try {
      var response = await http.post(
        Uri.parse('https://fcm.googleapis.com/fcm/send'),
        headers: <String, String>{
          'Content-Type': 'application/json',
          'Authorization': 'key=$FirebaseServerKey'
        },
        body: notificationType == 'message'
            ? jsonEncode(
                <String, dynamic>{
                  'notification': <String, dynamic>{
                    'body': body,
                    'title': name,
                  },
                  'content_available': true,
                  'priority': 'high',
                  'data': <String, dynamic>{
                    'senderId': senderId,
                    'receiverId': receiverId,
                    'senderName': name,
                    'order_id': orderId,
                    'image': image,
                    'fcmToken': myFcmToken,
                    'senderFcm': fcmToken,
                    'type': notificationType,
                    'roomId': roomIdForCall,
                    'docId': docId,
                  },
                  'payload': <String, dynamic>{
                    // 'click_action': 'FLUTTER_NOTIFICATION_CLICK',
                    // 'id': '1',
                    // 'status': 'done'
                  },
                  "to": fcmToken,
                },
              )
            : jsonEncode(
                <String, dynamic>{
                  'notification': <String, dynamic>{
                    'body': body,
                    'title': name,
                  },
                  'priority': 'high',
                  'content_available': true,

                  'data': <String, dynamic>{
                    'senderId': senderId,
                    'receiverId': receiverId,
                    'senderName': name,
                    'order_id': orderId,
                    'image': image,
                    'fcmToken': myFcmToken,
                    'senderFcm': fcmToken,
                    'type': notificationType,
                    'roomId': roomIdForCall,
                    'docId': docId,
                  },
                  // 'payload': <String, dynamic>{
                  //
                  //   // 'click_action': 'FLUTTER_NOTIFICATION_CLICK',
                  //   // 'id': '1',
                  //   // 'status': 'done'
                  // },
                  "to": fcmToken,
                },
              ),
      );
      print(response.body);
      print('done');
    } catch (e) {
      print("error push notification");
    }
  }
}
