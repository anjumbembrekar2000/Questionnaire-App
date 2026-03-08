import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:intl/intl.dart';

import '../../controller/auth_controller.dart';
import '../../controller/profile_controller.dart';
import '../../helper/app_colors.dart';
import '../../helper/app_routes.dart';

class ProfileScreen extends StatelessWidget {

  final ProfileController controller = Get.put(ProfileController());

  @override
  Widget build(BuildContext context) {

    return Scaffold(

      appBar: AppBar(
        backgroundColor: AppColors.gradientTwo,
        title: const Text("Profile"),
      ),

      body: Container(
        height: MediaQuery.of(context).size.height,

        decoration: BoxDecoration(
          gradient: LinearGradient(
            colors: [
              AppColors.gradientTwo,
              AppColors.gradientOne,
            ],
            begin: Alignment.topCenter,
            end: Alignment.bottomCenter,
          ),
        ),

        child: Padding(
          padding: const EdgeInsets.all(20),

          child: Obx(() =>
              Column(

                crossAxisAlignment: CrossAxisAlignment.start,

                children: [

                  /// Profile Row
                  Row(
                    children: [

                      CircleAvatar(
                        radius: 30,
                        child: Image.asset(
                          "assets/user.png",
                          height: 30,
                          width: 30,
                        ),
                      ),

                      const SizedBox(width: 15),

                      Text(
                        controller.phone.value,
                        style: const TextStyle(
                          fontSize: 18,
                          fontWeight: FontWeight.bold,
                        ),
                      )

                    ],
                  ),

                  const SizedBox(height: 25),

                  /// Total Questionnaires
                  Container(

                    padding: const EdgeInsets.all(15),

                    decoration: BoxDecoration(
                      color: Colors.white,
                      borderRadius: BorderRadius.circular(10),
                      border: Border.all(color: Colors.grey.shade300),
                    ),

                    child: Row(
                      mainAxisAlignment: MainAxisAlignment.spaceBetween,
                      children: [

                        const Text(
                          "Total Questionnaires Filled",
                          style: TextStyle(fontSize: 16),
                        ),

                        Text(
                          controller.totalSubmitted.value.toString(),
                          style: const TextStyle(
                            fontSize: 18,
                            fontWeight: FontWeight.bold,
                          ),
                        )

                      ],
                    ),
                  ),

                  const SizedBox(height: 25),
                  controller.submissions.isNotEmpty?
                  const Text(
                    "Submission History",
                    style: TextStyle(
                      fontSize: 18,
                      fontWeight: FontWeight.bold,
                    ),
                  ):SizedBox(),

                  const SizedBox(height: 10),

                  controller.submissions.isNotEmpty?
        Expanded(
        child: ListView.builder(
          itemCount: controller.submissions.length,
          itemBuilder: (context, index) {

            var item = controller.submissions[index];

            DateTime date = DateTime.parse(item["datetime"]);

            String formattedDate =
            DateFormat("dd , MMMM yy").format(date);

            String formattedTime =
            DateFormat("hh:mm a").format(date);

            return GestureDetector(
              onTap: () {
                Get.toNamed(AppRoutes.history, arguments: item);
              },

              child: Container(
                margin: const EdgeInsets.symmetric(vertical: 8),

                padding: const EdgeInsets.all(15),

                decoration: BoxDecoration(
                  color: Colors.white,
                  borderRadius: BorderRadius.circular(12),
                  border: Border.all(color: Colors.grey.shade300),
                  boxShadow: [
                    BoxShadow(
                      color: Colors.grey.shade200,
                      blurRadius: 5,
                      offset: const Offset(0, 2),
                    )
                  ],
                ),

                child: Row(
                  children: [


                    Expanded(
                      child: Column(
                        crossAxisAlignment: CrossAxisAlignment.start,
                        children: [

                          Text(
                            item["topic"],
                            style: const TextStyle(
                              fontSize: 16,
                              fontWeight: FontWeight.bold,
                            ),
                          ),

                          const SizedBox(height: 4),

                          Text(
                            "$formattedDate  •  $formattedTime",
                            style: TextStyle(
                              fontSize: 13,
                              color: Colors.grey.shade600,
                            ),
                          ),
                        ],
                      ),
                    ),


                    Image.asset("assets/check-mark.png",width: 35,height: 35,)

                  ],
                ),
              ),
            );
          },
        ),
      ):SizedBox(),

                  /// Logout Button
                  SizedBox(
                    height: 50,
                    width: double.infinity,

                    child: ElevatedButton(

                      onPressed: () {
                        showLogoutDialog(context, controller);
                      },

                      style: ElevatedButton.styleFrom(
                        backgroundColor: AppColors.primary,
                        shape: RoundedRectangleBorder(
                          borderRadius: BorderRadius.circular(10),
                        ),
                      ),

                      child: const Text(
                        'Log Out',
                        style: TextStyle(color: AppColors.white),
                      ),
                    ),
                  )

                ],
              ),
          ),
        ),
      ),
    );
  }
  void showLogoutDialog(BuildContext context, ProfileController controller) {

    showDialog(
      context: context,
      builder: (context) {
        return AlertDialog(
          title: const Text("Logout"),
          content: const Text("Are you sure you want to logout?"),
          actions: [

            TextButton(
              onPressed: () {
                Navigator.pop(context);
              },
              child:  Text("Cancel",style: TextStyle(color:AppColors.primary)),
            ),

            ElevatedButton(
              onPressed: () {
                Navigator.pop(context);
                controller.logout();
              },
              style: ElevatedButton.styleFrom(
                backgroundColor: AppColors.primary,
              ),
              child: const Text("Logout",style: TextStyle(color: Colors.white),),
            ),

          ],
        );
      },
    );
  }
}