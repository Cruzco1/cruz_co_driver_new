import 'package:flutter/material.dart';
import 'package:intl/intl.dart';
import 'package:timezone/standalone.dart' as tz;
import 'package:universal_platform/universal_platform.dart';

import '../../utils/Constants/api_constant.dart';
import '../../utils/Themes/AppColors.dart';
import '../../utils/Widgets/AppText.dart';

class QuickHelp {
  static bool isMobile() {
    if (isWebPlatform()) {
      return false;
    } else if (isAndroidPlatform()) {
      return true;
    } else if (isIOSPlatform()) {
      return true;
    } else {
      return false;
    }
  }

  static DateTime parisDateCustom(String dateTime) {
    print('date time to convert $dateTime');
    DateTime input = DateFormat('yyyy-MM-dd HH:mm:ss').parse(dateTime);
    tz.initializeTimeZone('data/latest_10y.tzf');
    var detroit = tz.getLocation(ApiConstant.parisTimeString);
    var now = tz.TZDateTime.from(input, detroit);
    String nowDate = DateFormat('yyyy-MM-dd HH:mm:ss').format(now);
    DateTime formateNow = DateFormat('yyyy-MM-dd HH:mm:ss').parse(nowDate);
    return formateNow;
  }

  static DateTime parisDateCurrent() {
    tz.initializeTimeZone('data/latest_10y.tzf');
    var detroit = tz.getLocation(ApiConstant.parisTimeString);
    var now = tz.TZDateTime.now(detroit);
    String nowDate = DateFormat('yyyy-MM-dd HH:mm:ss').format(now);
    DateTime formateNow = DateFormat('yyyy-MM-dd HH:mm:ss').parse(nowDate);
    return formateNow;
  }

  static bool chatEnabled(String orderDate) {
    // return true;
    print("-------incoming date:$orderDate");
    DateTime input = DateFormat('yyyy-MM-dd HH:mm').parse(orderDate);
    var now = DateTime.now();
    Duration diff = input.difference(now);
    // Duration diff = now.difference(input);
    print(
        "--------------- difference: ${diff.inHours}:${diff.inMinutes} -------${(diff.inMinutes) <= 60} ");
    return (diff.inMinutes) <= 60;
  }

  static bool isWebPlatform() {
    return UniversalPlatform.isWeb;
  }

  static bool isAndroidPlatform() {
    return UniversalPlatform.isAndroid;
  }

  static bool isFuchsiaPlatform() {
    return UniversalPlatform.isFuchsia;
  }

  static bool isIOSPlatform() {
    return UniversalPlatform.isIOS;
  }

  static void showDialogPermission(
      {required BuildContext context,
      String? message,
      String? title,
      required String? confirmButtonText,
      VoidCallback? onPressed,
      bool? dismissible = true}) {
    showDialog(
      barrierDismissible: dismissible!,
      context: context,
      builder: (BuildContext context) {
        return AlertDialog(
          scrollable: false,
          backgroundColor: AppColors.WHITE_COLOR,
          elevation: 2,
          clipBehavior: Clip.hardEdge,
          shape: const RoundedRectangleBorder(
              borderRadius: BorderRadius.all(Radius.circular(10.0))),
          title: SizedBox(
            // width: Responsive.isMobile(context) ? null : 200,
            child: AppText(
              text: title!,
              size: 20,
              fontWeight: FontWeight.bold,
              textAlign: TextAlign.center,
            ),
          ),
          content: SizedBox(
            // width: Responsive.isMobile(context) ? null : 300,
            child: Column(
              mainAxisSize: MainAxisSize.min,
              children: [
                AppText(
                  text: message!,
                  textAlign: TextAlign.center,
                  color: AppColors.BLACK,
                ),
                RoundedGradientButton(
                  text: confirmButtonText!,
                  //width: 150,
                  height: 48,
                  marginLeft: 30,
                  marginRight: 30,
                  marginBottom: 10,

                  borderRadius: 60,
                  textColor: Colors.white,
                  borderRadiusBottomLeft: 15,
                  colors: [
                    AppColors.SCAFFOLD_BLUE_BACKGROUND,
                    AppColors.SCAFFOLD_BLUE_BACKGROUND.withOpacity(0.5)
                  ],
                  marginTop: 30,
                  fontSize: 15,
                  onTap: () {
                    if (onPressed != null) {
                      onPressed();
                    }
                  },
                ),
              ],
            ),
          ),
        );
      },
    );
  }
}

