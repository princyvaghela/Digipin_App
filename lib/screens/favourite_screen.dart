import 'package:flutter/material.dart';
import 'package:get/get.dart';
import '../controllers/favourite_controller.dart';
import '../models/favourite_location.dart';

class FavouriteScreen extends StatelessWidget {
  final favCtrl = Get.put(FavouriteController());

  FavouriteScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: const Color(0xFFF2F6FF),

      appBar: AppBar(
        backgroundColor: Colors.blue,
        leading: InkWell(
          onTap: () {
            Get.back();
          },
            child: Icon(Icons.arrow_back_ios_new_rounded,color: Colors.white,)),
        title: const Text("Saved Favourites",style: TextStyle(fontWeight: FontWeight.normal,color: Colors.white),),

      ),
      body: Obx(() {
        if (favCtrl.favourites.isEmpty) {
          return const Center(
            child: Text(
              "No favourites saved yet.",
              style: TextStyle(fontSize: 16),
            ),
          );
        }

        return ListView.builder(
          padding: const EdgeInsets.all(12),
          itemCount: favCtrl.favourites.length,
          itemBuilder: (context, index) {
            final item = favCtrl.favourites[index];

            return Card(
              elevation: 4,
              margin: const EdgeInsets.only(bottom: 12),
              shape: RoundedRectangleBorder(
                borderRadius: BorderRadius.circular(12),
              ),
              child: Padding(
                padding: const EdgeInsets.symmetric(
                    horizontal: 16.0, vertical: 14.0),
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    const Icon(Icons.location_on,
                        color: Colors.red, size: 28),
                    const SizedBox(height: 8),

                    Text(
                      "📍 DIGIPIN: ${item.digipin}",
                      style: const TextStyle(
                        fontSize: 16,
                        fontWeight: FontWeight.bold,
                      ),
                    ),
                    const SizedBox(height: 6),

                    Text("🌐 Latitude: ${item.lat}"),
                    Text("🧭 Longitude: ${item.lng}"),
                    Text("🏘️ Area: ${item.area}"),
                    Text("📮 Pincode: ${item.pincode}"),

                    const SizedBox(height: 10),
                    Align(
                      alignment: Alignment.centerRight,
                      child: IconButton(
                        icon: const Icon(Icons.delete_forever,
                            color: Colors.redAccent),
                        onPressed: () {
                          favCtrl.favourites.removeAt(index);
                          Get.snackbar("Removed", "Location deleted");
                        },
                      ),
                    ),
                  ],
                ),
              ),
            );
          },
        );
      }),
    );
  }
}
