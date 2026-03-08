import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:get/get_core/src/get_main.dart';
import 'package:get/get_instance/src/extension_instance.dart';
import 'package:get/get_navigation/src/extension_navigation.dart';
import 'package:get/get_state_manager/src/simple/get_state.dart';

import '../../controller/question_controller.dart';
import '../../helper/app_colors.dart';

class QuestionnaireScreen extends StatefulWidget {

  @override
  State<QuestionnaireScreen> createState() => _QuestionnaireScreenState();
}

class _QuestionnaireScreenState extends State<QuestionnaireScreen> {
  final controller = Get.put(QuestionController());

  @override
  void initState() {
    // TODO: implement initState
    super.initState();

    controller.fetchQuestions( Get.arguments);
  }
  @override
  Widget build(BuildContext context) {



    return Scaffold(

      appBar: AppBar(

        backgroundColor:AppColors.gradientTwo ,

        title: Text( Get.arguments,style: TextStyle(fontWeight:FontWeight.bold,fontSize: 17),),
      ),

      body: Container(
        height: MediaQuery.of(context).size.height,
        decoration: BoxDecoration(
          gradient: LinearGradient(
            colors: [AppColors.gradientTwo, AppColors.gradientOne],
            begin: Alignment.topCenter,
            end: Alignment.bottomCenter,
          ),
        ),
        child: controller.questionList.isEmpty
            ? Center(
          child:
          CircularProgressIndicator(color: AppColors.primary),
        )
            : Column(
          children: [
            Obx(
                  () {
                int current = controller.currentPage.value;
                int total = controller.questionList.length;

                return Padding(
                  padding: const EdgeInsets.symmetric(
                      horizontal: 20.0, vertical: 10),
                  child: Row(
                    mainAxisAlignment: MainAxisAlignment.spaceBetween,
                    children: [
                      // Previous arrow
                      if (current > 0)
                        IconButton(
                          onPressed: () {
                            controller.pageController.previousPage(
                              duration:
                              const Duration(milliseconds: 300),
                              curve: Curves.easeInOut,
                            );
                          },
                          icon: const Icon(
                              Icons.arrow_back_ios_new_outlined),
                        )
                      else
                        const SizedBox(width: 48),

                      // Question number
                      Text(
                        " Question ${current + 1} ",
                        style: const TextStyle(
                            fontSize: 18,
                            fontWeight: FontWeight.bold),
                      ),

                      // Next arrow
                      if (current < total - 1)
                        IconButton(
                          onPressed: () {
                            controller.pageController.nextPage(
                              duration:
                              const Duration(milliseconds: 300),
                              curve: Curves.easeInOut,
                            );
                          },
                          icon: const Icon(Icons.arrow_forward_ios),
                        )
                      else
                        const SizedBox(width: 48),
                    ],
                  ),
                );
              },
            ),

            const SizedBox(height: 10),

            Expanded(
              child: PageView.builder(
                controller: controller.pageController,
                onPageChanged: (index) {
                  controller.currentPage.value = index;
                },
                itemCount: controller.questionList.length,
                itemBuilder: (context, index) {
                  final question = controller.questionList[index];

                  return Padding(
                    padding: const EdgeInsets.all(20),
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        Text(
                          question.questionName,
                          style: const TextStyle(
                              fontSize: 17,
                              fontWeight: FontWeight.bold),
                        ),
                        const SizedBox(height: 20),

                        Expanded(
                          child: Column(
                            mainAxisAlignment: MainAxisAlignment.start,
                            children: List.generate(4, (optionIndex) {
                              String optionText;
                              switch (optionIndex) {
                                case 0:
                                  optionText = question.option1;
                                  break;
                                case 1:
                                  optionText = question.option2;
                                  break;
                                case 2:
                                  optionText = question.option3;
                                  break;
                                case 3:
                                  optionText = question.option4;
                                  break;
                                default:
                                  optionText = "";
                              }

                              bool isSelected = question.selectedIndex == optionIndex;

                              return Padding(
                                padding: const EdgeInsets.symmetric(vertical: 5),
                                child: GestureDetector(
                                  onTap: () {
                                    controller.selectAnswer(index, optionIndex);
                                    setState(() {

                                    });
                                  },
                                  child: Container(
                                    height: 50,
                                    width: double.infinity,
                                    decoration: BoxDecoration(
                                      color: isSelected
                                          ? AppColors.primary.withOpacity(0.2)
                                          : Colors.white,
                                      borderRadius: BorderRadius.circular(10),
                                      border: Border.all(
                                        color: AppColors.primary,
                                        width: 0.5,
                                      ),
                                    ),
                                    alignment: Alignment.centerLeft,
                                    padding: const EdgeInsets.symmetric(horizontal: 15),
                                    child: Text(
                                      optionText,
                                      style: TextStyle(
                                        color: isSelected ? AppColors.primary : Colors.black,
                                        fontSize: 16,
                                      ),
                                    ),
                                  ),
                                ),
                              );
                            }),
                          ),
                        ),
                      ],
                    ),
                  );
                },
              ),
            ),

            Obx(() {
              int current = controller.currentPage.value;
              int total = controller.questionList.length;

              return current == total - 1
                  ? Padding(
                padding: const EdgeInsets.all(20),
                child: SizedBox(
                  width: double.infinity,
                  height: 50,
                  child: ElevatedButton(
                    onPressed: () {
                      controller.submitAnswers(Get.arguments);
                    },
                    style: ElevatedButton.styleFrom(
                      backgroundColor: AppColors.primary,
                      shape: RoundedRectangleBorder(
                          borderRadius:
                          BorderRadius.circular(10)),
                    ),
                    child: const Text(
                      "Submit",
                      style: TextStyle(color: Colors.white),
                    ),
                  ),
                ),
              )
                  : const SizedBox.shrink();
            }),
          ],
        ),
      ),
    );
  }

}