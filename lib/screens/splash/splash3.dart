// import 'package:digipin_app/screens/splash/splash2.dart';
// import 'package:flutter/material.dart';
// import 'package:get/get.dart';
//
// import '../../main.dart';
// import '../digipin_generator_screen.dart';
// import '../map_screen.dart';
//
// class SplashScreen3 extends StatelessWidget {
//   const SplashScreen3({super.key});
//
//   @override
//   Widget build(BuildContext context) {
//
//
//     return Scaffold(
//       backgroundColor: Colors.white,
//       body: Center(
//         child: Padding(
//           padding: const EdgeInsets.all(20.0),
//           child: Column(
//             mainAxisAlignment: MainAxisAlignment.center,
//             children: [
//               // Feature illustration
//               Image.asset(
//                 'assets/favorites_illustration.jpg',
//                 width: 250,
//               ),
//               const SizedBox(height: 40),
//               const Text(
//                 'Save & Share',
//                 style: TextStyle(
//                   fontSize: 24,
//                   fontWeight: FontWeight.bold,
//                 ),
//               ),
//               const SizedBox(height: 15),
//               const Text(
//                 'Save your favorite locations and share them with others easily',
//                 textAlign: TextAlign.center,
//                 style: TextStyle(
//                   fontSize: 16,
//                   color: Colors.black54,
//                 ),
//               ),
//
//               const SizedBox(height: 40),
//
//               // Dots just above the button
//               Row(
//                 mainAxisAlignment: MainAxisAlignment.center,
//                 children: [
//                   _buildDot(Colors.blue[300]!),
//                   _buildDot(Colors.blue[300]!),
//                   _buildDot(Colors.blue[700]!),
//                 ],
//               ),
//
//               const SizedBox(height: 30),
//
//               // Button
//               ElevatedButton(
//                 style: ElevatedButton.styleFrom(
//                   backgroundColor: Colors.blue[700],
//                   padding: const EdgeInsets.symmetric(
//                     horizontal: 40,
//                     vertical: 15,
//                   ),
//                   shape: RoundedRectangleBorder(
//                     borderRadius: BorderRadius.circular(30),
//                   ),
//                 ),
//                 onPressed: () {
//                   Get.to(DigipinGeneratorScreen());
//                 },
//                 child: const Text(
//                   'Get Started',
//                   style: TextStyle(
//                     fontSize: 18,
//                     color: Colors.white,
//                   ),
//                 ),
//               ),
//             ],
//           ),
//         ),
//       ),
//     );
//   }
//
//   Widget _buildDot(Color color) {
//     return Container(
//       width: 12,
//       height: 12,
//       margin: const EdgeInsets.symmetric(horizontal: 4),
//       decoration: BoxDecoration(
//         color: color,
//         shape: BoxShape.circle,
//       ),
//     );
//   }
// }

import 'package:digipin_app/screens/digipin_generator_screen.dart';
import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:flutter_local_notifications/flutter_local_notifications.dart';

import '../../main.dart';
import '../../widgets/notification_service.dart'; // Make sure flutterLocalNotificationsPlugin is accessible

class SplashScreen3 extends StatelessWidget {
  const SplashScreen3({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Colors.white,
      body: Center(
        child: Padding(
          padding: const EdgeInsets.all(20.0),
          child: Column(
            mainAxisAlignment: MainAxisAlignment.center,
            children: [
              Image.asset(
                'assets/favorites_illustration.jpg',
                width: 250,
              ),
              const SizedBox(height: 40),
              const Text(
                'Save & Share',
                style: TextStyle(
                  fontSize: 24,
                  fontWeight: FontWeight.bold,
                ),
              ),
              const SizedBox(height: 15),
              const Text(
                'Save your favorite locations and share them with others easily',
                textAlign: TextAlign.center,
                style: TextStyle(
                  fontSize: 16,
                  color: Colors.black54,
                ),
              ),
              const SizedBox(height: 40),
              Row(
                mainAxisAlignment: MainAxisAlignment.center,
                children: [
                  _buildDot(Colors.blue[300]!),
                  _buildDot(Colors.blue[300]!),
                  _buildDot(Colors.blue[700]!),
                ],
              ),
              const SizedBox(height: 30),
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
                  // Show local notification
                  _showLocalNotification();
                  // Navigate to next screen
                  Get.to(DigipinGeneratorScreen());
                },
                child: const Text(
                  'Get Started',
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
    );
  }

  Widget _buildDot(Color color) {
    return Container(
      width: 12,
      height: 12,
      margin: const EdgeInsets.symmetric(horizontal: 4),
      decoration: BoxDecoration(
        color: color,
        shape: BoxShape.circle,
      ),
    );
  }

  void _showLocalNotification() {
    NotificationService.showNotification(
      title: "🎉 Welcome to DIGIPIN",
      body: "Let’s start generating your first DigiPIN!",
    );
  }
}
