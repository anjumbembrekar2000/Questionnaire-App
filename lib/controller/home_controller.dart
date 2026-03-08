import 'package:get/get.dart';
import 'package:hive/hive.dart';
import '../model/topic_model.dart';

class HomeController extends GetxController {

  List<QuestionnaireModel> questionnaireList = [];

  @override
  void onInit() {
    super.onInit();
    loadTopics();
  }

  List submittedTopics = [];
  late Box submissionBox;
  var submissions = [].obs;

  void loadTopics() {
    submissionBox = Hive.box('submissionBox');


    submittedTopics = submissions.map((e) => e["topic"]).toList();

    questionnaireList = [

      QuestionnaireModel(
        title: "Physics",
        description: "Test your physics knowledge",
        image: "assets/atom.png",
        topicId: "Physics",
        isSubmitted: submittedTopics.contains("Physics"),
      ),

      QuestionnaireModel(
        title: "Biology",
        description: "Basic biology questions",
        image: "assets/biotechnology.png",
        topicId: "Biology",
        isSubmitted: submittedTopics.contains("Biology"),
      ),

      QuestionnaireModel(
        title: "Chemistry",
        description: "Chemistry fundamentals",
        image: "assets/experiments.png",
        topicId: "Chemistry",
        isSubmitted: submittedTopics.contains("Chemistry"),
      ),

      QuestionnaireModel(
        title: "Geography",
        description: "World geography quiz",
        image: "assets/earth-globe.png",
        topicId: "Geography",
        isSubmitted: submittedTopics.contains("Geography"),
      ),

    ];
    update();
  }
}