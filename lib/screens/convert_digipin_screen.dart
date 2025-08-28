
import 'package:digipin_app/screens/settings_screen.dart';
import 'package:flutter/material.dart';
import 'package:get/get.dart';
import '../controllers/ad_controller.dart';
import '../controllers/convert_controller.dart';
import '../widgets/notification_service.dart';
import 'converted_map_screen.dart';
import 'digipin_generator_screen.dart';
import '../widgets/common_top_bar.dart'; // ✅ Import your reusable top bar

class ConvertDigipinScreen extends StatefulWidget {
  const ConvertDigipinScreen({Key? key}) : super(key: key);

  @override

  State<ConvertDigipinScreen> createState() => _ConvertDigipinScreenState();
}

class _ConvertDigipinScreenState extends State<ConvertDigipinScreen> {
  final controller = Get.put(ConvertController());

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: const Color(0xFFF2F6FF),
      body: SafeArea(
        child: Column(
          children: [
            // ✅ Replace old header with CommonTopBar
            // CommonTopBar(),

            const SizedBox(height: 20),

            // 🔽 Main Card
            Expanded(
              child: SingleChildScrollView(
                padding: const EdgeInsets.all(20),
                child: Container(
                  decoration: BoxDecoration(
                    color: Colors.white,
                    borderRadius: BorderRadius.circular(12),
                    boxShadow: [
                      BoxShadow(
                        color: Colors.grey.shade200,
                        blurRadius: 10,
                        offset: const Offset(0, 4),
                      ),
                    ],
                  ),
                  padding: const EdgeInsets.all(20),
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      const Text(
                        "📍 Digipin to Coordinates",
                        style: TextStyle(fontWeight: FontWeight.bold, fontSize: 16),
                      ),
                      const SizedBox(height: 8),
                      const Text(
                        "Enter a Digipin code to get its location coordinates",
                        style: TextStyle(color: Colors.grey),
                      ),
                      const SizedBox(height: 20),
                      TextField(
                        onChanged: (val) =>
                        controller.digipin.value = val.trim().toUpperCase(),
                        decoration: const InputDecoration(
                          labelText: "Digipin Code",
                          hintText: "e.g., 3LK-5T9-KKM8",
                          border: OutlineInputBorder(),
                        ),
                      ),
                      const SizedBox(height: 8),
                      const Text(
                        "Format: XXX-XXX-XXXX (Letters: A-Z except I,O,S,U | Numbers: 2-9)",
                        style: TextStyle(fontSize: 12, color: Colors.grey),
                      ),
                      const SizedBox(height: 20),
                      SizedBox(
                        width: double.infinity,
                        child: ElevatedButton(
                          style: ElevatedButton.styleFrom(
                            backgroundColor: Colors.blue,
                            padding: const EdgeInsets.symmetric(vertical: 14),
                          ),
                          // onPressed: () async {
                          //   if (controller.digipin.value.isEmpty) {
                          //     Get.snackbar(
                          //       "Missing Digipin ❗",
                          //       "Please enter a Digipin code to continue.",
                          //       snackPosition: SnackPosition.TOP,
                          //       backgroundColor: Colors.red.shade600,
                          //       colorText: Colors.white,
                          //       margin: const EdgeInsets.all(12),
                          //       borderRadius: 8,
                          //       icon: const Icon(Icons.warning_amber_rounded,
                          //           color: Colors.white),
                          //     );
                          //     return;
                          //   }
                          //
                          //   final result =
                          //   await controller.findLocationFromDigipin();
                          //   if (result != null) {
                          //     Get.to(() => ConvertedMapScreen(
                          //
                          //       lat: result['lat']!,
                          //       lng: result['lng']!,
                          //       digipin: controller.digipin.value,
                          //     ));
                          //   } else {
                          //     Get.snackbar(
                          //       "Invalid Digipin ❌",
                          //       "Please check the format and try again.",
                          //       snackPosition: SnackPosition.TOP,
                          //       backgroundColor: Colors.red.shade600,
                          //       colorText: Colors.white,
                          //       margin: const EdgeInsets.all(12),
                          //       borderRadius: 8,
                          //       icon: const Icon(Icons.error_outline,
                          //           color: Colors.white),
                          //     );
                          //   }
                          // },
                          onPressed: () {
                            if (controller.digipin.value.isEmpty) {
                              Get.snackbar(
                                "Missing Digipin ❗",
                                "Please enter a Digipin code to continue.",
                                snackPosition: SnackPosition.TOP,
                                backgroundColor: Colors.red.shade600,
                                colorText: Colors.white,
                                margin: const EdgeInsets.all(12),
                                borderRadius: 8,
                                icon: const Icon(Icons.warning_amber_rounded, color: Colors.white),
                              );
                              return;
                            }

                            // ✅ Show Interstitial Ad before continuing
                            Get.find<AdController>().handleConvertClick(() async {
                              final result = await controller.findLocationFromDigipin();
                              if (result != null) {
                                // ✅ Show Local Notification
                                NotificationService.showNotification(
                                  title: "📍 Digipin Found",
                                  body: "Coordinates found for ${controller.digipin.value}",
                                );

                                // ✅ Navigate to converted map screen
                                Get.to(() => ConvertedMapScreen(
                                  lat: result['lat']!,
                                  lng: result['lng']!,
                                  digipin: controller.digipin.value,
                                ));
                              } else {
                                Get.snackbar(
                                  "Invalid Digipin ❌",
                                  "Please check the format and try again.",
                                  snackPosition: SnackPosition.TOP,
                                  backgroundColor: Colors.red.shade600,
                                  colorText: Colors.white,
                                  margin: const EdgeInsets.all(12),
                                  borderRadius: 8,
                                  icon: const Icon(Icons.error_outline, color: Colors.white),
                                );
                              }
                            });
                          },


                          child: const Text("Find Location"),
                        ),
                      ),
                      const SizedBox(height: 10),
                      Obx(() => Text(
                        controller.locationText.value,
                        style: const TextStyle(fontSize: 14),
                      )),
                    ],
                  ),
                ),
              ),
            ),
          ],
        ),
      ),
    );
  }
}
