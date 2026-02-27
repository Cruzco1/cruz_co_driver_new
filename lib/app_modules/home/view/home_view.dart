// ==================== FIXED HOME VIEW ====================
import 'package:cached_network_image/cached_network_image.dart';
import 'package:dropper/app_modules/auth/model/auth_model.dart';
import 'package:dropper/app_modules/dashboard/controller/dashboard_controller.dart';
import 'package:dropper/app_modules/home/controller/home_controller.dart';
import 'package:dropper/config/constants/api_constants.dart';
import 'package:dropper/data/services/auth_services.dart';
import 'package:dropper/utils/Widgets/custom_google_map.dart';
import 'package:dropper/utils/Widgets/custom_home_card.dart';
import 'package:dropper/utils/Widgets/premissioin_helper.dart';
import 'package:dropper/utils/Widgets/slideable_button.dart';
import 'package:dropper/utils/app_imports/app_imports.dart';
import 'package:dropper/utils/loader/app_loader.dart';
import 'package:google_maps_flutter/google_maps_flutter.dart';
import 'dart:async';

import '../../order_details/view/order_details_view.dart';

const double kInitialSheetSize = 0.6;
const double kMinSheetSize = 0.3;
const double kMaxSheetSize = 0.85;
const LatLng kDefaultLocation = LatLng(37.7749, -122.4194);
const double kDefaultZoom = 12.0;

class HomeView extends StatefulWidget {
  const HomeView({super.key});

  @override
  State<HomeView> createState() => _HomeViewState();
}

