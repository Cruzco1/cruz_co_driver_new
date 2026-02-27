import 'package:dropper/app_modules/manifest/controller/manifest_detail_controller.dart';
import 'package:dropper/app_modules/manifest/model/manifest_model.dart';
import 'package:dropper/utils/app_imports/app_imports.dart';
import 'package:dropper/utils/widgets/custom_google_map.dart';
import 'package:google_maps_flutter/google_maps_flutter.dart';
import '../../../dashboard/view/order/widgets/order_flow_widget.dart';

class ManifestDetailScreen extends StatelessWidget {
  final ManifestItem manifestItem;
  final int moreJobs;

  const ManifestDetailScreen({
    super.key,
    required this.manifestItem,
    required this.moreJobs,
  });

  @override
  Widget build(BuildContext context) {
    final controller = Get.put(
      ManifestDetailController(manifestItem: manifestItem),
      tag: 'manifest_detail_${manifestItem.data?.id}',
      permanent: false,
    );

    return WillPopScope(
      onWillPop: () async {
        // Clean up controller on back
        Get.delete<ManifestDetailController>(
          tag: 'manifest_detail_${manifestItem.data?.id}',
        );
        return true;
      },
      child: Scaffold(
        extendBodyBehindAppBar: true,
        body: Stack(
          children: [
            // Main content
            GetBuilder<ManifestDetailController>(
              id: 'detail_map',
              tag: 'manifest_detail_${manifestItem.data?.id}',
              init: controller,
              builder: (ctrl) => _buildMainContent(ctrl, context),
            ),
            
            // Global loading overlay for image picking
            Obx(() {
              if (controller.isImagePicking.value) {
                return Container(
                  color: Colors.black.withOpacity(0.5),
                  child: Center(
                    child: Container(
                      padding: const EdgeInsets.all(20),
                      decoration: BoxDecoration(
                        color: Colors.white,
                        borderRadius: BorderRadius.circular(12),
                      ),
                      child: Column(
                        mainAxisSize: MainAxisSize.min,
                        children: [
                          const CircularProgressIndicator(),
                          const SizedBox(height: 16),
                          AppText(
                            text: 'Processing image...',
                            color: AppColors.BLACK,
                            size: 14,
                          ),
                        ],
                      ),
                    ),
                  ),
                );
              }
              return const SizedBox.shrink();
            }),
            
            // Processing arrival overlay
            Obx(() {
              if (controller.isProcessingArrival.value) {
                return Container(
                  color: Colors.black.withOpacity(0.5),
                  child: Center(
                    child: Container(
                      padding: const EdgeInsets.all(20),
                      decoration: BoxDecoration(
                        color: Colors.white,
                        borderRadius: BorderRadius.circular(12),
                      ),
                      child: Column(
                        mainAxisSize: MainAxisSize.min,
                        children: [
                          const CircularProgressIndicator(),
                          const SizedBox(height: 16),
                          AppText(
                            text: 'Processing arrival...',
                            color: AppColors.BLACK,
                            size: 14,
                          ),
                        ],
                      ),
                    ),
                  ),
                );
              }
              return const SizedBox.shrink();
            }),
          ],
        ),
      ),
    );
  }

  Widget _buildMainContent(ManifestDetailController ctrl, BuildContext context) {
    return Stack(
      children: [
        // Map Section
        Obx(
          () => SizedBox(
            height: Get.height * ctrl.mapHeight.value,
            width: Get.width,
            child: _buildMapSection(ctrl),
          ),
        ),

        // Bottom Sheet
        _buildBottomSheet(ctrl, context),

        // Back Button
        Positioned(
          top: MediaQuery.of(context).padding.top + 10,
          left: 16,
          child: GestureDetector(
            onTap: () => Get.back(),
            child: Container(
              padding: const EdgeInsets.all(8),
              decoration: BoxDecoration(
                color: Colors.white,
                shape: BoxShape.circle,
                boxShadow: [
                  BoxShadow(
                    color: Colors.black.withOpacity(0.2),
                    blurRadius: 8,
                    offset: const Offset(0, 2),
                  ),
                ],
              ),
              child: Icon(
                Icons.arrow_back,
                color: AppColors.BLACK,
                size: 24,
              ),
            ),
          ),
        ),
      ],
    );
  }

