// import 'package:dropper/app_modules/app_map/controller/google_map_controller.dart';
// import 'package:dropper/utils/app_imports/app_imports.dart';
import 'package:flutter/foundation.dart';
import 'package:flutter/gestures.dart';
import 'package:get/get.dart';
import 'package:google_maps_flutter/google_maps_flutter.dart';

import '../../../utils/app_imports/app_imports.dart';
import '../controller/google_map_controller.dart';

// ignore: must_be_immutable
class AppGoogleMap extends StatefulWidget {
  bool isPolyLine;
  bool isMarkers;
  AppGoogleMap({super.key, this.isMarkers = true, this.isPolyLine = false});

  @override
  State<AppGoogleMap> createState() => _AppGoogleMapState();
}

class _AppGoogleMapState extends State<AppGoogleMap> {
  String mapStyle = '';
  @override
  void initState() {
    rootBundle.loadString('assets/images/uber.json').then((string) {
      mapStyle = string;
    });
    super.initState();
  }

  var controller = Get.put(MapController());
  @override
  Widget build(BuildContext context) {
    return GoogleMap(
      // style: "assets/map_styles/uber.json",
      markers: widget.isMarkers
          ? Set<Marker>.of(controller.mapMarkersList)
          : <Marker>{},
      zoomControlsEnabled: false,
      polylines: widget.isPolyLine
          ? Set<Polyline>.of(controller.polyLinesList)
          : <Polyline>{},
      initialCameraPosition: const CameraPosition(
        target: LatLng(31.516240491208265, 74.35044816828226),
        zoom: 12,
      ),
      myLocationEnabled: false,
      compassEnabled: false,
      zoomGesturesEnabled: true,
      mapToolbarEnabled: false,
      myLocationButtonEnabled: false,
      gestureRecognizers: Set()
        ..add(Factory<OneSequenceGestureRecognizer>(
            () => EagerGestureRecognizer()))
        ..add(Factory<PanGestureRecognizer>(() => PanGestureRecognizer()))
        ..add(Factory<ScaleGestureRecognizer>(() => ScaleGestureRecognizer()))
        ..add(Factory<TapGestureRecognizer>(() => TapGestureRecognizer()))
        ..add(Factory<VerticalDragGestureRecognizer>(
            () => VerticalDragGestureRecognizer())),
      // minMaxZoomPreference: const MinMaxZoomPreference(7, 17),
      onMapCreated: (GoogleMapController mapController) {
        controller.googleMapController = mapController;
        controller.googleMapController!.setMapStyle(mapStyle);
        // controller.drawPolyLine();
      },
    );
  }
}
