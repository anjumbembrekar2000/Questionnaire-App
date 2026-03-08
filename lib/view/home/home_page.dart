import 'package:flutter/material.dart';
import 'package:get/get.dart';

import '../../controller/home_controller.dart';
import '../../helper/app_colors.dart';
import '../../helper/app_routes.dart';

class home_page extends StatefulWidget {
  const home_page({Key? key}) : super(key: key);

  @override
  State<home_page> createState() => _home_pageState();
}

class _home_pageState extends State<home_page> {

  final HomeController controller = Get.put(HomeController());


  @override
  void initState() {
    // TODO: implement initState
    super.initState();
    controller.loadTopics();
  }
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        backgroundColor:AppColors.gradientTwo ,

        elevation: 0.2,
        title: Text("QuizTopic"),
        centerTitle: true,
        actions: [
          IconButton(
            onPressed: () {
              Get.toNamed(AppRoutes.profile);
            },
            icon: Image.asset(
              "assets/user.png",
              height: 28,
              width: 28,
            ),
          ),
          SizedBox(width: 10,)
        ],
      ),
      body: Container(
        height: MediaQuery.of(context).size.height,
        decoration:  BoxDecoration(
          gradient: LinearGradient(
            colors: [
              AppColors.gradientTwo,
              AppColors.gradientOne,
            ],
            begin: Alignment.topCenter,
            end: Alignment.bottomCenter,
          ),
        ),
        child: SafeArea(
          child: SingleChildScrollView(
            padding: const EdgeInsets.all(24),
            child: GetBuilder<HomeController>(
              builder: (controller) {

                return ListView.builder(

                  shrinkWrap: true,
                  physics: const NeverScrollableScrollPhysics(),

                  itemCount: controller.questionnaireList.length,

                  itemBuilder: (context, index) {

                    final item = controller.questionnaireList[index];

                    return GestureDetector(

                      onTap: () {


                      },

                      child: Container(

                        margin: const EdgeInsets.only(bottom: 15),

                        padding: const EdgeInsets.all(12),

                        decoration: BoxDecoration(

                          color: Colors.white,

                          borderRadius: BorderRadius.circular(12),

                          border: Border.all(
                            color: Colors.grey.shade300,
                            width: 1,
                          ),

                        ),

                        child: Row(

                          children: [
                            Image.asset(
                              item.image,
                              height: 60,
                              width: 60,
                            ),

                            const SizedBox(width: 15),

                            Expanded(
                              child: Column(

                                crossAxisAlignment: CrossAxisAlignment.start,

                                children: [

                                  Text(
                                    item.title,
                                    style: const TextStyle(
                                      fontSize: 18,
                                      fontWeight: FontWeight.bold,
                                    ),
                                  ),

                                  const SizedBox(height: 5),

                                  Text(
                                    item.description,
                                    style: const TextStyle(
                                      fontSize: 13,
                                      color: Colors.grey,
                                    ),
                                  ),

                                ],
                              ),
                            ),

                            item.isSubmitted?
                            Image.asset("assets/check-mark.png",width: 35,height: 35,):

                            const Icon(
                              Icons.arrow_forward_ios,
                              size: 16,
                              color: Colors.grey,
                            )

                          ],
                        ),
                      ),
                    );
                  },
                );
              },
            ),

          ),
        ),
      ),
    );
  }
}
