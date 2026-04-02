import 'package:get/get.dart';

class ResultController extends GetxController {
  var expGained = 20.obs;
  var coinGained = 10.obs;
  var expNeeded = 360.obs;
  var questionsNeeded = 18.obs;

  void practiceAgain() {
    Get.offNamed('/quiz');
  }

  void goHome() {
    Get.offAllNamed('/home');
  }
}
