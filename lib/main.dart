import 'package:firebase_core/firebase_core.dart';
import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:hive/hive.dart';
import 'package:hive_flutter/hive_flutter.dart';

import 'controller/auth_controller.dart';
import 'controller/question_controller.dart';
import 'helper/app_pages.dart';
import 'helper/app_routes.dart';


Future<void> main() async {
  WidgetsFlutterBinding.ensureInitialized();
  await Firebase.initializeApp();
  await Hive.initFlutter();
  await Hive.openBox('sessionBox');
  await Hive.openBox('UserBox');
  await Hive.openBox('answersBox');
  await Hive.openBox('questionsBox');
  await Hive.openBox('submissionBox');


  Get.put(AuthController());
  Get.put(QuestionController());
  runApp(const MyApp());
}

class MyApp extends StatelessWidget {
  const MyApp({super.key});

  @override
  Widget build(BuildContext context) {
    return GetMaterialApp(
      title: 'QuizTopics App',
      debugShowCheckedModeBanner: false,

      initialRoute: AppRoutes.splash,

      getPages: AppPages.pages,

    );
  }
}