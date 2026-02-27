import 'package:intl/intl.dart';

import '../../app_modules/manifest/controller/manifest_controller.dart';
import '../app_imports/app_imports.dart';

class LiteRollingSwitch extends StatefulWidget {
  final bool value;
  final double width;
  final Function(bool) onChanged;
  final String textOff;
  final Color textOffColor;
  final String textOn;
  final Color textOnColor;
  final Color colorOn;
  final Color colorOff;
  final double textSize;
  final double borderRadius;
  final Duration animationDuration;
  final IconData iconOn;
  final IconData iconOff;
  final Function onTap;
  final Function onDoubleTap;
  final Function onSwipe;
  final bool isConfirm;

  LiteRollingSwitch({
    this.value = false,
    this.width = 130,
    this.textOff = "Off",
    this.textOn = "On",
    this.textSize = 14.0,
    this.colorOn = Colors.green,
    this.colorOff = Colors.red,
    this.iconOff = Icons.flag,
    this.iconOn = Icons.check,
    this.animationDuration = const Duration(milliseconds: 600),
    this.textOffColor = Colors.white,
    this.textOnColor = Colors.black,
    required this.onTap,
    required this.onDoubleTap,
    required this.onSwipe,
    required this.onChanged,
    this.borderRadius = 50,
    this.isConfirm = false,
  });

  @override
  _RollingSwitchState createState() => _RollingSwitchState();
}

class _RollingSwitchState extends State<LiteRollingSwitch>
    with SingleTickerProviderStateMixin {
  late AnimationController animationController;
  late Animation<double> animation;
  late bool turnState;
  final manifestController = Get.put(ManifestController());

  double value = 0.0;

  @override
  void dispose() {
    animationController.dispose();
    super.dispose();
  }

  @override
  void initState() {
    super.initState();
    animationController = AnimationController(
      vsync: this,
      lowerBound: 0.0,
      upperBound: 1.0,
      duration: widget.animationDuration,
    );
    animation =
        CurvedAnimation(parent: animationController, curve: Curves.easeInOut);
    animationController.addListener(() {
      setState(() {
        value = animation.value;
      });
    });
    turnState = widget.value;

    WidgetsBinding.instance.addPostFrameCallback((_) {
      setState(() {
        if (turnState) {
          animationController.forward();
        } else {
          animationController.reverse();
        }
      });
    });
  }

  @override
  void didUpdateWidget(LiteRollingSwitch oldWidget) {
    super.didUpdateWidget(oldWidget);
    if (oldWidget.value != widget.value ||
        oldWidget.isConfirm != widget.isConfirm) {
      turnState = widget.value;
      setState(() {
        if (turnState) {
          animationController.forward();
        } else {
          animationController.reverse();
        }
      });
    }
  }

  @override
  Widget build(BuildContext context) {
    Color? transitionColor = Color.lerp(widget.colorOff, widget.colorOn, value);

    return GestureDetector(
      // onDoubleTap: () {
      //   if (!widget.isConfirm && !turnState) {
      //     widget.onDoubleTap(); // Trigger confirmation sheet
      //   } else if (widget.isConfirm) {
      //     _action(); // Toggle state only if isConfirm is true
      //     widget.onDoubleTap();
      //   }
      // },
      onTap: () {
        if (!widget.isConfirm && !turnState) {
          widget.onTap(); // Trigger confirmation sheet
        } else if (widget.isConfirm) {
          _action(); // Toggle state only if isConfirm is true
          widget.onTap();
        }
      },
      // onPanEnd: (details) {
      //   if (!widget.isConfirm && !turnState) {
      //     widget.onSwipe(); // Trigger confirmation sheet
      //   } else if (widget.isConfirm) {
      //     _action(); // Toggle state only if isConfirm is true
      //     widget.onSwipe();
      //   }
      // },
      child: Container(
        padding: const EdgeInsets.all(5),
        width: widget.width,
        decoration: BoxDecoration(
          color: transitionColor,
          borderRadius: BorderRadius.circular(widget.borderRadius),
        ),
        child: Stack(
          children: <Widget>[
            Transform.translate(
              offset: isRTL(context)
                  ? Offset(-10 * value, 0)
                  : Offset(10 * value, 0),
              child: Opacity(
                opacity: (1 - value).clamp(0.0, 1.0),
                child: Row(
                  mainAxisAlignment: MainAxisAlignment.center,
                  children: [
                    Container(
                      padding: isRTL(context)
                          ? const EdgeInsets.only(left: 10)
                          : const EdgeInsets.only(right: 10),
                      alignment: isRTL(context)
                          ? Alignment.centerLeft
                          : Alignment.centerRight,
                      height: 40,
                      child: AppText(
                        text: widget.textOff,
                        color: widget.textOffColor,
                        size: widget.textSize,
                      ),
                    ),
                  ],
                ),
              ),
            ),
            Transform.translate(
              offset: isRTL(context)
                  ? Offset(-10 * (1 - value), 0)
                  : Offset(10 * (1 - value), 0),
              child: Opacity(
                opacity: value.clamp(0.0, 1.0),
                child: Row(
                  mainAxisAlignment: MainAxisAlignment.center,
                  children: [
                    Container(
                      padding: isRTL(context)
                          ? const EdgeInsets.only(right: 5)
                          : const EdgeInsets.only(left: 5),
                      alignment: isRTL(context)
                          ? Alignment.centerRight
                          : Alignment.centerLeft,
                      height: 40,
                      child: AppText(
                        text: widget.textOn,
                        color: widget.textOnColor,
                        size: widget.textSize,
                      ),
                    ),
                  ],
                ),
              ),
            ),
            Transform.translate(
              offset: isRTL(context)
                  ? Offset((-widget.width + 50) * value, 0)
                  : Offset((widget.width - 50) * value, 0),
              child: Transform.rotate(
                angle: 0,
                child: Container(
                  height: 40,
                  width: 40,
                  alignment: Alignment.center,
                  decoration: BoxDecoration(
                    borderRadius: BorderRadius.circular(widget.borderRadius),
                    color: AppColors.PRIMARY_COLOR,
                  ),
                  child: Stack(
                    children: <Widget>[
                      // Center(
                      //   child: Opacity(
                      //     opacity: (1 - value).clamp(0.0, 1.0),
                      //     child: Icon(
                      //       widget.iconOff,
                      //       size: 25,
                      //       color: transitionColor,
                      //     ),
                      //   ),
                      // ),
                      // Center(
                      //   child: Opacity(
                      //     opacity: value.clamp(0.0, 1.0),
                      //     child: Icon(
                      //       widget.iconOn,
                      //       size: 21,
                      //       color: transitionColor,
                      //     ),
                      //   ),
                      // ),
                    ],
                  ),
                ),
              ),
            ),
          ],
        ),
      ),
    );
  }

  _action() {
    _determine(
        changeState:
            widget.isConfirm); // Toggle state only if isConfirm is true
  }

  _determine({bool changeState = false}) {
    setState(() {
      if (changeState) {
        turnState = !turnState;
        (turnState)
            ? animationController.forward()
            : animationController.reverse();
        widget.onChanged(turnState);
      } else {
        (turnState)
            ? animationController.forward()
            : animationController.reverse();
      }
    });
  }
}

bool isRTL(BuildContext context) {
  return Bidi.isRtlLanguage(Localizations.localeOf(context).languageCode);
}