class _HomeViewState extends State<HomeView>
    with AutomaticKeepAliveClientMixin, WidgetsBindingObserver {
  late DashboardController dashboardController;
  late HomeController homeController;
  late AuthController authController;

  bool _isInitialized = false;
  Timer? _initTimer;

  @override
  bool get wantKeepAlive => true;

  @override
  void initState() {
    super.initState();
    WidgetsBinding.instance.addObserver(this);
    _resetAndInitialize();
  }

  @override
  void dispose() {
    WidgetsBinding.instance.removeObserver(this);
    _cleanupTimers();
    super.dispose();
  }

  // ✅ NEW: Comprehensive cleanup
  void _cleanupTimers() {
    _initTimer?.cancel();
    _initTimer = null;
  }

  // ✅ NEW: Complete reset and initialization
  void _resetAndInitialize() {
    debugPrint('🚀 HomeView: Resetting and initializing');
    _cleanupTimers();
    _isInitialized = false;
    _initializeControllers();
  }

  void _initializeControllers() {
    try {
      dashboardController = Get.find<DashboardController>();

      // ✅ FIX: Always create fresh HomeController when view initializes
      if (Get.isRegistered<HomeController>()) {
        // Remove existing controller to start fresh
        Get.delete<HomeController>(force: true);
        Future.delayed(const Duration(milliseconds: 100));
      }

      homeController = Get.put(HomeController());

      try {
        authController = Get.find<AuthController>();
      } catch (e) {
        debugPrint('⚠️ AuthController not found');
      }

      _cleanupTimers();

      _initTimer = Timer(const Duration(milliseconds: 800), () {
        if (!mounted) return;

        debugPrint('🚀 HomeView: Initialization starting');

        // Reset controller state
        homeController.isNavigatingAway = false;

        if (dashboardController.getOnline) {
          _safeRefreshOrders();
        } else {
          debugPrint('📵 Offline - Skipping order fetch');
        }

        if (mounted) {
          _isInitialized = true;
          setState(() {});
        }
      });
    } catch (e) {
      debugPrint('❌ Error initializing controllers: $e');
      _isInitialized = false;
    }
  }

  @override
  void didChangeAppLifecycleState(AppLifecycleState state) {
    super.didChangeAppLifecycleState(state);

    if (state == AppLifecycleState.resumed) {
      debugPrint('📱 App resumed');

      if (mounted && _isInitialized) {
        // ✅ FIX: Check if controller is disposed
        if (homeController.isControllerDisposed) {
          debugPrint('⚠️ Controller disposed, skipping lifecycle events');
          return;
        }

        homeController.onResume();

        Future.delayed(const Duration(milliseconds: 500), () {
          if (mounted &&
              dashboardController.getOnline &&
              !homeController.isControllerDisposed) {
            debugPrint('🔄 Refreshing orders on app resume');
            _safeRefreshOrders();
          }
        });
      }
    } else if (state == AppLifecycleState.paused) {
      debugPrint('⏸️ App paused');
      if (mounted && _isInitialized && !homeController.isControllerDisposed) {
        homeController.onPause();
      }
    }
  }

  @override
  void didChangeDependencies() {
    super.didChangeDependencies();

    // ✅ FIX: Check if controller is disposed
    if (homeController.isControllerDisposed) {
      return;
    }

    if (ModalRoute.of(context)?.isCurrent == true && _isInitialized) {
      debugPrint('🔙 HomeView: Returned from another screen');

      if (mounted) {
        homeController.isNavigatingAway = false;
        homeController.onResume();

        Future.delayed(const Duration(milliseconds: 500), () {
          if (mounted &&
              dashboardController.getOnline &&
              !homeController.isControllerDisposed) {
            _safeRefreshOrders();
          }
        });
      }
    }
  }

  void _safeRefreshOrders() {
    if (!mounted) return;

    // ✅ FIX: Check if controller is valid
    if (homeController.isControllerDisposed ||
        homeController.isNavigatingAway) {
      debugPrint('⚠️ Controller not available, skipping refresh');
      return;
    }

    debugPrint('🔄 Safe order refresh...');

    homeController.refreshData().then((_) {
      if (mounted && !homeController.isControllerDisposed) {
        debugPrint('✅ Orders loaded successfully');
        setState(() {});
      }
    }).catchError((error) {
      debugPrint('❌ Error loading orders: $error');
      if (mounted && !homeController.isControllerDisposed) {
        setState(() {});
      }
    });
  }

  void _navigateToOrderDetails(int orderId) {
    // ✅ FIX: Mark navigating away before navigation
    if (!homeController.isControllerDisposed) {
      homeController.markNavigatingAway();
    }

    Get.to(
      () => OrderDetailsScreen(orderId: orderId),
      transition: Transition.rightToLeft,
      preventDuplicates: true,
    );
  }

  Future<void> _handleRefresh() async {
    // ✅ FIX: Only check loading and disposal
    if (homeController.isLoading.value || homeController.isControllerDisposed) {
      debugPrint(
          '⚠️ Already loading or controller disposed, skipping refresh ${homeController.isLoading.value} ${homeController.isControllerDisposed}');
      return;
    }

    try {
      await homeController.refreshData();
      if (mounted && !homeController.isControllerDisposed) {
        customSnackBar(
          title: 'Orders refreshed successfully',
        );
      }
    } catch (e) {
      if (mounted && !homeController.isControllerDisposed) {
        customSnackBar(
          title: 'Failed to refresh orders',
        );
      }
    }
  }

  @override
  Widget build(BuildContext context) {
    super.build(context);

    return SafeArea(
      top: false,
      child: Scaffold(
        body: Stack(
          children: [
            // Map View
            Obx(() {
              if (!homeController.showDraggableSheet.value) {
                return Column(
                  children: [
                    const SizedBox(height: 16.0),
                    Expanded(
                      child:
                          NotificationListener<DraggableScrollableNotification>(
                        onNotification: (notification) {
                          if (!mounted) return false;

                          final newMapHeight =
                              (1.0 - notification.extent).clamp(0.15, 1.0);

                          if ((homeController.mapHeight.value - newMapHeight)
                                  .abs() >
                              0.01) {
                            homeController.mapHeight.value = newMapHeight;
                          }
                          return true;
                        },
                        child: _buildMap(context),
                      ),
                    ),
                  ],
                );
              }
              return const SizedBox.shrink();
            }),

            // Full Screen List View
            Obx(() {
              if (homeController.showDraggableSheet.value) {
                return _buildFullScreenList();
              }
              return const SizedBox.shrink();
            }),

            // Top Bar with Controls
            _buildTopBar(),

            // Order Details Popup (only show when not in list view)
            Obx(() {
              if (!homeController.showDraggableSheet.value) {
                return _buildOrderDetailsPopup();
              }
              return const SizedBox.shrink();
            }),
          ],
        ),
      ),
    );
  }

  Widget _buildFullScreenList() {
    return Container(
      margin: EdgeInsets.only(top: MediaQuery.of(context).padding.top + 120),
      decoration: BoxDecoration(
        color: Theme.of(context).scaffoldBackgroundColor,
        borderRadius: const BorderRadius.only(
          topLeft: Radius.circular(24),
          topRight: Radius.circular(24),
        ),
        boxShadow: [
          BoxShadow(
            color: Colors.black.withAlpha(30),
            blurRadius: 15,
            offset: const Offset(0, -5),
          ),
        ],
      ),
      child: Column(
        children: [
          // Header with title
          Container(
            padding: const EdgeInsets.symmetric(horizontal: 20, vertical: 16),
            decoration: BoxDecoration(
              color: AppColors.PRIMARY_COLOR.withAlpha(13),
              borderRadius: const BorderRadius.only(
                topLeft: Radius.circular(24),
                topRight: Radius.circular(24),
              ),
            ),
            child: Row(
              mainAxisAlignment: MainAxisAlignment.spaceBetween,
              children: [
                Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    AppText(
                      text: 'Available Orders',
                      size: 20,
                      fontWeight: FontWeight.bold,
                      color: Theme.of(context).textTheme.bodyLarge?.color,
                    ),
                    const SizedBox(height: 4),
                    Obx(() => AppText(
                          text:
                              '${homeController.newOrderList.length} orders nearby',
                          size: 14,
                          color: Colors.grey[600],
                        )),
                  ],
                ),
                Container(
                  padding: const EdgeInsets.all(8),
                  decoration: BoxDecoration(
                    color: AppColors.PRIMARY_COLOR,
                    borderRadius: BorderRadius.circular(12),
                  ),
                  child: Icon(
                    Icons.delivery_dining,
                    color: Colors.white,
                    size: 24,
                  ),
                ),
              ],
            ),
          ),

          // Order List
          Expanded(
            child: Obx(() {
              if (homeController.isLoading.value &&
                  homeController.newOrderList.isEmpty) {
                return Center(
                  child: Column(
                    mainAxisAlignment: MainAxisAlignment.center,
                    children: [
                      customLoader(AppColors.PRIMARY_COLOR),
                      const SizedBox(height: 16),
                      AppText(
                        text: 'loading_orders'.tr,
                        size: 16,
                        color: Theme.of(context).textTheme.bodyMedium?.color,
                      ),
                    ],
                  ),
                );
              }

              if (homeController.newOrderList.isEmpty) {
                return Center(
                  child: Column(
                    mainAxisAlignment: MainAxisAlignment.center,
                    children: [
                      Icon(
                        Icons.inbox_outlined,
                        size: 80,
                        color: Theme.of(context).primaryColor.withAlpha(128),
                      ),
                      const SizedBox(height: 16.0),
                      AppText(
                        text: 'no_orders_available'.tr,
                        size: 18,
                        fontWeight: FontWeight.w500,
                        color: Theme.of(context).textTheme.bodyLarge?.color,
                      ),
                      const SizedBox(height: 8.0),
                      Obx(() => AppText(
                            text: dashboardController.getOnline
                                ? 'waiting_for_orders'.tr
                                : 'go_online_to_receive_orders'.tr,
                            size: 14,
                            color:
                                Theme.of(context).textTheme.bodyMedium?.color,
                          )),
                    ],
                  ),
                );
              }

              return RefreshIndicator(
                onRefresh: _handleRefresh,
                color: AppColors.PRIMARY_COLOR,
                child: ListView.builder(
                  physics: const AlwaysScrollableScrollPhysics(
                    parent: BouncingScrollPhysics(),
                  ),
                  padding:
                      const EdgeInsets.symmetric(horizontal: 16, vertical: 12),
                  itemCount: homeController.newOrderList.length,
                  itemBuilder: (context, index) {
                    final order = homeController.newOrderList[index];

                    if (order.id == null) {
                      return const SizedBox.shrink();
                    }

                    return Padding(
                      padding: const EdgeInsets.only(bottom: 12),
                      child: NewOrderCard(
                        isShowElevation: true,
                        storeNameShow: true,
                        order: order,
                        onTap: () => _navigateToOrderDetails(order.id!),
                      ),
                    );
                  },
                ),
              );
            }),
          ),
        ],
      ),
    );
  }

  Widget _buildMap(BuildContext context) {
    return Obx(() {
      if (homeController.isLoading.value &&
          homeController.newOrderList.isEmpty) {
        return Container(
          height: (MediaQuery.of(context).size.height -
                  MediaQuery.of(context).padding.top) *
              0.4,
          color: Colors.grey[100],
          child: Center(child: customLoader(AppColors.PRIMARY_COLOR)),
        );
      }

      if (ApiConstants.googleMapsApiKey.isEmpty) {
        return Container(
          height: (MediaQuery.of(context).size.height -
                  MediaQuery.of(context).padding.top) *
              0.4,
          color: Colors.red[100],
          child: const Center(
            child: Padding(
              padding: EdgeInsets.all(16.0),
              child: Text(
                'Google Maps API key is missing',
                style: TextStyle(color: Colors.red),
                textAlign: TextAlign.center,
              ),
            ),
          ),
        );
      }

      final mapHeight = (MediaQuery.of(context).size.height -
              MediaQuery.of(context).padding.top) *
          homeController.mapHeight.value.clamp(0.3, 1.0);

      return CustomGoogleMap(
        key: const Key('home_map_stable'),
        height: mapHeight,
        width: MediaQuery.of(context).size.width,
        markers: homeController.markers.value,
        initialCameraPosition: CameraPosition(
          target: homeController.defaultLocation,
          zoom: kDefaultZoom,
        ),
        showMyLocation: true,
        showMyLocationButton: true,
        zoomControlsEnabled: false,
        onMapCreated: homeController.onMapCreated,
        onCameraMove: (CameraPosition cameraPosition) {
          homeController.cameraPositions = cameraPosition;
        },
        onTap: (LatLng position) {
          if (homeController.showOrderDetails.value) {
            homeController.closeOrderDetails();
          }
        },
      );
    });
  }

  Widget _buildTopBar() {
    return Positioned(
      top: MediaQuery.of(context).padding.top + 8,
      left: 0,
      right: 0,
      child: Padding(
        padding: const EdgeInsets.symmetric(horizontal: 16),
        child: Column(
          children: [
            // Online/Offline Slider
            _buildOnlineOfflineSlider(),

            const SizedBox(height: 12),

            // Action Buttons Row
            Row(
              mainAxisAlignment: MainAxisAlignment.spaceBetween,
              children: [
                // Toggle View Button (Map/List)
                Obx(() => Container(
                      decoration: BoxDecoration(
                        color: AppColors.WHITE_COLOR,
                        borderRadius: BorderRadius.circular(12),
                        boxShadow: [
                          BoxShadow(
                            color: Colors.black.withAlpha(20),
                            blurRadius: 8,
                            offset: const Offset(0, 2),
                          ),
                        ],
                      ),
                      child: Material(
                        color: Colors.transparent,
                        child: InkWell(
                          borderRadius: BorderRadius.circular(12),
                          onTap: () {
                            homeController.showDraggableSheet.value =
                                !homeController.showDraggableSheet.value;
                          },
                          child: Padding(
                            padding: const EdgeInsets.symmetric(
                              horizontal: 16,
                              vertical: 12,
                            ),
                            child: Row(
                              children: [
                                Icon(
                                  homeController.showDraggableSheet.value
                                      ? Icons.map_outlined
                                      : Icons.view_list_rounded,
                                  color: AppColors.PRIMARY_COLOR,
                                  size: 22,
                                ),
                                const SizedBox(width: 8),
                                AppText(
                                  text: homeController.showDraggableSheet.value
                                      ? 'Map View'
                                      : 'List View',
                                  size: 14,
                                  fontWeight: FontWeight.w600,
                                  color: AppColors.PRIMARY_COLOR,
                                ),
                              ],
                            ),
                          ),
                        ),
                      ),
                    )),

                // Refresh Button
                Obx(() => Container(
                      decoration: BoxDecoration(
                        color: AppColors.WHITE_COLOR,
                        borderRadius: BorderRadius.circular(12),
                        boxShadow: [
                          BoxShadow(
                            color: Colors.black.withAlpha(20),
                            blurRadius: 8,
                            offset: const Offset(0, 2),
                          ),
                        ],
                      ),
                      child: Material(
                        color: Colors.transparent,
                        child: InkWell(
                          borderRadius: BorderRadius.circular(12),
                          onTap: homeController.isLoading.value
                              ? null
                              : _handleRefresh,
                          child: Padding(
                            padding: const EdgeInsets.all(12),
                            child: homeController.isLoading.value
                                ? SizedBox(
                                    width: 22,
                                    height: 22,
                                    child: CircularProgressIndicator(
                                      strokeWidth: 2,
                                      valueColor: AlwaysStoppedAnimation<Color>(
                                        AppColors.PRIMARY_COLOR,
                                      ),
                                    ),
                                  )
                                : Icon(
                                    Icons.refresh_rounded,
                                    color: AppColors.PRIMARY_COLOR,
                                    size: 22,
                                  ),
                          ),
                        ),
                      ),
                    )),
              ],
            ),
          ],
        ),
      ),
    );
  }

  Widget _buildOrderDetailsPopup() {
    return Obx(() {
      if (!homeController.showOrderDetails.value ||
          homeController.selectedOrder.value == null) {
        return const SizedBox.shrink();
      }

      final order = homeController.selectedOrder.value!;
      final distanceText = homeController.getDistanceText(order);

      return Positioned(
        bottom: 0,
        left: 0,
        right: 0,
        child: GestureDetector(
          onTap: () {},
          child: Container(
            margin: const EdgeInsets.all(16),
            decoration: BoxDecoration(
              color: Colors.white,
              borderRadius: BorderRadius.circular(16),
              boxShadow: [
                BoxShadow(
                  color: Colors.black.withAlpha(51),
                  blurRadius: 20,
                  offset: const Offset(0, -5),
                ),
              ],
            ),
            child: Material(
              color: Colors.transparent,
              child: Column(
                mainAxisSize: MainAxisSize.min,
                children: [
                  Align(
                    alignment: Alignment.topRight,
                    child: IconButton(
                      icon: const Icon(Icons.close),
                      onPressed: homeController.closeOrderDetails,
                      padding: const EdgeInsets.all(8),
                    ),
                  ),
                  Padding(
                    padding: const EdgeInsets.fromLTRB(16, 0, 16, 16),
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        Row(
                          children: [
                            if (order.vehicle?.logo != null &&
                                order.vehicle!.logo!.isNotEmpty)
                              ClipRRect(
                                borderRadius: BorderRadius.circular(8),
                                child: CachedNetworkImage(
                                  imageUrl: ApiConstant.imageBaseUrl +
                                      order.vehicle!.logo!,
                                  width: 50,
                                  height: 50,
                                  fit: BoxFit.contain,
                                  placeholder: (context, url) => Center(
                                    child:
                                        customLoader(AppColors.PRIMARY_COLOR),
                                  ),
                                  errorWidget: (context, error, stackTrace) {
                                    return Container(
                                      width: 50,
                                      height: 50,
                                      decoration: BoxDecoration(
                                        color: AppColors.PRIMARY_COLOR
                                            .withAlpha(26),
                                        borderRadius: BorderRadius.circular(8),
                                      ),
                                      child: Icon(
                                        Icons.restaurant,
                                        color: AppColors.PRIMARY_COLOR,
                                      ),
                                    );
                                  },
                                ),
                              )
                            else
                              Container(
                                width: 50,
                                height: 50,
                                decoration: BoxDecoration(
                                  color: AppColors.PRIMARY_COLOR.withAlpha(26),
                                  borderRadius: BorderRadius.circular(8),
                                ),
                                child: Icon(
                                  Icons.restaurant,
                                  color: AppColors.PRIMARY_COLOR,
                                ),
                              ),
                            const SizedBox(width: 12),
                            Expanded(
                              child: Column(
                                crossAxisAlignment: CrossAxisAlignment.start,
                                children: [
                                  AppText(
                                    text: order.vehicle?.name ?? 'Restaurant',
                                    size: 18,
                                    fontWeight: FontWeight.bold,
                                    color: Colors.black,
                                  ),
                                  const SizedBox(height: 4),
                                  if (distanceText.isNotEmpty)
                                    Row(
                                      children: [
                                        Icon(
                                          Icons.navigation,
                                          size: 16,
                                          color: AppColors.PRIMARY_COLOR,
                                        ),
                                        const SizedBox(width: 4),
                                        AppText(
                                          text: distanceText,
                                          size: 16,
                                          fontWeight: FontWeight.w600,
                                          color: AppColors.PRIMARY_COLOR,
                                        ),
                                        const SizedBox(width: 8),
                                        AppText(
                                          text: 'away',
                                          size: 14,
                                          color: Colors.grey[600],
                                        ),
                                      ],
                                    ),
                                ],
                              ),
                            ),
                          ],
                        ),
                        const SizedBox(height: 16),
                        const Divider(),
                        const SizedBox(height: 12),
                        _buildInfoRow(
                          icon: Icons.shopping_bag,
                          label: 'Order ID',
                          value: '#${order.id}',
                        ),
                        const SizedBox(height: 12),
                        _buildInfoRow(
                          icon: Icons.location_on,
                          label: 'Pickup Address',
                          value: order.pickupAddress ?? 'N/A',
                        ),
                        const SizedBox(height: 12),
                        _buildInfoRow(
                          icon: Icons.location_on_outlined,
                          label: 'Dropoff Address',
                          value: order.deliveryAddress ?? 'N/A',
                        ),
                        if (order.total != null) ...[
                          const SizedBox(height: 12),
                          _buildInfoRow(
                            icon: Icons.attach_money,
                            label: 'Amount',
                            value: '\$${order.driverAmount.toString()}',
                          ),
                        ],
                        const SizedBox(height: 20),
                        SizedBox(
                          width: Get.width,
                          child: ElevatedButton(
                            onPressed: () {
                              homeController.closeOrderDetails();
                              _navigateToOrderDetails(order.id!);
                            },
                            style: ElevatedButton.styleFrom(
                              backgroundColor: AppColors.PRIMARY_COLOR,
                              foregroundColor: Colors.white,
                              padding: const EdgeInsets.symmetric(vertical: 14),
                              shape: RoundedRectangleBorder(
                                borderRadius: BorderRadius.circular(12),
                              ),
                              elevation: 2,
                            ),
                            child: const AppText(
                              text: 'View Full Details',
                              size: 16,
                              fontWeight: FontWeight.w600,
                              color: Colors.white,
                            ),
                          ),
                        ),
                      ],
                    ),
                  ),
                ],
              ),
            ),
          ),
        ),
      );
    });
  }

  Widget _buildInfoRow({
    required IconData icon,
    required String label,
    required String value,
  }) {
    return Row(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Icon(
          icon,
          size: 20,
          color: AppColors.PRIMARY_COLOR,
        ),
        const SizedBox(width: 12),
        Expanded(
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              AppText(
                text: label,
                size: 12,
                color: Colors.grey[600],
              ),
              const SizedBox(height: 2),
              AppText(
                text: value,
                size: 14,
                fontWeight: FontWeight.w500,
                color: Colors.black87,
              ),
            ],
          ),
        ),
      ],
    );
  }

  Widget _buildOnlineOfflineSlider() {
    return Obx(() {
      if (dashboardController.isLoading.isTrue) {
        return Container(
          padding: const EdgeInsets.all(8),
          decoration: BoxDecoration(
            color: AppColors.WHITE_COLOR,
            borderRadius: BorderRadius.circular(25),
            boxShadow: [
              BoxShadow(
                color: Colors.black.withAlpha(20),
                blurRadius: 4,
                offset: const Offset(0, 2),
              ),
            ],
          ),
          child: customLoader(AppColors.PRIMARY_COLOR),
        );
      }

      return SlideButton(
        textOff: 'goOffline'.tr,
        textOn: 'goOnline'.tr,
        textOffColor: AppColors.WHITE_COLOR,
        textOnColor: AppColors.WHITE_COLOR,
        width: Get.width * 0.5,
        iconOn: Icons.arrow_back,
        iconOff: Icons.arrow_forward,
        colorOff: AppColors.RED_COLOR,
        colorOn: AppColors.GREEN_COLOR,
        isValue: dashboardController.getOnline,
        onTap: () => _handleOnlineToggle(),
      );
    });
  }

  Future<void> _handleOnlineToggle() async {
    if (dashboardController.isLoading.value) {
      debugPrint('⚠️ Already processing toggle');
      return;
    }

    try {
      dashboardController.isLoading(true);

      final newStatus = !dashboardController.getOnline;
      final statusString = newStatus ? 'online' : 'offline';

      debugPrint('🔄 Toggling status to: $statusString');

      final success =
          await dashboardController.updateDriverStatus(statusString);

      if (!mounted) return;

      if (success) {
        if (newStatus) {
          debugPrint('✅ Going online - loading orders');
          await Future.delayed(const Duration(milliseconds: 500));
          await homeController.refreshData();

          if (mounted) {
            setState(() {});
          }
        } else {
          debugPrint('✅ Going offline - clearing data');
          homeController.clearData();

          if (mounted) {
            setState(() {});
          }
        }
      } else {
        debugPrint('❌ Failed to update driver status');
        homeController.clearData();
      }
    } catch (e) {
      debugPrint('❌ Error toggling online status: $e');

      if (mounted) {
        customSnackBar(
          title: 'An error occurred. Please try again.',
        );
      }
    } finally {
      if (mounted) {
        dashboardController.isLoading(false);
        setState(() {});
      }
    }
  }
}

