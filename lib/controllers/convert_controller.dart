// convert_controller.dart
import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:google_maps_flutter/google_maps_flutter.dart';
import 'package:geocoding/geocoding.dart';
import '../utils/digipin_converter.dart'; // your custom logic for Digipin <=> LatLng

class ConvertController extends GetxController {
  var digipin = ''.obs;
  var locationText = ''.obs;
  var markerPosition = Rxn<LatLng>();
  var convertedMarkers = <Marker>{}.obs;
  GoogleMapController? googleMapController;
  RxString area = ''.obs;      // ✅ must exist
  RxString pincode = ''.obs;

  // ✅ Define lat & lng correctly as RxDouble
  RxDouble lat = 0.0.obs;
  RxDouble lng = 0.0.obs;

  Future<Map<String, double>?> findLocationFromDigipin() async {
    final result = DigipinConverter.getLatLngFromDigipin(digipin.value);

    if (result != null) {
      lat.value = result['lat']!;
      lng.value = result['lng']!;
      

      locationText.value =
      "Latitude: ${lat.value}, Longitude: ${lng.value}"; // ✅ Show in UI
    } else {
      locationText.value = "Invalid Digipin";
    }

    return result; // ✅ Must return for use in UI
  }


  void addConvertedMarker(LatLng latLng) {
    convertedMarkers.clear();
    convertedMarkers.add(
      Marker(
        markerId: const MarkerId("convertedLocation"),
        position: latLng,
        infoWindow: InfoWindow(
          title: "Converted Location",
          snippet: "Lat: ${latLng.latitude}, Lng: ${latLng.longitude}",
        ),
      ),
    );
  }
  void _getAddressFromLatLng(LatLng latLng) async {
    try {
      final placemarks = await placemarkFromCoordinates(latLng.latitude, latLng.longitude);
      final place = placemarks.first;
      locationText.value =
      "${place.name}, ${place.subLocality}, ${place.locality}, ${place.postalCode}";
    } catch (e) {
      locationText.value = "📍 Lat: ${latLng.latitude}, Lng: ${latLng.longitude}";
      print("Error getting address: $e");
    }
  }


}
