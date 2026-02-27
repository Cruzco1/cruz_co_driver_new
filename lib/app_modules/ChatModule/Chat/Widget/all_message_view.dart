/*
import 'package:cloud_firestore/cloud_firestore.dart';
import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:intl/intl.dart';

import '../../../Utils/Theme/AppTheme.dart';
import '../../../Utils/Widgets/container_with_corner.dart';
import '../Models/message_model.dart';
import 'message_time_tick.dart';

class AllMessageView extends StatelessWidget {

  String receiverId;
  String currentid;
   AllMessageView({required this.currentid,required this.receiverId,Key? key}) : super(key: key);

  @override
  Widget build(BuildContext context) {
    return Expanded(
        child: StreamBuilder(
            stream: FirebaseFirestore.instance
                .collection('ChatRoom')
                .doc('${receiverId}-${currentid}')
                .collection('messages')
                .orderBy('messageTime', descending: true)
                .snapshots(),
            builder: ((context, AsyncSnapshot<QuerySnapshot> snapshot) {
              if (snapshot.connectionState == ConnectionState.waiting) {
                return Center(
                  child: CircularProgressIndicator(),
                );
              }

              if (snapshot.hasData) {
                RxList<MessageModel> messages = snapshot.data!.docs
                    .map((e) => MessageModel.fromSnapShot(e))
                    .toList()
                    .obs;

                return ListView.builder(
                  physics: BouncingScrollPhysics(),
                  itemCount: messages.length,
                  // snapshot.data.docs.length,
                  shrinkWrap: true,
                  reverse: true,
                  padding: EdgeInsets.only(top: 10, bottom: 10),
                  // physics: NeverScrollableScrollPhysics(),
                  itemBuilder: (context, index) {
                    String msgType = '';
                    try {
                      msgType = snapshot.data?.docs[index]['messageType'];
                    } catch (e) {
                      print(e.toString());
                    }


                    if(messages[index].sender!=currentid) {
                      FirebaseFirestore.instance.collection(
                          'ChatRoom')
                          .doc('${receiverId}-${currentid}')
                          .collection('messages')
                          .doc(  snapshot.data?.docs[index].id)
                          .update({'status': 'read'});
                      FirebaseFirestore.instance.collection(
                          'ChatRoom')
                          .doc('${widget.currentid}-${widget.receiverId }')
                          .collection('messages')
                          .doc(  snapshot.data?.docs[index].id)
                          .update({'status': 'read'});
                    }


                    if (msgType == 'Voice') {
                      return Obx(() => GestureDetector(
                          onTap: () {
                            // messages.refresh();
                            voiceController.payAndPause(
                                messages[index].message!, onComplete: () {
                              voiceController.isPlayingVoice.value =
                              false;
                              voiceController.globalVoiceUrl.value = "";
                              voiceController.globalVoiceDuration.value =
                              "Finished";
                              messages.refresh();
                            });
                          },
                          child: VoiceMessageBox(
                              snapshot.data!.docs[index]['sender'],
                              snapshot.data!.docs[index]['message'],
                              DateFormat('hh:mm a').format(DateTime.parse(
                                  snapshot.data!.docs[index]
                                  ['messageTime'])),
                              userId.toString(),
                              getPlayOrPauseIcon(
                                  messages[index].message),messages[index].status! )));
                    } else if (msgType == 'image') {
                      return Padding(
                        padding: const EdgeInsets.all(16),
                        child: SizedBox(
                          width: 150,
                          child: InkWell(
                            onDoubleTap: () {
                              print('heello');
                            },
                            onTap: () {
                              showDialog(
                                  context: context,
                                  builder: (context) {
                                    return Container(
                                      height: Get.height,
                                      width: Get.width,
                                      color: AppColors.black
                                          .withOpacity(0.8),
                                      padding: EdgeInsets.all(24),
                                      child: Column(
                                        crossAxisAlignment:
                                        CrossAxisAlignment.end,
                                        children: [
                                          GestureDetector(
                                            onTap: () {
                                              Get.back();
                                            },
                                            child: Icon(
                                              Icons.close,
                                              color: AppColors.blue,
                                              size: 40,
                                            ),
                                          ),
                                          Expanded(
                                              child: Image.network(
                                                messages[index].message!,
                                                fit: BoxFit.contain,
                                              )),
                                        ],
                                      ),
                                    );
                                  });
                            },
                            child: ContainerCorner(
                              padding: EdgeInsets.all(8),
                              radiusBottomLeft: messages[index].sender ==
                                  userId.toString()
                                  ? 20
                                  : 0,
                              radiusBottomRight: messages[index].sender ==
                                  userId.toString()
                                  ? 0
                                  : 20,
                              radiusTopLeft: 20,
                              radiusTopRight: 20,
                              colors: [
                                messages[index].sender ==
                                    userId.toString()
                                    ? AppColors.blue
                                    : AppColors.white,
                                messages[index].sender ==
                                    userId.toString()
                                    ? AppColors.blue
                                    : AppColors.white
                              ],
                              child: Column(
                                crossAxisAlignment:
                                messages[index].sender ==
                                    userId.toString()
                                    ? CrossAxisAlignment.end
                                    : CrossAxisAlignment.start,
                                children: [
                                  Image.network(messages[index].message!),
                                  SizedBox(
                                    height: 20,
                                  ),
                                  MessageTimeAndTick(DateFormat('hh:mm a')
                                      .format(DateTime.parse(
                                      messages[
                                      index].messageTime!)), messages[
                                  index].status!, messages[index].sender!,widget.currentid),

                                  */
/* AppText(
                                              title: DateFormat('hh:mm a').format(
                                                  DateTime.parse(messages[index]
                                                      .messageTime!)),
                                              color: messages[index].sender ==
                                                      userId.toString()
                                                  ? Colors.white
                                                  : Colors.black,
                                              size: 8),*/ /*

                                ],
                              ),
                            ),
                          ),
                        ),
                      );
                    } else {
                      return messageBody(
                        snapshot.data!.docs[index]['sender'].toString(),
                        snapshot.data!.docs[index]['receiver']
                            .toString(),
                        widget.currentid,
                        snapshot.data!.docs[index]['message'],
                        snapshot.data!.docs[index]['messageTime'],
                        snapshot.data!.docs[index]['status'],
                      );
                    }
                  },
                );
              } else {
                return Center(
                  child: CircularProgressIndicator(),
                );
              }
            })));
  }
}
*/
