import 'package:get/get.dart';
import '../pages/home/home_page.dart';
import '../pages/home/home_binding.dart';
import '../pages/quiz/quiz_page.dart';
import '../pages/quiz/quiz_binding.dart';
import '../pages/result/result_page.dart';
import '../pages/result/result_binding.dart';
import 'app_routes.dart';

class AppPages {
  static const INITIAL = Routes.HOME;

  static final routes = [
    GetPage(
      name: Routes.HOME,
      page: () => const HomePage(),
      binding: HomeBinding(),
    ),
    GetPage(
      name: Routes.QUIZ,
      page: () => const QuizPage(),
      binding: QuizBinding(),
    ),
    GetPage(
      name: Routes.RESULT,
      page: () => const ResultPage(),
      binding: ResultBinding(),
    ),
  ];
}
