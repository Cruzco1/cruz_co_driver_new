// ignore_for_file: prefer_const_constructors, sized_box_for_WHITE_COLORspace, prefer_typing_uninitialized_variables, must_be_immutable, file_names, avoid_print

import 'dart:convert';

// import 'package:cloud_firestore/cloud_firestore.dart';
// import 'package:firebase_database/firebase_database.dart';
import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:http/http.dart' as http;
import 'package:intl/intl.dart';

import '../../../../utils/Fonts/AppDimensions.dart';
import '../../../../utils/Paddings/AppPaddings.dart';
import '../../../../utils/Themes/AppColors.dart';
import '../../../../utils/Widgets/AppText.dart';
import '../../../../utils/cacheImage/app_image_view.dart';
import '../../../../utils/constants/app_images.dart';
import '../../Components/Images/Controller/image_controller.dart';
import '../../Components/Voice/Controller/voice_controller.dart';
import '../../Components/Voice/Weight/voice_message_box.dart';
import '../../container_with_corner.dart';
import '../Controller/chat_controller.dart';
import '../Models/message_model.dart';
import '../Widget/add_message_row.dart';
import '../Widget/message_time_tick.dart';

class ChatScren extends StatefulWidget {
  String receiverId;
  String currentid;
  final image;
  final name;
  String targetFcmToken;
  String myFcm;
  String orderId;
  bool isChatDriver;

  ChatScren({
    Key? key,
    required this.receiverId,
    required this.currentid,
    required this.image,
    required this.targetFcmToken,
    required this.name,
    required this.myFcm,
    required this.orderId,
    required this.isChatDriver,
  }) : super(key: key);

  @override
  State<ChatScren> createState() => _ChatScrenState();
}

class _ChatScrenState extends State<ChatScren> {
  @override
  void initState() {
    print('Image base url ${widget.image}');

    super.initState();
  }

  @override
  Widget build(BuildContext context) {
    debugPrint('image path ${widget.image}');
    return ChatScrenpage(
      currentid: widget.currentid,
      receiverId: widget.receiverId,
      chatList: 'chatList',
      name: widget.name,
      image: widget.image,
      myfcm: widget.myFcm,
      targetFcmToken: widget.targetFcmToken,
      orderId: widget.orderId,
      isChatDriver: widget.isChatDriver,
    );
  }
}

class ChatScrenpage extends StatefulWidget {
  ChatScrenpage(
      {Key? key,
      this.title = "",
      required this.chatList,
      this.image,
      this.name,
      required this.targetFcmToken,
      required this.myfcm,
      required this.receiverId,
      required this.currentid,
      required this.isChatDriver,
      required this.orderId})
      : super(key: key);
  final image;
  final name;
  final String title;
  final String chatList;
  final String currentid;
  final String receiverId;
  String orderId;
  String myfcm;
  bool isChatDriver;

  String targetFcmToken;

  @override
  _ChatScrenpageState createState() => _ChatScrenpageState();
}

class _ChatScrenpageState extends State<ChatScrenpage> {
  final chatController = Get.put(ChatController());
  VoiceController voiceController = Get.put(VoiceController());
  ImageController imageController = Get.put(ImageController());
  String token =
      'eyJhbGciOiJIUzI1NiIsInR5cCI6IkpXVCJ9.eyJhcGlrZXkiOiJiMjU2YTQyNy03M2JiLTRhMjktYTI3Mi1lMmZlZmI2OTg3NWMiLCJwZXJtaXNzaW9ucyI6WyJhbGxvd19qb2luIl0sImlhdCI6MTY4MDA2NTgyNywiZXhwIjoxODM3ODUzODI3fQ.KPVEhuUHWHJM1Boxuj2xQXSc5S-6lonA9z_6yyZAlns';
 // DatabaseReference? messageRef;

  @override
  void initState() {
    // messageRef = FirebaseDatabase.instance
    //     .ref('FireChatFire/OrderChat/Order_No_${widget.orderId}');
    super.initState();
  }

  var userId = 0;

  TextEditingController messageController = TextEditingController();
  List reportReasons = [
    'dont_like'.tr,
    'spam'.tr,
    'nudity_sexual'.tr,
    'hate_speech'.tr,
    'false_information'.tr,
    'bullying_harassment'.tr,
    'scam_fraud'.tr,
    'property_violation'.tr,
    'something_else'.tr
  ];