// // ==================== UPDATED HOME VIEW ====================
// import 'package:cached_network_image/cached_network_image.dart';
// import 'package:dropper/app_modules/auth/model/auth_model.dart';
// import 'package:dropper/app_modules/dashboard/controller/dashboard_controller.dart';
// import 'package:dropper/app_modules/home/controller/home_controller.dart';
// import 'package:dropper/config/constants/api_constants.dart';
// import 'package:dropper/data/services/auth_services.dart';
// import 'package:dropper/utils/Widgets/custom_google_map.dart';
// import 'package:dropper/utils/Widgets/custom_home_card.dart';
// import 'package:dropper/utils/Widgets/premissioin_helper.dart';
// import 'package:dropper/utils/Widgets/slideable_button.dart';
// import 'package:dropper/utils/app_imports/app_imports.dart';
// import 'package:dropper/utils/loader/app_loader.dart';
// import 'package:google_maps_flutter/google_maps_flutter.dart';
// import 'dart:async';

// import '../../order_details/view/order_details_view.dart';

// const double kInitialSheetSize = 0.6;
// const double kMinSheetSize = 0.3;
// const double kMaxSheetSize = 0.85;
// const LatLng kDefaultLocation = LatLng(37.7749, -122.4194);
// const double kDefaultZoom = 12.0;

