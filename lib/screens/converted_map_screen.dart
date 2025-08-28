// import 'package:digipin_app/screens/convert_digipin_screen.dart';
// import 'package:flutter/material.dart';
// import 'package:get/get.dart';
// import 'package:get/get_core/src/get_main.dart';
// import 'package:google_maps_flutter/google_maps_flutter.dart';
//
// class ConvertedMapScreen extends StatelessWidget {
//   final double lat;
//   final double lng;
//   final String digipin;
//
//   const ConvertedMapScreen({
//     super.key,
//     required this.lat,
//     required this.lng,
//     required this.digipin,
//   });
//
//   @override
//   Widget build(BuildContext context) {
//     final CameraPosition cam = CameraPosition(
//       target: LatLng(lat, lng),
//       zoom: 15,
//     );
//
//     return Scaffold(
//       appBar: AppBar(
//         leading: InkWell(
//           onTap: () {
//             Get.to(ConvertDigipinScreen());
//           },
//             child: Icon(Icons.arrow_back_ios_new_rounded,color: Colors.white,)),
//         title: const Text("Converted Location",style: TextStyle(color: Colors.white),),
//         backgroundColor: Colors.blue,
//       ),
//       body: Stack(
//         children: [
//           // 🔹 Google Map
//           GoogleMap(
//             initialCameraPosition: cam,
//             markers: {
//               Marker(
//                 markerId: const MarkerId("digipin-marker"),
//                 position: LatLng(lat, lng),
//                 infoWindow: InfoWindow(title: digipin),
//               ),
//             },
//           ),
//
//           // 🔸 Overlay Info Card
//           Positioned(
//             top: 20,
//             left: 20,
//             right: 20,
//             child: Container(
//               padding: const EdgeInsets.all(12),
//               decoration: BoxDecoration(
//                 color: Colors.white.withOpacity(0.9),
//                 borderRadius: BorderRadius.circular(12),
//                 boxShadow: [
//                   BoxShadow(
//                     color: Colors.black12,
//                     blurRadius: 6,
//                     offset: Offset(0, 3),
//                   )
//                 ],
//               ),
//               child: Column(
//                 crossAxisAlignment: CrossAxisAlignment.start,
//                 children: [
//                   Text("📍 $digipin", style: const TextStyle(fontSize: 18, fontWeight: FontWeight.bold)),
//                   const SizedBox(height: 4),
//                   Text(
//                     "Lat: ${lat.toStringAsFixed(5)}, Lng: ${lng.toStringAsFixed(5)}",
//                     style: const TextStyle(fontSize: 14, color: Colors.black87),
//                   ),
//                 ],
//               ),
//             ),
//           ),
//         ],
//       ),
//     );
//   }
// }

import 'package:digipin_app/screens/convert_digipin_screen.dart';
import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:google_maps_flutter/google_maps_flutter.dart';
import 'package:google_mobile_ads/google_mobile_ads.dart';
import '../controllers/ad_controller.dart';

class ConvertedMapScreen extends StatelessWidget {
  final double lat;
  final double lng;
  final String digipin;

  ConvertedMapScreen({
    super.key,
    required this.lat,
    required this.lng,
    required this.digipin,
  });

  final AdController adController = Get.put(AdController());

  @override
  Widget build(BuildContext context) {
    final CameraPosition cam = CameraPosition(
      target: LatLng(lat, lng),
      zoom: 15,
    );

    return Scaffold(
      appBar: AppBar(
        leading: InkWell(
          onTap: () {
          Get.back();
          },
          child: const Icon(Icons.arrow_back_ios_new_rounded, color: Colors.white),
        ),
        title: const Text("Converted Location", style: TextStyle(color: Colors.white)),
        backgroundColor: Colors.blue,
      ),
      body: Stack(
        children: [
          // 🔹 Google Map
          GoogleMap(
            initialCameraPosition: cam,
            markers: {
              Marker(
                markerId: const MarkerId("digipin-marker"),
                position: LatLng(lat, lng),
                infoWindow: InfoWindow(title: digipin),
              ),
            },
          ),

          // 🔸 Overlay Info Card
          Positioned(
            top: 20,
            left: 20,
            right: 20,
            child: Container(
              padding: const EdgeInsets.all(12),
              decoration: BoxDecoration(
                color: Colors.white.withOpacity(0.9),
                borderRadius: BorderRadius.circular(12),
                boxShadow: [
                  BoxShadow(
                    color: Colors.black12,
                    blurRadius: 6,
                    offset: Offset(0, 3),
                  )
                ],
              ),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Text("📍 $digipin", style: const TextStyle(fontSize: 18, fontWeight: FontWeight.bold)),
                  const SizedBox(height: 4),
                  Text(
                    "Lat: ${lat.toStringAsFixed(5)}, Lng: ${lng.toStringAsFixed(5)}",
                    style: const TextStyle(fontSize: 14, color: Colors.black87),
                  ),
                ],
              ),
            ),
          ),
        ],
      ),

      // ✅ Banner Ad at the bottom
      bottomNavigationBar: Obx(() {
        if (adController.isBannerAdLoaded.value && adController.bannerAd != null)
         {
          return SizedBox(
            height: adController.bannerAd!.size.height.toDouble(),
            width: adController.bannerAd!.size.width.toDouble(),
            child: AdWidget(ad: adController.bannerAd!),
          );
        } else {
          return const SizedBox();
        }
      }),
    );
  }
}
