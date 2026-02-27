import 'package:dropper/app_modules/home/controller/home_controller.dart';
import 'package:dropper/app_modules/manifest/controller/manifest_controller.dart';
import 'package:dropper/app_modules/manifest/controller/manifest_map_controller.dart';
import 'package:dropper/app_modules/manifest/model/manifest_model.dart';
import 'package:dropper/app_modules/order_details/controller/order_details_controller.dart';
import 'package:dropper/utils/app_imports/app_imports.dart';
import 'package:dropper/utils/loader/app_loader.dart';
import 'package:dropper/utils/widgets/custom_google_map.dart';
import 'package:google_maps_flutter/google_maps_flutter.dart';
import '../../../utils/Widgets/custom_home_card.dart';
import 'detail/manifest_detail_screen.dart';

class ManifestView extends StatefulWidget {
  const ManifestView({super.key});

  @override
  State<ManifestView> createState() => _ManifestViewState();
}

class _ManifestViewState extends State<ManifestView> {
  // Controllers - Get.find() se existing instances use karein
  late ManifestController manifestController;
  late ManifestMapController mapController;
  late HomeController homeController;
  late OrderDetailsController orderDetailsController;

  final DraggableScrollableController _sheetController =
      DraggableScrollableController();

  bool _isInitializing = true;

  @override
  void initState() {
    super.initState();
    _initializeControllers();
  }

  // Controllers ko properly initialize karein
  void _initializeControllers() {
    try {
      // Pehle check karein ke controllers already exist karte hain
      if (Get.isRegistered<ManifestController>()) {
        manifestController = Get.find<ManifestController>();
      } else {
        manifestController = Get.put(ManifestController());
      }

      if (Get.isRegistered<ManifestMapController>()) {
        mapController = Get.find<ManifestMapController>();
      } else {
        mapController = Get.put(ManifestMapController());
      }

      if (Get.isRegistered<HomeController>()) {
        homeController = Get.find<HomeController>();
      } else {
        homeController = Get.put(HomeController());
      }

      if (Get.isRegistered<OrderDetailsController>()) {
        orderDetailsController = Get.find<OrderDetailsController>();
      } else {
        orderDetailsController = Get.put(OrderDetailsController());
      }

      // Data initialization
      WidgetsBinding.instance.addPostFrameCallback((_) {
        _initializeData();
      });

      // Setup listener for manifest items changes
      ever(manifestController.manifestItems, (items) {
        if (items.isEmpty) {
          debugPrint('⚠️ No manifest items to display');
          return;
        }
        _updateMapWithItems(items);
      });
    } catch (e) {
      debugPrint('❌ Error initializing controllers: $e');
      setState(() => _isInitializing = false);
    }
  }

  // Data initialization with proper loading state
  Future<void> _initializeData() async {
    if (!mounted) return;

    setState(() => _isInitializing = true);
    manifestController.isLoading.value = true;

    try {
      debugPrint('🔵 Initializing manifest data...');

      // Load active orders
      await orderDetailsController.getActiveOrder();

      debugPrint('✅ Manifest initialization complete');
    } catch (e, stackTrace) {
      debugPrint('❌ Error initializing manifest: $e');
      debugPrint('StackTrace: $stackTrace');

      if (mounted) {
        customSnackBar(title: 'Failed to load orders. Please try again.');
      }
    } finally {
      if (mounted) {
        setState(() => _isInitializing = false);
        manifestController.isLoading.value = false;
      }
    }
  }

  // Map update method
  Future<void> _updateMapWithItems(List<ManifestItem> items) async {
    if (!mounted) return;

    try {
      debugPrint('🔵 Updating map with ${items.length} items');

      // Create markers
      await mapController.createMarkersFromManifestItems(items);

      // Generate routes if location available
      final locationSuccess = await mapController.getCurrentLocationOnce();
      if (locationSuccess && items.isNotEmpty) {
        await mapController.generateRoutesForAllManifestItems(items);

        // Create enhanced polylines after a delay
        Future.delayed(const Duration(milliseconds: 500), () {
          if (!mounted) return;
          mapController.createEnhancedPolylines();
          debugPrint('✅ Map update complete with enhanced polylines');
        });
      }
    } catch (e) {
      debugPrint('⚠️ Error updating map: $e');
    }
  }