// class HomeView extends StatefulWidget {
//   const HomeView({super.key});

//   @override
//   State<HomeView> createState() => _HomeViewState();
// }

// class _HomeViewState extends State<HomeView>
//     with AutomaticKeepAliveClientMixin, WidgetsBindingObserver {
//   late DashboardController dashboardController;
//   late HomeController homeController;
//   late AuthController authController;

//   bool _isInitialized = false;
//   Timer? _initTimer;

//   @override
//   bool get wantKeepAlive => true;

//   @override
//   void initState() {
//     super.initState();
//     WidgetsBinding.instance.addObserver(this);
//     _resetAndInitialize();
//   }

//   @override
//   void dispose() {
//     WidgetsBinding.instance.removeObserver(this);
//     _cleanupTimers();
//     super.dispose();
//   }

//   // ✅ NEW: Comprehensive cleanup
//   void _cleanupTimers() {
//     _initTimer?.cancel();
//     _initTimer = null;
//   }

//   // ✅ NEW: Complete reset and initialization
//   void _resetAndInitialize() {
//     debugPrint('🚀 HomeView: Resetting and initializing');
//     _cleanupTimers();
//     _isInitialized = false;
//     _initializeControllers();
//   }

// void _initializeControllers() {
//   try {
//     try {
//       dashboardController = Get.find<DashboardController>();
//     } catch (e) {
//       dashboardController = Get.put(DashboardController());
//     }

