// controllers/tabcontroller.dart
import 'package:get/get.dart';

class TabControllerX extends GetxController {
  RxInt selectedTab = 0.obs;
  final List<int> tabHistory = [0]; // start with Generate

  void changeTab(int index) {
    if (selectedTab.value != index) {
      selectedTab.value = index;
      tabHistory.add(index); // track tab switch
    }
  }

  bool canGoBack() => tabHistory.length > 1;

  void goBack() {
    if (canGoBack()) {
      tabHistory.removeLast(); // remove current
      selectedTab.value = tabHistory.last; // switch to previous
    }
  }
}
