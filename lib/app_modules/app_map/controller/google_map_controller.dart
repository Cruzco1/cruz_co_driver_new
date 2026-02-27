import 'package:flutter_polyline_points/flutter_polyline_points.dart';
import 'package:geolocator/geolocator.dart';
import 'package:get/get.dart';
import 'package:google_maps_flutter/google_maps_flutter.dart';
import 'package:permission_handler/permission_handler.dart';

import '../../../../../Utils/app_imports/app_imports.dart';
import '../../../../../utils/constants/app_constants.dart';
import '../../../data/data_sources/logged_in_user_data.dart';
import '../../../utils/app_imports/app_imports.dart';

class MapController extends GetxController {
  // PolyLines code start
  // Set<Polyline> polyLineResult = {};
  GoogleMapController? googleMapController;
  List<Polyline> polyLinesList = <Polyline>[];
  PolylinePoints polylinePoints = PolylinePoints();
  Map<PolylineId, Polyline> polyLines = {};
  double totalDistance = 0;

  // double distance = 0;
  final List<Marker> mapMarkersList = <Marker>[];

  addPolyLine(List<LatLng> polylineCoordinates) {
    PolylineId id = const PolylineId("poly");
    Polyline polyline = Polyline(
      polylineId: id,
      color: AppColors.PRIMARY_COLOR,
      points: polylineCoordinates,
      width: 4,
    );
    polyLinesList.add(polyline);
    // polyLineResult.add(polyline);
    polyLines[id] = polyline;
  }

  updateUserLatLng(lat, long) {
    UserData.instance.latitude = lat.toString();
    UserData.instance.longitude = long.toString();
    update();
  }
 
  // double calculateDistance(lat1, lon1, lat2, lon2) {
  //   var p = 0.017453292519943295;
  //   var a = 0.5 -
  //       cos((lat2 - lat1) * p) / 2 +
  //       cos(lat1 * p) * cos(lat2 * p) * (1 - cos((lon2 - lon1) * p)) / 2;
  //   return 12742 * asin(sqrt(a));
  // }

  createMarker() async {
    polyLoading(true);
    final Uint8List currentIcon = await HelperFunctions().getBytesFromAsset(
        AppImages.navigationIcon, (Get.height * 0.1).toInt());
    // 'assets/images/naiv.png', (Get.height * 0.16).toInt());
    if (await checkLocationPermissions()) {
      Position position = await Geolocator.getCurrentPosition(
          desiredAccuracy: LocationAccuracy.high);

      mapMarkersList.add(
        Marker(
          onTap: () {},
          icon: BitmapDescriptor.fromBytes(currentIcon),
          // icon: BitmapDescriptor.fromBytes(currentIcon),
          markerId: const MarkerId('my icon'),
          position: LatLng(position.latitude, position.longitude),
        ),
      );
      navigateCamera(position.latitude, position.longitude);
      updateUserLatLng(position.latitude, position.longitude);
      polyLoading(false);
    }
    polyLoading(false);
  }

  fitPolyLineToMap(Set<Polyline> p) {
    debugPrint('fit polyline to map');
    double minLat = p.first.points.first.latitude;
    double minLong = p.first.points.first.longitude;
    double maxLat = p.first.points.first.latitude;
    double maxLong = p.first.points.first.longitude;
    p.forEach((poly) {
      poly.points.forEach((point) {
        if (point.latitude < minLat) minLat = point.latitude;
        if (point.latitude > maxLat) maxLat = point.latitude;
        if (point.longitude < minLong) minLong = point.longitude;
        if (point.longitude > maxLong) maxLong = point.longitude;
      });
    });
    googleMapController!.moveCamera(CameraUpdate.newLatLngBounds(
        LatLngBounds(
            southwest: LatLng(minLat, minLong),
            northeast: LatLng(maxLat, maxLong)),
        50));
  }

  List<LatLng> polylineCoordinates = [];
  var polyLoading = false.obs;