  Widget _buildBottomSheet(ManifestDetailController ctrl, BuildContext context) {
    return DraggableScrollableSheet(
      initialChildSize: 0.6,
      minChildSize: 0.5,
      maxChildSize: 0.9,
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
              // Drag Handle
              Container(
                margin: const EdgeInsets.only(top: 8, bottom: 16),
                width: 40,
                height: 5,
                decoration: BoxDecoration(
                  color: Colors.grey.shade300,
                  borderRadius: BorderRadius.circular(5),
                ),
              ),

              // Content with loading state
              Expanded(
                child: Obx(() {
                  // Show loading during initial setup
                  if (ctrl.isLoading.value) {
                    return Center(
                      child: Column(
                        mainAxisAlignment: MainAxisAlignment.center,
                        children: [
                          const CircularProgressIndicator(),
                          const SizedBox(height: 16),
                          AppText(
                            text: 'Loading details...',
                            color: Theme.of(context).textTheme.displayMedium?.color,
                            size: 14,
                          ),
                        ],
                      ),
                    );
                  }

                  return ListView(
                    controller: scrollController,
                    padding: const EdgeInsets.symmetric(horizontal: 16),
                    children: [
                      // Order flow widget with loading awareness
                      Obx(() => pickupDropOffOrderDetailOrderFlowMainWidget3(
                            isConfirm: ctrl.getDropOff,
                            packagesOrderData: null,
                            isDelivery: ctrl.getDropOff,
                            order: manifestItem.data!,
                            manifest: ctrl,
                            moreJobs: moreJobs,
                            // Restaurant arrival callback
                            onResArrived: () async {
                              if (ctrl.isProcessingArrival.value) {
                                debugPrint('⚠️ Already processing arrival');
                                return;
                              }

                              await ctrl.handleArrivedAtPickup();
                            },
                            // Customer arrival callback
                            arrived: () async {
                              if (ctrl.isProcessingArrival.value) {
                                debugPrint('⚠️ Already processing arrival');
                                return;
                              }

                              await ctrl.handleArrivedAtDelivery();
                            },
                            isDropOff: true,
                          )),
                      vSizedBox(height: 16.0),
                    ],
                  );
                }),
              ),
            ],
          ),
        );
      },
    );
  }

  Widget _buildMapSection(ManifestDetailController ctrl) {
    // Get pickup location
    final double? pickupLat = manifestItem.data?.pickupLat != null 
        ? double.tryParse(manifestItem.data!.pickupLat!) 
        : null;
    final double? pickupLng = manifestItem.data?.pickupLong != null 
        ? double.tryParse(manifestItem.data!.pickupLong!) 
        : null;

    final LatLng location = pickupLat != null && pickupLng != null
        ? LatLng(pickupLat, pickupLng)
        : ctrl.lahoreCityCenter;

    return Obx(() {
      debugPrint('🔄 Map rebuilding with ${ctrl.markers.length} markers, ${ctrl.polylines.length} polylines');
      
      // Show loading indicator on map while loading
      if (ctrl.isLoading.value) {
        return Stack(
          children: [
            // Placeholder map
            CustomGoogleMap(
              key: const ValueKey('map_loading'),
              height: Get.height,
              width: Get.width,
              markers: {},
              polylines: {},
              initialCameraPosition: CameraPosition(
                target: location,
                zoom: 13.0,
              ),
              showMyLocationButton: false,
              showMyLocation: false,
              zoomControlsEnabled: false,
              onMapCreated: (_) {},
            ),
            // Loading overlay
            Container(
              color: Colors.white.withOpacity(0.7),
              child: Center(
                child: Column(
                  mainAxisAlignment: MainAxisAlignment.center,
                  children: [
                    const CircularProgressIndicator(),
                    const SizedBox(height: 16),
                    AppText(
                      text: 'Loading map...',
                      color: AppColors.BLACK,
                      size: 14,
                    ),
                  ],
                ),
              ),
            ),
          ],
        );
      }

      // Actual map with data
      return CustomGoogleMap(
        key: ValueKey('map_${manifestItem.data?.id ?? 'default'}_${ctrl.markers.length}'),
        height: Get.height,
        width: Get.width,
        markers: ctrl.markers,
        polylines: ctrl.polylines,
        initialCameraPosition: CameraPosition(
          target: location,
          zoom: 13.0,
        ),
        showMyLocationButton: true,
        showMyLocation: true,
        zoomControlsEnabled: false,
        onMapCreated: ctrl.onMapCreated,
        onMyLocationButtonPressed: (position) {
          ctrl.currentLocation.value =
              LatLng(position.latitude, position.longitude);
          ctrl.update(['detail_map']);
        },
      );
    });
  }
}

// Custom loading widget for iOS-friendly appearance
class LoadingOverlay extends StatelessWidget {
  final String message;
  final bool show;

  const LoadingOverlay({
    super.key,
    required this.message,
    this.show = true,
  });

  @override
  Widget build(BuildContext context) {
    if (!show) return const SizedBox.shrink();

    return Container(
      color: Colors.black.withOpacity(0.5),
      child: Center(
        child: Container(
          padding: const EdgeInsets.symmetric(horizontal: 24, vertical: 20),
          decoration: BoxDecoration(
            color: Colors.white,
            borderRadius: BorderRadius.circular(12),
            boxShadow: [
              BoxShadow(
                color: Colors.black.withOpacity(0.1),
                blurRadius: 10,
                offset: const Offset(0, 4),
              ),
            ],
          ),
          child: Column(
            mainAxisSize: MainAxisSize.min,
            children: [
              const SizedBox(
                width: 40,
                height: 40,
                child: CircularProgressIndicator(
                  strokeWidth: 3,
                ),
              ),
              const SizedBox(height: 16),
              AppText(
                text: message,
                color: AppColors.BLACK,
                size: 14,
                fontWeight: FontWeight.w500,
              ),
            ],
          ),
        ),
      ),
    );
  }
}