import 'package:flutter/cupertino.dart';
// import 'package:flutter_sound/flutter_sound.dart';
import 'package:get/get.dart';
import 'package:path_provider/path_provider.dart';
import 'package:permission_handler/permission_handler.dart';

import '../../../../../utils/Widgets/AppText.dart';
import '../../../Chat/Controller/chat_controller.dart';
import '../../../quick_type.dart';

class VoiceController extends GetxController {
  final chatController = Get.put(ChatController());

  // FlutterSoundPlayer myPlayer = FlutterSoundPlayer();
  // FlutterSoundRecorder _myRecorder = FlutterSoundRecorder();
  // FlutterSound flutterSound = FlutterSound();

  String _myPath = "";
  var isLoading = false.obs;
  var globalVoiceUrl = ''.obs;
  var globalVoiceDuration = ''.obs;
  var isPlayingVoice = false.obs;
  var showVoiceRecorderArea = false.obs;

  checkMicPermission(BuildContext context) async {
    var status = await Permission.microphone.status;
    if (status.isGranted) {
      startRecording();
    } else {
      QuickHelp.showDialogPermission(
          // ignore: use_build_context_synchronously
          context: context,
          title: "permissions_for_microphone".tr,
          message: "permissions_for_microphone_des".tr,
          confirmButtonText: "allow".tr,
          onPressed: () async {
            Get.back();
            requestMicrophonePermission(context);
          });
    }
  }

  Future<void> startRecording() async {
    // Initialized.fullyInitialized;

    // _myRecorder = FlutterSoundRecorder();

    // var tempDir = await getTemporaryDirectory();
    // _myPath = '${tempDir.path}/flutter_sound.aac';

    // _myRecorder.startRecorder(
    //   toFile: _myPath,
    // );

    showVoiceRecorderArea.value = true;
  }

  Future<void> stopRecording(bool isCancel) async {
    // await _myRecorder.stopRecorder();
    // if (isCancel) {
    //   isLoading.value = false;
    //   showVoiceRecorderArea.value = false;
    // }
  }

  Future<void> saveVoiceMessage(
      {String? receiverId,
      String? userId,
      String? targetFcmToken,
      String? myFcmToken,
      String? orderId}) async {
    isLoading.value = true;
    await stopRecording(false);

    // audioFile = ParseFile(File(_myPath), name: "voice.aac");

/*    final player = AudioPlayer();
    //   if (audioFile != null) {
    var duration = await player.setFilePath(_myPath);*/

    await chatController.addMessage(
      targetId: receiverId!,
      // widget.currentid,
      currentId: userId!,
      message: _myPath,
      messageType: 'Voice',
      fcmToken: '$targetFcmToken',
      myFcm: myFcmToken,
      orderId: orderId,
      roomIdForCall: '',
    );

    isLoading.value = false;
    showVoiceRecorderArea.value = false;

    //  await  uploadAudio(sender!,receiver!);

    // }
  }

/*  uploadAudio(AppUser sender, AppUser receiver)async {
    var firebaseStorageRef = FirebaseStorage.instance
        .ref()
        .child(
        'VoiceNotes/audio${DateTime.now().millisecondsSinceEpoch.toString()}.mp3');

    await firebaseStorageRef.putFile(File(_myPath)).then((value) async{
      print('##############done#########');
      var audioURL = await value.ref.getDownloadURL();



      String strVal = audioURL.toString();


      await FirebaseFirestore.instance
          .collection('messages')
          .doc(sender!.userName)
          .collection(receiver!.userName as String)
          .doc()
          .set({
        "message":strVal,
        "messageType":'voice',
        "messageTime": DateTime.now().toString(),
        "senderUserName": sender!.userName,
      });
      await FirebaseFirestore.instance
          .collection('messages')
          .doc(receiver!.userName as String)
          .collection(sender!.userName as String)
          .doc()
          .set({
        "message":strVal,
        "messageType":'voice',
        "messageTime": DateTime.now().toString(),
        "senderUserName": sender!.userName,
      });
      showVoiceRecorderArea.value = false;
    }).catchError((e) {
      print(e);
      showVoiceRecorderArea.value = false;
    });
  }*/
  payAndPause(String voiceUrl, {VoidCallback? onComplete}) async {
    //  var recoder= await _myRecorder.openRecorder();

    if (voiceUrl == globalVoiceUrl.value) {
      isPlayingVoice.value = false;
      pausePlayer(voiceUrl);
    } else {
      isPlayingVoice.value = true;
      globalVoiceUrl.value = voiceUrl;
      globalVoiceDuration.value = "Playing";

      play(voiceUrl, onComplete: onComplete);
    }
  }

  void play(String voiceUrl, {VoidCallback? onComplete}) async {
    // await myPlayer.openPlayer();
    // await myPlayer.startPlayer(
    //     fromURI: voiceUrl,
    //     codec: Codec.aacADTS,
    //     whenFinished:
    //  onComplete /* () {
// isPlayingVoice.value=false;
//           globalVoiceUrl.value = "";
//           globalVoiceDuration.value = "Finished";

//       },*/
//         );
  }

  Future<void> pausePlayer(String voiceUrl) async {
    // if (myPlayer.isPlaying) {
    //   await myPlayer.pausePlayer();

    //   globalVoiceUrl.value = "";
    //   globalVoiceDuration.value = "Pause";
    // } else if (myPlayer.isPaused) {
    //   await myPlayer.resumePlayer();

    //   globalVoiceUrl.value = "";
    //   globalVoiceDuration.value = "Resume";
    // } else {
    //   play(voiceUrl);
    // }
  }

  Future<void> stopPlayer() async {
    globalVoiceUrl.value = "";
    globalVoiceDuration.value = "";

    // await myPlayer.stopPlayer();
  }

  Future<void> requestMicrophonePermission(BuildContext context) async {
    var asked = await Permission.microphone.request();

    if (asked.isGranted) {
      startRecording();
    } else if (asked.isDenied) {
      Get.defaultDialog(content: AppText(text: 'Access denied'));
    } else if (asked.isPermanentlyDenied) {
      QuickHelp.showDialogPermission(
          // ignore: use_build_context_synchronously
          context: context,
          title: "permissions.microphone_access_denied",
          confirmButtonText: "permissions.okay_settings",
          message: "permissions.microphone_access_denied_explain",
          onPressed: () {
            Get.back();
            openAppSettings();
          });
    }
  }

/*     ======Audio stuff ends here======     */
}
