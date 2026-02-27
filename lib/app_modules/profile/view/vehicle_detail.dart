import 'dart:io';
import 'package:cached_network_image/cached_network_image.dart';
import 'package:dropper/utils/loader/app_loader.dart';
import 'package:flutter/material.dart';
import '../../../utils/app_imports/app_imports.dart';
import '../../auth/controller/auth_controller.dart';
import '../../auth/view/widget/profile_image_bottomsheet.dart';
import '../../personal_info/model/driver_profile_model.dart';

class VehicleDetailScreen extends StatefulWidget {
  const VehicleDetailScreen({super.key});

  @override
  State<VehicleDetailScreen> createState() => _VehicleDetailScreenState();
}

class _VehicleDetailScreenState extends State<VehicleDetailScreen> {
  AuthController authController =
      Get.isRegistered() ? Get.find() : Get.put(AuthController());

  bool isEditMode = false;
  Vehicle? selectedVehicle;
  VehicleCategoryList? selectedVehicleCategory;
  final TextEditingController vehicleNumberController = TextEditingController();

  @override
  void initState() {
    authController.getDriverProfile();
    super.initState();
  }
void toggleEditMode() {
    final profile = authController.dr.value;
    if (profile != null && !isEditMode) {
      // Initialize with current values when entering edit mode
      selectedVehicle = profile.driver?.driverVehicle?.vehicle;
      vehicleNumberController.text = profile.driver?.driverVehicle?.vehicleNumber ?? '';
      
      // ⭐ Initialize selected category
    final categoryId = profile.driver?.driverVehicle?.vehicleCategoryId;
      if (categoryId != null) {
        selectedVehicleCategory = profile.vehicleCategoryList?.firstWhere(
          (category) => category.id == categoryId,
          orElse: () => profile.vehicleCategoryList!.first,
        );
      }
    }
    setState(() {
      isEditMode = !isEditMode;
    });
  }
  // void toggleEditMode() {
  //   final profile = authController.dr.value;
  //   if (profile != null && !isEditMode) {
  //     // Initialize with current values when entering edit mode
  //     selectedVehicle = profile.driver?.driverVehicle?.vehicle;
  //     vehicleNumberController.text = profile.driver?.driverVehicle?.vehicleNumber ?? '';
  //   }
  //   setState(() {
  //     isEditMode = !isEditMode;
  //   });
  // }

  @override
  void dispose() {
    vehicleNumberController.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Colors.grey[100],
      appBar: AppBar(
        title: const Text('Vehicle Details'),
        backgroundColor: Colors.blue,
        foregroundColor: Colors.white,
        elevation: 0,
        actions: [
          if (!isEditMode)
            IconButton(
              icon: const Icon(Icons.edit),
              onPressed: toggleEditMode,
              tooltip: 'Edit',
            ),
          if (isEditMode)
            TextButton.icon(
              onPressed: () {
                setState(() {
                  isEditMode = false;
                  selectedVehicle = null;
                  vehicleNumberController.clear();
                });
                // Clear any selected images
                authController.setInsuranceImagePath = '';
                authController.setFontLicensePath = '';
                authController.setBackLicensePath = '';
              },
              icon: const Icon(Icons.close, color: Colors.white),
              label:
                  const Text('Cancel', style: TextStyle(color: Colors.white)),
            ),
        ],
      ),
      body: Obx(() {
        if (authController.isLoading.value) {
          return Center(child: customLoader(AppColors.PRIMARY_COLOR));
        }

        final profile = authController.dr.value;
        if (profile == null || profile.driver == null) {
          return const Center(child: Text('No profile data available'));
        }

        // Additional null checks
        if (profile.driver!.driverVehicle == null) {
          return const Center(child: Text('No vehicle data available'));
        }

        return Column(
          children: [
            Expanded(
              child: SingleChildScrollView(
                child: Column(
                  children: [
                    const SizedBox(height: 16),
                    _buildVehicleInfoCard(profile),
                    const SizedBox(height: 16),
                    _buildVehicleImagesCard(profile.driver!.driverVehicle!),
                    const SizedBox(height: 16),
                    _buildLicenseImagesCard(profile.driver!),
                    const SizedBox(height: 16),
                    _buildInsuranceCard(profile.driver!),
                    const SizedBox(height: 24),
                  ],
                ),
              ),
            ),
            if (isEditMode) _buildUpdateButton(),
          ],
        );
      }),
    );
  }

  // Widget _buildUpdateButton() {
  //   return Container(
  //     padding: const EdgeInsets.all(16),
  //     decoration: BoxDecoration(
  //       color: Colors.white,
  //       boxShadow: [
  //         BoxShadow(
  //           color: Colors.black.withOpacity(0.1),
  //           blurRadius: 10,
  //           offset: const Offset(0, -2),
  //         ),
  //       ],
  //     ),
  //     child: SafeArea(
  //       child: SizedBox(
  //         width: Get.width,
  //         height: 50,
  //         child: ElevatedButton(
  //           onPressed: () {
  //             if (selectedVehicle != null &&
  //                 vehicleNumberController.text.isNotEmpty) {
  //               authController.updateVehicleDetails(
  //                 selectedVehicle!.id.toString(),
  //                 vehicleNumberController.text,
  //               );
  //               setState(() {
  //                 isEditMode = false;
  //               });
  //             } else {
  //               Get.snackbar(
  //                 'Error',
  //                 'Please select a vehicle and enter vehicle number',
  //                 backgroundColor: Colors.red,
  //                 colorText: Colors.white,
  //               );
  //             }
  //           },
  //           style: ElevatedButton.styleFrom(
  //             backgroundColor: Colors.blue,
  //             foregroundColor: Colors.white,
  //             shape: RoundedRectangleBorder(
  //               borderRadius: BorderRadius.circular(12),
  //             ),
  //             elevation: 2,
  //           ),
  //           child: const Text(
  //             'Update Vehicle Details',
  //             style: TextStyle(
  //               fontSize: 16,
  //               fontWeight: FontWeight.bold,
  //             ),
  //           ),
  //         ),
  //       ),
  //     ),
  //   );
  // }
