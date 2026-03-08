import 'package:get/get.dart';
import 'package:hive/hive.dart';

import 'package:cloud_firestore/cloud_firestore.dart';

import '../global/custom_snackbar.dart';

class AuthController extends GetxController {

  final FirebaseFirestore firestore = FirebaseFirestore.instance;

  final box = Hive.box('sessionBox');
  final Userbox = Hive.box('UserBox');

  var isLoading = false.obs;

  Future<void> register(String phone, String password) async {

    try {

      isLoading(true);

      await firestore.collection("users").add({
        "phone": phone,
        "password": password
      });
      box.put("isLogin", true);
      Userbox.put("contact", phone);

      CustomSnackbar.show("Success", "Account Created");
      Get.offAllNamed('/home');

    } catch (e) {

      CustomSnackbar.show("Error", "Registration Failed");


    } finally {

      isLoading(false);

    }
  }

  Future<void> login(String phone, String password) async {

    try {

      isLoading(true);

      var result = await firestore
          .collection("users")
          .where("phone", isEqualTo: phone)
          .where("password", isEqualTo: password)
          .get();

      if (result.docs.isNotEmpty) {

        box.put("isLogin", true);
        Userbox.put("contact", phone);


        Get.offAllNamed('/home');

      } else {

        CustomSnackbar.show("Error", "Invalid phone or password");


      }

    } catch (e) {

      CustomSnackbar.show("Error", "Login Failed");


    } finally {

      isLoading(false);

    }
  }


}