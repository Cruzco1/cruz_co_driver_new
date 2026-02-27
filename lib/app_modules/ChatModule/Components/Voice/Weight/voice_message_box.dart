import 'package:flutter/material.dart';
import 'package:flutter_svg/svg.dart';

import '../../../../../utils/Themes/AppColors.dart';
import '../../../../../utils/Widgets/container_corner.dart';
import '../../../../../utils/constants/app_images.dart';
import '../../../Chat/Widget/message_time_tick.dart';

Widget VoiceMessageBox(String sender, String message, String time,
    String currentUser, bool isPlaying, String status) {
  return Column(
    crossAxisAlignment: sender == currentUser
        ? CrossAxisAlignment.end
        : CrossAxisAlignment.start,
    children: [
      ContainerCorner(
        marginAll: 16,
        width: 215,
        colors: [
          sender == currentUser
              ? AppColors.SCAFFOLD_BLUE_BACKGROUND
              : AppColors.WHITE_COLOR,
          sender == currentUser
              ? AppColors.SCAFFOLD_BLUE_BACKGROUND
              : AppColors.WHITE_COLOR,
        ],
        marginLeft: 5,
        radiusTopLeft: 10.0,
        radiusTopRight: 10.0,
        radiusBottomRight: sender == currentUser ? 0 : 10.0,
        radiusBottomLeft: sender == currentUser ? 10.0 : 0.0,
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.end,
          children: [
            Row(
              mainAxisSize: MainAxisSize.min,
              children: [
                // Obx(()=>

                Padding(
                  padding: const EdgeInsets.all(8.0),
                  child: /*voiceController.currentIndex.value==index.toString()*/
                      isPlaying
                          ? Icon(
                              Icons.pause,
                              color: sender == currentUser
                                  ? AppColors.WHITE_COLOR
                                  : AppColors.PRIMARY_COLOR,
                            )
                          : Icon(
                              Icons.play_arrow,
                              color: sender == currentUser
                                  ? AppColors.WHITE_COLOR
                                  : AppColors.PRIMARY_COLOR,
                            ),
                ),
                //   ),
                Padding(
                  padding: const EdgeInsets.only(right: 10),
                  child: SvgPicture.asset(
                    AppImages.soundWave,
                    color: sender == currentUser
                        ? AppColors.WHITE_COLOR
                        : AppColors.BLACK,
                  ),
                )
              ],
            ),
            Padding(
              padding: const EdgeInsets.only(right: 8.0, left: 8, bottom: 8),
              child: MessageTimeAndTick(time, status, sender, currentUser),
            ),

            /*    AppText(
                  title:
                      time,
                  color: sender == currentUser
                      ? Colors.white
                      : Colors.black,
                  size: 8),*/
          ],
        ),
      ),
    ],
  );
}