//     try {
//       homeController = Get.find<HomeController>();
//     } catch (e) {
//       homeController = Get.put(HomeController());
//     }

//     try {
//       authController = Get.find<AuthController>();
//     } catch (e) {
//       debugPrint('⚠️ AuthController not found');
//     }

//     _cleanupTimers();

//     _initTimer = Timer(const Duration(milliseconds: 300), () {
//       if (!mounted) return;

//       debugPrint('🚀 HomeView: Initialization starting');

//       // ✅ FIX: Reset controller state safely
//       if (!homeController.isDisposed) {
//         homeController.isNavigatingAway = false;
//       }

//       if (dashboardController.getOnline) {
//         _safeRefreshOrders();
//       } else {
//         debugPrint('📵 Offline - Skipping order fetch');
//       }

//       if (mounted) {
//         _isInitialized = true;
//         setState(() {});
//       }
//     });
//   } catch (e) {
//     debugPrint('❌ Error initializing controllers: $e');
//     _isInitialized = false;
//   }
// }

// @override
// void didChangeAppLifecycleState(AppLifecycleState state) {
//   super.didChangeAppLifecycleState(state);

//   // ✅ ADD THIS CHECK
//   if (homeController.isDisposed) {
//     debugPrint('⚠️ Controller disposed, skipping lifecycle events');
//     return;
//   }

//   if (state == AppLifecycleState.resumed) {
//     debugPrint('📱 App resumed');

//     if (mounted && _isInitialized) {
//       homeController.onResume();

//       Future.delayed(const Duration(milliseconds: 500), () {
//         // ✅ ADD THIS CHECK
//         if (mounted && dashboardController.getOnline && !homeController.isDisposed) {
//           debugPrint('🔄 Refreshing orders on app resume');
//           _safeRefreshOrders();
//         }
//       });
//     }
//   } else if (state == AppLifecycleState.paused) {
//     debugPrint('⏸️ App paused');
//     if (mounted && _isInitialized) {
//       homeController.onPause();
//     }
//   }
// }

// @override
// void didChangeDependencies() {
//   super.didChangeDependencies();

//   // ✅ ADD THIS CHECK
//   if (homeController.isDisposed) {
//     return;
//   }

//   if (ModalRoute.of(context)?.isCurrent == true && _isInitialized) {
//     debugPrint('🔙 HomeView: Returned from another screen');

//     if (mounted) {
//       homeController.isNavigatingAway = false;
//       homeController.onResume();

//       Future.delayed(const Duration(milliseconds: 500), () {
//         // ✅ ADD THIS CHECK
//         if (mounted && dashboardController.getOnline && !homeController.isDisposed) {
//           _safeRefreshOrders();
//         }
//       });
//     }
//   }
// }

// void _safeRefreshOrders() {
//   if (!mounted) return;

//   // ✅ ENHANCED DISPOSAL CHECK
//   if (homeController.isDisposed || homeController.isNavigatingAway) {
//     debugPrint('⚠️ Controller disposed/navigating, skipping order fetch');
//     return;
//   }

//   debugPrint('🔄 Fetching new orders...');

//   homeController.getNewOrders().then((_) {
//     // ✅ ADD DISPOSAL CHECK IN CALLBACK
//     if (mounted && !homeController.isDisposed) {
//       debugPrint('✅ Orders loaded successfully');
//       setState(() {});
//     }
//   }).catchError((error) {
//     debugPrint('❌ Error loading orders: $error');
//     // ✅ ADD DISPOSAL CHECK IN CALLBACK
//     if (mounted && !homeController.isDisposed) {
//       setState(() {});
//     }
//   });
// }

//   void _navigateToOrderDetails(int orderId) {
//     Get.to(
//       () => OrderDetailsScreen(orderId: orderId),
//       transition: Transition.rightToLeft,
//       preventDuplicates: true,
//     );
//   }

// Future<void> _handleRefresh() async {
//   // ✅ ADD DISPOSAL CHECK
//   if (homeController.isDisposed || homeController.isLoading.value) {
//     debugPrint('⚠️ Controller disposed or loading, skipping refresh');
//     return;
//   }

//   try {
//     await homeController.refreshData();
//     // ✅ ADD DISPOSAL CHECK
//     if (mounted && !homeController.isDisposed) {
//       customSnackBar(
//         title: 'Orders refreshed successfully',
//       );
//     }
//   } catch (e) {
//     // ✅ ADD DISPOSAL CHECK
//     if (mounted && !homeController.isDisposed) {
//       customSnackBar(
//         title: 'Failed to refresh orders',
//       );
//     }
//   }
// }

//   @override
//   Widget build(BuildContext context) {
//     super.build(context);

//     return SafeArea(
//       top: false,
//       child: Scaffold(
//         body: Stack(
//           children: [
//             // Map View
//             Obx(() {
//               if (!homeController.showDraggableSheet.value) {
//                 return Column(
//                   children: [
//                     const SizedBox(height: 16.0),
//                     Expanded(
//                       child:
//                           NotificationListener<DraggableScrollableNotification>(
//                         onNotification: (notification) {
//                           if (!mounted) return false;

//                           final newMapHeight =
//                               (1.0 - notification.extent).clamp(0.15, 1.0);

//                           if ((homeController.mapHeight.value - newMapHeight)
//                                   .abs() >
//                               0.01) {
//                             homeController.mapHeight.value = newMapHeight;
//                           }
//                           return true;
//                         },
//                         child: _buildMap(context),
//                       ),
//                     ),
//                   ],
//                 );
//               }
//               return const SizedBox.shrink();
//             }),

//             // Full Screen List View
//             Obx(() {
//               if (homeController.showDraggableSheet.value) {
//                 return _buildFullScreenList();
//               }
//               return const SizedBox.shrink();
//             }),

//             // Top Bar with Controls
//             _buildTopBar(),

