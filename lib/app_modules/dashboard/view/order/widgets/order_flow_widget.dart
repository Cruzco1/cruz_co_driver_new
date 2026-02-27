// import 'package:dropper/Utils/app_imports/app_imports.dart';
// import 'package:dropper/app_modules/order_detail/controller/order_detail_controller.dart';
// import 'package:dropper/app_modules/order_detail/widgets/scrollable_bottom_sheet.dart';
import 'dart:io';

import 'package:dropper/app_modules/manifest/controller/manifest_controller.dart';
import 'package:dropper/app_modules/manifest/controller/manifest_detail_controller.dart';
import 'package:image_picker/image_picker.dart';
import 'package:url_launcher/url_launcher.dart';

import '../../../../../Utils/Loader/app_loader.dart';
import '../../../../../utils/AppSlider/swipe_button.dart';
import '../../../../../utils/Widgets/custom_home_card.dart';
import '../../../../../utils/app_imports/app_imports.dart';
import '../../../../../utils/constants/app_constants.dart';
import '../../../../home/model/new_order_model.dart';
import '../../../../order_detail/controller/order_detail_controller.dart';
import '../../../../order_detail/widgets/pickUp_dropOff_widget.dart';
import '../../../../order_detail/widgets/scrollable_bottom_sheet.dart';
import '../../../../order_details/controller/order_details_controller.dart';
import '../model/user_order_model.dart';
import '../view/food_complete_order.dart';

final orderDetailController = Get.put(OrderDetailController());
final ImagePicker _imagePicker = ImagePicker();

// Helper function to show photo picker bottom sheet for pickup
Future<List<File>?> showPickupPhotoPicker() async {
  List<String> selectedImagePaths = [];

  final result = await Get.bottomSheet(
    Container(
      color: Colors.white,
      padding: const EdgeInsets.all(16.0),
      child: Column(
        mainAxisSize: MainAxisSize.min,
        children: [
          Container(
            width: 40,
            height: 4,
            decoration: BoxDecoration(
              color: Colors.grey[300],
              borderRadius: BorderRadius.circular(2),
            ),
          ),
          const SizedBox(height: 20),
          AppText(
            text: 'Take Photo at Pickup',
            size: 18,
            fontWeight: FontWeight.bold,
          ),
          const SizedBox(height: 20),
          ListTile(
            leading: Icon(
              Icons.camera_alt,
              color: AppColors.PRIMARY_COLOR,
            ),
            title: AppText(
              text: 'Take Photos',
              size: 16,
              fontWeight: FontWeight.w600,
            ),
            subtitle: AppText(
              text: 'Capture photos using camera',
              size: 14,
              color: Colors.grey[600],
            ),
            onTap: () async {
              Get.back(result: 'camera');
            },
          ),
          const Divider(),
          ListTile(
            leading: Icon(
              Icons.collections,
              color: AppColors.PRIMARY_COLOR,
            ),
            title: AppText(
              text: 'Choose from Gallery',
              size: 16,
              fontWeight: FontWeight.w600,
            ),
            subtitle: AppText(
              text: 'Select photos from gallery',
              size: 14,
              color: Colors.grey[600],
            ),
            onTap: () async {
              Get.back(result: 'gallery');
            },
          ),
          const SizedBox(height: 10),
        ],
      ),
    ),
    isScrollControlled: true,
  );

  if (result == null) return null;

  try {
    if (result == 'camera') {
      // Camera supports single image, but allow multiple captures
      final XFile? image = await _imagePicker.pickImage(
        source: ImageSource.camera,
      );
      if (image != null) {
        selectedImagePaths = [image.path];
      }
    } else if (result == 'gallery') {
      // Gallery supports multiple images
      final List<XFile> images = await _imagePicker.pickMultiImage();
      if (images.isNotEmpty) {
        selectedImagePaths = images.map((img) => img.path).toList();
      }
    }

    if (selectedImagePaths.isEmpty) {
      return null;
    }

    return selectedImagePaths.map((path) => File(path)).toList();
  } catch (e) {
    debugPrint('❌ Error picking images: $e');
    customSnackBar(title: 'Failed to pick images');
    return null;
  }
}

// Function to open Google Maps with navigation
Future<void> openGoogleMapsNavigation({
  required String pickupLat,
  required String pickupLng,
  required String deliveryLat,
  required String deliveryLng,
}) async {
  final String googleMapsUrl =
      'https://www.google.com/maps/dir/?api=1&origin=$pickupLat,$pickupLng&destination=$deliveryLat,$deliveryLng&travelmode=driving';

  final Uri uri = Uri.parse(googleMapsUrl);

  if (await canLaunchUrl(uri)) {
    await launchUrl(uri, mode: LaunchMode.externalApplication);
  } else {
    customSnackBar(title: 'Could not launch Google Maps');
  }
}

// Function to open Waze with navigation
Future<void> openWazeNavigation({
  required String pickupLat,
  required String pickupLng,
  required String deliveryLat,
  required String deliveryLng,
}) async {
  // Try Waze app first (waze://)
  final String wazeAppUrl = 'waze://?ll=$deliveryLat,$deliveryLng&navigate=yes';

  // Fallback to Waze web URL
  final String wazeWebUrl =
      'https://waze.com/ul?ll=$deliveryLat,$deliveryLng&navigate=yes';

  try {
    final Uri appUri = Uri.parse(wazeAppUrl);
    if (await canLaunchUrl(appUri)) {
      await launchUrl(appUri, mode: LaunchMode.externalApplication);
      return;
    }
  } catch (e) {
    debugPrint('Waze app not available, trying web URL');
  }

  // Fallback to web URL
  try {
    final Uri webUri = Uri.parse(wazeWebUrl);
    if (await canLaunchUrl(webUri)) {
      await launchUrl(webUri, mode: LaunchMode.externalApplication);
    } else {
      customSnackBar(title: 'Could not launch Waze');
    }
  } catch (e) {
    customSnackBar(title: 'Could not launch Waze');
  }
}