Widget _buildUpdateButton() {
    return Container(
      padding: const EdgeInsets.all(16),
      decoration: BoxDecoration(
        color: Colors.white,
        boxShadow: [
          BoxShadow(
            color: Colors.black.withOpacity(0.1),
            blurRadius: 10,
            offset: const Offset(0, -2),
          ),
        ],
      ),
      child: SafeArea(
        child: SizedBox(
          width: Get.width,
          height: 50,
          child: ElevatedButton(
            onPressed: () {
              if (selectedVehicle != null &&
                  selectedVehicleCategory != null &&
                  vehicleNumberController.text.isNotEmpty) {
                authController.updateVehicleDetails(
                  selectedVehicle!.id.toString(),
                  vehicleNumberController.text,
                  selectedVehicleCategory!.id.toString(), // ⭐ Pass category ID
                );
                setState(() {
                  isEditMode = false;
                });
              } else {
                Get.snackbar(
                  'Error',
                  'Please select vehicle type, category and enter vehicle number',
                  backgroundColor: Colors.red,
                  colorText: Colors.white,
                );
              }
            },
            style: ElevatedButton.styleFrom(
              backgroundColor: Colors.blue,
              foregroundColor: Colors.white,
              shape: RoundedRectangleBorder(
                borderRadius: BorderRadius.circular(12),
              ),
              elevation: 2,
            ),
            child: const Text(
              'Update Vehicle Details',
              style: TextStyle(
                fontSize: 16,
                fontWeight: FontWeight.bold,
              ),
            ),
          ),
        ),
      ),
    );
  }

  Widget _buildVehicleInfoCard(DriverProfile profile) {
    if (profile.driver?.driverVehicle?.vehicle == null) {
      return const SizedBox.shrink();
    }

    final vehicle = isEditMode && selectedVehicle != null
        ? selectedVehicle!
        : profile.driver!.driverVehicle!.vehicle!;
    final vehicleNumber = isEditMode
        ? vehicleNumberController.text
        : (profile.driver!.driverVehicle!.vehicleNumber ?? 'N/A');

    // ⭐ Get current category
    final currentCategory = isEditMode && selectedVehicleCategory != null
        ? selectedVehicleCategory
        : profile.vehicleCategoryList?.firstWhere(
            (category) => category.id == profile.driver?.driverVehicle?.vehicleCategoryId,
            orElse: () => profile.vehicleCategoryList!.first,
          );

    return Card(
      margin: const EdgeInsets.symmetric(horizontal: 16),
      elevation: 2,
      shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(16)),
      child: Padding(
        padding: const EdgeInsets.all(20),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Row(
              mainAxisAlignment: MainAxisAlignment.spaceBetween,
              children: [
                Row(
                  children: [
                    Container(
                      padding: const EdgeInsets.all(10),
                      decoration: BoxDecoration(
                        color: Colors.blue.withOpacity(0.1),
                        borderRadius: BorderRadius.circular(12),
                      ),
                      child: const Icon(Icons.directions_car,
                          color: Colors.blue, size: 24),
                    ),
                    const SizedBox(width: 12),
                    const Text(
                      'Vehicle Information',
                      style: TextStyle(
                        fontSize: 18,
                        fontWeight: FontWeight.bold,
                        color: Colors.blue,
                      ),
                    ),
                  ],
                ),
                if (isEditMode)
                  Container(
                    padding:
                        const EdgeInsets.symmetric(horizontal: 12, vertical: 6),
                    decoration: BoxDecoration(
                      color: Colors.orange.withOpacity(0.1),
                      borderRadius: BorderRadius.circular(20),
                      border: Border.all(color: Colors.orange, width: 1),
                    ),
                    child: Row(
                      children: [
                        Icon(Icons.edit, size: 14, color: Colors.orange),
                        const SizedBox(width: 4),
                        Text(
                          'Edit Mode',
                          style: TextStyle(
                            fontSize: 12,
                            fontWeight: FontWeight.bold,
                            color: Colors.orange,
                          ),
                        ),
                      ],
                    ),
                  ),
              ],
            ),
            const SizedBox(height: 20),
            if (isEditMode) ...[
              // Vehicle Type Dropdown
              Text(
                'Select Vehicle Type',
                style: TextStyle(
                  fontSize: 14,
                  fontWeight: FontWeight.w600,
                  color: Colors.grey[700],
                ),
              ),
              const SizedBox(height: 10),
              Container(
                decoration: BoxDecoration(
                  border: Border.all(color: Colors.blue.withOpacity(0.3)),
                  borderRadius: BorderRadius.circular(12),
                  color: Colors.white,
                ),
                child: DropdownButtonFormField<int>(
                  value: selectedVehicle?.id,
                  decoration: InputDecoration(
                    contentPadding: const EdgeInsets.symmetric(
                        horizontal: 16, vertical: 12),
                    border: InputBorder.none,
                    prefixIcon:
                        const Icon(Icons.local_shipping, color: Colors.blue),
                  ),
                  items: (profile.vehicleList ?? []).map((Vehicle vehicle) {
                    return DropdownMenuItem<int>(
                      value: vehicle.id,
                      child: Row(
                        children: [
                          if (vehicle.logo != null)
                            CachedNetworkImage(
                              imageUrl:
                                  '${ApiConstant.imageBaseUrl}${vehicle.logo}',
                              width: 30,
                              height: 30,
                              placeholder: (context, url) =>
                                  const SizedBox(width: 30, height: 30),
                              errorWidget: (context, error, stackTrace) =>
                                  const Icon(Icons.error, size: 30),
                            )
                          else
                            const Icon(Icons.local_shipping, size: 30),
                          const SizedBox(width: 12),
                          Text(vehicle.name ?? 'Unknown Vehicle'),
                        ],
                      ),
                    );
                  }).toList(),
                  onChanged: (int? newValue) {
                    if (newValue != null) {
                      setState(() {
                        selectedVehicle = (profile.vehicleList ?? []).firstWhere(
                          (vehicle) => vehicle.id == newValue,
                        );
                      });
                    }
                  },
                ),
              ),
              const SizedBox(height: 20),
              
              // ⭐⭐⭐ Vehicle Category Dropdown ⭐⭐⭐
              Text(
                'Select Vehicle Category',
                style: TextStyle(
                  fontSize: 14,
                  fontWeight: FontWeight.w600,
                  color: Colors.grey[700],
                ),
              ),
              const SizedBox(height: 10),
              Container(
                decoration: BoxDecoration(
                  border: Border.all(color: Colors.blue.withOpacity(0.3)),
                  borderRadius: BorderRadius.circular(12),
                  color: Colors.white,
                ),
                child: DropdownButtonFormField<int>(
                  value: selectedVehicleCategory?.id,
                  decoration: InputDecoration(
                    contentPadding: const EdgeInsets.symmetric(
                        horizontal: 16, vertical: 12),
                    border: InputBorder.none,
                    prefixIcon:
                        const Icon(Icons.category, color: Colors.blue),
                  ),
                  items: (profile.vehicleCategoryList ?? []).map((VehicleCategoryList category) {
                    return DropdownMenuItem<int>(
                      value: category.id,
                      child: Row(
                        children: [
                          Icon(Icons.drive_eta, color: Colors.blue[700], size: 24),
                          const SizedBox(width: 12),
                          Text(category.type ?? 'Unknown Category'),
                        ],
                      ),
                    );
                  }).toList(),
                  onChanged: (int? newValue) {
                    if (newValue != null) {
                      setState(() {
                        selectedVehicleCategory = (profile.vehicleCategoryList ?? []).firstWhere(
                          (category) => category.id == newValue,
                        );
                      });
                    }
                  },
                ),
              ),
              const SizedBox(height: 20),
              
              // Vehicle Number TextField
              Text(
                'Vehicle Number',
                style: TextStyle(
                  fontSize: 14,
                  fontWeight: FontWeight.w600,
                  color: Colors.grey[700],
                ),
              ),
              const SizedBox(height: 10),
              TextField(
                controller: vehicleNumberController,
                decoration: InputDecoration(
                  hintText: 'Enter vehicle number',
                  prefixIcon: const Icon(Icons.pin, color: Colors.blue),
                  border: OutlineInputBorder(
                    borderRadius: BorderRadius.circular(12),
                    borderSide: BorderSide(color: Colors.blue.withOpacity(0.3)),
                  ),
                  enabledBorder: OutlineInputBorder(
                    borderRadius: BorderRadius.circular(12),
                    borderSide: BorderSide(color: Colors.blue.withOpacity(0.3)),
                  ),
                  focusedBorder: OutlineInputBorder(
                    borderRadius: BorderRadius.circular(12),
                    borderSide: const BorderSide(color: Colors.blue, width: 2),
                  ),
                  filled: true,
                  fillColor: Colors.white,
                ),
                style: const TextStyle(
                  fontSize: 16,
                  fontWeight: FontWeight.w600,
                  letterSpacing: 2,
                ),
                textCapitalization: TextCapitalization.characters,
              ),
            ] else ...[
              // Display mode - show current vehicle info
              Row(
                children: [
                  if (vehicle.logo != null)
                    Container(
                      decoration: BoxDecoration(
                        borderRadius: BorderRadius.circular(12),
                        boxShadow: [
                          BoxShadow(
                            color: Colors.black.withOpacity(0.1),
                            blurRadius: 8,
                            offset: const Offset(0, 2),
                          ),
                        ],
                      ),
                      child: ClipRRect(
                        borderRadius: BorderRadius.circular(12),
                        child: CachedNetworkImage(
                          imageUrl:
                              '${ApiConstant.imageBaseUrl}${(profile.driver!.driverVehicle!.vehicleImages ?? []).isNotEmpty ? profile.driver!.driverVehicle!.vehicleImages![0].vehicleImage : vehicle.logo}',
                          width: 90,
                          height: 90,
                          placeholder: (context, url) =>
                              customLoader(AppColors.PRIMARY_COLOR),
                          fit: BoxFit.cover,
                          errorWidget: (context, error, stackTrace) =>
                              Container(
                            color: Colors.grey[200],
                            child: const Icon(Icons.directions_car, size: 40),
                          ),
                        ),
                      ),
                    ),
                  const SizedBox(width: 16),
                  Expanded(
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        Text(
                          vehicle.name ?? 'Unknown Vehicle',
                          style: const TextStyle(
                            fontSize: 22,
                            fontWeight: FontWeight.bold,
                            color: Colors.black87,
                          ),
                        ),
                        const SizedBox(height: 8),
                        // ⭐ Show category
                        if (currentCategory != null)
                          Container(
                            padding: const EdgeInsets.symmetric(
                                horizontal: 12, vertical: 6),
                            decoration: BoxDecoration(
                              color: Colors.green.withOpacity(0.1),
                              borderRadius: BorderRadius.circular(8),
                              border: Border.all(color: Colors.green, width: 1),
                            ),
                            child: Text(
                              currentCategory.type ?? 'N/A',
                              style: const TextStyle(
                                fontSize: 12,
                                fontWeight: FontWeight.bold,
                                color: Colors.green,
                              ),
                            ),
                          ),
                        const SizedBox(height: 12),
                        Container(
                          padding: const EdgeInsets.symmetric(
                              horizontal: 16, vertical: 10),
                          decoration: BoxDecoration(
                            gradient: LinearGradient(
                              colors: [
                                Colors.blue.shade600,
                                Colors.blue.shade400
                              ],
                            ),
                            borderRadius: BorderRadius.circular(10),
                            boxShadow: [
                              BoxShadow(
                                color: Colors.blue.withOpacity(0.3),
                                blurRadius: 8,
                                offset: const Offset(0, 4),
                              ),
                            ],
                          ),
                          child: Text(
                            vehicleNumber,
                            style: const TextStyle(
                              fontSize: 16,
                              fontWeight: FontWeight.bold,
                              color: Colors.white,
                              letterSpacing: 2,
                            ),
                          ),
                        ),
                      ],
                    ),
                  ),
                ],
              ),
            ],
          ],
        ),
      ),
    );
  }

  Widget _buildVehicleImagesCard(DriverVehicle vehicle) {
    if (vehicle.vehicleImages == null || vehicle.vehicleImages!.isEmpty) {
      return const SizedBox.shrink();
    }

    return Card(
      margin: const EdgeInsets.symmetric(horizontal: 16),
      elevation: 2,
      shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(16)),
      child: Padding(
        padding: const EdgeInsets.all(20),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Row(
              children: [
                Container(
                  padding: const EdgeInsets.all(10),
                  decoration: BoxDecoration(
                    color: Colors.blue.withOpacity(0.1),
                    borderRadius: BorderRadius.circular(12),
                  ),
                  child: const Icon(Icons.photo_library,
                      color: Colors.blue, size: 24),
                ),
                const SizedBox(width: 12),
                const Text(
                  'Vehicle Images',
                  style: TextStyle(
                    fontSize: 18,
                    fontWeight: FontWeight.bold,
                    color: Colors.blue,
                  ),
                ),
              ],
            ),
            const SizedBox(height: 16),
            SizedBox(
              height: 180,
              child: ListView.builder(
                scrollDirection: Axis.horizontal,
                itemCount: vehicle.vehicleImages!.length,
                itemBuilder: (context, index) {
                  final image = vehicle.vehicleImages![index];
                  return Padding(
                    padding: const EdgeInsets.only(right: 12),
                    child: GestureDetector(
                      onTap: () => _showFullImage(
                          '${ApiConstant.imageBaseUrl}${image.vehicleImage ?? ''}'),
                      child: Container(
                        decoration: BoxDecoration(
                          borderRadius: BorderRadius.circular(16),
                          boxShadow: [
                            BoxShadow(
                              color: Colors.black.withOpacity(0.1),
                              blurRadius: 8,
                              offset: const Offset(0, 4),
                            ),
                          ],
                        ),
                        child: ClipRRect(
                          borderRadius: BorderRadius.circular(16),
                          child: CachedNetworkImage(
                            imageUrl:
                                '${ApiConstant.imageBaseUrl}${image.vehicleImage ?? ''}',
                            width: 180,
                            height: 180,
                            fit: BoxFit.cover,
                            placeholder: (context, url) =>
                                customLoader(AppColors.PRIMARY_COLOR),
                            errorWidget: (context, error, stackTrace) =>
                                Container(
                              width: 180,
                              height: 180,
                              color: Colors.grey[200],
                              child: const Icon(Icons.image_not_supported,
                                  size: 40),
                            ),
                          ),
                        ),
                      ),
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

  Widget _buildLicenseImagesCard(Driver driver) {
    return Card(
      margin: const EdgeInsets.symmetric(horizontal: 16),
      elevation: 2,
      shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(16)),
      child: Padding(
        padding: const EdgeInsets.all(20),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Row(
              mainAxisAlignment: MainAxisAlignment.spaceBetween,
              children: [
                Row(
                  children: [
                    Container(
                      padding: const EdgeInsets.all(10),
                      decoration: BoxDecoration(
                        color: Colors.blue.withOpacity(0.1),
                        borderRadius: BorderRadius.circular(12),
                      ),
                      child: const Icon(Icons.credit_card,
                          color: Colors.blue, size: 24),
                    ),
                    const SizedBox(width: 12),
                    const Text(
                      'Driving License',
                      style: TextStyle(
                        fontSize: 18,
                        fontWeight: FontWeight.bold,
                        color: Colors.blue,
                      ),
                    ),
                  ],
                ),
                if (isEditMode)
                  Container(
                    padding:
                        const EdgeInsets.symmetric(horizontal: 12, vertical: 6),
                    decoration: BoxDecoration(
                      color: Colors.orange.withOpacity(0.1),
                      borderRadius: BorderRadius.circular(20),
                      border: Border.all(color: Colors.orange, width: 1),
                    ),
                    child: Row(
                      children: [
                        Icon(Icons.edit, size: 14, color: Colors.orange),
                        const SizedBox(width: 4),
                        Text(
                          'Edit Mode',
                          style: TextStyle(
                            fontSize: 12,
                            fontWeight: FontWeight.bold,
                            color: Colors.orange,
                          ),
                        ),
                      ],
                    ),
                  ),
              ],
            ),
            const SizedBox(height: 16),
            Row(
              children: [
                Expanded(
                  child: _buildLicenseImageCard(
                    'Front Side',
                    driver.frontLicenceImage,
                    Icons.badge,
                    isEditMode,
                    true,
                  ),
                ),
                const SizedBox(width: 12),
                Expanded(
                  child: _buildLicenseImageCard(
                    'Back Side',
                    driver.backLicenceImage,
                    Icons.badge_outlined,
                    isEditMode,
                    false,
                  ),
                ),
              ],
            ),
          ],
        ),
      ),
    );
  }

  Widget _buildInsuranceCard(Driver driver) {
    return Card(
      margin: const EdgeInsets.symmetric(horizontal: 16),
      elevation: 2,
      shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(16)),
      child: Padding(
        padding: const EdgeInsets.all(20),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Row(
              mainAxisAlignment: MainAxisAlignment.spaceBetween,
              children: [
                Row(
                  children: [
                    Container(
                      padding: const EdgeInsets.all(10),
                      decoration: BoxDecoration(
                        color: Colors.blue.withOpacity(0.1),
                        borderRadius: BorderRadius.circular(12),
                      ),
                      child: const Icon(Icons.shield,
                          color: Colors.blue, size: 24),
                    ),
                    const SizedBox(width: 12),
                    const Text(
                      'Vehicle Insurance',
                      style: TextStyle(
                        fontSize: 18,
                        fontWeight: FontWeight.bold,
                        color: Colors.blue,
                      ),
                    ),
                  ],
                ),
                if (isEditMode)
                  Container(
                    padding:
                        const EdgeInsets.symmetric(horizontal: 12, vertical: 6),
                    decoration: BoxDecoration(
                      color: Colors.orange.withOpacity(0.1),
                      borderRadius: BorderRadius.circular(20),
                      border: Border.all(color: Colors.orange, width: 1),
                    ),
                    child: Row(
                      children: [
                        Icon(Icons.edit, size: 14, color: Colors.orange),
                        const SizedBox(width: 4),
                        Text(
                          'Edit Mode',
                          style: TextStyle(
                            fontSize: 12,
                            fontWeight: FontWeight.bold,
                            color: Colors.orange,
                          ),
                        ),
                      ],
                    ),
                  ),
              ],
            ),
            const SizedBox(height: 16),
            _buildInsuranceImageCard(
              'Insurance Document',
              driver.insuranceImage,
              isEditMode,
            ),
          ],
        ),
      ),
    );
  }

  Widget _buildLicenseImageCard(String label, String? imageUrl, IconData icon,
      bool editable, bool isFront) {
    return Obx(() {
      String selectedPath = isFront
          ? (authController.getFontLicensePath ?? '')
          : (authController.getBackLicensePath ?? '');

      return Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Row(
            children: [
              Icon(icon, size: 16, color: Colors.grey[600]),
              const SizedBox(width: 6),
              Expanded(
                child: Text(
                  label,
                  style: TextStyle(
                    fontSize: 13,
                    fontWeight: FontWeight.w600,
                    color: Colors.grey[700],
                  ),
                ),
              ),
            ],
          ),
          const SizedBox(height: 10),
          GestureDetector(
            onTap: () {
              if (editable) {
                Get.bottomSheet(
                  GalleryCameraBottomSheet(
                    isLicenseFront: isFront,
                    isLicenseBack: !isFront,
                  ),
                  isScrollControlled: true,
                );
              } else if (imageUrl != null || selectedPath.isNotEmpty) {
                String displayUrl = selectedPath.isNotEmpty
                    ? selectedPath
                    : '${ApiConstant.imageBaseUrl}$imageUrl';
                _showFullImage(displayUrl);
              }
            },
            child: Stack(
              children: [
                Container(
                  decoration: BoxDecoration(
                    borderRadius: BorderRadius.circular(12),
                    border: Border.all(
                      color: editable
                          ? Colors.blue.withOpacity(0.3)
                          : Colors.transparent,
                      width: 2,
                    ),
                    boxShadow: [
                      BoxShadow(
                        color: Colors.black.withOpacity(0.08),
                        blurRadius: 8,
                        offset: const Offset(0, 2),
                      ),
                    ],
                  ),
                  child: ClipRRect(
                    borderRadius: BorderRadius.circular(12),
                    child: selectedPath.isNotEmpty
                        ? Image.file(
                            File(selectedPath),
                            height: 140,
                            width: Get.width,
                            fit: BoxFit.cover,
                          )
                        : imageUrl != null
                            ? CachedNetworkImage(
                                imageUrl:
                                    '${ApiConstant.imageBaseUrl}$imageUrl',
                                height: 140,
                                width: Get.width,
                                fit: BoxFit.cover,
                                placeholder: (context, url) =>
                                    customLoader(AppColors.PRIMARY_COLOR),
                                errorWidget: (context, error, stackTrace) =>
                                    _buildPlaceholder(icon, 'No Image', 140),
                              )
                            : _buildPlaceholder(icon, 'No Image', 140),
                  ),
                ),
                if (editable)
                  Positioned(
                    top: 8,
                    right: 8,
                    child: Container(
                      padding: const EdgeInsets.all(8),
                      decoration: BoxDecoration(
                        color: Colors.blue,
                        borderRadius: BorderRadius.circular(8),
                        boxShadow: [
                          BoxShadow(
                            color: Colors.black.withOpacity(0.2),
                            blurRadius: 4,
                            offset: const Offset(0, 2),
                          ),
                        ],
                      ),
                      child: const Icon(
                        Icons.camera_alt,
                        color: Colors.white,
                        size: 16,
                      ),
                    ),
                  ),
                if (selectedPath.isNotEmpty)
                  Positioned(
                    top: 12,
                    left: 12,
                    child: Container(
                      padding: const EdgeInsets.symmetric(
                          horizontal: 10, vertical: 6),
                      decoration: BoxDecoration(
                        color: Colors.green,
                        borderRadius: BorderRadius.circular(8),
                      ),
                      child: const Text(
                        'New Image',
                        style: TextStyle(
                          color: Colors.white,
                          fontSize: 12,
                          fontWeight: FontWeight.bold,
                        ),
                      ),
                    ),
                  ),
              ],
            ),
          ),
        ],
      );
    });
  }

  Widget _buildPlaceholder(IconData icon, String text, double height) {
    return Container(
      height: height,
      width: Get.width,
      color: Colors.grey[100],
      child: Center(
        child: Column(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            Icon(icon, color: Colors.grey[400], size: height > 150 ? 50 : 40),
            const SizedBox(height: 8),
            Text(
              text,
              style: TextStyle(
                color: Colors.grey[500],
                fontSize: 13,
              ),
            ),
          ],
        ),
      ),
    );
  }

  void _showFullImage(String imagePath) {
    showDialog(
      context: context,
      builder: (context) => Dialog(
        backgroundColor: Colors.black,
        insetPadding: EdgeInsets.zero,
        child: Stack(
          children: [
            Center(
              child: InteractiveViewer(
                child: imagePath.startsWith('http')
                    ? CachedNetworkImage(
                        imageUrl: imagePath,
                        fit: BoxFit.contain,
                        placeholder: (context, url) =>
                            customLoader(AppColors.PRIMARY_COLOR),
                        errorWidget: (context, error, stackTrace) => const Icon(
                            Icons.error,
                            size: 50,
                            color: Colors.white),
                      )
                    : Image.file(
                        File(imagePath),
                        fit: BoxFit.contain,
                      ),
              ),
            ),
            Positioned(
              top: 40,
              right: 16,
              child: IconButton(
                icon: Container(
                  padding: const EdgeInsets.all(8),
                  decoration: BoxDecoration(
                    color: Colors.black54,
                    borderRadius: BorderRadius.circular(8),
                  ),
                  child: const Icon(Icons.close, color: Colors.white),
                ),
                onPressed: () => Navigator.pop(context),
              ),
            ),
          ],
        ),
      ),
    );
  }

   


              
  Widget _buildInsuranceImageCard(
      String label, String? imageUrl, bool editable) {
    return Obx(() {
      String selectedPath = authController.getInsuranceImagePath;

      return Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Text(
            label,
            style: TextStyle(
              fontSize: 14,
              fontWeight: FontWeight.w600,
              color: Colors.grey[700],
            ),
          ),
          const SizedBox(height: 12),
          GestureDetector(
            onTap: () {
              if (editable) {
                Get.bottomSheet(
                  GalleryCameraBottomSheet(
                    isInsuranceImage: true,
                  ),
                  isScrollControlled: true,
                );
              } else if (imageUrl != null || selectedPath.isNotEmpty) {
                String displayUrl = selectedPath.isNotEmpty
                    ? selectedPath
                    : '${ApiConstant.imageBaseUrl}$imageUrl';
                _showFullImage(displayUrl);
              }
            },
            child: Stack(
              children: [
                Container(
                  decoration: BoxDecoration(
                    borderRadius: BorderRadius.circular(12),
                    border: Border.all(
                      color: editable
                          ? Colors.blue.withOpacity(0.3)
                          : Colors.transparent,
                      width: 2,
                    ),
                    boxShadow: [
                      BoxShadow(
                        color: Colors.black.withOpacity(0.08),
                        blurRadius: 8,
                        offset: const Offset(0, 2),
                      ),
                    ],
                  ),
                  child: ClipRRect(
                    borderRadius: BorderRadius.circular(12),
                    child: selectedPath.isNotEmpty
                        ? Image.file(
                            File(selectedPath),
                            height: 200,
                            width: Get.width,
                            fit: BoxFit.cover,
                          )
                        : imageUrl != null
                            ? CachedNetworkImage(
                                imageUrl:
                                    '${ApiConstant.imageBaseUrl}$imageUrl',
                                height: 200,
                                width: Get.width,
                                fit: BoxFit.cover,
                                placeholder: (context, url) =>
                                    customLoader(AppColors.PRIMARY_COLOR),
                                errorWidget: (context, error, stackTrace) =>
                                    _buildPlaceholder(Icons.shield_outlined,
                                        'No Insurance Document', 200),
                              )
                            : _buildPlaceholder(Icons.shield_outlined,
                                'No Insurance Document', 200),
                  ),
                ),
                if (editable)
                  Positioned(
                    top: 12,
                    right: 12,
                    child: Container(
                      padding: const EdgeInsets.all(10),
                      decoration: BoxDecoration(
                        color: Colors.blue,
                        borderRadius: BorderRadius.circular(10),
                        boxShadow: [
                          BoxShadow(
                            color: Colors.black.withOpacity(0.2),
                            blurRadius: 4,
                            offset: const Offset(0, 2),
                          ),
                        ],
                      ),
                      child: const Icon(
                        Icons.camera_alt,
                        color: Colors.white,
                        size: 20,
                      ),
                    ),
                  ),
                if (selectedPath.isNotEmpty)
                  Positioned(
                    top: 12,
                    left: 12,
                    child: Container(
                      padding: const EdgeInsets.symmetric(
                          horizontal: 10, vertical: 6),
                      decoration: BoxDecoration(
                        color: Colors.green,
                        borderRadius: BorderRadius.circular(8),
                      ),
                      child: const Text(
                        'New Image',
                        style: TextStyle(
                          color: Colors.white,
                          fontSize: 12,
                          fontWeight: FontWeight.bold,
                        ),
                      ),
                    ),
                  ),
              ],
            ),
          ),
        ],
      );
    });
  }



}
