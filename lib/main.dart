import 'package:digipin_app/screens/digipin_generator_screen.dart';
import 'package:digipin_app/screens/favourite_screen.dart';
import 'package:digipin_app/screens/map_screen.dart';
import 'package:digipin_app/screens/settings_screen.dart';
import 'package:digipin_app/screens/splash/splash1.dart';
import 'package:digipin_app/controllers/favourite_controller.dart';
import 'package:digipin_app/screens/splash/splash2.dart';
import 'package:digipin_app/screens/splash/splash3.dart';
import 'package:digipin_app/screens/starting_screen.dart';
import 'package:digipin_app/widgets/notification_service.dart';
import 'package:firebase_core/firebase_core.dart';
import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:get_storage/get_storage.dart';
import 'package:google_mobile_ads/google_mobile_ads.dart';
import 'controllers/ad_controller.dart';

void main() async {
  WidgetsFlutterBinding.ensureInitialized();
  await Firebase.initializeApp();
  await GetStorage.init();
  await NotificationService.init(); // ✅ Initialize notification logic
   MobileAds.instance.initialize();
  Get.put(FavouriteController());
  Get.put(AdController(), permanent: true); // permanent keeps it alive across screens
// Init globally


  runApp(const MyApp()); // ✅ Removed DevicePreview
}

class MyApp extends StatelessWidget {
  const MyApp({super.key});


  @override
  Widget build(BuildContext context) {
    return GetMaterialApp(
      debugShowCheckedModeBanner: false,
      title: 'DIGIPIN',
      initialRoute: '/starting',
      getPages: [
        GetPage(name: '/starting', page: () => const StartingScreen()),
        GetPage(name: '/splash1', page: () => const SplashScreen1()),
        GetPage(name: '/splash2', page: () => const SplashScreen2()),
        GetPage(name: '/splash3', page: () => const SplashScreen3()),
        GetPage(name: '/digipin', page: () => DigipinGeneratorScreen()), // ✅ NEW
        GetPage(name: '/home', page: () => const HomeNavigation()),
      ],
    );
  }
}

// // ✅ Bottom Navigation Wrapper
// class HomeNavigation extends StatefulWidget {
//   const HomeNavigation({super.key});
//
//   @override
//   State<HomeNavigation> createState() => _HomeNavigationState();
// }
//
// class _HomeNavigationState extends State<HomeNavigation> {
//   int _currentIndex = 0;
//
//   final List<Widget> _screens = [
//     const MapScreen(),
//     FavouriteScreen(),
//     SettingsScreen(),
//   ];
//
//   @override
//   Widget build(BuildContext context) {
//     return Scaffold(
//       body: _screens[_currentIndex],
//       bottomNavigationBar: BottomNavigationBar(
//         currentIndex: _currentIndex,
//         selectedItemColor: Colors.blue,
//         unselectedItemColor: Colors.grey,
//         onTap: (index) {
//           setState(() => _currentIndex = index);
//         },
//         items: const [
//           BottomNavigationBarItem(icon: Icon(Icons.map), label: 'Map'),
//           BottomNavigationBarItem(icon: Icon(Icons.favorite), label: 'Favourites'),
//           BottomNavigationBarItem(icon: Icon(Icons.settings), label: 'Settings'),
//         ],
//       ),
//     );
//   }
// }

class HomeNavigation extends StatefulWidget {
  const HomeNavigation({super.key});

  @override
  State<HomeNavigation> createState() => _HomeNavigationState();
}

class _HomeNavigationState extends State<HomeNavigation> {
  int _currentIndex = 0;
  final AdController adController = Get.put(AdController());

  final List<Widget> _screens = [
    const MapScreen(),
    FavouriteScreen(),
    SettingsScreen(),
  ];

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: _screens[_currentIndex],
      bottomNavigationBar: Column(
        mainAxisSize: MainAxisSize.min,
        children: [
          Obx(() {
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
          BottomNavigationBar(
            currentIndex: _currentIndex,
            selectedItemColor: Colors.blue,
            unselectedItemColor: Colors.grey,
            onTap: (index) {
              setState(() => _currentIndex = index);
            },
            items: const [
              BottomNavigationBarItem(icon: Icon(Icons.map), label: 'Map'),
              BottomNavigationBarItem(icon: Icon(Icons.favorite), label: 'Favourites'),
              BottomNavigationBarItem(icon: Icon(Icons.settings), label: 'Settings'),
            ],
          ),
        ],
      ),
    );
  }
}
