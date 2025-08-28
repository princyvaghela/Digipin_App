// import 'package:digipin_app/main.dart';
// import 'package:digipin_app/screens/settings_screen.dart';
// import 'package:digipin_app/screens/starting_screen.dart';
// import 'package:flutter/material.dart';
// import 'package:get/get.dart';
// import 'package:get/get_core/src/get_main.dart';
//
// import '../controllers/digipin_controller.dart';
// import '../widgets/digipin_qr_popup.dart';
// import 'convert_digipin_screen.dart';
//
// class DigipinGeneratorScreen extends StatefulWidget {
//   const DigipinGeneratorScreen({super.key});
//
//   @override
//   State<DigipinGeneratorScreen> createState() => _DigipinGeneratorScreenState();
// }
//
// class _DigipinGeneratorScreenState extends State<DigipinGeneratorScreen> {
//   final DigipinController controller = Get.put(DigipinController());
//   final TextEditingController latController = TextEditingController();
//   final TextEditingController lngController = TextEditingController();
//   bool isGenerateSelected = true;
//
//   @override
//   Widget build(BuildContext context) {
//     return WillPopScope(
//       onWillPop: () async {
//         Get.offAll(() => const StartingScreen()); // ✅ go to starting screen on back
//         return false;
//       },
//       child: Scaffold(
//         backgroundColor: const Color(0xFFF4F6FA),
//         body: SafeArea(
//           child: ListView(
//             children: [
//               Container(
//                 decoration: const BoxDecoration(
//                   color: Colors.blue,
//                   borderRadius: BorderRadius.vertical(bottom: Radius.circular(20)),
//                 ),
//                 padding: const EdgeInsets.symmetric(vertical: 20, horizontal: 20),
//                 child: Column(
//                   crossAxisAlignment: CrossAxisAlignment.start,
//                   children: [
//                     // Top Row
//                     Row(
//                       children: [
//                         const Icon(Icons.location_pin, color: Colors.white),
//                         const SizedBox(width: 10),
//                         const Text("Digipin Logder",
//                             style: TextStyle(
//                                 color: Colors.white,
//                                 fontSize: 18,
//                                 fontWeight: FontWeight.bold)),
//                         const Spacer(),
//                         InkWell(
//                           onTap: () {
//                             Get.to( SettingsScreen());
//                           },
//                             child: const Icon(Icons.settings, color: Colors.white)),
//                       ],
//                     ),
//                     const SizedBox(height: 10),
//                     const Text("Smart Location Coding",
//                         style: TextStyle(color: Colors.white70, fontSize: 14)),
//                     const SizedBox(height: 20),
//
//                     // Tabs
//                     Container(
//                       padding: const EdgeInsets.all(4),
//                       decoration: BoxDecoration(
//                         color: Colors.white,
//                         borderRadius: BorderRadius.circular(30),
//                       ),
//                       child: Row(
//                         children: [
//                           // Generate Tab
//                           Expanded(
//                             child: TextButton(
//                               onPressed: () {
//                                 setState(() {
//                                   isGenerateSelected = true;
//                                 });
//                               },
//                               style: TextButton.styleFrom(
//                                 backgroundColor:
//                                 isGenerateSelected ? Colors.blue : Colors.white,
//                                 foregroundColor:
//                                 isGenerateSelected ? Colors.white : Colors.black,
//                                 shape: RoundedRectangleBorder(
//                                   borderRadius: BorderRadius.circular(30),
//                                 ),
//                               ),
//                               child: const Text("Generate"),
//                             ),
//                           ),
//                           Expanded(
//                             child: TextButton(
//                               onPressed: () {
//                                 if (Get.currentRoute != '/convert') {
//                                   Get.to(() => const ConvertDigipinScreen());
//                                 }
//                               },
//                               style: TextButton.styleFrom(
//                                 backgroundColor: Colors.white,
//                                 foregroundColor: Colors.black,
//                                 shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(30)),
//                               ),
//                               child: const Text("Convert"),
//                             ),
//                           )
//                         ],
//                       ),
//                     ),
//                   ],
//                 ),
//               ),
//               const SizedBox(height: 20),
//               if (isGenerateSelected) ...[
//                 Container(
//                   padding: const EdgeInsets.all(20),
//                   decoration: BoxDecoration(
//                     color: Colors.white,
//                     borderRadius: BorderRadius.circular(12),
//                   ),
//                   child: Column(
//                     children: [
//                       const Icon(Icons.my_location, size: 50, color: Colors.blue),
//                       const SizedBox(height: 10),
//                       const Text("Get Your Current Location",
//                           style:
//                           TextStyle(fontSize: 16, fontWeight: FontWeight.bold)),
//                       const SizedBox(height: 5),
//                       const Text(
//                         "Generate a unique Digipin code for your exact location using GPS",
//                         textAlign: TextAlign.center,
//                       ),
//                       const SizedBox(height: 15),
//                       ElevatedButton.icon(
//                         onPressed: controller.getCurrentLocation,
//                         icon: const Icon(Icons.gps_fixed),
//                         label: InkWell(
//                           onTap: () {
//                             Get.to(HomeNavigation());
//                           },
//                             child: const Text("Find My Location")),
//                         style: ElevatedButton.styleFrom(
//                           backgroundColor: Colors.blue,
//                           shape: RoundedRectangleBorder(
//                             borderRadius: BorderRadius.circular(8),
//                           ),
//                         ),
//                       ),
//                     ],
//                   ),
//                 ),
//                 const SizedBox(height: 20),
//                 Container(
//                   padding: const EdgeInsets.all(20),
//                   decoration: BoxDecoration(
//                     color: Colors.white,
//                     borderRadius: BorderRadius.circular(12),
//                   ),
//                   child: Column(
//                     crossAxisAlignment: CrossAxisAlignment.start,
//                     children: [
//                       const Row(
//                         children: [
//                           Icon(Icons.edit_location_alt, color: Colors.red),
//                           SizedBox(width: 5),
//                           Text("Enter Coordinates Manually",
//                               style: TextStyle(fontWeight: FontWeight.bold)),
//                         ],
//                       ),
//                       const SizedBox(height: 10),
//                       Row(
//                         children: [
//                           Expanded(
//                             child: TextField(
//                               controller: latController,
//                               keyboardType: TextInputType.number,
//                               decoration: const InputDecoration(
//                                 labelText: "Latitude",
//                                 hintText: "e.g. 19.0760",
//                               ),
//                             ),
//                           ),
//                           const SizedBox(width: 10),
//                           Expanded(
//                             child: TextField(
//                               controller: lngController,
//                               keyboardType: TextInputType.number,
//                               decoration: const InputDecoration(
//                                 labelText: "Longitude",
//                                 hintText: "e.g. 72.8777",
//                               ),
//                             ),
//                           ),
//                         ],
//                       ),
//                       const SizedBox(height: 10),
//                       ElevatedButton.icon(
//                         onPressed: () {
//                           final double? lat =
//                           double.tryParse(latController.text);
//                           final double? lng =
//                           double.tryParse(lngController.text);
//                           if (lat != null && lng != null) {
//                             controller.generateDigipin(lat, lng);
//                             showDialog(
//                               context: context,
//                               builder: (_) => DigipinQrPopup(
//                                 digipin: controller.digipin.value,
//                                 lat: lat,
//                                 lng: lng,
//                               ),
//                             );
//                           } else {
//                             Get.snackbar("Invalid", "Enter valid coordinates");
//                           }
//                         },
//                         icon: const Icon(Icons.qr_code),
//                         label: const Text("Generate Digipin"),
//                         style: ElevatedButton.styleFrom(
//                           backgroundColor: Colors.blue.shade100,
//                           foregroundColor: Colors.blue.shade900,
//                           shape: RoundedRectangleBorder(
//                             borderRadius: BorderRadius.circular(8),
//                           ),
//                         ),
//                       ),
//                     ],
//                   ),
//                 ),
//               ],
//             ],
//           ),
//         ),
//       ),
//     );
//   }
// }

