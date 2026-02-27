import 'dart:math';
import 'package:dropper/Utils/Loader/app_loader.dart';
import 'package:dropper/app_modules/home/model/order_model.dart';
import 'package:dropper/app_modules/order_details/controller/order_details_controller.dart';
import 'package:dropper/utils/Widgets/custom_home_card.dart';
import 'package:dropper/utils/app_imports/app_imports.dart';
import 'package:dropper/utils/widgets/custom_google_map.dart';
import 'package:google_maps_flutter/google_maps_flutter.dart';
import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:url_launcher/url_launcher.dart';

import '../../dashboard/view/order/widgets/order_flow_widget.dart';

class OrderDetailsScreen extends StatefulWidget {
  final int orderId;

  const OrderDetailsScreen({
    super.key,
    required this.orderId,
  });

  @override
  State<OrderDetailsScreen> createState() => _OrderDetailsScreenState();
}

class _OrderDetailsScreenState extends State<OrderDetailsScreen> {
  late OrderDetailsController controller;
  final DraggableScrollableController _sheetController =
      DraggableScrollableController();

  @override
  void initState() {
    super.initState();
    debugPrint('📱 OrderDetailsScreen: initState for order ${widget.orderId}');
    
    // Create a unique tag for this controller instance
    final tag = 'order_details_${widget.orderId}';
    
    // Check if controller already exists, if so delete it first
    if (Get.isRegistered<OrderDetailsController>(tag: tag)) {
      debugPrint('🔄 Deleting existing controller with tag: $tag');
      Get.delete<OrderDetailsController>(tag: tag, force: true);
    }
    
    // Create new controller with unique tag
    controller = Get.put(
      OrderDetailsController(),
      tag: tag,
      permanent: false,
    );
    
    debugPrint('✅ Controller created with tag: $tag');
    
    // Load order details
    WidgetsBinding.instance.addPostFrameCallback((_) {
      if (mounted) {
        debugPrint('🔍 Loading order details for ID: ${widget.orderId}');
        controller.getOrderDetail(widget.orderId);
      }
    });
  }

  @override
  void didChangeDependencies() {
    super.didChangeDependencies();
    // Removed the problematic automatic reload logic
  }

  Future<bool> _onWillPop() async {
    debugPrint('🔙 Back button pressed');
    final shouldPop = await showDialog<bool>(
      context: context,
      builder: (context) => AlertDialog(
        title: Text('confirm_exit'.tr),
        content: Text('confirm_exit_order_details'.tr),
        actions: <Widget>[
          TextButton(
            onPressed: () => Navigator.of(context).pop(false),
            child: Text('cancel'.tr),
          ),
          TextButton(
            onPressed: () => Navigator.of(context).pop(true),
            child: Text('exit'.tr, style: const TextStyle(color: Colors.red)),
          ),
        ],
      ),
    );
    return shouldPop ?? false;
  }

