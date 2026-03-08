import 'package:get/get.dart';
import 'package:hive/hive.dart';
import 'package:questionnaire_app/helper/app_routes.dart';

class ProfileController extends GetxController {

  var phone = "".obs;
  var totalSubmitted = 0.obs;
  var submissions = [].obs;

  late Box userBox;
  late Box submissionBox;
  late Box answersBox;

  @override
  void onInit() {
    super.onInit();
    loadProfileData();
  }

  void loadProfileData() {

    userBox = Hive.box('Userbox');
    submissionBox = Hive.box('submissionBox');

    phone.value = userBox.get("contact", defaultValue: "N/A");

    submissions.value = submissionBox.values.toList();

    totalSubmitted.value = submissions.length;
  }

  Future<void> logout() async {
    await Hive.box('sessionBox').clear();
    await Hive.box('UserBox').clear();
    await Hive.box('answersBox').clear();
    await Hive.box('questionsBox').clear();
    await Hive.box('submissionBox').clear();
    await Hive.close();
    await Hive.deleteFromDisk();

    Get.offAllNamed(AppRoutes.login);
  }}