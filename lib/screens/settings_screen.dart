
import 'package:digipin_app/screens/privacy_policy_screen.dart';
import 'package:digipin_app/screens/terms_screen.dart';
import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:get_storage/get_storage.dart';

import 'about_us_screen.dart';

class SettingsController extends GetxController {
  final _box = GetStorage();

  void clearHistory() {
    _box.remove('history');
    Get.snackbar('Success', 'History cleared');
  }

  void switchLanguage(Locale locale) {
    Get.updateLocale(locale);
  }
}

class SettingsScreen extends StatelessWidget {
  SettingsScreen({super.key});
  final SettingsController settingsController = Get.put(SettingsController());

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: const Color(0xFFF2F6FF),
      appBar: AppBar(
        backgroundColor: Colors.blue,
        elevation: 0,

        title: const Text('Settings',
            style: TextStyle(color: Colors.white, fontWeight: FontWeight.normal)),
        leading: IconButton(
          icon: const Icon(Icons.arrow_back_ios_new_rounded, color: Colors.white),
          onPressed: () => Get.back(),
        ),
      ),
      body: ListView(
        padding: const EdgeInsets.symmetric(vertical: 10, horizontal: 16),
        children: [
          const SizedBox(height: 10),

          // LANGUAGE section
          const Text("LANGUAGE",
              style: TextStyle(fontWeight: FontWeight.bold, fontSize: 14)),
          _buildTile(Icons.language, "English",
                  () => settingsController.switchLanguage(const Locale('en', 'US'))),
          _buildTile(Icons.language, "Hindi",
                  () => settingsController.switchLanguage(const Locale('hi', 'IN'))),

          const Divider(height: 32),

          // HISTORY section
          const Text("HISTORY",
              style: TextStyle(fontWeight: FontWeight.bold, fontSize: 14)),
          _buildTile(Icons.history, "Clear Location History",
              settingsController.clearHistory),

          const Divider(height: 32),

          // OTHER settings section
          _buildTile(Icons.person_outline, "Account", () {}),
          _buildTile(Icons.notifications_none, "Notifications", () {}),
          _buildTile(Icons.lock_outline, "Privacy Policy", () => Get.to(() => PrivacyPolicyScreen())),
          _buildTile(Icons.rule_folder_outlined, "Terms & Conditions", () => Get.to(() => TermsScreen())),
          _buildTile(Icons.info_outline, "About Us", () => Get.to(() => AboutUsScreen())),

        ],
      ),
    );
  }

  Widget _buildTile(IconData icon, String title, VoidCallback onTap) {
    return ListTile(
      leading: Icon(icon, color: Colors.black87),
      title: Text(title),
      trailing: const Icon(Icons.chevron_right),
      onTap: onTap,
    );
  }
}
