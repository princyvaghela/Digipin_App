import 'dart:ui';

import 'package:get/get.dart';
import 'package:get/get_core/src/get_main.dart';
import 'package:get/get_state_manager/src/simple/get_controllers.dart';
import 'package:get_storage/get_storage.dart';

class SettingsController extends GetxController {
  void clearHistory() {
    final box = GetStorage();
    box.remove('history');
    Get.snackbar('Success', 'History cleared');
  }

  void switchLanguage(Locale locale) {
    Get.updateLocale(locale);
  }
}