//             // Order Details Popup (only show when not in list view)
//             Obx(() {
//               if (!homeController.showDraggableSheet.value) {
//                 return _buildOrderDetailsPopup();
//               }
//               return const SizedBox.shrink();
//             }),
//           ],
//         ),
//       ),
//     );
//   }

//   Widget _buildFullScreenList() {
//     return Container(
//       margin: EdgeInsets.only(top: MediaQuery.of(context).padding.top + 120),
//       decoration: BoxDecoration(
//         color: Theme.of(context).scaffoldBackgroundColor,
//         borderRadius: const BorderRadius.only(
//           topLeft: Radius.circular(24),
//           topRight: Radius.circular(24),
//         ),
//         boxShadow: [
//           BoxShadow(
//             color: Colors.black.withAlpha(30),
//             blurRadius: 15,
//             offset: const Offset(0, -5),
//           ),
//         ],
//       ),
//       child: Column(
//         children: [
//           // Header with title
//           Container(
//             padding: const EdgeInsets.symmetric(horizontal: 20, vertical: 16),
//             decoration: BoxDecoration(
//               color: AppColors.PRIMARY_COLOR.withAlpha(13),
//               borderRadius: const BorderRadius.only(
//                 topLeft: Radius.circular(24),
//                 topRight: Radius.circular(24),
//               ),
//             ),
//             child: Row(
//               mainAxisAlignment: MainAxisAlignment.spaceBetween,
//               children: [
//                 Column(
//                   crossAxisAlignment: CrossAxisAlignment.start,
//                   children: [
//                     AppText(
//                       text: 'Available Orders',
//                       size: 20,
//                       fontWeight: FontWeight.bold,
//                       color: Theme.of(context).textTheme.bodyLarge?.color,
//                     ),
//                     const SizedBox(height: 4),
//                     Obx(() => AppText(
//                           text:
//                               '${homeController.newOrderList.length} orders nearby',
//                           size: 14,
//                           color: Colors.grey[600],
//                         )),
//                   ],
//                 ),
//                 Container(
//                   padding: const EdgeInsets.all(8),
//                   decoration: BoxDecoration(
//                     color: AppColors.PRIMARY_COLOR,
//                     borderRadius: BorderRadius.circular(12),
//                   ),
//                   child: Icon(
//                     Icons.delivery_dining,
//                     color: Colors.white,
//                     size: 24,
//                   ),
//                 ),
//               ],
//             ),
//           ),

//           // Order List
//           Expanded(
//             child: Obx(() {
//               if (homeController.isLoading.value &&
//                   homeController.newOrderList.isEmpty) {
//                 return Center(
//                   child: Column(
//                     mainAxisAlignment: MainAxisAlignment.center,
//                     children: [
//                       customLoader(AppColors.PRIMARY_COLOR),
//                       const SizedBox(height: 16),
//                       AppText(
//                         text: 'loading_orders'.tr,
//                         size: 16,
//                         color: Theme.of(context).textTheme.bodyMedium?.color,
//                       ),
//                     ],
//                   ),
//                 );
//               }

//               if (homeController.newOrderList.isEmpty) {
//                 return Center(
//                   child: Column(
//                     mainAxisAlignment: MainAxisAlignment.center,
//                     children: [
//                       Icon(
//                         Icons.inbox_outlined,
//                         size: 80,
//                         color: Theme.of(context).primaryColor.withAlpha(128),
//                       ),
//                       const SizedBox(height: 16.0),
//                       AppText(
//                         text: 'no_orders_available'.tr,
//                         size: 18,
//                         fontWeight: FontWeight.w500,
//                         color: Theme.of(context).textTheme.bodyLarge?.color,
//                       ),
//                       const SizedBox(height: 8.0),
//                       Obx(() => AppText(
//                             text: dashboardController.getOnline
//                                 ? 'waiting_for_orders'.tr
//                                 : 'go_online_to_receive_orders'.tr,
//                             size: 14,
//                             color:
//                                 Theme.of(context).textTheme.bodyMedium?.color,
//                           )),
//                     ],
//                   ),
//                 );
//               }

//               return RefreshIndicator(
//                 onRefresh: _handleRefresh,
//                 color: AppColors.PRIMARY_COLOR,
//                 child: ListView.builder(
//                   physics: const AlwaysScrollableScrollPhysics(
//                     parent: BouncingScrollPhysics(),
//                   ),
//                   padding:
//                       const EdgeInsets.symmetric(horizontal: 16, vertical: 12),
//                   itemCount: homeController.newOrderList.length,
//                   itemBuilder: (context, index) {
//                     final order = homeController.newOrderList[index];

//                     if (order.id == null) {
//                       return const SizedBox.shrink();
//                     }

//                     return Padding(
//                       padding: const EdgeInsets.only(bottom: 12),
//                       child: NewOrderCard(
//                         isShowElevation: true,
//                         storeNameShow: true,
//                         order: order,
//                         onTap: () => _navigateToOrderDetails(order.id!),
//                       ),
//                     );
//                   },
//                 ),
//               );
//             }),
//           ),
//         ],
//       ),
//     );
//   }

//   Widget _buildMap(BuildContext context) {
//     return Obx(() {
//       if (homeController.isLoading.value &&
//           homeController.newOrderList.isEmpty) {
//         return Container(
//           height: (MediaQuery.of(context).size.height -
//                   MediaQuery.of(context).padding.top) *
//               0.4,
//           color: Colors.grey[100],
//           child: Center(child: customLoader(AppColors.PRIMARY_COLOR)),
//         );
//       }

//       if (ApiConstants.googleMapsApiKey.isEmpty) {
//         return Container(
//           height: (MediaQuery.of(context).size.height -
//                   MediaQuery.of(context).padding.top) *
//               0.4,
//           color: Colors.red[100],
//           child: const Center(
//             child: Padding(
//               padding: EdgeInsets.all(16.0),
//               child: Text(
//                 'Google Maps API key is missing',
//                 style: TextStyle(color: Colors.red),
//                 textAlign: TextAlign.center,
//               ),
//             ),
//           ),
//         );
//       }

//       final mapHeight = (MediaQuery.of(context).size.height -
//               MediaQuery.of(context).padding.top) *
//           homeController.mapHeight.value.clamp(0.3, 1.0);

//       return CustomGoogleMap(
//         key: const Key('home_map_stable'),
//         height: mapHeight,
//         width: MediaQuery.of(context).size.width,
//         markers: homeController.markers.value,
//         initialCameraPosition: CameraPosition(
//           target: homeController.defaultLocation,
//           zoom: kDefaultZoom,
//         ),
//         showMyLocation: true,
//         showMyLocationButton: true,
//         zoomControlsEnabled: false,
//         onMapCreated: homeController.onMapCreated,
//         onCameraMove: (CameraPosition cameraPosition) {
//           homeController.cameraPositions = cameraPosition;
//         },
//         onTap: (LatLng position) {
//           if (homeController.showOrderDetails.value) {
//             homeController.closeOrderDetails();
//           }
//         },
//       );
//     });
//   }

