// ignore_for_file: must_be_immutable

import 'dart:io';

import 'package:dropper/app_modules/home/model/new_order_model.dart';
import 'package:image_picker/image_picker.dart';

import '../../../../../utils/app_imports/app_imports.dart';
import '../../../../../utils/loader/app_loader.dart';
import '../../../../order_details/controller/order_details_controller.dart';

class FoodCompleteOrder extends StatefulWidget {
  NewOrder? newOrder;
  int? moreJob;
  FoodCompleteOrder({
    super.key,
    this.newOrder,
    this.moreJob,
  });

  @override
  State<FoodCompleteOrder> createState() => _FoodCompleteOrderState();
}

class _FoodCompleteOrderState extends State<FoodCompleteOrder> {
  List<String> _imagePaths = [];
  String? _selectedInstruction;
  final List<String> _instructionOptions = const [
    'Left at door',
    'Left on porch',
    'Gave to customer',
    'Left at front desk',
    'Left near garage',
    'No one to receive package',
    'Wrong address',
    'Cancelled order',
    'Driver emergency',
  ];
  final ImagePicker _picker = ImagePicker();

  @override
  void initState() {
    super.initState();
    // Load pickup images if available (from "Arrived to Pickup" button)
    // _loadPickupImages();
  }

  void _loadPickupImages() {
    try {
      final orderController = Get.isRegistered<OrderDetailsController>()
          ? Get.find<OrderDetailsController>()
          : Get.put(OrderDetailsController());

      if (orderController.pickupImagePaths.isNotEmpty) {
        setState(() {
          _imagePaths = List<String>.from(orderController.pickupImagePaths);
        });
        debugPrint('✅ Loaded ${_imagePaths.length} pickup images');
      }
    } catch (e) {
      debugPrint('❌ Error loading pickup images: $e');
    }
  }

// Random number between 1 and 5

  Future<List<String>> _pickImages(bool fromCamera,
      {bool multiple = false}) async {
    try {
      if (multiple && !fromCamera) {
        final List<XFile> images = await _picker.pickMultiImage();
        return images.map((image) => image.path).toList();
      } else {
        final XFile? image = await _picker.pickImage(
          source: fromCamera ? ImageSource.camera : ImageSource.gallery,
        );
        if (image != null) {
          return [image.path];
        }
      }
      return [];
    } catch (e) {
      return [];
    }
  }

  var orderController =
      Get.isRegistered() ? Get.find() : Get.put(OrderDetailsController());
  Widget _pickImageWidget() {
    return StatefulBuilder(
      builder: (BuildContext context, StateSetter setModalState) {
        return Container(
          color: Colors.white,
          padding: const EdgeInsets.all(16.0),
          child: Column(
            mainAxisSize: MainAxisSize.min,
            children: [
              ListTile(
                leading: Icon(
                  Icons.camera_alt,
                ),
                title: Text('Take Photos'),
                onTap: () async {
                  final imagePaths = await _pickImages(true, multiple: true);
                  if (imagePaths.isNotEmpty) {
                    setState(() {
                      _imagePaths.addAll(imagePaths);
                    });
                    setModalState(() {});
                  }
                },
              ),
              // ListTile(
              //   leading: Icon(Icons.photo_library),
              //   title: Text('Choose from Gallery'),
              //   onTap: () async {
              //     final imagePaths = await _pickImages(false);
              //     if (imagePaths.isNotEmpty) {
              //       setState(() {
              //         _imagePaths.addAll(imagePaths);
              //       });
              //       Navigator.pop(context);
              //     }
              //   },
              // ),
              ListTile(
                leading: Icon(Icons.collections),
                title: Text('Choose from Gallery'),
                onTap: () async {
                  final imagePaths = await _pickImages(false, multiple: true);
                  if (imagePaths.isNotEmpty) {
                    setState(() {
                      _imagePaths.addAll(imagePaths);
                    });
                    Navigator.pop(context);
                  }
                },
              ),
              ListTile(
                leading: Icon(Icons.done),
                title: Text('Done'),
                onTap: () {
                  Navigator.pop(context);
                },
              ),
            ],
          ),
        );
      },
    );
  }