  @override
  Widget build(BuildContext context) {
    print("i rebuild");
    return Scaffold(
      appBar: AppBar(
        automaticallyImplyLeading: false,
        backgroundColor: AppColors.PRIMARY_COLOR,
        toolbarHeight: Get.height * .08,
        elevation: 0,
        title: Row(
          mainAxisAlignment: MainAxisAlignment.spaceBetween,
          children: [
            Row(
              children: [
                GestureDetector(
                    onTap: () {
                      Get.back();
                    },
                    child: CircleAvatar(
                      backgroundColor: AppColors.TRANSPARENT_COLOR,
                      child: Center(
                        child: Icon(
                          Icons.arrow_back_ios,
                          size: Get.width * .05,
                          color: Colors.white,
                        ),
                      ),
                    )),
                hSizedBox(width: 5),
                AppProfileCacheImageView(
                    imageUrl: widget.image,
                    width: Get.width * .12,
                    height: Get.width * .12),
                hSizedBox(width: 5),
                Padding(
                  padding: const EdgeInsets.only(left: 10),
                  child: AppText(
                    text: widget.name,
                    color: AppColors.WHITE_COLOR,
                    size: AppDimensions.FONT_SIZE_18,
                  ),
                ),
              ],
            ),
          ],
        ),
      ),
      body: Container(
        decoration: BoxDecoration(
            image: DecorationImage(
          fit: BoxFit.fill,
          image: AssetImage(AppImages.chatBackground),
        )),
        child: Column(
          children: <Widget>[
            Padding(
              padding: const EdgeInsets.all(8.0),
              child: AppText(
                  text: !widget.isChatDriver
                      ? "chatWithUser".tr
                      : "chatWithRestaurant".tr),
            ),
            SizedBox(
              height: Get.height * 0.02,
            ),
            // Expanded(
            //   child: StreamBuilder<DatabaseEvent>(
            //     stream: messageRef?.onValue, // Listening to value changes
            //     builder: (context, AsyncSnapshot<DatabaseEvent> snapshot) {
            //       if (snapshot.connectionState == ConnectionState.waiting) {
            //         return Center(
            //           child: CircularProgressIndicator(),
            //         );
            //       }
            //       // debugPrint(
            //       //     '.........................${snapshot.data!.snapshot.value}');

            //       if (snapshot.hasData &&
            //           snapshot.data!.snapshot.value != null) {
            //         // Parsing the data into a list of ChatMessage
            //         final messagesMap = Map<dynamic, dynamic>.from(
            //           snapshot.data!.snapshot.value as Map<dynamic, dynamic>,
            //         );

            //         RxList<MessageModel?> messages = messagesMap.entries
            //             .map((entry) {
            //               try {
            //                 // Safely cast each entry's value to Map<String, dynamic>
            //                 final Map<String, dynamic> messageData =
            //                     Map<String, dynamic>.from(entry.value as Map);
            //                 return MessageModel.fromMap(messageData);
            //               } catch (e) {
            //                 // Handle cases where the cast fails
            //                 print('Error casting message data: $e');
            //                 return null; // Skip invalid entries
            //               }
            //             })
            //             .where((msg) =>
            //                 msg != null &&
            //                 msg.senderId != null &&
            //                 msg.receiverId != null &&
            //                 (msg.message != null ||
            //                     msg.isImage ==
            //                         true)) // Filter out null or incomplete messages
            //             .toList()
            //             .obs;

            //         return ListView.builder(
            //           physics: BouncingScrollPhysics(),
            //           itemCount: messages.length,
            //           shrinkWrap: true,
            //           reverse: true,
            //           padding: EdgeInsets.only(top: 10, bottom: 10),
            //           itemBuilder: (context, index) {
            //             final msg = messages[index];

            //             if (msg?.senderId != widget.currentid) {
            //               // Update message status to "read" in the database
            //               messageRef
            //                   ?.child(msg?.dateAndTime ?? '')
            //                   .update({'status': 'read'});
            //             }

            //             if (msg?.isImage == true &&
            //                 msg?.imageName?.isNotEmpty == true) {
            //               return Padding(
            //                 padding: const EdgeInsets.all(16),
            //                 child: SizedBox(
            //                   width: 150,
            //                   child: ContainerCorner(
            //                     padding: EdgeInsets.all(8),
            //                     radiusBottomLeft:
            //                         msg?.senderId == widget.currentid ? 20 : 0,
            //                     radiusBottomRight:
            //                         msg?.senderId == widget.currentid ? 0 : 20,
            //                     radiusTopLeft: 20,
            //                     radiusTopRight: 20,
            //                     colors: [
            //                       msg?.senderId == widget.currentid
            //                           ? AppColors.SCAFFOLD_BLUE_BACKGROUND
            //                           : AppColors.WHITE_COLOR,
            //                       msg?.senderId == widget.currentid
            //                           ? AppColors.SCAFFOLD_BLUE_BACKGROUND
            //                           : AppColors.WHITE_COLOR,
            //                     ],
            //                     child: Column(
            //                       crossAxisAlignment:
            //                           msg?.senderId == widget.currentid
            //                               ? CrossAxisAlignment.end
            //                               : CrossAxisAlignment.start,
            //                       children: [
            //                         InkWell(
            //                           onTap: () {
            //                             showDialog(
            //                               context: context,
            //                               builder: (context) {
            //                                 return Container(
            //                                   height: Get.height,
            //                                   width: Get.width,
            //                                   color: AppColors.BLACK
            //                                       .withOpacity(0.8),
            //                                   padding: EdgeInsets.all(24),
            //                                   child: Column(
            //                                     crossAxisAlignment:
            //                                         CrossAxisAlignment.end,
            //                                     children: [
            //                                       GestureDetector(
            //                                         onTap: () {
            //                                           Get.back();
            //                                         },
            //                                         child: Icon(
            //                                           Icons.close,
            //                                           color:
            //                                               AppColors.WHITE_COLOR,
            //                                           size: 40,
            //                                         ),
            //                                       ),
            //                                       Expanded(
            //                                         child: customImage(
            //                                           width: Get.width,
            //                                           imageUrl:
            //                                               msg?.message ?? '',
            //                                         ),
            //                                       ),
            //                                     ],
            //                                   ),
            //                                 );
            //                               },
            //                             );
            //                           },
            //                           child: customImage(
            //                             imageUrl: msg?.message ?? '',
            //                             height: Get.height * .3,
            //                             width: Get.width,
            //                           ),
            //                         ),
            //                         SizedBox(height: 20),
            //                         MessageTimeAndTick(
            //                           '',
            //                           //     _formatDate(msg?.dateAndTime),
            //                           '',
            //                           msg?.senderId ?? '',
            //                           widget.currentid,
            //                         ),
            //                       ],
            //                     ),
            //                   ),
            //                 ),
            //               );
            //             } else {
            //               return messageBody(
            //                 msg?.senderId ?? '',
            //                 msg?.receiverId ?? '',
            //                 widget.currentid,
            //                 msg?.message ?? '',
            //                 '',
            //                 //      _formatDate(msg?.dateAndTime),
            //                 '',
            //               );
            //             }
            //           },
            //         );
            //       } else {
            //         return Center(
            //           child: Text('No messages found'),
            //         );
            //       }
            //     },
            //   ),
            // ),

// Utility function to handle date formatting

            Align(
              alignment: Alignment.bottomLeft,
              child: AddMessageRow(
                receiverId: widget.receiverId,
                currentid: widget.currentid,
                // userId: userId,
                myFcm: widget.myfcm,
                orderId: widget.orderId,
                targetFcmToken: widget.targetFcmToken,
              ),
            ),
          ],
        ),
      ),
    );
  }

