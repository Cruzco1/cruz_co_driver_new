// ignore_for_file: avoid_print, prefer_adjacent_string_concatenation

import 'dart:ui' as ui;

import 'package:http/http.dart' as http;
import 'package:intl/intl.dart';
import 'package:permission_handler/permission_handler.dart';
import 'package:url_launcher/url_launcher.dart';

import 'app_imports/app_imports.dart';
import 'constants/app_constants.dart';

const int imageQualityCompress = 50;

class HelperFunctions {
  String getTimeWithAmPm({DateTime? date}) {
    return DateFormat('hh:mm a').format(date ?? DateTime.now());
  }

  static void launchGoogleMaps({
    String lat = '',
    String lng = '',
  }) async {
    var uri =
        // Uri.parse(
        "google.navigation:q=$lat,$lng&mode=d"
        // )
        ;
    if (!await launchUrl(uri)) {
      if (!await launchUrl(
              // Uri.parse(
              'https://www.google.com/maps/search/?api=1&query=$lat,$lng')
          // )
          ) {
        throw 'Could not launch map url';
      }
      //throw 'Could not launch map url';
    }
    // if (!await launchUrl(Uri.parse(
    //     'https://www.google.com/maps/search/?api=1&query=${myOrderController.selectedPage.value == 1 ? widget.orderDetails.storeLat : widget.orderDetails.dLatitude},${myOrderController.selectedPage.value == 1 ? widget.orderDetails.storeLong : widget.orderDetails.dLongitude}')))
    //   throw 'Could not launch map url';
  }

  Future<bool> checkLocationPermissions() async {
    PermissionStatus status = await Permission.location.status;
    if (status.isGranted) {
      return true;
    } else if (status.isPermanentlyDenied) {
      await openAppSettings();
      return false;
    } else {
      // Request permission and execute the callback function if granted
      debugPrint('requesting for permissions');
      status = await Permission.location.request();
      if (status.isGranted) {
        // appToastView(title: 'location granted ');
        return true;
      } else {
        return false;
      }
    }
  }

  String getDateWithMonthName({DateTime? date}) {
    return DateFormat.yMMMMd().format(date ?? DateTime.now());
  }

  Future<Uint8List> getBytesFromAsset(String path, int width) async {
    ByteData data = await rootBundle.load(path);
    ui.Codec codec = await ui.instantiateImageCodec(data.buffer.asUint8List(),
        targetWidth: width);
    ui.FrameInfo fi = await codec.getNextFrame();
    return (await fi.image.toByteData(format: ui.ImageByteFormat.png))!
        .buffer
        .asUint8List();
  }

  static String getImageUrl(String image) {
    return '${ApiConstant.imageBaseUrl}$image';
  }

  static launchUrl(String url) async {
    await launch(url);
  }

  String timeAgo(DateTime d) {
    Duration diff = DateTime.now().difference(d);
    if (diff.inDays > 365) {
      return "${(diff.inDays / 365).floor()} ${(diff.inDays / 365).floor() == 1 ? "year" : "years"} ago";
    }
    if (diff.inDays > 30) {
      return "${(diff.inDays / 30).floor()} ${(diff.inDays / 30).floor() == 1 ? "month" : "months"} ago";
    }
    if (diff.inDays > 7) {
      return "${(diff.inDays / 7).floor()} ${(diff.inDays / 7).floor() == 1 ? "week" : "weeks"} ago";
    }
    if (diff.inDays > 0) {
      return "${diff.inDays} ${diff.inDays == 1 ? "day" : "days"} ago";
    }
    if (diff.inHours > 0) {
      return "${diff.inHours} ${diff.inHours == 1 ? "hour" : "hours"} ago";
    }
    if (diff.inMinutes > 0) {
      return "${diff.inMinutes} ${diff.inMinutes == 1 ? "minute" : "minutes"} ago";
    }
    return "just now";
  }

  static String convertToAgo(String dateTime) {
    DateTime input = DateFormat('yyyy-MM-dd HH:mm:ss').parse(dateTime);
    Duration diff = DateTime.now().difference(input);

    if (diff.inDays >= 1) {
      return '${diff.inDays} day${diff.inDays == 1 ? '' : 's'} ago';
    } else if (diff.inHours >= 1) {
      return '${diff.inHours} hour${diff.inHours == 1 ? '' : 's'} ago';
    } else if (diff.inMinutes >= 1) {
      return '${diff.inMinutes} minute${diff.inMinutes == 1 ? '' : 's'} ago';
    } else if (diff.inSeconds >= 1) {
      return '${diff.inSeconds} second${diff.inSeconds == 1 ? '' : 's'} ago';
    } else {
      return 'just now';
    }
  }

  static void foo() {
    print("1234");
  }