  @override
  Widget build(BuildContext context) {
    return WillPopScope(
      onWillPop: _onWillPop,
      child: Obx(
        () {
          debugPrint('🔄 Building OrderDetailsScreen, isLoading: ${controller.isLoading.value}');
          
          if (controller.isLoading.isTrue) {
            return Scaffold(
              body: Center(
                child: Column(
                  mainAxisAlignment: MainAxisAlignment.center,
                  children: [
                    customLoading(color: AppColors.PRIMARY_COLOR),
                    const SizedBox(height: 16),
                    Text('Loading order details...', 
                      style: TextStyle(color: AppColors.PRIMARY_COLOR)),
                  ],
                ),
              ),
            );
          }
          
          // Check if order data is null
          if (controller.order.value == null) {
            return Scaffold(
              appBar: AppBar(
                title: Text('Order Details'),
                leading: IconButton(
                  icon: Icon(Icons.arrow_back),
                  onPressed: () => Get.back(),
                ),
              ),
              body: Center(
                child: Column(
                  mainAxisAlignment: MainAxisAlignment.center,
                  children: [
                    Icon(Icons.error_outline, size: 64, color: Colors.red),
                    SizedBox(height: 16),
                    Text('Failed to load order details'),
                    SizedBox(height: 16),
                    ElevatedButton(
                      onPressed: () => controller.getOrderDetail(widget.orderId),
                      child: Text('Retry'),
                    ),
                  ],
                ),
              ),
            );
          }
          
          return Scaffold(
            extendBodyBehindAppBar: true,
            body: NotificationListener<DraggableScrollableNotification>(
              onNotification: (notification) {
                controller.mapHeight.value = 1.0 - notification.extent;
                return true;
              },
              child: Stack(
                children: [
                  Obx(
                    () => controller.isMapLoading.isTrue
                        ? customLoader(AppColors.PRIMARY_COLOR)
                        : SizedBox(
                            height: MediaQuery.of(context).size.height *
                                controller.mapHeight.value,
                            width: Get.width,
                            child: _buildOrderMap(),
                          ),
                  ),
                  _buildCustomBottomSheet(),
                  Positioned(
                    top: 30,
                    left: 16,
                    child: GestureDetector(
                      onTap: () {
                        debugPrint('🔙 Back button tapped');
                        Get.back();
                      },
                      child: CircleAvatar(
                        backgroundColor: Colors.white,
                        child: Icon(
                          Icons.arrow_back,
                          color: AppColors.BLACK,
                        ),
                      ),
                    ),
                  ),
                ],
              ),
            ),
            floatingActionButtonLocation:
                FloatingActionButtonLocation.centerFloat,
            floatingActionButton: SizedBox(
              width: Get.width,
              child: Padding(
                padding: const EdgeInsets.symmetric(horizontal: 10),
                child: Obx(
                  () => controller.isAcceptOrder.isTrue
                      ? customLoader(AppColors.PRIMARY_COLOR)
                      : AppButton(
                          buttonWidth: Get.width,
                          buttonName: "accept_order".tr,
                          buttonColor: AppColors.PRIMARY_COLOR,
                          textColor: AppColors.WHITE_COLOR,
                          onTap: () async {
                            debugPrint('✅ Accept order button tapped');
                            await controller.acceptOrder(
                              id: controller.order.value!.id.toString(),
                              status: 'accepted',
                            );
                          },
                        ),
                ),
              ),
            ),
          );
        },
      ),
    );
  }