  Future drawPolyLine(BuildContext context,
      {double originLat = 0.0,
      double originLong = 0.0,
      double destinationLat = 0.0,
      double destinationlang = 0.0}) async {
    var screenSize = MediaQuery.of(context).devicePixelRatio;
    debugPrint('screen size with MediaQuery $screenSize');
    if (await HelperFunctions().checkLocationPermissions()) {
      // polyLoading(true);
      polyLinesList.clear();
      polyLines.clear();
      polylineCoordinates.clear();
      mapMarkersList.clear();

      Position position = await Geolocator.getCurrentPosition(
          desiredAccuracy: LocationAccuracy.high);
      debugPrint('creating poly-lines');
      var size = Size(Get.width, Get.height).aspectRatio;
      debugPrint('this is my screen size ${Get.width}*${Get.height} : $size}');
      final Uint8List restIcon = await HelperFunctions()
          .getBytesFromAsset(AppImages.restIcon, Get.width * screenSize ~/ 10);
      final Uint8List userIcon = await HelperFunctions().getBytesFromAsset(
          AppImages.locationIcon, Get.width * screenSize ~/ 10);
      if (originLat == 0.0 && originLong == 0.0) {
        originLat = position.latitude;
        originLong = position.longitude;
      }
      PolylineResult result = await polylinePoints.getRouteBetweenCoordinates(
        request: PolylineRequest(
            origin: PointLatLng(
                originLat == 0.0 ? position.latitude : originLat,
                originLong == 0.0 ? position.longitude : originLong),
            destination: PointLatLng(destinationLat, destinationlang),
            mode: TravelMode.driving),
        googleApiKey: AppConstants.googleApiKey,
        // PointLatLng(originLat == 0.0 ? position.latitude : originLat,
        //     originLong == 0.0 ? position.longitude : originLong),
        // PointLatLng(destinationLat, destinationlang),
        // travelMode: TravelMode.driving,
      );

      debugPrint(
          'this is lat long $originLat:$originLong::$destinationLat:$destinationlang');
      if (result.points.isEmpty) {
        result = await polylinePoints.getRouteBetweenCoordinates(
          request: PolylineRequest(origin:  PointLatLng(originLat == 0.0 ? position.latitude : originLat,
              originLong == 0.0 ? position.longitude : originLong), destination: PointLatLng(destinationLat, destinationlang), mode: TravelMode.driving),
        googleApiKey:   AppConstants.googleApiKey,
          // PointLatLng(originLat == 0.0 ? position.latitude : originLat,
          //     originLong == 0.0 ? position.longitude : originLong),
          // PointLatLng(destinationLat, destinationlang),
          // travelMode: TravelMode.driving,
        );
      }
      mapMarkersList.add(
        Marker(
          onTap: () {},
          icon: BitmapDescriptor.fromBytes(userIcon),
          markerId: const MarkerId('my icon'),
          position: LatLng(originLat == 0.0 ? position.latitude : originLat,
              originLong == 0.0 ? position.longitude : originLong),
        ),
      );
      mapMarkersList.add(
        Marker(
          onTap: () {},
          icon: BitmapDescriptor.fromBytes(restIcon),
          markerId: const MarkerId(''),
          position: LatLng(destinationLat, destinationlang),
        ),
      );
      if (result.points.isNotEmpty) {
        result.points.forEach((PointLatLng point) {
          polylineCoordinates.add(LatLng(point.latitude, point.longitude));
        });
      } else {
        debugPrint(result.errorMessage);
      }

      addPolyLine(polylineCoordinates);
      debugPrint('drawing the lines $polyLinesList');
      fitPolyLineToMap(
        Set<Polyline>.of(polyLinesList),
      );
      polyLoading(false);
      update();
    }
  }

  navigateCamera(double latitude, double longitude,
      {GoogleMapController? mapController}) async {
    debugPrint('-------------moving the camera lat $latitude');
    debugPrint('-------------long $longitude');
    await mapController!.animateCamera(CameraUpdate.newCameraPosition(
        CameraPosition(zoom: 16, target: LatLng(latitude, longitude))));
    debugPrint('-------------camera moved');
    update();
  }

  //PolyLines code end

  Future<bool> checkLocationPermissions() async {
    PermissionStatus status = await Permission.location.status;
    if (status.isGranted) {
      return true;
    } else if (status.isPermanentlyDenied) {
      await openAppSettings();
      return false;
    } else {
      // Request permission and execute the callback function if granted
      status = await Permission.location.request();
      if (status.isGranted) {
        // appToastView(title: 'location granted ');
        return true;
      } else {
        return false;
      }
    }
  }
}