// Bottom sheet to choose navigation app
void showNavigationOptionsBottomSheet({
  required String pickupLat,
  required String pickupLng,
  required String deliveryLat,
  required String deliveryLng,
}) {
  Get.bottomSheet(
    Container(
      decoration: BoxDecoration(
        color: Theme.of(Get.context!).scaffoldBackgroundColor,
        borderRadius: const BorderRadius.only(
          topLeft: Radius.circular(20),
          topRight: Radius.circular(20),
        ),
      ),
      padding: const EdgeInsets.symmetric(vertical: 20, horizontal: 16),
      child: Column(
        mainAxisSize: MainAxisSize.min,
        children: [
          Container(
            width: 40,
            height: 4,
            decoration: BoxDecoration(
              color: Colors.grey[300],
              borderRadius: BorderRadius.circular(2),
            ),
          ),
          const SizedBox(height: 20),
          AppText(
            text: 'Choose Navigation App',
            size: 18,
            fontWeight: FontWeight.bold,
          ),
          const SizedBox(height: 20),
          // Google Maps option
          ListTile(
            leading: Container(
              padding: const EdgeInsets.all(8),
              decoration: BoxDecoration(
                color: Colors.blue.withOpacity(0.1),
                borderRadius: BorderRadius.circular(8),
              ),
              child: Icon(
                Icons.map,
                color: Colors.blue,
                size: 28,
              ),
            ),
            title: AppText(
              text: 'Google Maps',
              size: 16,
              fontWeight: FontWeight.w600,
            ),
            subtitle: AppText(
              text: 'Navigate with Google Maps',
              size: 14,
              color: Colors.grey[600],
            ),
            onTap: () {
              Get.back();
              openGoogleMapsNavigation(
                pickupLat: pickupLat,
                pickupLng: pickupLng,
                deliveryLat: deliveryLat,
                deliveryLng: deliveryLng,
              );
            },
          ),
          const Divider(),
          // Waze option
          ListTile(
            leading: Container(
              padding: const EdgeInsets.all(8),
              decoration: BoxDecoration(
                color: Colors.blue.withOpacity(0.1),
                borderRadius: BorderRadius.circular(8),
              ),
              child: Icon(
                Icons.navigation,
                color: Colors.blue,
                size: 28,
              ),
            ),
            title: AppText(
              text: 'Waze',
              size: 16,
              fontWeight: FontWeight.w600,
            ),
            subtitle: AppText(
              text: 'Navigate with Waze',
              size: 14,
              color: Colors.grey[600],
            ),
            onTap: () {
              Get.back();
              openWazeNavigation(
                pickupLat: pickupLat,
                pickupLng: pickupLng,
                deliveryLat: deliveryLat,
                deliveryLng: deliveryLng,
              );
            },
          ),
          const SizedBox(height: 10),
        ],
      ),
    ),
    isScrollControlled: true,
  );
}

Widget orderFlowMainWidget({
  VoidCallback? acceptOnTap,
  // bool isDelivery = false,
  // Delivery? packagesOrderData,
  FoodOrder? packagesOrderData,
}) {
  return Column(
    crossAxisAlignment: CrossAxisAlignment.start,
    children: [
      topBottomSheetLine(),
      vSizedBox(),
      Row(
        mainAxisAlignment: MainAxisAlignment.spaceBetween,
        children: [
          AppText(
            text: 'Order # ${packagesOrderData!.id.toString()}',
            size: AppDimensions.FONT_SIZE_14,
            fontWeight: FontWeight.w500,
          ),
        ],
      ),
      vSizedBox(),

      pickupDropOffWidget(
          isName: true,
          senderNme: packagesOrderData.restaurant!.name!,
          receiverName: packagesOrderData.user!.firstName!,
          pickUpAddress: packagesOrderData.restaurant!.address!,
          dropOffAddress: packagesOrderData.deliveryAddress!),
      // isDelivery
      //     ? Column(
      //         crossAxisAlignment: CrossAxisAlignment.start,
      //         children: [
      //           vSizedBox(height: Get.height * 0.01),
      //           orderDetail.orderInstruction == null
      //               ? const SizedBox.shrink()
      //               : AppText(
      //                   text: 'About Package',
      //                   size: AppDimensions.FONT_SIZE_16,
      //                   fontWeight: FontWeight.w500,
      //                 ),
      //           orderDetail.orderInstruction == null
      //               ? const SizedBox.shrink()
      //               : vSizedBox(height: Get.height * 0.01),
      //           orderDetail.orderInstruction == null
      //               ? const SizedBox.shrink()
      //               : AppTextField(
      //                   isEnabled: false,
      //                   borderRadius: AppBorderRadius.BORDER_RADIUS_10,
      //                   maxLines: 2,
      //                   hint: orderDetail.orderInstruction.toString()),
      //           vSizedBox(height: Get.height * 0.01),
      //           orderDetail.images.isEmpty
      //               ? const SizedBox.shrink()
      //               : Row(
      //                   children: [
      //                     for (int i = 0;
      //                         i < orderDetail.images.length;
      //                         i++) ...{
      //                       Padding(
      //                         padding:
      //                             const EdgeInsets.only(top: 8.0, right: 8),
      //                         child: AppCacheImageView(
      //                           imageUrl: "${orderDetail.images[i]}",
      //                           width: Get.height * 0.07,
      //                           height: Get.height * 0.07,
      //                         ),
      //                       ),
      //                     }
      //                   ],
      //                 ),
      //         ],
      //       )
      //     : const SizedBox.shrink(),
      vSizedBox(),
      LinearProgressIndicator(
        value: 0.9,
        backgroundColor: AppColors.LIGHT_GREY_COLOR,
        valueColor: AlwaysStoppedAnimation(AppColors.PRIMARY_COLOR),
        minHeight: 3,
      ),
      vSizedBox(),
      Column(
        mainAxisAlignment: MainAxisAlignment.center,
        children: [
          AppText(
            text: 'You Will Earn',
            size: AppDimensions.FONT_SIZE_16,
            fontWeight: FontWeight.w500,
          ),
          vSizedBox(height: Get.height * 0.01),
          AppText(
            text:
                '${Setup.currencySymbol}${packagesOrderData.driverEarning.toString()}.00',
            size: AppDimensions.FONT_SIZE_24,
            fontWeight: FontWeight.w700,
          ),
          vSizedBox(),
          Obx(() {
            return orderDetailController.isLoading.isTrue
                ? customLoader(AppColors.PRIMARY_COLOR)
                : AppButton(
                    buttonWidth: Get.width,
                    buttonName: "accept_order".tr,
                    buttonColor: AppColors.PRIMARY_COLOR,
                    textColor: AppColors.WHITE_COLOR,
                    onTap: acceptOnTap!);
          }),
          vSizedBox(),
          AppText(
            text: 'decline'.tr,
            color: AppColors.RED_COLOR,
            size: AppDimensions.FONT_SIZE_16,
            fontWeight: FontWeight.w500,
          ),
        ],
      )
    ],
  );
}

