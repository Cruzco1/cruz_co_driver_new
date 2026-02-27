import 'package:flutter/material.dart';
import 'package:get/get.dart';

import '../../../../utils/Themes/AppColors.dart';
import '../../../../utils/Widgets/AppText.dart';
import '../../../../utils/constants/app_images.dart';
import '../../Components/Images/Controller/image_controller.dart';
import '../../Components/Voice/Controller/voice_controller.dart';
import '../Controller/chat_controller.dart';

final messageController = TextEditingController();

//final _formKey = GlobalKey<FormState>();
// ignore: must_be_immutable
class AddMessageRow extends StatefulWidget {
  AddMessageRow(
      {required this.receiverId,
      required this.currentid,
      // required this.userId,
      required this.targetFcmToken,
      required this.orderId,
      required this.myFcm,
      Key? key})
      : super(key: key);
  String receiverId;
  String currentid;

  // int userId;
  String targetFcmToken;
  String orderId;
  String myFcm;

  @override
  State<AddMessageRow> createState() => _AddMessageRowState();
}

class _AddMessageRowState extends State<AddMessageRow> {
  VoiceController voiceController = Get.put(VoiceController());
  ChatController chatController = Get.put(ChatController());

  ImageController imageController = Get.put(ImageController());

  // TextEditingController messageController = TextEditingController();

