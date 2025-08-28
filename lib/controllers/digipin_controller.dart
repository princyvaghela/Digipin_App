// import 'dart:math';
// import 'package:get/get.dart';
// import 'package:geolocator/geolocator.dart';
//
// class DigipinController extends GetxController {
//   RxDouble lat = 0.0.obs;
//   RxDouble lng = 0.0.obs;
//   RxString digipin = ''.obs;
//
//   /// Request and get current GPS location
//   Future<void> getCurrentLocation() async {
//     try {
//       LocationPermission permission = await Geolocator.requestPermission();
//       if (permission == LocationPermission.denied ||
//           permission == LocationPermission.deniedForever) {
//         Get.snackbar("Permission Denied", "Location permission not granted");
//         return;
//       }
//
//       Position pos = await Geolocator.getCurrentPosition(
//         desiredAccuracy: LocationAccuracy.high,
//       );
//
//       lat.value = pos.latitude;
//       lng.value = pos.longitude;
//
//       await generateDigipin(lat.value, lng.value);
//     } catch (e) {
//       Get.snackbar("Error", "Failed to get location: $e");
//     }
//   }
//
//   /// Generate Digipin from given lat/lng
//   Future<void> generateDigipin(double lat, double lng) async {
//     final pin = generateDigiPin(lat, lng);
//     digipin.value = pin;
//     print("Generated Digipin: $pin");
//   }
//
//
//   /// Internal method: Format = XXX-XXX-XXXX
//   String generateDigiPin(double lat, double lng) {
//     final latInt = (lat * 1000000).round();
//     final lngInt = (lng * 1000000).round();
//     final seed = latInt ^ lngInt;
//
//     final random = Random(seed);
//     const chars = 'ABCDEFGHJKLMNPQRSTUVWXYZ23456789'; // No I, O, 1, 0
//
//     return List.generate(11, (i) {
//       if (i == 3 || i == 7) return '-';
//       return chars[random.nextInt(chars.length)];
//     }).join();
//   }
//
//
//
//
//
// }
import 'package:geolocator/geolocator.dart';
import 'package:get/get.dart';
import '../utils/digipin_converter.dart'; // Ensure this is the correct import path

class DigipinController extends GetxController {
  RxDouble lat = 0.0.obs;
  RxDouble lng = 0.0.obs;
  RxString digipin = ''.obs;
  RxString decodedResult = ''.obs;

  /// Generate DIGIPIN from given latitude and longitude
  Future<void> generateDigipin(double latitude, double longitude) async {
    lat.value = latitude;
    lng.value = longitude;
    digipin.value = DigipinConverter.getDigipin(lat.value, lng.value);
  }
  Future<void> getCurrentLocation() async {
    bool serviceEnabled = await Geolocator.isLocationServiceEnabled();
    if (!serviceEnabled) {
      await Geolocator.openLocationSettings();
      return;
    }

    LocationPermission permission = await Geolocator.checkPermission();
    if (permission == LocationPermission.denied || permission == LocationPermission.deniedForever) {
      permission = await Geolocator.requestPermission();
      if (permission != LocationPermission.always && permission != LocationPermission.whileInUse) {
        return;
      }
    }

    Position position = await Geolocator.getCurrentPosition(desiredAccuracy: LocationAccuracy.high);
    lat.value = position.latitude;
    lng.value = position.longitude;
  }

  /// Decode DIGIPIN into latitude and longitude
  void decodeDigipin(String input) {
    final converter = DigipinConverter();
    final result = DigipinConverter.getLatLngFromDigipin(digipin.value);

    if (result != null) {
      final latDecoded = result['lat']!;
      final lonDecoded = result['lng']!;
      decodedResult.value =
      '📍 Latitude: ${latDecoded.toStringAsFixed(4)}\n📍 Longitude: ${lonDecoded.toStringAsFixed(4)}';
    } else {
      decodedResult.value = '❌ Invalid Digipin format';
    }
  }

}