  Widget _buildCustomBottomSheet() {
    return DraggableScrollableActuator(
      child: DraggableScrollableSheet(
        controller: _sheetController,
        initialChildSize: 0.5,
        minChildSize: 0.25,
        maxChildSize: 0.75,
        builder: (context, scrollController) {
          return Container(
            decoration: BoxDecoration(
              color: Theme.of(context).scaffoldBackgroundColor,
              borderRadius: const BorderRadius.only(
                topLeft: Radius.circular(20),
                topRight: Radius.circular(20),
              ),
              boxShadow: [
                BoxShadow(
                  color: Colors.black.withOpacity(0.1),
                  blurRadius: 10,
                  offset: const Offset(0, -3),
                ),
              ],
            ),
            child: Column(
              children: [
                Container(
                  margin: const EdgeInsets.only(top: 8, bottom: 16),
                  width: 40,
                  height: 5,
                  decoration: BoxDecoration(
                    color: Colors.grey.shade300,
                    borderRadius: BorderRadius.circular(5),
                  ),
                ),
                Expanded(
                  child: ListView(
                    controller: scrollController,
                    physics: const BouncingScrollPhysics(),
                    padding: const EdgeInsets.symmetric(horizontal: 16),
                    children: [
                      GestureDetector(
                        onTap: () {
                          if (controller.order.value?.pickupLat != null &&
                              controller.order.value?.pickupLong != null &&
                              controller.order.value?.deliveryLat != null &&
                              controller.order.value?.deliveryLong != null) {
                            openGoogleMapsRoute(
                              pickupLat: controller.order.value!.pickupLat!,
                              pickupLng: controller.order.value!.pickupLong!,
                              deliveryLat: controller.order.value!.deliveryLat!,
                              deliveryLng: controller.order.value!.deliveryLong!,
                              pickupAddress: controller.order.value!.pickupAddress.toString(),
                              deliveryAddress: controller.order.value!.deliveryAddress.toString(),
                              isDeliveryPhase: false,
                            );
                          } else {
                            customSnackBar(title: 'Location coordinates not available');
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
                                  color: Theme.of(context).textTheme.bodyMedium?.color,
                                ),
                              ),
                              IconButton(
                                onPressed: () {
                                  if (controller.order.value?.pickupLat != null &&
                                      controller.order.value?.pickupLong != null &&
                                      controller.order.value?.deliveryLat != null &&
                                      controller.order.value?.deliveryLong != null) {
                                    openGoogleMapsRoute(
                                      pickupLat: controller.order.value!.pickupLat!,
                                      pickupLng: controller.order.value!.pickupLong!,
                                      deliveryLat: controller.order.value!.deliveryLat!,
                                      deliveryLng: controller.order.value!.deliveryLong!,
                                      pickupAddress: controller.order.value!.pickupAddress.toString(),
                                      deliveryAddress: controller.order.value!.deliveryAddress.toString(),
                                      isDeliveryPhase: false,
                                    );
                                  } else {
                                    customSnackBar(title: 'Location coordinates not available');
                                  }
                                },
                                icon: Icon(
                                  Icons.map_outlined,
                                  color: Theme.of(context).primaryColor,
                                  size: 28,
                                ),
                              ),
                            ],
                          ),
                        ),
                      ),
                      vSizedBox(height: 8.0),
                      NewOrderCard(
                        order: controller.order.value!,
                        onTap: () {},
                        storeNameShow: true,
                        isDetail: true,
                      ),
                      Divider(height: 24, color: Colors.grey.withAlpha(100)),
                      vSizedBox(height: 10.0),
                      vSizedBox(height: 24.0),
                    ],
                  ),
                ),
              ],
            ),
          );
        },
      ),
    );
  }

  Widget _buildOrderMap() {
    return GetBuilder<OrderDetailsController>(
      id: 'order_map',
      tag: 'order_details_${widget.orderId}',
      builder: (ctrl) {
        if (ctrl.order.value == null) {
          return Center(
            child: Text('No order data available'),
          );
        }

        try {
          final double? lat = double.tryParse(ctrl.order.value!.pickupLat ?? '0');
          final double? lng = double.tryParse(ctrl.order.value!.pickupLong ?? '0');

          if (lat == null || lng == null || lat == 0 || lng == 0) {
            debugPrint('❌ Invalid coordinates: lat=$lat, lng=$lng');
            return Center(
              child: Column(
                mainAxisAlignment: MainAxisAlignment.center,
                children: [
                  Icon(Icons.location_off, size: 64, color: Colors.grey),
                  SizedBox(height: 16),
                  Text('Location coordinates not available'),
                ],
              ),
            );
          }

          debugPrint('✅ Building map with coordinates: lat=$lat, lng=$lng');

          return CustomGoogleMap(
            key: ValueKey('order_map_${ctrl.order.value!.id}'),
            height: Get.height,
            width: Get.width,
            markers: ctrl.markers,
            polylines: ctrl.polylines,
            initialCameraPosition: CameraPosition(
              target: LatLng(lat, lng),
              zoom: 13,
            ),
            showMyLocationButton: true,
            showMyLocation: false,
            zoomControlsEnabled: false,
            onMapCreated: (mapController) {
              debugPrint('🗺️ Map created');
              ctrl.onMapCreated(mapController);
            },
          );
        } catch (e) {
          debugPrint('❌ Error building map: $e');
          return Center(
            child: Column(
              mainAxisAlignment: MainAxisAlignment.center,
              children: [
                Icon(Icons.error_outline, size: 64, color: Colors.red),
                SizedBox(height: 16),
                Text('Error loading map: $e'),
              ],
            ),
          );
        }
      },
    );
  }

  @override
  void dispose() {
    debugPrint('🗑️ Disposing OrderDetailsScreen for order ${widget.orderId}');
    _sheetController.dispose();
    
    final tag = 'order_details_${widget.orderId}';
    if (Get.isRegistered<OrderDetailsController>(tag: tag)) {
      debugPrint('🗑️ Deleting controller with tag: $tag');
      Get.delete<OrderDetailsController>(tag: tag, force: true);
    }
    
    super.dispose();
  }
}