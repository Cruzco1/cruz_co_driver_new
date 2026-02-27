// ignore_for_file: file_names, must_be_immutable, prefer_const_constructors

import 'package:flutter/material.dart';

import '../../../../utils/Fonts/AppDimensions.dart';
import '../../../../utils/Themes/AppColors.dart';
import '../../../../utils/Widgets/AppText.dart';
import '../Models/ChatMessage.dart';

void main() {
  runApp(MessageWidgetPage());
}

// class MessageWidget extends StatelessWidget {
//   MessageWidget({Key ?key, this.chatMessage}) : super(key: key);
//   ChatMessage ?chatMessage;
//   @override
//   Widget build(BuildContext context) {
//     return MessageWidgetPage(chatMessage: chatMessage!,);
//   }
// }

class MessageWidgetPage extends StatefulWidget {
  MessageWidgetPage({Key? key, this.title = "", this.chatMessage})
      : super(key: key);

  final String title;
  ChatMessage? chatMessage;

  @override
  _MessageWidgetPageState createState() => _MessageWidgetPageState();
}

class _MessageWidgetPageState extends State<MessageWidgetPage> {
  @override
  Widget build(BuildContext context) {
    return Container(
      padding: EdgeInsets.only(
        left: 16,
        right: 16,
        top: 10,
      ),
      child: Align(
        alignment: (!widget.chatMessage!.reciever
            ? Alignment.topLeft
            : Alignment.topRight),
        child: Container(
          decoration: BoxDecoration(
            borderRadius: BorderRadius.circular(10),
            color: (widget.chatMessage!.reciever
                ? AppColors.SCAFFOLD_BLUE_BACKGROUND.withOpacity(.2)
                : AppColors.SCAFFOLD_BLUE_BACKGROUND.withOpacity(.5)),
          ),
          padding: EdgeInsets.all(10),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.end,
            children: [
              AppText(
                  text: widget.chatMessage!.message,
                  size: AppDimensions.FONT_SIZE_16),
            ],
          ),
        ),
      ),
    );
  }
}
