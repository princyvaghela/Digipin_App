// // common_top_bar.dart
// import 'package:flutter/material.dart';
// import 'package:get/get.dart';
// import '../controllers/tabcontroller.dart';
// import '../screens/settings_screen.dart';
//
// class CommonTopBar extends StatelessWidget {
//   final TabControllerX tabController = Get.find<TabControllerX>();
//
//   @override
//   Widget build(BuildContext context) {
//     return Container(
//       decoration: const BoxDecoration(
//         color: Colors.blue,
//         borderRadius: BorderRadius.vertical(bottom: Radius.circular(20)),
//       ),
//       padding: const EdgeInsets.symmetric(vertical: 20, horizontal: 20),
//       child: Column(
//         crossAxisAlignment: CrossAxisAlignment.start,
//         children: [
//           // Top Row
//           Row(
//             children: [
//               const Icon(Icons.location_pin, color: Colors.white),
//               const SizedBox(width: 10),
//               const Text(
//                 "Digipin Logder",
//                 style: TextStyle(color: Colors.white, fontSize: 18, fontWeight: FontWeight.bold),
//               ),
//               const Spacer(),
//               InkWell(
//                 onTap: () => Get.to(SettingsScreen()),
//                 child: const Icon(Icons.settings, color: Colors.white),
//               ),
//             ],
//           ),
//           const SizedBox(height: 10),
//           const Text(
//             "Smart Location Coding",
//             style: TextStyle(color: Colors.white70, fontSize: 14),
//           ),
//           const SizedBox(height: 20),
//
//           // Tab Switch
//           Container(
//             padding: const EdgeInsets.all(4),
//             decoration: BoxDecoration(
//               color: Colors.white,
//               borderRadius: BorderRadius.circular(30),
//             ),
//             child: Obx(() {
//               final selectedTab = tabController.selectedTab.value;
//               return Row(
//                 children: [
//                   Expanded(
//                     child: TextButton(
//                       onPressed: () => tabController.changeTab(0),
//                         _showInterstitialAd();  // Generate
//
//                       style: TextButton.styleFrom(
//                         backgroundColor: selectedTab == 0 ? Colors.blue : Colors.white,
//                         foregroundColor: selectedTab == 0 ? Colors.white : Colors.black,
//                         shape: RoundedRectangleBorder(
//                           borderRadius: BorderRadius.circular(30),
//                         ),
//                       ),
//                       child: const Text("Generate"),
//                     ),
//                   ),
//                   Expanded(
//                     child: TextButton(
//                       onPressed: () => tabController.changeTab(1), // Convert
//                       style: TextButton.styleFrom(
//                         backgroundColor: selectedTab == 1 ? Colors.blue : Colors.white,
//                         foregroundColor: selectedTab == 1 ? Colors.white : Colors.black,
//                         shape: RoundedRectangleBorder(
//                           borderRadius: BorderRadius.circular(30),
//                         ),
//                       ),
//                       child: const Text("Convert"),
//                     ),
//                   ),
//                 ],
//               );
//             }),
//           ),
//         ],
//       ),
//     );
//   }
// }
import 'package:flutter/material.dart';
import 'package:get/get.dart';
import '../controllers/tabcontroller.dart';
import '../controllers/ad_controller.dart';
import '../screens/settings_screen.dart';

class CommonTopBar extends StatelessWidget {
  final TabControllerX tabController = Get.find<TabControllerX>();
  final AdController adController = Get.put(AdController());

  @override
  Widget build(BuildContext context) {
    return Container(
      decoration: const BoxDecoration(
        color: Colors.blue,
        borderRadius: BorderRadius.vertical(bottom: Radius.circular(20)),
      ),
      padding: const EdgeInsets.symmetric(vertical: 20, horizontal: 20),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          // Top Row
          Row(
            children: [
              const Icon(Icons.location_pin, color: Colors.white),
              const SizedBox(width: 10),
              const Text(
                "Digipin Logder",
                style: TextStyle(color: Colors.white, fontSize: 18, fontWeight: FontWeight.bold),
              ),
              const Spacer(),
              InkWell(
                onTap: () => Get.to(SettingsScreen()),
                child: const Icon(Icons.settings, color: Colors.white),
              ),
            ],
          ),
          const SizedBox(height: 10),
          const Text(
            "Smart Location Coding",
            style: TextStyle(color: Colors.white70, fontSize: 14),
          ),
          const SizedBox(height: 20),

          // Tab Switch
          Container(
            padding: const EdgeInsets.all(4),
            decoration: BoxDecoration(
              color: Colors.white,
              borderRadius: BorderRadius.circular(30),
            ),
            child: Obx(() {
              final selectedTab = tabController.selectedTab.value;
              return Row(
                children: [
                  // 🔹 Generate Button
                  Expanded(
                    child: TextButton(
                      onPressed: () {
                        Get.find<AdController>().handleGenerateClick(()async  {
                          tabController.changeTab(0);
                        });
                      },
                      style: TextButton.styleFrom(
                        backgroundColor: selectedTab == 0 ? Colors.blue : Colors.white,
                        foregroundColor: selectedTab == 0 ? Colors.white : Colors.black,
                        shape: RoundedRectangleBorder(
                          borderRadius: BorderRadius.circular(30),
                        ),
                      ),
                      child: const Text("Generate"),
                    ),
                  ),

                  // 🔹 Convert Button
                  Expanded(
                    child: TextButton(
                      onPressed: () {
                        adController.handleConvertClick(() async {
                          tabController.changeTab(1);
                        });
                      },
                      style: TextButton.styleFrom(
                        backgroundColor: selectedTab == 1 ? Colors.blue : Colors.white,
                        foregroundColor: selectedTab == 1 ? Colors.white : Colors.black,
                        shape: RoundedRectangleBorder(
                          borderRadius: BorderRadius.circular(30),
                        ),
                      ),
                      child: const Text("Convert"),
                    ),
                  ),
                ],
              );
            }),
          ),
        ],
      ),
    );
  }
}