Widget pickupDropOffOrderDetailOrderFlowMainWidget(
    {VoidCallback? onResArrived,
    VoidCallback? arrived,
    bool isDropOff = false,
    bool isDelivery = false,
    FoodOrder? packagesOrderData}) {
  bool isCheck = false;
  Get.put(OrderDetailController());
  return Column(
    crossAxisAlignment: CrossAxisAlignment.start,
    children: [
      topBottomSheetLine(),
      vSizedBox(),
      Row(
        children: [
          Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Row(
                children: [
                  AppText(
                    text: isDropOff == true ? "DropOff " : 'PickUp ',
                    size: AppDimensions.FONT_SIZE_16,
                    fontWeight: FontWeight.w600,
                  ),
                ],
              ),
              AppText(
                text: isDropOff == false
                    ? packagesOrderData!.restaurant!.name.toString()
                    : '${packagesOrderData!.user!.gender == 'Female' ? 'Ms.' : 'Mr.'} ${packagesOrderData.user!.firstName}',
                size: AppDimensions.FONT_SIZE_14,
                color: AppColors.BLACK.withOpacity(.6),
                fontWeight: FontWeight.w400,
              ),
            ],
          ),
          const Spacer(),
          Container(
            decoration: BoxDecoration(
              borderRadius: AppBorderRadius.BORDER_RADIUS_05,
              color: AppColors.PRIMARY_COLOR,
            ),
            child: Padding(
              padding: const EdgeInsets.all(8.0),
              child: SvgPicture.asset(AppImages.message),
            ),
          ),
          hSizedBox(width: Get.width * 0.02),
          Container(
            decoration: BoxDecoration(
              borderRadius: AppBorderRadius.BORDER_RADIUS_05,
              color: AppColors.PRIMARY_COLOR,
            ),
            child: Padding(
              padding: const EdgeInsets.all(8.0),
              child: SvgPicture.asset(AppImages.call),
            ),
          )
        ],
      ),
      vSizedBox(height: Get.height * 0.01),
      const Divider(),
      vSizedBox(height: Get.height * 0.01),
      AppText(
        text: 'Address',
        size: AppDimensions.FONT_SIZE_16,
        fontWeight: FontWeight.w600,
      ),
      vSizedBox(),
      Row(
        children: [
          SvgPicture.asset(
            AppImages.shop,
            color: AppColors.PRIMARY_COLOR,
            height: Get.height * 0.025,
          ),
          hSizedBox(width: Get.width * 0.02),
          Expanded(
            child: AppText(
              maxLines: 2,
              overflow: TextOverflow.ellipsis,
              text: isDropOff
                  ? packagesOrderData.deliveryAddress.toString()
                  : packagesOrderData.restaurant!.address!,
              size: AppDimensions.FONT_SIZE_14,
              fontWeight: FontWeight.w500,
            ),
          ),
        ],
      ),
      vSizedBox(),
      InkWell(
        onTap: () {
          orderDetailController.launchGoogleMaps(
              lat: packagesOrderData.dLat!, lng: packagesOrderData.dLng!);
        },
        child: Container(
          decoration: BoxDecoration(
              color: AppColors.GRAY.withOpacity(.2),
              borderRadius: AppBorderRadius.BORDER_RADIUS_05),
          child: Padding(
            padding: const EdgeInsets.symmetric(vertical: 4.0, horizontal: 8),
            child: Row(
              mainAxisSize: MainAxisSize.min,
              children: [
                SvgPicture.asset(AppImages.arrowFwd),
                hSizedBox(width: Get.width * 0.02),
                AppText(
                  maxLines: 2,
                  overflow: TextOverflow.ellipsis,
                  text: 'Directions',
                  size: AppDimensions.FONT_SIZE_14,
                  fontWeight: FontWeight.w600,
                ),
              ],
            ),
          ),
        ),
      ),
      Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          // vSizedBox(),
          // AppText(
          //   text: 'Note from the Restaurant',
          //   size: AppDimensions.FONT_SIZE_16,
          //   fontWeight: FontWeight.w600,
          // ),
          // vSizedBox(),
          // Container(
          //   decoration: BoxDecoration(
          //       color: AppColors.GRAY.withOpacity(.2),
          //       borderRadius: AppBorderRadius.BORDER_RADIUS_05),
          //   child: Padding(
          //     padding: const EdgeInsets.all(8),
          //     child: AppText(
          //         maxLines: 2,
          //         overflow: TextOverflow.ellipsis,
          //         text:
          //             'Lorem ipsum dolor sit amet, consectetur adipiscing elit, sed do eiusmod tempor incididunt ut labore et dolore magna aliqua enim minim veniam... ',
          //         size: AppDimensions.FONT_SIZE_14,
          //         fontWeight: FontWeight.w400,
          //         color: AppColors.BLACK.withOpacity(.8)),
          //   ),
          // ),
          vSizedBox(),
          Row(
            children: [
              SvgPicture.asset(
                AppImages.notes,
                color: AppColors.PRIMARY_COLOR,
                height: Get.height * 0.025,
              ),
              hSizedBox(width: Get.width * 0.02),
              AppText(
                maxLines: 1,
                overflow: TextOverflow.ellipsis,
                text: '6 Items',
                size: AppDimensions.FONT_SIZE_14,
                fontWeight: FontWeight.w500,
              ),
              const Spacer(),
              Icon(
                Icons.arrow_drop_down_rounded,
                color: AppColors.PRIMARY_COLOR,
              )
            ],
          ),
        ],
      ),
      vSizedBox(),
      Obx(
        () => packagesOrderData.status.toString() == "dropped_off"
            ? AppButton(
                buttonWidth: Get.width,
                buttonName: "Arrived",
                buttonColor: AppColors.PRIMARY_COLOR,
                textColor: AppColors.WHITE_COLOR,
                onTap: arrived!,
              )
            //   : SizedBox(),
            : LiteRollingSwitch(
                borderRadius: 5,
                value: false,
                textOff: "Arrived At pickup",
                textOn: 'Done',
                colorOn: AppColors.PRIMARY_COLOR,
                colorOff: AppColors.PRIMARY_COLOR,
                iconOn: Icons.check,
                iconOff: Icons.arrow_forward_outlined,
                textSize: 16.0,
                textOnColor: AppColors.WHITE_COLOR,
                width: Get.width * .9,
                onChanged: (bool state) {},
                onTap: onResArrived!,
                onDoubleTap: () {},
                onSwipe: () {},
              ),
      )
    ],
  );
}