import 'dart:io';

import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:google_mobile_ads/google_mobile_ads.dart';
import '../controllers/ad_controller.dart';
import '../controllers/digipin_controller.dart';
import '../controllers/tabcontroller.dart';
import '../screens/convert_digipin_screen.dart';
import '../widgets/common_top_bar.dart';
import '../screens/starting_screen.dart';
import '../widgets/digipin_qr_popup.dart';
import '../main.dart';

class DigipinGeneratorScreen extends StatefulWidget {
  const DigipinGeneratorScreen({super.key});

  @override
  State<DigipinGeneratorScreen> createState() => _DigipinGeneratorScreenState();
}

class _DigipinGeneratorScreenState extends State<DigipinGeneratorScreen> {
  final DigipinController controller = Get.put(DigipinController());
  final TabControllerX tabController = Get.put(TabControllerX());
  final TextEditingController latController = TextEditingController();
  final TextEditingController lngController = TextEditingController();
  final adController = Get.put(AdController()); // ADD THIS


  @override
  void initState() {
    super.initState();
    final adController = Get.put(AdController(), permanent: true);
    adController.loadInterstitialAd();  // ✅ for Convert screen/tab
    adController.loadNativeAd();// ✅ Load once
    Get.put(AdController()).loadNativeAd(); // ✅ Ensure it's called

  }