  String _formatDate(String? dateAndTime) {
    if (dateAndTime == null || dateAndTime.isEmpty) return 'Invalid Date';

    try {
      // Check if the string contains "GMT" or a timezone
      if (dateAndTime.contains('GMT')) {
        // Remove 'GMT' from the date string and trim any extra spaces
        String cleanedDate = dateAndTime.replaceFirst('GMT', '').trim();

        // Parse the adjusted date
        DateTime date =
            DateFormat("EEE MMM dd yyyy HH:mm:ss Z").parse(cleanedDate);
        return DateFormat('hh:mm a').format(date);
      } else {
        // Handle ISO 8601 formatted date string like '2024-12-27 18:13:10.806846'
        DateTime date = DateTime.parse(dateAndTime);
        return DateFormat('hh:mm a').format(date);
      }
    } catch (e) {
      print('Error parsing date: $e');
      return 'Invalid Date'; // Fallback if parsing fails
    }
  }

  Widget messageBody(String senderId, String receiverId, String currentId,
      String message, String time, String status) {
    print('---------------------------------------');
    print('Receiver ID: $receiverId');
    print('Sender ID: $senderId');
    print('Message: $message');
    print('---------------------------------------');

    return Padding(
      padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 8),
      child: Row(
        mainAxisAlignment: senderId == currentId
            ? MainAxisAlignment.end
            : MainAxisAlignment.start,
        children: [
          SizedBox(
            width: message.toString().length > 30 ? 300 : null,
            child: InkWell(
              onDoubleTap: () {
                print('helo');
              },
              child: ContainerCorner(
                padding: EdgeInsets.all(8),
                radiusBottomLeft: senderId == currentId ? 20 : 0,
                radiusBottomRight: senderId == currentId ? 0 : 20,
                radiusTopLeft: 20,
                radiusTopRight: 20,
                colors: [
                  senderId == currentId
                      ? AppColors.PRIMARY_COLOR
                      : AppColors.WHITE_COLOR,
                  senderId == currentId
                      ? AppColors.PRIMARY_COLOR
                      : AppColors.WHITE_COLOR
                ],
                child: Column(
                  crossAxisAlignment: senderId == currentId
                      ? CrossAxisAlignment.end
                      : CrossAxisAlignment.start,
                  children: [
                    AppText(
                      text: message,
                      color: senderId == currentId
                          ? AppColors.WHITE_COLOR
                          : AppColors.BLACK,
                    ),
                    SizedBox(
                      height: 4,
                    ),
                    MessageTimeAndTick(time, status, senderId, currentId),
                    /* AppText(
                        title:
                            DateFormat('hh:mm a').format(DateTime.parse(time)),
                        color: senderId == userId.toString()
                            ? Colors.WHITE_COLOR
                            : Colors.BLACk,
                        size: 8),*/
                  ],
                ),
              ),
            ),
          ),
        ],
      ),
    );