Widget pickupDropOffOrderDetailOrderFlowMainWidget2(
    {VoidCallback? onResArrived,
    int? randomCount,
    VoidCallback? arrived,
    bool isDropOff = false,
    bool isDelivery = false,
    FoodOrder? packagesOrderData,
    List<OrderDetail>? order,
    required ManifestController manifest,
    required bool isConfirm,
    bool isShowButton = true}) {
  final orderDetailController = Get.put(OrderDetailController());
  final manifestController = Get.put(ManifestController());
  final bool isNull = packagesOrderData == null;

  // 🔀 Generate random placeholder values
  final random = Random();
  final randomNames = ['Alex', 'Taylor', 'Jordan', 'Chris', 'Sam', 'Jamie'];
  final randomRestaurants = [
    'Biryani Hub',
    'Sushi World',
    'Grill House',
    'Pizza Point'
  ];
  final randomAddresses = [
    '123 Main Street, Cityville',
    '45 Maple Avenue, New Town',
    '8 Ocean Drive, Bay Area',
    '77 Sunset Blvd, Los Angeles'
  ];
  final randomTimes = [
    '10:56 am',
    '07:00 pm',
    '8:15 am',
    '12:56 pm',
  ];
  final randomTime = randomTimes[random.nextInt(randomTimes.length)];
  bool isCheck = false;

  final randomName = randomNames[random.nextInt(randomNames.length)];
  final randomRestaurant =
      randomRestaurants[random.nextInt(randomRestaurants.length)];
  final randomAddress = randomAddresses[random.nextInt(randomAddresses.length)];

  final randomItemCount = random.nextInt(5) + 1;

  return Column(
    crossAxisAlignment: CrossAxisAlignment.start,
    children: [
      // vSizedBox(),

      //vSizedBox(height: Get.height * 0.01),

      vSizedBox(height: Get.height * 0.01),

      // vSizedBox(height: Get.height * 0.01),
      // OrderCard(
      //   order: order,
      //   onTap: () {},
      //   storeNameShow: false,
      //   isShowElevation: false,
      // ),
      // Row(
      //   children: [
      //     SvgPicture.asset(
      //       AppImages.shop,
      //       color: AppColors.PRIMARY_COLOR,
      //       height: Get.height * 0.025,
      //     ),
      //     hSizedBox(width: Get.width * 0.02),
      //     Expanded(
      //       child: AppText(
      //         maxLines: 2,
      //         overflow: TextOverflow.ellipsis,
      //         text: isDropOff
      //             ? (isNull
      //                 ? randomAddress
      //                 : packagesOrderData!.deliveryAddress ?? 'No Address')
      //             : (isNull
      //                 ? randomAddress
      //                 : packagesOrderData!.restaurant?.address ?? 'No Address'),
      //         size: AppDimensions.FONT_SIZE_14,
      //         fontWeight: FontWeight.w500,
      //       ),
      //     ),
      //   ],
      // ),

      // vSizedBox(height: Get.height * 0.02),

      // InkWell(
      //   onTap: () {
      //     orderDetailController.launchGoogleMaps(
      //       lat: packagesOrderData!.dLat ?? "0.0",
      //       lng: packagesOrderData.dLng ?? "0.0",
      //     );
      //   },
      //   child: _directionButton(),
      // ),
      // vSizedBox(height: Get.height * 0.01),
      // Divider(
      //   thickness: 1,
      //   color: Get.isDarkMode
      //       ? AppColors.WHITE_COLOR.withAlpha(50)
      //       : AppColors.DARK_BG_COLOR.withAlpha(50),
      // ),
      // vSizedBox(height: Get.height * 0.01),
      if (!isDelivery)
        Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            // vSizedBox(height: 6.0),
            // Divider(
            //   thickness: 1,
            //   color: Get.isDarkMode
            //       ? AppColors.WHITE_COLOR.withAlpha(30)
            //       : AppColors.DARK_BG_COLOR.withAlpha(30),
            //   height: 10.0,
            // ),
            // vSizedBox(),
            Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                vSizedBox(height: Get.height * 0.01),
                // AppText(
                //   text: 'orderDetail'.tr,
                //   fontWeight: FontWeight.w500,
                //   size: AppDimensions.FONT_SIZE_20,
                //   color:
                //       Get.isDarkMode ? AppColors.WHITE_COLOR : AppColors.GRAY,
                // ),
                Row(
                  children: [
                    SvgPicture.asset(
                      AppImages.notes,
                      color: AppColors.PRIMARY_COLOR,
                      height: Get.height * 0.025,
                    ),
                    hSizedBox(width: Get.width * 0.02),
                    AppText(
                      maxLines: 1,
                      overflow: TextOverflow.ellipsis,
                      text: isNull
                          ? '${randomCount ?? randomItemCount} Items'
                          : '${6 ?? 0} Items',
                      size: AppDimensions.FONT_SIZE_14,
                      fontWeight: FontWeight.w500,
                    ),
                    const Spacer(),
                    if (randomCount == null) ...[
                      AppText(
                        text: 'subtotal'.tr,
                        color: Get.isDarkMode
                            ? AppColors.WHITE_COLOR
                            : AppColors.DARK_BG_COLOR,
                        fontWeight: FontWeight.bold,
                      ),
                      hSizedBox(width: Get.width * 0.02),
                      // AppText(
                      //   maxLines: 1,
                      //   overflow: TextOverflow.ellipsis,
                      //   text: '${order[index].quantity} Items',
                      //   size: AppDimensions.FONT_SIZE_14,
                      //   fontWeight: FontWeight.w500,
                      // ),
                    ]
                    // Icon(
                    //   Icons.arrow_drop_down_rounded,
                    //   color: AppColors.PRIMARY_COLOR,
                    // )
                  ],
                ),
                vSizedBox(height: Get.height * 0.01),
              ],
            ),
            Divider(
              thickness: 1,
              color: Get.isDarkMode
                  ? AppColors.WHITE_COLOR.withAlpha(30)
                  : AppColors.DARK_BG_COLOR.withAlpha(30),
              height: 10.0,
            ),

            if (order == null)
              AppText(
                text: 'No Items Found',
                size: AppDimensions.FONT_SIZE_14,
                fontWeight: FontWeight.w500,
                color: AppColors.GRAY,
              )
            else
              vSizedBox(height: Get.height * 0.01),
            ListView.builder(
                physics: NeverScrollableScrollPhysics(),
                padding: EdgeInsets.zero,
                itemCount: order?.length,
                shrinkWrap: true,
                itemBuilder: (context, index) {
                  return Column(
                    children: [
                      Container(
                        // height: 45,
                        width: Get.width,
                        padding: EdgeInsets.only(bottom: 10),

                        child: Row(
                          mainAxisAlignment: MainAxisAlignment.spaceBetween,
                          children: [
                            Row(
                              mainAxisAlignment: MainAxisAlignment.start,
                              children: [
                                Container(
                                  // padding:EdgeInsets.all(),
                                  padding: EdgeInsets.all(5),
                                  margin: EdgeInsets.only(right: 5),
                                  decoration: BoxDecoration(
                                      color:
                                          AppColors.PRIMARY_COLOR.withAlpha(50),
                                      borderRadius:
                                          AppBorderRadius.BORDER_RADIUS_05),
                                  child: AppText(
                                      text: "${order?[index].quantity}x"),
                                ),
                                SizedBox(
                                  width: Get.width * 0.7,
                                  child: AppText(
                                    text: "${order?[index].product!.name}",
                                    overflow: TextOverflow.ellipsis,
                                    maxLines: 2,
                                  ),
                                ),
                              ],
                            ),
                            // AppText(
                            //   text: "\$4000.00",
                            //   fontWeight: FontWeight.w700,
                            // ),
                          ],
                        ),
                      ),
                      Divider(
                        thickness: 1,
                        color: Get.isDarkMode
                            ? AppColors.WHITE_COLOR.withAlpha(30)
                            : AppColors.DARK_BG_COLOR.withAlpha(30),
                        height: 10.0,
                      ),
                    ],
                  );
                }),
            // Divider(
            //   thickness: 1,
            //   color: Get.isDarkMode
            //       ? AppColors.WHITE_COLOR.withAlpha(50)
            //       : AppColors.DARK_BG_COLOR.withAlpha(50),
            // ),
          ],
        ),
      vSizedBox(),
      // if (!isNull)
      // packagesOrderData.status == "dropped_off"
      //     ?

      if (isShowButton == true) ...[
        if (isDelivery)
          AppButton(
            buttonWidth: Get.width,
            buttonName: "arrived".tr,
            buttonColor: AppColors.PRIMARY_COLOR,
            textColor: AppColors.WHITE_COLOR,
            onTap: arrived ??
                () {
                  manifestController.setDropOff = true;
                },
          )
        else
          LiteRollingSwitch(
            isConfirm: isConfirm,
            borderRadius: 5,
            // Show "Done" when dropOff is true, regardless of confirmation state
            value: manifest.getDropOff,
            textOff: "arrived_at_restaurant".tr,
            textOn: 'arrived'.tr,
            colorOn: AppColors.PRIMARY_COLOR,
            colorOff: AppColors.PRIMARY_COLOR,
            iconOn: Icons.check,
            iconOff: Icons.arrow_forward_outlined,
            textSize: 16.0,
            textOnColor: AppColors.WHITE_COLOR,
            width: Get.width * .9,
            onChanged: (bool state) {
              // Update the state regardless of confirmation mode
              manifestController.setDropOff = state;

              // If it's in confirmation mode and we've changed to "Done", also apply confirmation
              if (isConfirm && state) {
                manifestController.setConfirm = true;
              }
            },
            onTap: onResArrived ??
                () {
                  // Toggle the dropOff state on tap
                  if (manifest.getDropOff) {
                    // If already in "Done" state, show confirmation sheet
                    if (onResArrived != null) onResArrived();
                  } else {
                    // Otherwise set to "Done"
                    manifestController.setDropOff = true;
                  }
                },
            onDoubleTap: onResArrived ??
                () {
                  // Toggle the dropOff state on tap
                  if (manifest.getDropOff) {
                    // If already in "Done" state, show confirmation sheet
                    if (onResArrived != null) onResArrived();
                  } else {
                    // Otherwise set to "Done"
                    manifestController.setDropOff = true;
                  }
                },
            onSwipe: onResArrived ??
                () {
                  // Toggle the dropOff state on tap
                  if (manifest.getDropOff) {
                    // If already in "Done" state, show confirmation sheet
                    if (onResArrived != null) onResArrived();
                  } else {
                    // Otherwise set to "Done"
                    manifestController.setDropOff = true;
                  }
                },
          ),
        vSizedBox(height: 50.0)
      ]
    ],
  );
}