  @override
  Widget build(BuildContext context) {
    return Row(
      children: [
        Container(
          // height: 80,
          width: Get.width * 0.79,
          //double.infinity,
          margin: EdgeInsets.all(12),
          decoration: BoxDecoration(
              color: AppColors.WHITE_COLOR,
              //   border: Border.all(color: AppColors.blue),
              borderRadius: BorderRadius.circular(30)),
          child: Padding(
            padding: const EdgeInsets.symmetric(horizontal: 7, vertical: 8),
            child: Obx(
              () => (!voiceController.showVoiceRecorderArea.value)
                  ? Row(
                      mainAxisAlignment: MainAxisAlignment.spaceBetween,
                      children: [
                        Container(
                          width: Get.width * 0.57,
                          decoration: BoxDecoration(
                              color: AppColors.WHITE_COLOR,
                              //   border: Border.all(color: AppColors.blue),
                              borderRadius: BorderRadius.circular(30)),
                          child: Padding(
                            padding: const EdgeInsets.symmetric(horizontal: 10),
                            child: TextField(
                              // key: Setup.formKey,
                              controller: messageController,
                              maxLines: 5,
                              autofocus: false,

                              onChanged: (value) {
                                setState(() {});
                              },
                              textAlign: TextAlign.start,
                              minLines: 1,
                              // expands: true,
                              decoration: InputDecoration(
                                  contentPadding: EdgeInsets.zero,
                                  hintText: "TypeMessage".tr,
                                  hintStyle:
                                      TextStyle(color: Colors.grey.shade500),
                                  border: InputBorder.none),
                            ),
                          ),
                        ),

                        const SizedBox(
                          width: 20,
                        ),
                        // GestureDetector(
                        //   onTap: () {
                        //     Get.bottomSheet(Container(
                        //       height: Get.height * 0.3,
                        //       color: AppColors.WHITE_COLOR,
                        //       child: Column(
                        //         children: [
                        //           SizedBox(
                        //             height: Get.height * 0.02,
                        //           ),
                        //           AppText(
                        //             text: 'select_one_please'.tr,
                        //             color: AppColors.PRIMARY_COLOR,
                        //             // fontFamily: Weights.medium,
                        //           ),
                        //           SizedBox(
                        //             height: Get.height * 0.04,
                        //           ),
                        //           Row(
                        //             mainAxisAlignment:
                        //                 MainAxisAlignment.spaceEvenly,
                        //             children: [
                        //               bottomSheetInideWidget(
                        //                 ontap: () async {
                        //                   Get.back();
                        //                   await imageController.pickImage(
                        //                       ImageSource.camera,
                        //                       widget.receiverId,
                        //                       widget.currentid.toString(),
                        //                       "image",
                        //                       widget.targetFcmToken,
                        //                       widget.myFcm,
                        //                       widget.orderId);
                        //                 },
                        //                 title: 'camera'.tr,
                        //                 icon: Icons.camera_alt,
                        //                 isImage: false,
                        //               ),
                        //               bottomSheetInideWidget(
                        //                 ontap: () async {
                        //                   Get.back();
                        //                   await imageController.pickImage(
                        //                       ImageSource.gallery,
                        //                       widget.receiverId,
                        //                       widget.currentid.toString(),
                        //                       "image",
                        //                       widget.targetFcmToken,
                        //                       widget.myFcm,
                        //                       widget.orderId);
                        //                 },
                        //                 title: 'gallery'.tr,
                        //                 icon: Icons.folder_copy,
                        //                 isImage: false,
                        //               ),
                        //
                        //             ],
                        //           ),
                        //
                        //         ],
                        //       ),
                        //     ));
                        //   },
                        //   child: Icon(
                        //     Icons.attachment,
                        //     color: AppColors.SCAFFOLD_BLUE_BACKGROUND,
                        //   ),
                        // ),
                        // const SizedBox(
                        //   width: 10,
                        // ),
                      ],
                    )
                  : Row(
                      mainAxisAlignment: MainAxisAlignment.spaceBetween,
                      children: [
                        if (!voiceController.isLoading.value)
                          GestureDetector(
                            onTap: () async {
                              await voiceController.stopRecording(true);
                            },
                            child: Icon(
                              Icons.close,
                              color: AppColors.RED_COLOR,
                            ),
                          ),
                        SizedBox(
                          width: voiceController.isLoading.value
                              ? Get.width * 0.27
                              : Get.width * 0.15,
                        ),
                        AppText(
                            text: voiceController.isLoading.value
                                ? 'sending'.tr
                                : 'recording'.tr,
                            size: 16),
                        SizedBox(
                          width: Get.width * 0.15,
                          height: Get.height * 0.067,
                        ),
                      ],
                    ),
            ),
          ),
        ),
        Obx(() => voiceController.isLoading.value
                ? CircularProgressIndicator()
                : voiceController.showVoiceRecorderArea.value
                    ? GestureDetector(
                        onTap: () async {
                          await voiceController.saveVoiceMessage(
                            receiverId: widget.receiverId,
                            orderId: widget.orderId,
                            targetFcmToken: widget.targetFcmToken,
                            myFcmToken: widget.myFcm,
                            userId: widget.currentid.toString(),
                          );
                        },
                        child: CircleAvatar(
                          backgroundColor: AppColors.SCAFFOLD_BLUE_BACKGROUND,
                          child: Container(
                              width: 20,
                              height: 20,
                              child: Image.asset(
                                AppImages.send,
                                color: AppColors.WHITE_COLOR,
                              )),
                        ),
                      )
                    : InkWell(
                        onTap: () {
                          // print(
                          //     "--------->>>>>Receiver ID " + widget.receiverId);
                          // // print("--------->>>>>Current ID " + widget.currentid);
                          // print("--------->>>>>Current ID " + userId.toString());

                          // return;

                          debugPrint('onTap - addMessage');

                          if (messageController.text.trim().isEmpty) {
                            return;
                          }
                          chatController.addMessage(
                            currentId: widget.currentid.toString(),
                            fcmToken: widget.targetFcmToken,
                            myFcm: widget.myFcm,
                            message: messageController.text.trim(),
                            orderId: widget.orderId,
                            targetId: widget.receiverId,
                            messageType: 'text',
                            roomIdForCall: '',
                          );
                          // chatController.addMessage(
                          //  : widget.receiverId,
                          //   // widget.currentid,
                          //  ,
                          //   messageController.text,
                          //   ,
                          //   widget.targetFcmToken,
                          // );
                          messageController.clear();
                        },
                        child: CircleAvatar(
                          backgroundColor: AppColors.PRIMARY_COLOR,
                          child: Container(
                              width: 20,
                              height: 20,
                              child: Image.asset(
                                AppImages.send,
                                color: AppColors.WHITE_COLOR,
                              )),
                        ),
                      )
            //
            // messageController.text.trim() != ''
            //             ? InkWell(
            //                 onTap: () {
            //                   // print(
            //                   //     "--------->>>>>Receiver ID " + widget.receiverId);
            //                   // // print("--------->>>>>Current ID " + widget.currentid);
            //                   // print("--------->>>>>Current ID " + userId.toString());
            //
            //                   // return;
            //
            //                   debugPrint('onTap - addMessage');
            //
            //                   if (messageController.text.trim().isEmpty) {
            //                     return;
            //                   }
            //                   chatController.addMessage(
            //                     currentId: widget.currentid.toString(),
            //                     fcmToken: widget.targetFcmToken,
            //                     myFcm: widget.myFcm,
            //                     messaege: messageController.text.trim(),
            //                     orderId: widget.orderId,
            //                     targetId: widget.receiverId,
            //                     messageType: 'text',
            //                     roomIdForCall: '',
            //                   );
            //                   // chatController.addMessage(
            //                   //  : widget.receiverId,
            //                   //   // widget.currentid,
            //                   //  ,
            //                   //   messageController.text,
            //                   //   ,
            //                   //   widget.targetFcmToken,
            //                   // );
            //                   messageController.clear();
            //                 },
            //                 child: CircleAvatar(
            //                   backgroundColor: AppColors.SCAFFOLD_BLUE_BACKGROUND,
            //                   child: Container(
            //                       width: 20,
            //                       height: 20,
            //                       child: Image.asset(
            //                         AppImages.send,
            //                         color: AppColors.WHITE_COLOR,
            //                       )),
            //                 ),
            //               )
            //             : GestureDetector(
            //                 onTap: () async {
            //                   voiceController.checkMicPermission(context);
            //                 },
            //                 child: CircleAvatar(
            //                   backgroundColor: AppColors.SCAFFOLD_BLUE_BACKGROUND,
            //                   child: Icon(
            //                     Icons.mic,
            //                     color: AppColors.WHITE_COLOR,
            //                   ),
            //                 ),
            //               )

            ),
      ],
    );
  }
}
