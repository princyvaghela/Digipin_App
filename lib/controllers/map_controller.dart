import 'package:flutter/material.dart';
import 'package:geocoding/geocoding.dart';
import 'package:get/get.dart';
import 'package:google_maps_flutter/google_maps_flutter.dart';
import '../utils/digipin_converter.dart';

class MapController extends GetxController {
  // Observables
  RxDouble lat = 0.0.obs;
  RxDouble lng = 0.0.obs;
  Rx<LatLng?> selectedLocation = Rx<LatLng?>(null);
  RxString digipin = ''.obs;
  RxString area = ''.obs;
  RxString pincode = ''.obs;
  RxString fullAddress = ''.obs;

  /// Called on long press or tap from Map
  Future<void> reverseGeocode(double latitude, double longitude) async {
    lat.value = latitude;
    lng.value = longitude;
    selectedLocation.value = LatLng(latitude, longitude);

    try {
      List<Placemark> placemarks = await placemarkFromCoordinates(latitude, longitude);

      if (placemarks.isNotEmpty) {
        final place = placemarks.first;

        area.value = place.locality ?? '';
        pincode.value = place.postalCode ?? '';
        fullAddress.value = [
          place.name,
          place.subLocality,
          place.locality,
          place.administrativeArea,
          place.postalCode
        ].where((e) => e != null && e.isNotEmpty).join(", ");

        // Generate digipin from coordinates
        digipin.value = DigipinConverter.getDigipin(latitude, longitude);
      } else {
        _clearAddressFields();
        fullAddress.value = "Address not found.";
      }
    } catch (e) {
      _clearAddressFields();
      fullAddress.value = "Unable to fetch address";
      Get.snackbar("Error", "Reverse geocoding failed: $e");
    }
  }

  void _clearAddressFields() {
    area.value = '';
    pincode.value = '';
    digipin.value = '';
  }

  /// Optional: for future tap logic (if not using reverseGeocode directly)
  Future<void> onMapTap(LatLng latLng) async {
    await reverseGeocode(latLng.latitude, latLng.longitude);
  }
}