  void _showFullScreenImage(String imagePath) {
    showDialog(
      context: context,
      barrierDismissible: true,
      builder: (BuildContext context) {
        return Dialog(
          backgroundColor: Colors.black,
          insetPadding: EdgeInsets.zero,
          child: Stack(
            children: [
              Center(
                child: Image.file(
                  File(imagePath),
                  fit: BoxFit.contain,
                  errorBuilder: (context, error, stackTrace) => Icon(
                    Icons.error,
                    color: AppColors.WHITE_COLOR,
                    size: 40,
                  ),
                ),
              ),
              Positioned(
                top: 40,
                left: 16,
                child: IconButton(
                  icon: Icon(Icons.arrow_back, color: AppColors.WHITE_COLOR),
                  onPressed: () => Navigator.pop(context),
                ),
              ),
            ],
          ),
        );
      },
    );
  }

  @override
  Widget build(BuildContext context) {
    return SafeArea(
      top: false,
      child: Scaffold(
        body: Column(
          children: [
            PrimaryAppBar(
              isImage: false,
              title: 'Complete Order',
              //   isHelp: true,
            ),
            Expanded(
              child: SingleChildScrollView(
                child: Padding(
                  padding: AppPaddings.defaultPadding,
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      AppText(
                        text: 'Take Photos',
                        fontWeight: FontWeight.w600,
                        size: AppDimensions.FONT_SIZE_18,
                      ),
                      SizedBox(
                          height: MediaQuery.of(context).size.height * 0.01),
                      AppText(
                        maxLines: 3,
                        overflow: TextOverflow.ellipsis,
                        text:
                            'Take a photo showing where you left the order. We’ll share it with the customer.',
                        fontWeight: FontWeight.w300,
                        size: AppDimensions.FONT_SIZE_16,
                      ),
                      SizedBox(height: 16),
                      GridView.count(
                        crossAxisCount: 4,
                        crossAxisSpacing: 8,
                        mainAxisSpacing: 8,
                        shrinkWrap: true,
                        physics: NeverScrollableScrollPhysics(),
                        children: [
                          ..._imagePaths.asMap().entries.map((entry) {
                            final index = entry.key;
                            final imagePath = entry.value;
                            return Stack(
                              children: [
                                Padding(
                                  padding:
                                      const EdgeInsets.only(top: 8.0, right: 8),
                                  child: GestureDetector(
                                    onTap: () =>
                                        _showFullScreenImage(imagePath),
                                    child: SizedBox(
                                      width: Get.width,
                                      height:
                                          MediaQuery.of(context).size.width *
                                              0.25,
                                      child: ClipRRect(
                                        borderRadius:
                                            AppBorderRadius.BORDER_RADIUS_10,
                                        child: Image.file(
                                          File(imagePath),
                                          fit: BoxFit.cover,
                                          errorBuilder:
                                              (context, error, stackTrace) =>
                                                  Icon(Icons.error),
                                        ),
                                      ),
                                    ),
                                  ),
                                ),
                                Positioned(
                                  right: 0,
                                  top: 0,
                                  child: GestureDetector(
                                    onTap: () {
                                      setState(() {
                                        _imagePaths.removeAt(index);
                                      });
                                    },
                                    child: CircleAvatar(
                                      radius: 12,
                                      backgroundColor: AppColors.WHITE_COLOR,
                                      child: CircleAvatar(
                                        radius: 10,
                                        backgroundColor:
                                            AppColors.PRIMARY_COLOR,
                                        child: Icon(
                                          Icons.close_rounded,
                                          size: 14,
                                          color: AppColors.WHITE_COLOR,
                                        ),
                                      ),
                                    ),
                                  ),
                                ),
                              ],
                            );
                          }).toList(),
                          Container(
                            height: MediaQuery.of(context).size.width * 0.25,
                            width: Get.width,
                            decoration: BoxDecoration(
                              color: AppColors.GRAY.withOpacity(.2),
                              borderRadius: AppBorderRadius.BORDER_RADIUS_10,
                            ),
                            child: InkWell(
                              onTap: () {
                                showModalBottomSheet(
                                  context: context,
                                  builder: (context) => _pickImageWidget(),
                                );
                              },
                              child: Center(
                                child: Icon(
                                  Icons.add_a_photo,
                                  color: AppColors.PRIMARY_COLOR,
                                  size: 30,
                                ),
                              ),
                            ),
                          ),
                        ],
                      ),
                      SizedBox(height: 16),
                      AppText(
                        text: 'Pickup Notes',
                        fontWeight: FontWeight.w700,
                      ),
                      SizedBox(height: 8),
                      DropdownButtonFormField<String>(
                        decoration: InputDecoration(
                          contentPadding: const EdgeInsets.symmetric(
                              horizontal: 16, vertical: 14),
                          border: OutlineInputBorder(
                            borderRadius: AppBorderRadius.BORDER_RADIUS_10,
                            borderSide: BorderSide(
                              color: AppColors.GRAY.withOpacity(.5),
                            ),
                          ),
                          enabledBorder: OutlineInputBorder(
                            borderRadius: AppBorderRadius.BORDER_RADIUS_10,
                            borderSide: BorderSide(
                              color: AppColors.GRAY.withOpacity(.5),
                            ),
                          ),
                          focusedBorder: OutlineInputBorder(
                            borderRadius: AppBorderRadius.BORDER_RADIUS_10,
                            borderSide: BorderSide(
                              color: AppColors.PRIMARY_COLOR,
                            ),
                          ),
                        ),
                        hint: Text('Select instruction'),
                        value: _selectedInstruction,
                        items: _instructionOptions
                            .map(
                              (option) => DropdownMenuItem<String>(
                                value: option,
                                child: Text(option),
                              ),
                            )
                            .toList(),
                        onChanged: (value) {
                          setState(() {
                            _selectedInstruction = value;
                          });
                        },
                      )
                    ],
                  ),
                ),
              ),
            ),
            Padding(
              padding: AppPaddings.defaultPadding,
              child: Column(
                children: [
                  Obx(
                    () => orderController.isAcceptOrder.value
                        ? Center(
                            child: customLoader(AppColors.PRIMARY_COLOR),
                          )
                        : AppButton(
                            buttonWidth: MediaQuery.of(context).size.width,
                            buttonName: _imagePaths.isNotEmpty
                                ? "Deliver Order"
                                : 'Take Photo',
                            buttonColor: AppColors.PRIMARY_COLOR,
                            textColor: AppColors.WHITE_COLOR,
                            onTap: _imagePaths.isNotEmpty
                                ? () {
                                    // Combine pickup images with any new images added
                                    final allImages = _imagePaths
                                        .map((path) => File(path) as File?)
                                        .toList();

                                    // Add your order completion logic here
                                    Get.put(OrderDetailsController())
                                        .acceptOrder(
                                      id: widget.newOrder?.id.toString(),
                                      status: "completed",
                                      instructions: _selectedInstruction ?? '',
                                      image: allImages,
                                      orderType: '',
                                      moreJobs: widget.moreJob,
                                    )
                                        .then((_) {
                                      // Clear pickup images after order completion
                                      final orderController = Get.isRegistered<
                                              OrderDetailsController>()
                                          ? Get.find<OrderDetailsController>()
                                          : Get.put(OrderDetailsController());
                                      orderController.pickupImagePaths.clear();
                                    }).catchError((error) {
                                      Get.snackbar(
                                        'Error',
                                        error.toString(),
                                        snackPosition: SnackPosition.BOTTOM,
                                      );
                                    });
                                  }
                                : () {
                                    showModalBottomSheet(
                                      context: context,
                                      builder: (context) => _pickImageWidget(),
                                    );
                                  },
                          ),
                  )
                ],
              ),
            ),
          ],
        ),
      ),
    );
  }
}