Widget pickupDropOffOrderDetailOrderFlowMainWidget3({
  VoidCallback? onResArrived,
  int? randomCount,
  VoidCallback? arrived,
  bool isDropOff = false,
  bool isDelivery = false,
  FoodOrder? packagesOrderData,
  NewOrder? order,
  required ManifestDetailController manifest,
  required bool isConfirm,
  bool isShowButton = true,
  required int moreJobs,
}) {
  final orderDetailController = Get.isRegistered()
      ? Get.find<OrderDetailsController>()
      : Get.put(OrderDetailsController());
  final manifestController = Get.put(ManifestController());
  final bool isNull = packagesOrderData == null;
  Map<String, dynamic>? storedData = storageBox.read(order!.id.toString());
  // 🔀 Generate random placeholder values
  final random = Random();
  final randomNames = ['Alex', 'Taylor', 'Jordan', 'Chris', 'Sam', 'Jamie'];
  final randomRestaurants = [
    'Biryani Hub',
    'Sushi World',
    'Grill House',
    'Pizza Point'
  ];
  final randomAddresses = [
    '123 Main Street, Cityville',
    '45 Maple Avenue, New Town',
    '8 Ocean Drive, Bay Area',
    '77 Sunset Blvd, Los Angeles'
  ];
  final randomTimes = [
    '10:56 am',
    '07:00 pm',
    '8:15 am',
    '12:56 pm',
  ];
  final randomTime = randomTimes[random.nextInt(randomTimes.length)];
  bool isCheck = false;

  final randomName = randomNames[random.nextInt(randomNames.length)];
  final randomRestaurant =
      randomRestaurants[random.nextInt(randomRestaurants.length)];
  final randomAddress = randomAddresses[random.nextInt(randomAddresses.length)];

  final randomItemCount = random.nextInt(5) + 1;

  return Column(
    crossAxisAlignment: CrossAxisAlignment.start,
    children: [
      Column(
        children: [
          GestureDetector(
            onTap: () {
              debugPrint('.................click on row');
              if (order.pickupLat != null &&
                  order.pickupLong != null &&
                  order.deliveryLat != null &&
                  order.deliveryLong != null) {
                bool isDeliveryPhase =
                    storedData != null && storedData["id"] == order.id;
                openGoogleMapsRoute(
                  pickupLat: order.pickupLat.toString(),
                  pickupLng: order.pickupLong.toString(),
                  deliveryLat: order.deliveryLat.toString(),
                  deliveryLng: order.deliveryLong.toString(),
                  pickupAddress: order.pickupAddress ?? 'Pickup Location',
                  deliveryAddress: order.deliveryAddress ?? 'Delivery Location',
                  isDeliveryPhase: isDeliveryPhase, // یہ pass کریں
                );
              } else {
                customSnackBar(title: 'Something went wrong');
              }
            },
            child: Padding(
              padding: const EdgeInsets.symmetric(horizontal: 8.0),
              child: Row(
                mainAxisAlignment: MainAxisAlignment.center,
                children: [
                  SizedBox(width: 8),
                  Expanded(
                    child: AppText(
                      text: 'View route on map'.tr,
                      size: 16,
                    ),
                  ),
                  IconButton(
                    onPressed: () {
                      if (order.pickupLat != null &&
                          order.pickupLong != null &&
                          order.deliveryLat != null &&
                          order.deliveryLong != null) {
                        bool isDeliveryPhase =
                            storedData != null && storedData["id"] == order.id;
                        openGoogleMapsRoute(
                          pickupLat: order.pickupLat.toString(),
                          pickupLng: order.pickupLong.toString(),
                          deliveryLat: order.deliveryLat.toString(),
                          deliveryLng: order.deliveryLong.toString(),
                          pickupAddress:
                              order.pickupAddress ?? 'Pickup Location',
                          deliveryAddress:
                              order.deliveryAddress ?? 'Delivery Location',
                          isDeliveryPhase: isDeliveryPhase, // یہ pass کریں
                        );
                      } else {
                        customSnackBar(title: 'Something went wrong');
                      }
                    },
                    icon: Icon(
                      Icons.map_outlined,
                      color: AppColors.PENDING_COLOR,
                      size: 28,
                    ),
                  ),
                ],
              ),
            ),
          ),
          if (storedData != null && storedData["id"] == order.id)
            _buildPersonInfoCard(
              title: 'Delivery Info',
              titleIcon: Icons.download_outlined,
              name: order.deliveryPerson ?? 'N/A',
              phone: order.deliveryContactPhone ?? 'N/A',
              screenWidth: Get.width,
            )
          else
            _buildPersonInfoCard(
              title: 'Pickup Info',
              titleIcon: Icons.upload_outlined,
              name: order.pickupPerson ?? 'N/A',
              phone: order.deliveryContactPhone ?? 'N/A',
              screenWidth: Get.width,
            )
        ],
      ),
      // vSizedBox(),
      NewOrderCard(
        order: order,
        onTap: () {},
        storeNameShow: true,
        isMenifest: true,
        isDetail: true,
      ),

      if (!isDelivery)
        Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                vSizedBox(height: Get.height * 0.01),
                vSizedBox(height: Get.height * 0.01),
              ],
            ),
            vSizedBox(height: Get.height * 0.01),
          ],
        ),
      vSizedBox(),
      // if (!isNull)
      // packagesOrderData.status == "dropped_off"
      //     ?

      // if (isShowButton == true) ...[
      //   if (storedData != null && storedData["id"] == order.id)
      //     AppButton(
      //       buttonWidth: Get.width,
      //       buttonName: "Deliver Your Order".tr,
      //       buttonColor: AppColors.PRIMARY_COLOR,
      //       textColor: AppColors.WHITE_COLOR,
      //       onTap: () {
      //         Get.to(() => FoodCompleteOrder(
      //               newOrder: order,
      //               moreJob: moreJobs,
      //             ));
      //       },
      //     )
      //   else
      //     Obx(
      //       () => orderDetailController.isAcceptOrder.value
      //           ? Center(
      //               child: customLoader(AppColors.PRIMARY_COLOR),
      //             )
      //           : LiteRollingSwitch(
      //               isConfirm: isConfirm,
      //               borderRadius: 5,
      //               // Show "Done" when dropOff is true, regardless of confirmation state
      //               value: manifest.getDropOff,
      //               textOff: "arrived_at_restaurant".tr,
      //               textOn: 'arrived'.tr,
      //               colorOn: AppColors.PRIMARY_COLOR,
      //               colorOff: AppColors.PRIMARY_COLOR,
      //               iconOn: Icons.check,
      //               iconOff: Icons.arrow_forward_outlined,
      //               textSize: 16.0,
      //               textOnColor: AppColors.WHITE_COLOR,
      //               width: Get.width * .9,
      //               onChanged: (bool state) {
      //                 // Update controller state
      //                 manifest.setDropOff = state;
      //                 if (!isConfirm && state) {
      //                   manifest.setConfirm = true;
      //                 }
      //               },
      //               onTap: () async {
      //                 // Show photo picker bottom sheet first
      //                 final selectedImages = await showPickupPhotoPicker();

      //                 // If user cancelled or didn't select images, don't proceed
      //                 if (selectedImages == null || selectedImages.isEmpty) {
      //                   return;
      //                 }

      //                 // Store pickup images in controller for later use in FoodCompleteOrder screen
      //                 orderDetailController.pickupImagePaths.value =
      //                     selectedImages.map((file) => file.path).toList();

      //                 // Convert List<File> to List<File?> for acceptOrder
      //                 final List<File?> imageList =
      //                     selectedImages.map((file) => file as File?).toList();

      //                 // Call acceptOrder with selected images
      //                 await orderDetailController
      //                     .acceptOrder(
      //                         id: orderDetailController.order.value!.id
      //                             .toString(),
      //                         status: 'picked_up',
      //                         image: imageList)
      //                     .whenComplete(() {
      //                   if (!isConfirm && !manifest.getDropOff) {
      //                     // Show confirmation sheet when isConfirm is false
      //                     if (onResArrived != null) onResArrived();
      //                   } else {
      //                     // Toggle state directly when isConfirm is true
      //                     manifest.setDropOff = !manifest.getDropOff;
      //                   }
      //                 });
      //               },
      //               onDoubleTap: () {
      //                 // if (!isConfirm && !manifest.getDropOff) {
      //                 //   if (onResArrived != null) onResArrived();
      //                 // } else {
      //                 //   manifest.setDropOff = !manifest.getDropOff;
      //                 // }
      //               },
      //               onSwipe: () {
      //                 // if (!isConfirm && !manifest.getDropOff) {
      //                 //   if (onResArrived != null) onResArrived();
      //                 // } else {
      //                 //   manifest.setDropOff = !manifest.getDropOff;
      //                 // }
      //               },
      //             ),
      //     ),
      //   vSizedBox(height: 50.0)
      // ]
      // Updated UI widget code with geofencing validation

      if (isShowButton == true) ...[
        if (storedData != null && storedData["id"] == order.id)
          AppButton(
            buttonWidth: Get.width,
            buttonName: "Deliver Your Order".tr,
            buttonColor: AppColors.PRIMARY_COLOR,
            textColor: AppColors.WHITE_COLOR,
            onTap: () async {
              // Check if driver is at delivery location before proceeding
              final bool isAtDelivery =
                  await orderDetailController.isDriverAtDeliveryLocation();
              if (!isAtDelivery) {
                // Error message already shown by isDriverAtDeliveryLocation()
                return;
              }

              // Proceed to delivery screen if validation passed
              Get.to(() => FoodCompleteOrder(
                    newOrder: order,
                    moreJob: moreJobs,
                  ));
            },
          )
        else
          Obx(
            () => orderDetailController.isAcceptOrder.value
                ? Center(
                    child: customLoader(AppColors.PRIMARY_COLOR),
                  )
                : LiteRollingSwitch(
                    isConfirm: isConfirm,
                    borderRadius: 5,
                    value: manifest.getDropOff,
                    textOff: "arrived_at_restaurant".tr,
                    textOn: 'arrived'.tr,
                    colorOn: AppColors.PRIMARY_COLOR,
                    colorOff: AppColors.PRIMARY_COLOR,
                    iconOn: Icons.check,
                    iconOff: Icons.arrow_forward_outlined,
                    textSize: 16.0,
                    textOnColor: AppColors.WHITE_COLOR,
                    width: Get.width * .9,
                    onChanged: (bool state) {
                      // Update controller state
                      manifest.setDropOff = state;
                      if (!isConfirm && state) {
                        manifest.setConfirm = true;
                      }
                    },
                    onTap: () async {
                      // First check if driver is at pickup location
                      final bool isAtPickup = await orderDetailController
                          .isDriverAtPickupLocation();
                      if (!isAtPickup) {
                        // Error message already shown by isDriverAtPickupLocation()
                        return;
                      }

                      // Show photo picker bottom sheet
                      final selectedImages = await showPickupPhotoPicker();

                      // If user cancelled or didn't select images, don't proceed
                      if (selectedImages == null || selectedImages.isEmpty) {
                        return;
                      }

                      // Store pickup images in controller for later use in FoodCompleteOrder screen
                      orderDetailController.pickupImagePaths.value =
                          selectedImages.map((file) => file.path).toList();

                      // Convert List<File> to List<File?> for acceptOrder
                      final List<File?> imageList =
                          selectedImages.map((file) => file as File?).toList();

                      // Call acceptOrder with selected images
                      // Geofencing is already handled inside acceptOrder method
                      await orderDetailController
                          .acceptOrder(
                              id: orderDetailController.order.value!.id
                                  .toString(),
                              status: 'picked_up',
                              image: imageList)
                          .whenComplete(() {
                        if (!isConfirm && !manifest.getDropOff) {
                          // Show confirmation sheet when isConfirm is false
                          if (onResArrived != null) onResArrived();
                        } else {
                          // Toggle state directly when isConfirm is true
                          manifest.setDropOff = !manifest.getDropOff;
                        }
                      });
                    },
                    onDoubleTap: () {},
                    onSwipe: () {},
                  ),
          ),
      ]
    ],
  );
}

