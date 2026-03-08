
import '../view/history/history_screen.dart';
import '../view/home/home_page.dart';
import '../view/profile/profile.dart';
import '../view/question/question_page.dart';
import '../view/question/submit_page.dart';
import '../view/sign up/register_screen.dart';
import '../view/splash/splash_screen.dart';
import '../view/login/login_screen.dart';
import 'app_routes.dart';
import 'package:get/get.dart';
class AppPages {
  static final pages = [
    GetPage(
      name: AppRoutes.splash,
      page: () => const SplashScreen(),
    ),
    GetPage(
      name: AppRoutes.home,
      page: () => const home_page(),
    ),
    GetPage(
      name: AppRoutes.register,
      page: () => const RegisterScreen(),
    ),
    GetPage(
      name: AppRoutes.profile,
      page: () =>  ProfileScreen(),
    ),
    GetPage(
      name: AppRoutes.login,
      page: () => const LoginScreen(),
    ),
    GetPage(
      name: AppRoutes.questionnaire,
      page: () =>  QuestionnaireScreen(),
    ),
    GetPage(
      name: AppRoutes.submit,
      page: () =>  SubmitPage(),
    ),
    GetPage(
      name: AppRoutes.history,
      page: () =>  SubmissionDetailsScreen(),
    ),
  ];
}