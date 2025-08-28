import 'package:digipin_app/screens/splash/splash1.dart';
import 'package:digipin_app/screens/splash/splash3.dart';
import 'package:flutter/material.dart';
import 'package:get/get.dart';

class SplashScreen2 extends StatelessWidget {
  const SplashScreen2({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Colors.white,

      body: GestureDetector(
        onHorizontalDragUpdate: (details) {
          if (details.primaryDelta! < -6) {
            Navigator.pushReplacement(
              context,
              PageRouteBuilder(
                pageBuilder: (_, __, ___) => const SplashScreen3(),
                transitionsBuilder: (_, a, __, c) => SlideTransition(
                  position: Tween<Offset>(
                    begin: const Offset(1, 0),
                    end: Offset.zero,
                  ).animate(CurvedAnimation(
                    parent: a,
                    curve: Curves.easeOutQuart,
                  )),
                  child: c,
                ),
                transitionDuration: const Duration(milliseconds: 300),
              ),
            );
          }
        },
        child: Center(
          child: Padding(
            padding: const EdgeInsets.all(20.0),
            child: Column(
              mainAxisAlignment: MainAxisAlignment.center,
              children: [
                // Image or fallback icon
                Image.asset(
                  'assets/map_illustration.jpg',
                  width: 250,
                  errorBuilder: (context, error, stackTrace) =>
                  const Icon(Icons.map, size: 100),
                ),
                const SizedBox(height: 40),
                const Text(
                  'Interactive Map',
                  style: TextStyle(
                    fontSize: 24,
                    fontWeight: FontWeight.bold,
                  ),
                ),
                const SizedBox(height: 15),
                const Padding(
                  padding: EdgeInsets.symmetric(horizontal: 20),
                  child: Text(
                    'Long press anywhere on the map to discover DIGIPIN locations and details',
                    textAlign: TextAlign.center,
                    style: TextStyle(
                      fontSize: 16,
                      color: Colors.black54,
                    ),
                  ),
                ),
                const SizedBox(height: 30),
                Row(
                  mainAxisAlignment: MainAxisAlignment.center,
                  children: [
                    dot(false),
                    dot(true),
                    dot(false),
                  ],
                ),
                const SizedBox(height: 25),
                ElevatedButton(
                  style: ElevatedButton.styleFrom(
                    backgroundColor: Colors.blue[700],
                    padding: const EdgeInsets.symmetric(
                      horizontal: 40,
                      vertical: 15,
                    ),
                    shape: RoundedRectangleBorder(
                      borderRadius: BorderRadius.circular(30),
                    ),
                  ),
                  onPressed: () {
                  Get.to(SplashScreen3());
                  },
                  child: const Text(
                    'Continue',
                    style: TextStyle(
                      fontSize: 18,
                      color: Colors.white,
                    ),
                  ),
                ),
              ],
            ),
          ),
        ),
      ),
    );
  }
  Widget dot(bool isActive) {
    return Container(
      width: 12,
      height: 12,
      margin: const EdgeInsets.symmetric(horizontal: 4),
      decoration: BoxDecoration(
        color: isActive ? Colors.blue[700] : Colors.blue[300],
        shape: BoxShape.circle,
      ),
    );
  }
}