  static Future<String> phoneNumberFormatter(String phoneNumber) async {
    String newText = '';
    // if (newText.length == 2) newText = "(" + newText;
    // if (newText.length == 4) newText = newText + ") ";
    // if (newText.length == 9) newText = newText + " ";

    newText = phoneNumber.replaceAllMapped(
        RegExp(r'(\d{1})(\d{3})(\d{3})(\d+)'),
        (Match m) => "${m[1]} (${m[2]}) ${m[3]}-${m[4]}");

    print('phoneNumberFormatter : ${newText}');
    print('$phoneNumberFormatter'.replaceAllMapped(
        RegExp(r'(\d{1})(\d{3})(\d{3})(\d+)'),
        (Match m) => "${m[1]} (${m[2]}) ${m[3]}-${m[4]}"));

    return newText;
  }

  static convertDateTime(
      {String dateString = '31/12/2000 23:59',
      String convertIn = 'EEEE, dd, MMM'}) {
    // var inputFormat = DateFormat('dd/MM/yyyy HH:mm');
    var inputFormat = DateFormat('MM/dd/yyyy');
    var inputDate = inputFormat.parse(dateString); // <-- dd/MM 24H format

    // var outputFormat = DateFormat('MM/dd/yyyy hh:mm a');
    var outputFormat = DateFormat(convertIn);
    var outputDate = outputFormat.format(inputDate);
    print(outputDate);

    return outputDate;
  }

  static String getTimesAgo(String dateTime) {
    DateTime input = DateFormat('yyyy-MM-dd HH:mm:ss').parse(dateTime);
    Duration diff = DateTime.now().difference(input);

    debugPrint('getTimesAgo ---- $dateTime');
    debugPrint('getTimesAgo ---- ${diff.inDays}');
    if (diff.inDays <= 7) {
      return '${diff.inDays - 7} day${diff.inDays == 1 ? '' : 's'} to'
          .replaceAll('-', '');
    } else {
      return '';
    }
  }

  static String timeAgoSinceDate(
    String dateString,
  ) {
    DateTime notificationDate =
        DateFormat("yyyy-MM-dd h:mm:ss").parse(dateString);
    // DateFormat("yyyy-MM-dd'T'HH:mm:ss.SSS'Z'").parse(dateString);
    final date2 = DateTime.now();
    final difference = date2.difference(notificationDate);

    if ((difference.inDays / 7).floor() >= 1 &&
        (difference.inDays / 7).floor() < 2) {
      return '1 week ago';
    } else if ((difference.inDays / 7).floor() >= 2 &&
        (difference.inDays / 7).floor() < 3) {
      return '2 weeks ago';
    } else if ((difference.inDays / 7).floor() >= 3 &&
        (difference.inDays / 7).floor() < 4) {
      return '3 weeks ago';
    } else if ((difference.inDays / 7).floor() >= 4) {
      return 'A month ago';
    } else if (difference.inDays >= 2) {
      return '${difference.inDays} days ago';
    } else if (difference.inDays >= 1) {
      return '1 day ago';
    } else if (difference.inHours >= 2) {
      return '${difference.inHours} hours ago';
    } else if (difference.inHours >= 1) {
      return '1 hour ago';
    } else if (difference.inMinutes >= 2) {
      return '${difference.inMinutes} minutes ago';
    } else if (difference.inMinutes >= 1) {
      return '1 minute ago';
    } else if (difference.inSeconds >= 3) {
      return '${difference.inSeconds} seconds ago';
    } else {
      return 'Just now';
    }
  }

  static String intToTimeLeft(int value) {
    int h, m, s;

    h = value ~/ 3600;

    m = ((value - h * 3600)) ~/ 60;

    s = value - (h * 3600) - (m * 60);

    String result =
        "${h > 9 ? h : '0' + '$h'}:${m > 9 ? m : '0' + '$m'}:${s > 9 ? s : '0' + '$s'}";

    return result;
  }

  static String getFormattedPrice(String price) {
    var returnPrice =
        '${Setup.currencySymbol}' + double.parse(price).toStringAsFixed(2);

    return returnPrice;
  }

