import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:image_picker/image_picker.dart';

import '../../../Chat/Controller/chat_controller.dart';

class ImageController extends GetxController {
  final chatController = Get.put(ChatController());

  // String image = '';
  var picker = ImagePicker();

  pickImage(
    ImageSource source,
    String targetId,
    String currentId,
    String messaege,
    String targetFcmToken,
    String myFcmToken,
    String orderId,
  ) async {
    final pickedFile = await picker.pickImage(source: source);
    if (pickedFile != null) {
      // Get.back();
      Get.dialog(Center(
        child: CircularProgressIndicator(),
      ));

      // var tempFile = await compressFile(pickedFile.path);
      // image = tempFile.path;
      // if (image != '') {
      await chatController.addMessage(
        targetId: targetId,
        currentId: currentId,
        message: pickedFile.path,
        messageType: 'image',
        fcmToken: targetFcmToken,
        myFcm: myFcmToken,
        orderId: orderId,
        roomIdForCall: '',
      );
      // await addMessage(targetId, currentId, messaege, image);
      // image = '';
      // }
      Get.back();
    }
  }

// var isLoading = false.obs;
// Future<String> uploadChatImage(String image) async {
//   print(
//       '=========================start upload Gallery $image=========================');
//   try {
//     isLoading(true);
//     File? img;
//     // List<dio.MultipartFile> multiPartPics = [];
//     if (image.contains('.aac')) {
//       img = File(image);
//     } else {
//       img = await compressFile(image);
//     }
//     var response = await ApiManager().requestAPi(ApiConstant.upload_image_url,
//         isMultiPart: true,
//         multiPartData: dio.FormData.fromMap({
//           'image': image.contains('cache')
//               ? await dio.MultipartFile.fromFile(
//                   img.path,
//                 )
//               : '',
//         }));
//     var jsonData = jsonDecode(response.toString());
//     if (kDebugMode) {
//       print('response from controller $response');
//     }
//     if (response != null) {
//       if (jsonData['statusCode'] == 200) {
//         return ApiConstant.img_base_url + jsonData['data'].toString();
//       } else {
//         takeHairToast(title: jsonData['message'].toString());
//         // Get.back();
//       }
//     } else {}
//     isLoading(false);
//     return '';
//   } catch (e) {
//     isLoading(false);
//     if (kDebugMode) {
//       print(e.toString());
//     }
//     return '';
//   }
// }

// String downloadUrl = '';
// addMessage(
//   String sender,
//   String receiver,
//   String messaege,
//   String image,
// ) async {
//   final firebaseStorage = FirebaseStorage.instance;
//   if (image != '') {
//     //Upload to Firebase
//     // var snapshot = await firebaseStorage
//     //     .ref()
//     //     .child('images/${image.hashCode}')
//     //     .putFile(File(image));
//     downloadUrl = await uploadChatImage(image);
//     // downloadUrl = await snapshot.ref.getDownloadURL();
//   }
//   print('download url $downloadUrl');
//   await FirebaseFirestore.instance
//       .collection('messages')
//       .doc(sender)
//       .collection(receiver)
//       .doc()
//       .set({
//     "message": downloadUrl,
//     "messageType": messaege,
//     "messageTime": DateTime.now().toString(),
//     "senderUserName": sender,
//   });
//   await FirebaseFirestore.instance
//       .collection('messages')
//       .doc(receiver)
//       .collection(sender)
//       .doc()
//       .set({
//     "message": downloadUrl,
//     "messageType": messaege,
//     "messageTime": DateTime.now().toString(),
//     "senderUserName": sender,
//   });
// }

// Future<File> compressFile(String file) async {
//   File compressedFile = await FlutterNativeImage.compressImage(
//     file,
//     quality: 70,
//   );
//   return compressedFile;
// }

// static Future<File> compressFile(File file) async {
//   File compressedFile = await FlutterNativeImage.compressImage(
//     file.path,
//     quality: 70,
//   );
//   return compressedFile;
// }
}