Widget _buildPersonInfoCard({
  required String title,
  required IconData titleIcon,
  required String name,
  required String phone,
  required double screenWidth,
}) {
  // Helper function to clean and format phone number
  String cleanPhoneNumber(String phone) {
    // Remove all non-numeric characters except + at the start
    String cleaned = phone.replaceAll(RegExp(r'[^\d+]'), '');

    // If it starts with +, keep it, otherwise remove any + signs
    if (cleaned.startsWith('+')) {
      cleaned = '+' + cleaned.substring(1).replaceAll('+', '');
    } else {
      cleaned = cleaned.replaceAll('+', '');
    }

    return cleaned;
  }

  // Helper function to launch phone dialer
  Future<void> makePhoneCall(String phoneNumber) async {
    try {
      final cleanedPhone = cleanPhoneNumber(phoneNumber);

      // Create the tel URI
      final Uri launchUri = Uri(
        scheme: 'tel',
        path: cleanedPhone,
      );

      debugPrint('Attempting to call: $cleanedPhone');

      if (await canLaunchUrl(launchUri)) {
        await launchUrl(launchUri);
      } else {
        // Fallback: try direct launch
        await launchUrl(launchUri, mode: LaunchMode.externalApplication);
      }
    } catch (e) {
      debugPrint('Error launching phone dialer: $e');
      Get.snackbar(
        'Error',
        'Could not launch phone dialer',
        snackPosition: SnackPosition.BOTTOM,
        backgroundColor: Colors.red.withOpacity(0.8),
        colorText: Colors.white,
        duration: const Duration(seconds: 2),
      );
    }
  }

  return Container(
    padding: const EdgeInsets.all(16),
    decoration: BoxDecoration(
      color: Get.isDarkMode
          ? Colors.grey.withOpacity(0.08)
          : Colors.grey.withOpacity(0.05),
      borderRadius: BorderRadius.circular(12),
      border: Border.all(
        color: Get.isDarkMode
            ? Colors.grey.withOpacity(0.15)
            : Colors.grey.withOpacity(0.1),
        width: 1,
      ),
    ),
    child: Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        // Header
        Row(
          children: [
            Container(
              padding: const EdgeInsets.all(10),
              decoration: BoxDecoration(
                color: AppColors.PRIMARY_COLOR.withOpacity(0.1),
                shape: BoxShape.circle,
              ),
              child: Icon(
                titleIcon,
                size: 20,
                color: AppColors.PRIMARY_COLOR,
              ),
            ),
            const SizedBox(width: 12),
            AppText(
              text: title,
              size: screenWidth * 0.042,
              fontWeight: FontWeight.w600,
              color: Get.isDarkMode ? AppColors.WHITE_COLOR : AppColors.BLACK,
            ),
          ],
        ),
        const SizedBox(height: 16),

        // Name
        Row(
          children: [
            Icon(
              Icons.person_outline,
              size: 18,
              color: Get.isDarkMode
                  ? AppColors.WHITE_COLOR.withOpacity(0.5)
                  : AppColors.BLACK.withOpacity(0.4),
            ),
            const SizedBox(width: 8),
            AppText(
              text: 'Name: ',
              size: screenWidth * 0.035,
              color: Get.isDarkMode
                  ? AppColors.WHITE_COLOR.withOpacity(0.6)
                  : AppColors.BLACK.withOpacity(0.5),
            ),
            Expanded(
              child: AppText(
                text: name,
                size: screenWidth * 0.035,
                fontWeight: FontWeight.w600,
                color: Get.isDarkMode
                    ? AppColors.WHITE_COLOR
                    : AppColors.BLACK.withOpacity(0.9),
                overflow: TextOverflow.ellipsis,
              ),
            ),
          ],
        ),
        const SizedBox(height: 12),

        // Phone with call button
        Row(
          children: [
            Icon(
              Icons.phone_outlined,
              size: 18,
              color: Get.isDarkMode
                  ? AppColors.WHITE_COLOR.withOpacity(0.5)
                  : AppColors.BLACK.withOpacity(0.4),
            ),
            const SizedBox(width: 8),
            AppText(
              text: 'Number: ',
              size: screenWidth * 0.035,
              color: Get.isDarkMode
                  ? AppColors.WHITE_COLOR.withOpacity(0.6)
                  : AppColors.BLACK.withOpacity(0.5),
            ),
            Expanded(
              child: AppText(
                text: phone,
                size: screenWidth * 0.035,
                fontWeight: FontWeight.w600,
                color: Get.isDarkMode
                    ? AppColors.WHITE_COLOR
                    : AppColors.BLACK.withOpacity(0.9),
              ),
            ),
            const SizedBox(width: 8),
            InkWell(
              onTap: () => makePhoneCall(phone),
              borderRadius: BorderRadius.circular(8),
              child: Container(
                padding: const EdgeInsets.all(8),
                decoration: BoxDecoration(
                  color: AppColors.PRIMARY_COLOR.withOpacity(0.1),
                  borderRadius: BorderRadius.circular(8),
                ),
                child: Icon(
                  Icons.call,
                  size: 18,
                  color: AppColors.PRIMARY_COLOR,
                ),
              ),
            ),
          ],
        ),
      ],
    ),
  );
}