//   Widget _buildTopBar() {
//     return Positioned(
//       top: MediaQuery.of(context).padding.top + 8,
//       left: 0,
//       right: 0,
//       child: Padding(
//         padding: const EdgeInsets.symmetric(horizontal: 16),
//         child: Column(
//           children: [
//             // Online/Offline Slider
//             _buildOnlineOfflineSlider(),

//             const SizedBox(height: 12),

//             // Action Buttons Row
//             Row(
//               mainAxisAlignment: MainAxisAlignment.spaceBetween,
//               children: [
//                 // Toggle View Button (Map/List)
//                 Obx(() => Container(
//                       decoration: BoxDecoration(
//                         color: AppColors.WHITE_COLOR,
//                         borderRadius: BorderRadius.circular(12),
//                         boxShadow: [
//                           BoxShadow(
//                             color: Colors.black.withAlpha(20),
//                             blurRadius: 8,
//                             offset: const Offset(0, 2),
//                           ),
//                         ],
//                       ),
//                       child: Material(
//                         color: Colors.transparent,
//                         child: InkWell(
//                           borderRadius: BorderRadius.circular(12),
//                           onTap: () {
//                             homeController.showDraggableSheet.value =
//                                 !homeController.showDraggableSheet.value;
//                           },
//                           child: Padding(
//                             padding: const EdgeInsets.symmetric(
//                               horizontal: 16,
//                               vertical: 12,
//                             ),
//                             child: Row(
//                               children: [
//                                 Icon(
//                                   homeController.showDraggableSheet.value
//                                       ? Icons.map_outlined
//                                       : Icons.view_list_rounded,
//                                   color: AppColors.PRIMARY_COLOR,
//                                   size: 22,
//                                 ),
//                                 const SizedBox(width: 8),
//                                 AppText(
//                                   text: homeController.showDraggableSheet.value
//                                       ? 'Map View'
//                                       : 'List View',
//                                   size: 14,
//                                   fontWeight: FontWeight.w600,
//                                   color: AppColors.PRIMARY_COLOR,
//                                 ),
//                               ],
//                             ),
//                           ),
//                         ),
//                       ),
//                     )),

//                 // Refresh Button
//                 Obx(() => Container(
//                       decoration: BoxDecoration(
//                         color: AppColors.WHITE_COLOR,
//                         borderRadius: BorderRadius.circular(12),
//                         boxShadow: [
//                           BoxShadow(
//                             color: Colors.black.withAlpha(20),
//                             blurRadius: 8,
//                             offset: const Offset(0, 2),
//                           ),
//                         ],
//                       ),
//                       child: Material(
//                         color: Colors.transparent,
//                         child: InkWell(
//                           borderRadius: BorderRadius.circular(12),
//                           onTap: homeController.isLoading.value
//                               ? null
//                               : _handleRefresh,
//                           child: Padding(
//                             padding: const EdgeInsets.all(12),
//                             child: homeController.isLoading.value
//                                 ? SizedBox(
//                                     width: 22,
//                                     height: 22,
//                                     child: CircularProgressIndicator(
//                                       strokeWidth: 2,
//                                       valueColor: AlwaysStoppedAnimation<Color>(
//                                         AppColors.PRIMARY_COLOR,
//                                       ),
//                                     ),
//                                   )
//                                 : Icon(
//                                     Icons.refresh_rounded,
//                                     color: AppColors.PRIMARY_COLOR,
//                                     size: 22,
//                                   ),
//                           ),
//                         ),
//                       ),
//                     )),
//               ],
//             ),
//           ],
//         ),
//       ),
//     );
//   }

//   Widget _buildOrderDetailsPopup() {
//     return Obx(() {
//       if (!homeController.showOrderDetails.value ||
//           homeController.selectedOrder.value == null) {
//         return const SizedBox.shrink();
//       }

//       final order = homeController.selectedOrder.value!;
//       final distanceText = homeController.getDistanceText(order);

//       return Positioned(
//         bottom: 0,
//         left: 0,
//         right: 0,
//         child: GestureDetector(
//           onTap: () {},
//           child: Container(
//             margin: const EdgeInsets.all(16),
//             decoration: BoxDecoration(
//               color: Colors.white,
//               borderRadius: BorderRadius.circular(16),
//               boxShadow: [
//                 BoxShadow(
//                   color: Colors.black.withAlpha(51),
//                   blurRadius: 20,
//                   offset: const Offset(0, -5),
//                 ),
//               ],
//             ),
//             child: Material(
//               color: Colors.transparent,
//               child: Column(
//                 mainAxisSize: MainAxisSize.min,
//                 children: [
//                   Align(
//                     alignment: Alignment.topRight,
//                     child: IconButton(
//                       icon: const Icon(Icons.close),
//                       onPressed: homeController.closeOrderDetails,
//                       padding: const EdgeInsets.all(8),
//                     ),
//                   ),
//                   Padding(
//                     padding: const EdgeInsets.fromLTRB(16, 0, 16, 16),
//                     child: Column(
//                       crossAxisAlignment: CrossAxisAlignment.start,
//                       children: [
//                         Row(
//                           children: [
//                             if (order.vehicle?.logo != null &&
//                                 order.vehicle!.logo!.isNotEmpty)
//                               ClipRRect(
//                                 borderRadius: BorderRadius.circular(8),
//                                 child: CachedNetworkImage(
//                                   imageUrl: ApiConstant.imageBaseUrl +
//                                       order.vehicle!.logo!,
//                                   width: 50,
//                                   height: 50,
//                                   fit: BoxFit.contain,
//                                   placeholder: (context, url) => Center(
//                                     child:
//                                         customLoader(AppColors.PRIMARY_COLOR),
//                                   ),
//                                   errorWidget: (context, error, stackTrace) {
//                                     return Container(
//                                       width: 50,
//                                       height: 50,
//                                       decoration: BoxDecoration(
//                                         color: AppColors.PRIMARY_COLOR
//                                             .withAlpha(26),
//                                         borderRadius: BorderRadius.circular(8),
//                                       ),
//                                       child: Icon(
//                                         Icons.restaurant,
//                                         color: AppColors.PRIMARY_COLOR,
//                                       ),
//                                     );
//                                   },
//                                 ),
//                               )
//                             else
//                               Container(
//                                 width: 50,
//                                 height: 50,
//                                 decoration: BoxDecoration(
//                                   color: AppColors.PRIMARY_COLOR.withAlpha(26),
//                                   borderRadius: BorderRadius.circular(8),
//                                 ),
//                                 child: Icon(
//                                   Icons.restaurant,
//                                   color: AppColors.PRIMARY_COLOR,
//                                 ),
//                               ),
//                             const SizedBox(width: 12),
//                             Expanded(
//                               child: Column(
//                                 crossAxisAlignment: CrossAxisAlignment.start,
//                                 children: [
//                                   AppText(
//                                     text: order.vehicle?.name ?? 'Restaurant',
//                                     size: 18,
//                                     fontWeight: FontWeight.bold,
//                                     color: Colors.black,
//                                   ),
//                                   const SizedBox(height: 4),
//                                   if (distanceText.isNotEmpty)
//                                     Row(
//                                       children: [
//                                         Icon(
//                                           Icons.navigation,
//                                           size: 16,
//                                           color: AppColors.PRIMARY_COLOR,
//                                         ),
//                                         const SizedBox(width: 4),
//                                         AppText(
//                                           text: distanceText,
//                                           size: 16,
//                                           fontWeight: FontWeight.w600,
//                                           color: AppColors.PRIMARY_COLOR,
//                                         ),
//                                         const SizedBox(width: 8),
//                                         AppText(
//                                           text: 'away',
//                                           size: 14,
//                                           color: Colors.grey[600],
//                                         ),
//                                       ],
//                                     ),
//                                 ],
//                               ),
//                             ),
//                           ],
//                         ),
//                         const SizedBox(height: 16),
//                         const Divider(),
//                         const SizedBox(height: 12),
//                         _buildInfoRow(
//                           icon: Icons.shopping_bag,
//                           label: 'Order ID',
//                           value: '#${order.id}',
//                         ),
//                         const SizedBox(height: 12),
//                         _buildInfoRow(
//                           icon: Icons.location_on,
//                           label: 'Pickup Address',
//                           value: order.pickupAddress ?? 'N/A',
//                         ),
//                         const SizedBox(height: 12),
//                         _buildInfoRow(
//                           icon: Icons.location_on_outlined,
//                           label: 'Dropoff Address',
//                           value: order.deliveryAddress ?? 'N/A',
//                         ),
//                         if (order.total != null) ...[
//                           const SizedBox(height: 12),
//                           _buildInfoRow(
//                             icon: Icons.attach_money,
//                             label: 'Amount',
//                             value: '\$${order.driverAmount.toString()}',
//                           ),
//                         ],
//                         const SizedBox(height: 20),
//                         SizedBox(
//                           width: Get.width,
//                           child: ElevatedButton(
//                             onPressed: () {
//                               homeController.closeOrderDetails();
//                               _navigateToOrderDetails(order.id!);
//                             },
//                             style: ElevatedButton.styleFrom(
//                               backgroundColor: AppColors.PRIMARY_COLOR,
//                               foregroundColor: Colors.white,
//                               padding: const EdgeInsets.symmetric(vertical: 14),
//                               shape: RoundedRectangleBorder(
//                                 borderRadius: BorderRadius.circular(12),
//                               ),
//                               elevation: 2,
//                             ),
//                             child: const AppText(
//                               text: 'View Full Details',
//                               size: 16,
//                               fontWeight: FontWeight.w600,
//                               color: Colors.white,
//                             ),
//                           ),
//                         ),
//                       ],
//                     ),
//                   ),
//                 ],
//               ),
//             ),
//           ),
//         ),
//       );
//     });
//   }