  @override
  void dispose() {
    _sheetController.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    // Initial loading state
    if (_isInitializing) {
      return Scaffold(
        body: Center(
          child: Column(
            mainAxisAlignment: MainAxisAlignment.center,
            children: [
              customLoader(AppColors.PRIMARY_COLOR),
              const SizedBox(height: 16),
              AppText(
                text: 'Loading manifest...',
                color: Theme.of(context).textTheme.displayMedium?.color,
                size: 16,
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
          manifestController.mapHeight.value = 1.0 - notification.extent;
          return true;
        },
        child: Stack(
          children: [
            // Full screen map
            Obx(
              () => SizedBox(
                height: MediaQuery.of(context).size.height *
                    manifestController.mapHeight.value,
                width: MediaQuery.of(context).size.width,
                child: _buildMap(),
              ),
            ),

            // Draggable sheet for manifest items
            DraggableScrollableActuator(
              child: DraggableScrollableSheet(
                initialChildSize: 0.6,
                minChildSize: 0.2,
                maxChildSize: 0.8,
                controller: _sheetController,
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
                        // Handle
                        Container(
                          margin: const EdgeInsets.only(top: 8, bottom: 8),
                          width: 40,
                          height: 5,
                          decoration: BoxDecoration(
                            color: Colors.grey.shade300,
                            borderRadius: BorderRadius.circular(5),
                          ),
                        ),
                        vSizedBox(height: 10.0),

                        // Manifest items list with loading state
                        Expanded(
                          child: Obx(() {
                            if (manifestController.isLoading.value) {
                              return Center(
                                child: Column(
                                  mainAxisAlignment: MainAxisAlignment.center,
                                  children: [
                                    customLoader(AppColors.PRIMARY_COLOR),
                                    const SizedBox(height: 16),
                                    AppText(
                                      text: 'Loading orders...',
                                      color: Theme.of(context)
                                          .textTheme
                                          .displayMedium
                                          ?.color,
                                      size: 14,
                                    ),
                                  ],
                                ),
                              );
                            }
                            return _buildManifestList(
                              context,
                              manifestController,
                              scrollController,
                            );
                          }),
                        ),
                      ],
                    ),
                  );
                },
              ),
            ),
          ],
        ),
      ),
    );
  }

  Widget _buildMap() {
    return GetBuilder<ManifestMapController>(
      id: 'manifest_map',
      init: mapController,
      builder: (ctrl) {
        if (ctrl.isLoading.value) {
          return Center(child: customLoader(AppColors.PRIMARY_COLOR));
        }

        if (ctrl.polylines.isNotEmpty) {
          debugPrint(
              '🗺️ Rendering map with ${ctrl.polylines.length} polylines');
        }

        return CustomGoogleMap(
          key: const ValueKey('manifest_map_view'),
          height: Get.height,
          width: Get.width,
          markers: ctrl.markers,
          polylines: ctrl.polylines,
          zoomControlsEnabled: false,
          initialCameraPosition: CameraPosition(
            target: ctrl.currentLocation.value ?? ctrl.defaultLocation,
            zoom: 12.0,
          ),
          showMyLocationButton: true,
          showMyLocation: true,
          onMapCreated: (controller) {
            debugPrint('🗺️ Map created');
            ctrl.onMapCreated(controller);
          },
          onMyLocationButtonPressed: (position) {
            ctrl.currentLocation.value =
                LatLng(position.latitude, position.longitude);
            ctrl.update(['manifest_map']);
          },
        );
      },
    );
  }

  Widget _buildManifestList(
    BuildContext context,
    ManifestController controller,
    ScrollController scrollController,
  ) {
    if (controller.manifestItems.isEmpty) {
      return Center(
        child: Column(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            const Icon(
              Icons.event_busy,
              size: 64,
              color: Colors.grey,
            ),
            const SizedBox(height: 16),
            AppText(
              text: 'no_items_found'.tr,
              color: Theme.of(context).textTheme.displayMedium?.color,
              size: 18,
              fontWeight: FontWeight.bold,
              textAlign: TextAlign.center,
            ),
          ],
        ),
      );
    }

    return ReorderableListView.builder(
      scrollController: scrollController,
      itemCount: controller.manifestItems.length,
      padding: const EdgeInsets.symmetric(horizontal: 16),
      onReorder: (oldIndex, newIndex) => _handleReorder(oldIndex, newIndex),
      itemBuilder: (context, index) {
        final item = controller.manifestItems[index];
        return KeyedSubtree(
          key: ValueKey(item.data?.id ?? index),
          child: _buildManifestItem(
            context,
            item,
            controller.manifestItems.length,
          ),
        );
      },
    );
  }

  // Separate reorder logic
  void _handleReorder(int oldIndex, int newIndex) {
    if (oldIndex < newIndex) {
      newIndex -= 1;
    }

    final items = manifestController.manifestItems.toList();
    final item = items.removeAt(oldIndex);
    items.insert(newIndex, item);
    manifestController.manifestItems.value = items;

    debugPrint(
        '🔄 Reordering jobs: Item ${item.data?.id} moved from $oldIndex to $newIndex');

    Get.snackbar(
      'reordering_jobs'.tr,
      'updating_route'.tr,
      snackPosition: SnackPosition.BOTTOM,
      backgroundColor: AppColors.PRIMARY_COLOR.withOpacity(0.7),
      colorText: Colors.white,
      duration: const Duration(seconds: 1),
    );

    // Update map
    _updateMapAfterReorder(items);
  }

  // Map update after reorder
  Future<void> _updateMapAfterReorder(List<ManifestItem> items) async {
    mapController.markers.clear();
    mapController.polylines.clear();
    mapController.update(['manifest_map']);

    await mapController.createMarkersFromManifestItems(items);

    final success = await mapController.getCurrentLocationOnce();
    if (success) {
      await mapController.generateRoutesForAllManifestItems(items);
      mapController.createEnhancedPolylines();
      
      // Focus on top item
      Future.delayed(const Duration(milliseconds: 500), () {
        _focusOnTopItem(items);
      });
    } else {
      Get.snackbar(
        'location_error'.tr,
        'location_error_message'.tr,
        snackPosition: SnackPosition.BOTTOM,
        backgroundColor: Colors.red.withOpacity(0.7),
        colorText: Colors.white,
      );
    }
  }

  // Focus camera on top item
  void _focusOnTopItem(List<ManifestItem> items) {
    if (items.isEmpty || mapController.mapController == null) return;

    final topItem = items[0];
    final topPolyline = mapController.polylines.firstWhere(
      (p) => p.polylineId.value == 'route_${topItem.data?.id}',
      orElse: () => mapController.polylines.firstWhere(
        (p) => p.polylineId.value == 'direct_${topItem.data?.id}',
        orElse: () => Polyline(
          polylineId: const PolylineId('empty'),
          points: [],
        ),
      ),
    );

    if (topPolyline.points.isNotEmpty) {
      final bounds = mapController.boundsFromLatLngList(topPolyline.points);
      mapController.mapController!.animateCamera(
        CameraUpdate.newLatLngBounds(bounds, 80.0),
      );
    } else if (topItem.data?.deliveryLat != null &&
        topItem.data?.deliveryLong != null) {
      final lat = double.tryParse(topItem.data!.deliveryLat!);
      final lng = double.tryParse(topItem.data!.deliveryLong!);
      if (lat != null && lng != null) {
        mapController.mapController!.animateCamera(
          CameraUpdate.newLatLngZoom(LatLng(lat, lng), 15.0),
        );
      }
    }
  }

  Widget _buildManifestItem(
    BuildContext context,
    ManifestItem item,
    int moreJobs,
  ) {
    final bool isTopItem = manifestController.manifestItems.isNotEmpty &&
        manifestController.manifestItems.first.data?.id == item.data?.id;

    return GestureDetector(
      onTap: () => _navigateToDetail(item, moreJobs),
      child: Container(
        margin: const EdgeInsets.only(bottom: 12),
        decoration: BoxDecoration(
          color: Theme.of(context).cardColor,
          borderRadius: BorderRadius.circular(12),
          boxShadow: [
            BoxShadow(
              color: AppColors.GRAY.withAlpha(50),
              blurRadius: isTopItem ? 2 : 1,
              offset: const Offset(0, 1),
            ),
          ],
        ),
        child: Column(
          children: [
            // Header
            Container(
              padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 8),
              decoration: BoxDecoration(
                color: AppColors.PRIMARY_COLOR.withAlpha(120),
                borderRadius: const BorderRadius.only(
                  topLeft: Radius.circular(12),
                  topRight: Radius.circular(12),
                ),
              ),
              child: Row(
                mainAxisAlignment: MainAxisAlignment.spaceBetween,
                children: [
                  Row(
                    children: [
                      const Icon(
                        Icons.drag_indicator,
                        color: Colors.white70,
                        size: 18,
                      ),
                      const SizedBox(width: 8),
                      AppText(
                        text: '${'job'.tr} #${item.data?.id ?? 'Unknown'}',
                        color:
                            Theme.of(context).textTheme.displayMedium?.color,
                        fontWeight: FontWeight.bold,
                      ),
                      if (isTopItem)
                        Container(
                          margin: const EdgeInsets.only(left: 8),
                          padding: const EdgeInsets.symmetric(
                              horizontal: 6, vertical: 2),
                          decoration: BoxDecoration(
                            color: Colors.white,
                            borderRadius: BorderRadius.circular(4),
                          ),
                          child: AppText(
                            text: 'priority'.tr,
                            color: Colors.green.shade700,
                            size: 10,
                            fontWeight: FontWeight.bold,
                          ),
                        ),
                    ],
                  ),
                  Container(
                    padding:
                        const EdgeInsets.symmetric(horizontal: 8, vertical: 3),
                    decoration: BoxDecoration(
                      color: Colors.white.withOpacity(0.2),
                      borderRadius: BorderRadius.circular(8),
                    ),
                    child: AppText(
                      text: item.data?.status?.capitalize ?? 'Unknown',
                      color: Theme.of(context).textTheme.displayMedium?.color,
                      size: 14,
                      fontWeight: FontWeight.bold,
                    ),
                  ),
                ],
              ),
            ),
            // Order card
            OrderCard(
              order: item.data,
              onTap: () => _navigateToDetail(item, moreJobs),
              storeNameShow: true,
              isShowElevation: false,
            ),
          ],
        ),
      ),
    );
  }

  // Navigation helper
  Future<void> _navigateToDetail(ManifestItem item, int moreJobs) async {
    if (item.data?.deliveryLat == null || item.data?.deliveryLong == null) {
      Get.snackbar(
        'invalid_location'.tr,
        'no_location_data'.tr,
        snackPosition: SnackPosition.BOTTOM,
        backgroundColor: Colors.red.withOpacity(0.7),
        colorText: Colors.white,
      );
      return;
    }

    mapController.showLocationOnMap(item, generateRoutes: true);

    await Get.to(
      () => ManifestDetailScreen(
        manifestItem: item,
        moreJobs: moreJobs,
      ),
      transition: Transition.rightToLeft,
    );

    // Refresh map after returning
    if (manifestController.manifestItems.isNotEmpty) {
      await mapController
          .createMarkersFromManifestItems(manifestController.manifestItems);
      await mapController.getCurrentLocationOnce();
      await mapController.generateRoutesForAllManifestItems(
          manifestController.manifestItems);
    }
  }
}