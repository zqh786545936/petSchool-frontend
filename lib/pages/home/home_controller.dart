import 'package:get/get.dart';

class HomeController extends GetxController {
  var currentSubjectIndex = 0.obs;
  var currentTabIndex = 0.obs;

  final List<String> subjects = ['数学', '语文', '英语'];

  String get currentSubject => subjects[currentSubjectIndex.value];

  void changeSubject(int index) {
    currentSubjectIndex.value = index;
  }

  void changeTab(int index) {
    currentTabIndex.value = index;
  }

  void startPractice() {
    Get.toNamed('/quiz');
  }
}