//   Widget _buildInfoRow({
//     required IconData icon,
//     required String label,
//     required String value,
//   }) {
//     return Row(
//       crossAxisAlignment: CrossAxisAlignment.start,
//       children: [
//         Icon(
//           icon,
//           size: 20,
//           color: AppColors.PRIMARY_COLOR,
//         ),
//         const SizedBox(width: 12),
//         Expanded(
//           child: Column(
//             crossAxisAlignment: CrossAxisAlignment.start,
//             children: [
//               AppText(
//                 text: label,
//                 size: 12,
//                 color: Colors.grey[600],
//               ),
//               const SizedBox(height: 2),
//               AppText(
//                 text: value,
//                 size: 14,
//                 fontWeight: FontWeight.w500,
//                 color: Colors.black87,
//               ),
//             ],
//           ),
//         ),
//       ],
//     );
//   }

//   Widget _buildOnlineOfflineSlider() {
//     return Obx(() {
//       if (dashboardController.isLoading.isTrue) {
//         return Container(
//           padding: const EdgeInsets.all(8),
//           decoration: BoxDecoration(
//             color: AppColors.WHITE_COLOR,
//             borderRadius: BorderRadius.circular(25),
//             boxShadow: [
//               BoxShadow(
//                 color: Colors.black.withAlpha(20),
//                 blurRadius: 4,
//                 offset: const Offset(0, 2),
//               ),
//             ],
//           ),
//           child: customLoader(AppColors.PRIMARY_COLOR),
//         );
//       }

//       return SlideButton(
//         textOff: 'goOffline'.tr,
//         textOn: 'goOnline'.tr,
//         textOffColor: AppColors.WHITE_COLOR,
//         textOnColor: AppColors.WHITE_COLOR,
//         width: Get.width * 0.5,
//         iconOn: Icons.arrow_back,
//         iconOff: Icons.arrow_forward,
//         colorOff: AppColors.RED_COLOR,
//         colorOn: AppColors.GREEN_COLOR,
//         isValue: dashboardController.getOnline,
//         onTap: () => _handleOnlineToggle(),
//       );
//     });
//   }

// Future<void> _handleOnlineToggle() async {
//   // ✅ ADD DISPOSAL CHECK
//   if (dashboardController.isLoading.value || homeController.isDisposed) {
//     debugPrint('⚠️ Already processing toggle or controller disposed');
//     return;
//   }

//   try {
//     dashboardController.isLoading(true);

//     final newStatus = !dashboardController.getOnline;
//     final statusString = newStatus ? 'online' : 'offline';

//     debugPrint('🔄 Toggling status to: $statusString');

//     final success = await dashboardController.updateDriverStatus(statusString);

//     // ✅ ADD DISPOSAL CHECK
//     if (!mounted || homeController.isDisposed) return;

//     if (success) {
//       if (newStatus) {
//         debugPrint('✅ Going online - loading orders');
//         await Future.delayed(const Duration(milliseconds: 500));
//         // ✅ ADD DISPOSAL CHECK
//         if (!homeController.isDisposed) {
//           await homeController.refreshData();
//         }

//         if (mounted && !homeController.isDisposed) {
//           setState(() {});
//         }
//       } else {
//         debugPrint('✅ Going offline - clearing data');
//         // ✅ ADD DISPOSAL CHECK
//         if (!homeController.isDisposed) {
//           homeController.clearData();
//         }

//         if (mounted && !homeController.isDisposed) {
//           setState(() {});
//         }
//       }
//     } else {
//       debugPrint('❌ Failed to update driver status');
//       // ✅ ADD DISPOSAL CHECK
//       if (!homeController.isDisposed) {
//         homeController.clearData();
//       }
//     }
//   } catch (e) {
//     debugPrint('❌ Error toggling online status: $e');

//     // ✅ ADD DISPOSAL CHECK
//     if (mounted && !homeController.isDisposed) {
//       customSnackBar(
//         title: 'An error occurred. Please try again.',
//       );
//     }
//   } finally {
//     // ✅ ADD DISPOSAL CHECK
//     if (mounted && !homeController.isDisposed) {
//       dashboardController.isLoading(false);
//       setState(() {});
//     }
//   }
// }

// }