class RoundedGradientButton extends StatelessWidget {
  final Function? onTap;
  final double? marginTop;
  final double? marginLeft;
  final double? marginRight;
  final double? marginBottom;
  final String text;
  final TextAlign? textAlign;
  final double? width;
  final double? height;
  final double? fontSize;
  final double? borderRadius;
  final double? borderRadiusTopLeft;
  final double? borderRadiusTopRight;
  final double? borderRadiusBottomLeft;
  final double? borderRadiusBottomRight;
  final Color? textColor;
  final Color? shadowColor;
  final List<Color> colors;
  final FontWeight? fontWeight;

  const RoundedGradientButton({
    Key? key,
    required this.text,
    this.fontWeight,
    this.textAlign,
    this.marginTop = 0,
    this.marginLeft = 0,
    this.marginRight = 0,
    this.marginBottom = 0,
    this.fontSize,
    this.width,
    this.height,
    this.borderRadius,
    this.borderRadiusTopLeft = 0,
    this.borderRadiusTopRight = 0,
    this.borderRadiusBottomLeft = 0,
    this.borderRadiusBottomRight = 0,
    this.textColor,
    this.shadowColor,
    this.colors = const [Colors.red, Colors.blue],
    this.onTap,
  }) : super(key: key);

  @override
  Widget build(BuildContext context) {
    Size size = MediaQuery.of(context).size;

    final ButtonStyle flatButtonStyle = TextButton.styleFrom(
      padding: EdgeInsets.all(0.0),
      shadowColor: shadowColor != null ? shadowColor : colors[0],
      shape: RoundedRectangleBorder(
        borderRadius: borderRadius != null
            ? BorderRadius.all(Radius.circular(borderRadius!))
            : BorderRadius.only(
                topLeft: Radius.circular(borderRadiusTopLeft!),
                topRight: Radius.circular(borderRadiusTopRight!),
                bottomLeft: Radius.circular(borderRadiusBottomLeft!),
                bottomRight: Radius.circular(borderRadiusBottomRight!),
              ),
      ),
    );

    return Container(
      width: width,
      height: height,
      margin: EdgeInsets.only(
          left: marginLeft!,
          top: marginTop!,
          bottom: marginBottom!,
          right: marginRight!),
      child: ElevatedButton(
        onPressed: onTap as void Function()?,
        style: flatButtonStyle,
        child: Ink(
          width: size.width,
          decoration: BoxDecoration(
            gradient: LinearGradient(
              colors: colors,
              begin: Alignment.centerLeft,
              end: Alignment.centerRight,
            ),
            borderRadius: borderRadius != null
                ? BorderRadius.all(Radius.circular(borderRadius!))
                : BorderRadius.only(
                    topLeft: Radius.circular(borderRadiusTopLeft!),
                    topRight: Radius.circular(borderRadiusTopRight!),
                    bottomLeft: Radius.circular(borderRadiusBottomLeft!),
                    bottomRight: Radius.circular(borderRadiusBottomRight!),
                  ),
          ),
          child: Container(
            width: size.width,
            constraints: BoxConstraints(maxWidth: 300.0, minHeight: 50.0),
            alignment: Alignment.center,
            child: Text(
              text,
              textAlign: textAlign,
              style: TextStyle(
                fontSize: fontSize,
                color: textColor,
                fontWeight: fontWeight,
              ),
            ),
          ),
        ),
      ),
    );
  }
}