  @override
  void dispose() {
    latController.dispose();
    lngController.dispose();

    if (adController.nativeAd != null) {
      adController.nativeAd!.dispose();
      adController.isNativeAdLoaded.value = false;
    }
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return WillPopScope(
      onWillPop: () async {
        Get.offAll(() => const StartingScreen());
        return false;
      },
      // onWillPop: () async {
      //   exit(0); // ✅ Exit the app completely
      // },
      child: Scaffold(
        backgroundColor: const Color(0xFFF4F6FA),
        body: SafeArea(
          child: Column(
            children: [
              // 🔹 Top bar
              CommonTopBar(),
              // 🔹 Body content
              Expanded(
                child: Obx(() {
                  if (tabController.selectedTab.value == 0) {
                    // ✅ Generate Tab UI
                    return ListView(
                      padding: const EdgeInsets.all(20),
                      children: [
                        _buildCurrentLocationCard(),
                        const SizedBox(height: 20),

                        // ✅ Native Ad Widget
                        Obx(() {
                          if (adController.isNativeAdLoaded.value && adController.nativeAd != null) {
                            return Container(
                              height: 330,
                              margin: const EdgeInsets.symmetric(vertical: 10),
                              decoration: BoxDecoration(
                                borderRadius: BorderRadius.circular(12),
                                color: Colors.white,
                                boxShadow: [
                                  BoxShadow(
                                    color: Colors.black.withOpacity(0.05),
                                    blurRadius: 5,
                                  )
                                ],
                              ),
                              child: AdWidget(ad: adController.nativeAd!),
                            );
                          } else {
                            return const SizedBox.shrink();
                          }
                        }),


                        _buildManualInputCard(),
                      ],
                    );
                  } else {
                    // ✅ Convert Tab UI
                    return const ConvertDigipinScreen();
                  }
                }),
              ),
            ],
          ),
        ),
      ),
    );
  }

  Widget _buildCurrentLocationCard() {
    return Container(
      padding: const EdgeInsets.all(20),
      decoration: BoxDecoration(
        color: Colors.white,
        borderRadius: BorderRadius.circular(12),
      ),
      child: Column(
        children: [
          const Icon(Icons.my_location, size: 50, color: Colors.blue),
          const SizedBox(height: 10),
          const Text("Get Your Current Location",
              style: TextStyle(fontSize: 16, fontWeight: FontWeight.bold)),
          const SizedBox(height: 5),
          const Text(
            "Generate a unique Digipin code for your exact location using GPS",
            textAlign: TextAlign.center,
          ),
          const SizedBox(height: 15),
          ElevatedButton.icon(
            onPressed: controller.getCurrentLocation,
            icon: const Icon(Icons.gps_fixed),
            label: InkWell(
              onTap: () => Get.to(HomeNavigation()),
              child: const Text("Find My Location"),
            ),
            style: ElevatedButton.styleFrom(
              backgroundColor: Colors.blue,
              shape: RoundedRectangleBorder(
                borderRadius: BorderRadius.circular(8),
              ),
            ),
          ),
        ],
      ),
    );
  }


  Widget _buildManualInputCard() {
    return Container(
      padding: const EdgeInsets.all(20),
      decoration: BoxDecoration(
        color: Colors.white,
        borderRadius: BorderRadius.circular(12),
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          const Row(
            children: [
              Icon(Icons.edit_location_alt, color: Colors.red),
              SizedBox(width: 5),
              Text("Enter Coordinates Manually",
                  style: TextStyle(fontWeight: FontWeight.bold)),
            ],
          ),
          const SizedBox(height: 10),
          Row(
            children: [
              Expanded(
                child: TextField(
                  controller: latController,
                  keyboardType: TextInputType.number,
                  decoration: const InputDecoration(
                    labelText: "Latitude",
                    hintText: "e.g. 19.0760",
                  ),
                ),
              ),
              const SizedBox(width: 10),
              Expanded(
                child: TextField(
                  controller: lngController,
                  keyboardType: TextInputType.number,
                  decoration: const InputDecoration(
                    labelText: "Longitude",
                    hintText: "e.g. 72.8777",
                  ),
                ),
              ),
            ],
          ),
          const SizedBox(height: 10),
          ElevatedButton.icon(
            onPressed: () {
              final double? lat = double.tryParse(latController.text);
              final double? lng = double.tryParse(lngController.text);

              if (lat != null && lng != null) {
                // Show Interstitial Ad first, then show Digipin
                adController.handleGenerateClick(()async  {
                  controller.generateDigipin(lat, lng);
                  showDialog(
                    context: context,
                    builder: (_) => DigipinQrPopup(
                      digipin: controller.digipin.value,
                      lat: lat,
                      lng: lng,
                    ),
                  );
                });
              } else {
                Get.snackbar("Invalid", "Enter valid coordinates");
              }
            },
            // onPressed: () {
            //   final lat = double.tryParse(latController.text);
            //   final lng = double.tryParse(lngController.text);
            //   if (lat != null && lng != null) {
            //     controller.generateDigipin(lat, lng);
            //     showDialog(
            //       context: context,
            //       builder: (_) => DigipinQrPopup(
            //         digipin: controller.digipin.value,
            //         lat: lat,
            //         lng: lng,
            //       ),
            //     );
            //   } else {
            //     Get.snackbar("Invalid", "Enter valid coordinates");
            //   }
            // },
            icon: const Icon(Icons.qr_code),
            label: const Text("Generate Digipin"),
            style: ElevatedButton.styleFrom(
              backgroundColor: Colors.blue.shade100,
              foregroundColor: Colors.blue.shade900,
              shape: RoundedRectangleBorder(
                borderRadius: BorderRadius.circular(8),
              ),
            ),
          ),
        ],
      ),
    );
  }
}
