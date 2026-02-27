import 'package:get/get.dart';

import '../../../Utils/app_imports/app_imports.dart';
import '../../../utils/app_imports/app_imports.dart';

class NotificationScreen extends StatelessWidget {
  const NotificationScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: SafeArea(
        top: false,
        child: Column(
          children: [
            PrimaryAppBar(
              title: "notifications".tr,
              isImage: false,
            ),
            Expanded(
              child: SingleChildScrollView(
                child: Padding(
                  padding: AppPaddings.defaultPadding,
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      // vSizedBox(),
                      AppText(
                          text: 'today'.tr,
                          size: 18,
                          fontWeight: FontWeight.w600),
                      vSizedBox(),
                      notificationWidget(),
                      vSizedBox(),
                      AppText(
                          text: 'yesterday'.tr,
                          size: 18,
                          fontWeight: FontWeight.w600),
                      vSizedBox(),
                      notificationWidget(),
                      vSizedBox(),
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
}

Widget notificationWidget() {
  final List<Map<String, dynamic>> notifications = [
    {
      'title': 'package_ready'.tr,
      'description': 'package_sent_from'.tr + ' New Jersey',
      'time': '10:30 AM',
    },
    {
      'title': 'driver_assigned'.tr,
      'description': 'driver_assigned_fr'.tr,
      'time': '11:15 AM',
    },
    {
      'title': 'driver_reached'.tr,
      'description': 'driver_reached_fr'.tr,
      'time': '12:45 PM',
    },
    {
      'title': 'driver_en_route'.tr,
      'description': 'driver_en_route_fr'.tr,
      'time': '1:30 PM',
    },
    {
      'title': 'package_delivered'.tr,
      'description': 'driver_dropped_off_fr'.tr,
      'time': '2:15 PM',
    },
  ];

  return ListView.separated(
    shrinkWrap: true,
    padding: EdgeInsets.zero,
    physics: const BouncingScrollPhysics(),
    separatorBuilder: (context, index) => Divider(
      color: AppColors.GRAY.withAlpha(100),
    ),
    itemCount: notifications.length,
    itemBuilder: (context, index) {
      final notification = notifications[index];
      return Padding(
        padding: const EdgeInsets.symmetric(vertical: 6.0),
        child: Row(
          children: [
            CircleAvatar(
              backgroundColor: AppColors.GRAY.withOpacity(.7),
              child: Icon(
                index % 2 == 0 ? Icons.local_shipping : Icons.directions_car,
                color: AppColors.WHITE_COLOR,
                size: 24,
              ),
            ),
            hSizedBox(width: Get.width * 0.02),
            Expanded(
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Row(
                    mainAxisAlignment: MainAxisAlignment.spaceBetween,
                    children: [
                      Expanded(
                        child: AppText(
                          text: notification['title'],
                          fontWeight: FontWeight.w600,
                          maxLines: 2,
                          overflow: TextOverflow.ellipsis,
                          size: AppDimensions.FONT_SIZE_16,
                        ),
                      ),
                      AppText(
                        text: notification['time'],
                        size: AppDimensions.FONT_SIZE_14,
                        color: AppColors.GRAY,
                      ),
                    ],
                  ),
                  AppText(
                    text: notification['description'],
                    fontWeight: FontWeight.w300,
                    maxLines: 1,
                    overflow: TextOverflow.ellipsis,
                    size: AppDimensions.FONT_SIZE_14,
                  ),
                ],
              ),
            ),
          ],
        ),
      );
    },
  );
        
     
}