    /*  return Container(
      padding: EdgeInsets.only(
        left: 16,
        right: 16,
        top: 10,
      ),
      child: Align(
        alignment: senderId == userId.toString()
            ? Alignment.topRight
            : Alignment.topLeft,
        child: Container(
          decoration: BoxDecoration(
            borderRadius: BorderRadius.circular(10),
            color: senderId == userId.toString()
                ? AppColors.SCAFFOLD_BLUE_BACKGROUND.withOpacity(.2)
                : AppColors.SCAFFOLD_BLUE_BACKGROUND.withOpacity(.5),
          ),
          padding: EdgeInsets.all(10),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.end,
            children: [
              AppText(title: message, size: Dimensions.FONT_SIZE_DEFAULT),
            ],
          ),
        ),
      ),
    );*/
  }

  bool getPlayOrPauseIcon(String? voiceUrl) {
    if (voiceUrl != null && voiceUrl == voiceController.globalVoiceUrl.value) {
      return true;
    } else {
      return false;
    }
  }

  bool isClick = true;

////////////////////////creating meeting////////////////////////////////
  Future<String> createMeeting() async {
    setState(() {
      isClick = false;
    });
    final http.Response httpResponse = await http.post(
      Uri.parse("https://api.videosdk.live/v2/rooms"),
      headers: {'Authorization': token},
    );
    print('join meeting response is ${httpResponse.body}');
    setState(() {
      isClick = true;
    });
    return json.decode(httpResponse.body)['roomId'];
  }
}

bottomSheetInideWidget({
  VoidCallback? ontap,
  String? image,
  String? title,
  bool? isImage,
  IconData? icon,
}) {
  return Column(
    children: [
      GestureDetector(
        onTap: ontap,
        child: Container(
          decoration: BoxDecoration(
              borderRadius: BorderRadius.circular(15),
              color: AppColors.PRIMARY_COLOR.withOpacity(.7)),
          child: Padding(
            padding: EdgeInsets.all(16),
            child: isImage == true
                ? Image.asset(
                    image!,
                    color: AppColors.WHITE_COLOR,
                    height: Get.height * 0.05,
                  )
                : Icon(
                    icon!,
                    size: 40,
                    color: AppColors.WHITE_COLOR,
                  ),
          ),
        ),
      ),
      SizedBox(
        height: Get.height * .02,
      ),
      AppText(text: title!)
    ],
  );
}