Widget _iconButton(String asset) => Container(
      decoration: BoxDecoration(
        borderRadius: AppBorderRadius.BORDER_RADIUS_05,
        color: AppColors.PRIMARY_COLOR,
      ),
      child: Padding(
        padding: const EdgeInsets.all(8.0),
        child: SvgPicture.asset(asset),
      ),
    );

Widget _directionButton() => Container(
      decoration: BoxDecoration(
        color: AppColors.GRAY.withOpacity(.2),
        borderRadius: AppBorderRadius.BORDER_RADIUS_05,
      ),
      child: Padding(
        padding: const EdgeInsets.symmetric(vertical: 4.0, horizontal: 8),
        child: Row(
          mainAxisSize: MainAxisSize.min,
          children: [
            SvgPicture.asset(AppImages.arrowFwd),
            hSizedBox(width: Get.width * 0.02),
            AppText(
              maxLines: 2,
              overflow: TextOverflow.ellipsis,
              text: 'Directions',
              size: AppDimensions.FONT_SIZE_14,
              fontWeight: FontWeight.w600,
            ),
          ],
        ),
      ),
    );
// Future<void> openGoogleMapsRoute({
//   required String pickupLat,
//   required String pickupLng,
//   required String deliveryLat,
//   required String deliveryLng,
// }) async {
//   // Coordinates
//   final origin = '$pickupLat,$pickupLng';
//   final destination = '$deliveryLat,$deliveryLng';

