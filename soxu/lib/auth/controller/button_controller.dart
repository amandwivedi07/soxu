import 'package:get/get.dart';

class ButtonController extends GetxController {
  final RxBool isEnabled = false.obs;

  void updateButtonState(bool isValid) {
    isEnabled.value = isValid;
  }

  void onButtonPressed() {
    if (isEnabled.value) {}
  }
}
