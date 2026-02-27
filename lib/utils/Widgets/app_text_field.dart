import 'package:get/get.dart';

import '../../Utils/app_imports/app_imports.dart';
import '../app_imports/app_imports.dart';

// ignore: must_be_immutable
class AppTextField extends StatefulWidget {
  String hint;
  TextEditingController? controller;
  bool isPrefix;
  bool isSuffix;
  bool isEnabled;
  bool obscureText;
  Widget icon;
  Widget suffixIcon;
  int maxLines;
  Color? borderColor;
  Color? enableBorderColor;
  BorderRadius borderRadius;
  VoidCallback? onTap;
  TextInputType? textInputType;
  final ValueChanged<String>? onChanged;

  AppTextField(
      {Key? key,
      this.hint = '',
      this.controller,
      this.onChanged,
      this.borderRadius = BorderRadius.zero,
      this.isPrefix = false,
      this.isSuffix = false,
      this.isEnabled = true,
      this.obscureText = false,
      this.onTap,
      this.borderColor = Colors.grey,
      this.enableBorderColor = AppColors.PRIMARY_COLOR,
      this.maxLines = 1,
      this.icon = const SizedBox(),
      this.suffixIcon = const SizedBox(),
      this.textInputType = TextInputType.text})
      : super(key: key);

  @override
  State<AppTextField> createState() => _AppTextFieldState();
}

class _AppTextFieldState extends State<AppTextField> {
  @override
  Widget build(BuildContext context) {
    return SizedBox(
      height: 50,
      child: TextFormField(
        enabled: widget.isEnabled,

        style: TextStyle(
          fontSize: 14,
          color: Get.isDarkMode ? AppColors.WHITE_COLOR : AppColors.BLACK,
        ),
        inputFormatters: widget.textInputType == TextInputType.number
            ? <TextInputFormatter>[
                FilteringTextInputFormatter.allow(RegExp(r'\d')),
              ]
            : null,
        keyboardType: widget.textInputType,
        maxLines: widget.maxLines,
        onTap: widget.onTap,
        obscureText: widget.obscureText,
        autovalidateMode: AutovalidateMode.always,
        cursorColor: AppColors.PRIMARY_COLOR,
        controller: widget.controller,
        onChanged: widget.onChanged,
        decoration: InputDecoration(
            suffixIcon: widget.isSuffix == false ? null : widget.suffixIcon,
            prefixIcon: widget.isPrefix ? widget.icon : null,
            disabledBorder: OutlineInputBorder(
              borderRadius: widget.borderRadius,
              borderSide:
                  BorderSide(color: widget.borderColor!.withAlpha(80)),
            ),
            enabledBorder: OutlineInputBorder(
              borderRadius: widget.borderRadius,
              borderSide:
                  BorderSide(color: widget.borderColor!.withAlpha(80)),
            ),
            focusedBorder: OutlineInputBorder(
              borderRadius: widget.borderRadius,
              borderSide:
                  BorderSide(color: widget.enableBorderColor!.withAlpha(80)),
            ),
            filled: true,
            isDense: true,
            fillColor: Colors.transparent,
            hintText: widget.hint,
            hintStyle: TextStyle(
                fontFamily: 'Nunito',
                fontSize: 16,
                color: widget.borderColor!.withOpacity(.8))),
      ),
    );
  }
}