//   // Try different map apps in order
//   final List<Map<String, String>> mapUrls = [
//     {
//       'name': 'Google Maps',
//       'url': 'google.navigation:q=$destination&origin=$origin&mode=d',
//       'fallback':
//           'https://www.google.com/maps/dir/?api=1&origin=$origin&destination=$destination&travelmode=driving',
//     },
//     {
//       'name': 'Waze',
//       'url': 'waze://?ll=$deliveryLat,$deliveryLng&navigate=yes',
//       'fallback':
//           'https://waze.com/ul?ll=$deliveryLat,$deliveryLng&navigate=yes',
//     },
//   ];

//   // Pehle native app scheme try karen
//   for (var mapApp in mapUrls) {
//     final Uri appUri = Uri.parse(mapApp['url']!);
//     if (await canLaunchUrl(appUri)) {
//       await launchUrl(appUri, mode: LaunchMode.externalApplication);
//       return;
//     }
//   }

//   // Agar koi native app nahi mila to browser fallback
//   final Uri fallbackUri = Uri.parse(mapUrls[0]['fallback']!);
//   if (await canLaunchUrl(fallbackUri)) {
//     await launchUrl(fallbackUri, mode: LaunchMode.externalApplication);
//   } else {
//     throw 'Could not launch any map application';
//   }
// }

Future<void> openGoogleMapsRoute({
  required String pickupLat,
  required String pickupLng,
  required String deliveryLat,
  required String deliveryLng,
  required String pickupAddress,
  required String deliveryAddress,
  required bool isDeliveryPhase, // نیا parameter
}) async {
  try {
    debugPrint('===== MAP DEBUG INFO =====');
    debugPrint('Pickup: $pickupLat,$pickupLng');
    debugPrint('Pickup Address: $pickupAddress');
    debugPrint('Delivery: $deliveryLat,$deliveryLng');
    debugPrint('Delivery Address: $deliveryAddress');
    debugPrint('Is Delivery Phase: $isDeliveryPhase');
    debugPrint('========================');

    // Determine origin and destination based on phase
    String originLat, originLng, originAddress;
    String destLat, destLng, destAddress;

    if (isDeliveryPhase) {
      // Delivery phase: Current location -> Delivery address
      originLat = pickupLat; // Current location
      originLng = pickupLng;
      originAddress = pickupAddress;
      destLat = deliveryLat;
      destLng = deliveryLng;
      destAddress = deliveryAddress;
      debugPrint('🔵 DELIVERY PHASE: Going to delivery location');
    } else {
      // Pickup phase: Current location -> Pickup address
      originLat = deliveryLat; // Current location (different meaning here)
      originLng = deliveryLng;
      originAddress = deliveryAddress;
      destLat = pickupLat;
      destLng = pickupLng;
      destAddress = pickupAddress;
      debugPrint('🔴 PICKUP PHASE: Going to pickup location');
    }

    // Encode addresses for URL
    final String encodedOriginAddress = Uri.encodeComponent(originAddress);
    final String encodedDestAddress = Uri.encodeComponent(destAddress);

    // URL with labels
    final String googleMapsUrlWithLabels = 'https://www.google.com/maps/dir/'
        '$originLat,$originLng ($encodedOriginAddress)/'
        '$destLat,$destLng ($encodedDestAddress)/'
        '?travelmode=d';

    // URL without labels (backup)
    final String googleMapsUrl = 'https://www.google.com/maps/dir/?api=1'
        '&origin=$originLat,$originLng'
        '&destination=$destLat,$destLng'
        '&travelmode=driving'
        '&dir_action=navigate';

    debugPrint('Google Maps URL: $googleMapsUrlWithLabels');

    // Try native Google Maps first
    final Uri nativeUri = Uri.parse(
        'google.navigation:q=$destLat,$destLng&origin=$originLat,$originLng&mode=d');

    if (await canLaunchUrl(nativeUri)) {
      await launchUrl(nativeUri, mode: LaunchMode.externalApplication);
      debugPrint('✓ Google Maps Native App Launched');
      return;
    }

    // Fallback to web URL with labels
    final Uri webUri = Uri.parse(googleMapsUrlWithLabels);
    if (await canLaunchUrl(webUri)) {
      await launchUrl(webUri, mode: LaunchMode.externalApplication);
      debugPrint('✓ Google Maps Web URL Launched');
      return;
    }

    // Last resort: simple direction URL
    final Uri simpleUri = Uri.parse(googleMapsUrl);
    if (await canLaunchUrl(simpleUri)) {
      await launchUrl(simpleUri, mode: LaunchMode.externalApplication);
      debugPrint('✓ Google Maps Simple URL Launched');
    } else {
      throw 'Could not launch any map application';
    }
  } catch (e) {
    debugPrint('❌ Map Error: $e');
    customSnackBar(title: 'Error opening map: $e');
  }
}
