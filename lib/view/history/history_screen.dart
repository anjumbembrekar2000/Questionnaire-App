import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:intl/intl.dart';

import '../../helper/app_colors.dart';

class SubmissionDetailsScreen extends StatefulWidget {

  @override
  State<SubmissionDetailsScreen> createState() => _SubmissionDetailsScreenState();
}

class _SubmissionDetailsScreenState extends State<SubmissionDetailsScreen> {
  String submittedDate="";
  String submittedTime="";
  @override
  void initState() {
    // TODO: implement initState
    super.initState();

    DateTime date = DateTime.parse( Get.arguments["datetime"]);

     submittedDate = DateFormat("dd MMMM, yyyy").format(date);
     submittedTime = DateFormat("hh:mm a").format(date);

  }
  @override
  Widget build(BuildContext context) {


    return Scaffold(

      appBar: AppBar(
        backgroundColor: AppColors.gradientTwo,

        title: Text(Get.arguments["topic"]),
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
          padding: const EdgeInsets.all(16),

          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [


              Text(
                "Submitted Date: $submittedDate",
                style: const TextStyle(
                  fontSize: 15,
                  fontWeight: FontWeight.bold,
                ),
              ),

              const SizedBox(height: 5),

              Text(
                "Submitted Time: $submittedTime",
                style: const TextStyle(
                  fontSize: 15,
                  fontWeight: FontWeight.bold,
                ),
              ),
              const SizedBox(height: 20),

              Expanded(
                child: ListView.builder(

                  itemCount: Get.arguments["answers"].length,

                  itemBuilder: (context, index) {

                    var item = Get.arguments["answers"][index];

                    return Container(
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

                      child: Column(
                        crossAxisAlignment: CrossAxisAlignment.start,
                        children: [

                          Text(
                            "Q${index + 1}. ${item["question"]}",
                            style: const TextStyle(
                              fontWeight: FontWeight.bold,
                            ),
                          ),

                          const SizedBox(height: 6),

                          Text(
                            "Answer: ${item["selectedAnswer"]}",
                            style: const TextStyle(
                              color: Colors.green,
                            ),
                          )

                        ],
                      ),
                    );
                  },
                ),
              )

            ],
          ),
        ),
      ),
    );
  }
}