import 'package:get/get.dart';

class QuizController extends GetxController {
  var currentQuestionIndex = 0.obs;
  var selectedAnswerIndex = (-1).obs;
  var isSubmitted = false.obs;
  var isCorrect = false.obs;

  final int totalQuestions = 5;

  void selectAnswer(int index) {
    if (isSubmitted.value) return;
    selectedAnswerIndex.value = index;
  }

  void submitAnswer() {
    if (selectedAnswerIndex.value == -1) return;

    isSubmitted.value = true;
    if (selectedAnswerIndex.value == 1) {
      isCorrect.value = true;
      Future.delayed(const Duration(milliseconds: 800), () {
        nextQuestion();
      });
    }
  }

  void nextQuestion() {
    if (currentQuestionIndex.value < totalQuestions - 1) {
      currentQuestionIndex.value++;
      selectedAnswerIndex.value = -1;
      isSubmitted.value = false;
      isCorrect.value = false;
    } else {
      Get.offNamed('/result');
    }
  }
}
