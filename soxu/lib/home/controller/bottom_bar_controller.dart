import 'package:flutter/services.dart';
import 'package:get/get.dart';

class BottomBarController extends GetxController {
  int _page = 0;

  Future<void> updatePage(int page) async {
    HapticFeedback.lightImpact();
    _page = page;
    update();
  }

  void goToHomeView() {
    _page = 0; // Set the page index to 0 for HomeView
    update(); // Update the UI
  }

  int get page => _page;
}