  Future<Uint8List> getCircularMarkerWithNestedImage({
    required String nestedImagePath,
    bool isNetworkImage = false,
    double markerSize = 80.0, // Example: 80x80 pixels for the final marker
    Color backgroundColor = Colors.white,
    Color? borderColor = Colors.blue,
    double borderWidth = 3.0,
    double?
        borderRadius, // If null, draw a circle. If not null, draw rounded rect.
    double padding = 8.0, // Padding around the nested image
  }) async {
    // 1. Load the Nested Image (Local or Network)
    Uint8List nestedImageBytes;
    try {
      if (isNetworkImage) {
        // Properly handle network image loading
        final http.Response response =
            await http.get(Uri.parse(nestedImagePath));
        if (response.statusCode == 200) {
          nestedImageBytes = response.bodyBytes;
          // Fallback to a local placeholder if network fails - using getBytesFromAsset instead of rootBundle.load

          // Fallback to a local placeholder if network fails
        } else {
          nestedImageBytes = await getBytesFromAsset(
              'assets/images/placeholder.png', markerSize.toInt());
          debugPrint(
              'Failed to load network image: $nestedImagePath, status: ${response.statusCode}');
        }
      } else {
        // Local asset loading
        nestedImageBytes =
            await getBytesFromAsset(nestedImagePath, markerSize.toInt());
      }
    } catch (e) {
      debugPrint('Error loading nested image ($nestedImagePath): $e');
      // Fallback to placeholder using getBytesFromAsset
      nestedImageBytes = await getBytesFromAsset(
          'assets/images/placeholder.png', markerSize.toInt());
    }

    // 2. Create a Picture Recorder and Canvas
    final ui.PictureRecorder recorder = ui.PictureRecorder();
    final Canvas canvas = Canvas(
        recorder,
        Rect.fromLTWH(0, 0, markerSize,
            markerSize)); // Define the size of the final composite image

    final double center = markerSize / 2;
    final double radius = (markerSize / 2) -
        (borderWidth / 2); // Radius for the main circle/border

    // 3. Draw the Background Circle/Rounded Rectangle
    final Paint backgroundPaint = Paint()..color = backgroundColor;

    if (borderRadius != null) {
      // Draw a rounded rectangle
      final RRect rrect = RRect.fromRectAndRadius(
        Rect.fromLTWH(borderWidth / 2, borderWidth / 2,
            markerSize - borderWidth, markerSize - borderWidth),
        Radius.circular(borderRadius),
      );
      canvas.drawRRect(rrect, backgroundPaint);
    } else {
      // Draw a perfect circle
      canvas.drawCircle(Offset(center, center), radius, backgroundPaint);
    }

    // 4. Draw the Border (if specified)
    if (borderColor != null && borderWidth > 0) {
      final Paint borderPaint = Paint()
        ..color = borderColor
        ..style = PaintingStyle.stroke
        ..strokeWidth = borderWidth;

      if (borderRadius != null) {
        final RRect rrectBorder = RRect.fromRectAndRadius(
          Rect.fromLTWH(borderWidth / 2, borderWidth / 2,
              markerSize - borderWidth, markerSize - borderWidth),
          Radius.circular(borderRadius),
        );
        canvas.drawRRect(rrectBorder, borderPaint);
      } else {
        canvas.drawCircle(Offset(center, center), radius, borderPaint);
      }
    }

    // 5. Draw the Nested Image
    final double imageDiameter = markerSize - (2 * padding) - (2 * borderWidth);
    final double imageLeft = padding + borderWidth;
    final double imageTop = padding + borderWidth;

    final Rect imageRect =
        Rect.fromLTWH(imageLeft, imageTop, imageDiameter, imageDiameter);

    // Clip the image to a circle or rounded rectangle if needed
    if (borderRadius != null) {
      canvas.clipPath(Path()
        ..addRRect(
            RRect.fromRectAndRadius(imageRect, Radius.circular(borderRadius))));
    } else {
      canvas.clipPath(Path()..addOval(imageRect)); // Clip to circle
    }

    final ui.Codec nestedCodec =
        await ui.instantiateImageCodec(nestedImageBytes);
    final ui.FrameInfo nestedFrameInfo = await nestedCodec.getNextFrame();
    final ui.Image nestedImage = nestedFrameInfo.image;

    paintImage(
      canvas: canvas,
      rect: imageRect,
      image: nestedImage,
      fit: BoxFit.cover,
      // Ensure the image fills the clipped area
      repeat: ImageRepeat.noRepeat,
      scale: 1.0,
    );

    // 6. Finalize and Convert to Bytes
    final ui.Image compositeImage = await recorder.endRecording().toImage(
          markerSize.toInt(),
          markerSize.toInt(),
        );
    final ByteData? byteData =
        await compositeImage.toByteData(format: ui.ImageByteFormat.png);

    if (byteData == null) {
      throw Exception("Failed to convert composite image to bytes.");
    }

    return byteData.buffer.asUint8List();
  }
}

datewithSlashes(DateTime data) {
  //return DateFormat('yyyy-MM-d HH:mm').format(data);

  return DateFormat('dd/MM/yyyy HH:mm').format(data);
}

localizeMonth(var val) {
  String date = datewithSlashes(val);

  // print("date before: ${date}");
  var month = date.substring(3, 5);

  // print('month in count: ${month}');
  switch (month) {
    case '01':
      month = 'January'.tr;
      break;
    case '02':
      month = 'February'.tr;
      break;
    case '03':
      month = 'March'.tr;
      break;
    case '04':
      month = 'April'.tr;
      break;
    case '05':
      month = 'May'.tr;
      break;
    case '06':
      month = 'June'.tr;
      break;
    case '07':
      month = 'July'.tr;
      break;
    case '08':
      month = 'August'.tr;
      break;
    case '09':
      month = 'september'.tr;
      break;
    case '10':
      month = 'october'.tr;
      break;

    case '11':
      month = 'november'.tr;
      break;
    case '12':
      month = 'december'.tr;
      break;
  }

  //month="${date.substring(0, 2)} "+month+" ${date.substring(6)}";
  month =
      "${(HelperFunctions.convertDateTime(dateString: date)).toString().tr} ${date.substring(0, 2)} " +
          month +
          " •${date.substring(10)}";
  // print("current date: ${month}");
  return month;
}
