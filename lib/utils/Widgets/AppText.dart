// ignore_for_file: prefer_const_constructors, must_be_immutable

// import 'package:dropper/Utils/app_imports/app_imports.dart';

import '../app_imports/app_imports.dart';


class AppText extends StatelessWidget {
  final String text;
  final double size;
  final TextDecoration underLine;
  final Color? underLineColor;
  final TextAlign textAlign;
  final FontWeight fontWeight;
  final FontStyle fontStyle;
  final int? maxLines;
  final TextOverflow? overflow;
  final Color? color;
  final AppFontFamily fontFamily;
  final TextStyle? style;
  final bool underline; // <-- New flag
  final bool softWrap; // <-- New flag

  const AppText({
    Key? key,
    required this.text,
    this.size = 14,
    this.underLine = TextDecoration.none,
    this.underLineColor,
    this.textAlign = TextAlign.left,
    this.fontWeight = FontWeight.w400,
    this.fontStyle = FontStyle.normal,
    this.maxLines,
    this.overflow,
    this.color,
    this.fontFamily = AppFontFamily.geist,
    this.style,
    this.underline = false, // <-- Default false
    this.softWrap =false,
  }) : super(key: key);

  @override
  Widget build(BuildContext context) {
    final effectiveStyle = style ??
        AppFonts.getFontStyle(
          fontFamily: fontFamily,
          fontSize: size,
          fontWeight: fontWeight,
          fontStyle: fontStyle,
          decoration: underline
              ? TextDecoration.underline
              : underLine,
          decorationColor: underLineColor,
          color: color??AppColors.textColor,
        );

    return Text(
      text,
      textAlign: textAlign,
      maxLines: maxLines,
      overflow: overflow,
      softWrap:softWrap ,
      style: effectiveStyle,
    );
  }
}

enum AppFontFamily {
  inter,
  roboto,
  railway,
  geist,

}

class AppFonts {
  static TextStyle getFontStyle({
    required AppFontFamily fontFamily,
    required double fontSize,
    required FontWeight fontWeight,
    FontStyle fontStyle = FontStyle.normal,
    TextDecoration decoration = TextDecoration.none,
    Color? decorationColor,
    Color? color,
  }) {
    switch (fontFamily) {
      case AppFontFamily.inter:
        return GoogleFonts.inter(
          fontSize: fontSize,
          fontWeight: fontWeight,
          fontStyle: fontStyle,
          decoration: decoration,
          decorationColor: decorationColor,
          color: color,

        );
      case AppFontFamily.railway:
        return GoogleFonts.raleway(
          fontSize: fontSize,
          fontWeight: fontWeight,
          fontStyle: fontStyle,
          decoration: decoration,
          decorationColor: decorationColor,
          color: color,
        );
      case AppFontFamily.geist:
        return TextStyle(
          fontFamily: 'Geist', // ✅ uses the custom font
          fontSize: fontSize,
          fontWeight: fontWeight,
          fontStyle: fontStyle,
          decoration: decoration,
          decorationColor: decorationColor,
          color: color,
        );
      case AppFontFamily.roboto:
      default:
        return GoogleFonts.roboto(
          fontSize: fontSize,
          fontWeight: fontWeight,
          fontStyle: fontStyle,
          decoration: decoration,
          decorationColor: decorationColor,
          color: color,
        );
    }
  }
}

class HyperTxt extends StatelessWidget {
  String text = '';
  double? size;
  Color? color;
  TextAlign? align = TextAlign.center;
  bool? bold = false;
  Function? onTap;

  HyperTxt({
    Key? key,
    required this.onTap,
    required this.text,
    this.bold,
    this.align,
    this.size,
    this.color,
  }) : super(key: key);

  @override
  Widget build(BuildContext context) {
    return GestureDetector(
      onTap: () {},
      child: Text(
        text,
        overflow: TextOverflow.fade,
        textAlign: align,
        style: TextStyle(
          color: color,
          fontSize: size,
          fontWeight: bold == true ? FontWeight.w800 : FontWeight.w200,
        ),
      ),
    );
  }
}

class MultiTxt extends StatelessWidget {
  String firstText;
  String? secondText;
  Color firstColor;
  String firstTextfontFamily;
  String secondTextfontFamily;

  MultiTxt({
    Key? key,
    required this.firstText,
    this.secondText,
    this.firstTextfontFamily = "Light Grold",
    this.secondTextfontFamily = "Light Grold",
    this.firstColor = Colors.black,
  }) : super(key: key);

  @override
  Widget build(BuildContext context) {
    return Text.rich(
      TextSpan(
        children: [
          TextSpan(
            text: firstText,
            style: TextStyle(
                color: firstColor,
                fontSize: 15,
                fontFamily: firstTextfontFamily),
          ),
          TextSpan(
            text: secondText,
            style: TextStyle(
                fontSize: 15,
                color: AppColors.BLACK,
                fontFamily: secondTextfontFamily),
          ),
        ],
      ),
    );
  }
}
