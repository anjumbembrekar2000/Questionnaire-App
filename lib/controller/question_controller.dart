import 'package:flutter/material.dart';
import 'package:geolocator/geolocator.dart';
import 'package:get/get.dart';
import 'package:cloud_firestore/cloud_firestore.dart';
import 'package:hive/hive.dart';

import '../global/custom_snackbar.dart';
import '../helper/app_routes.dart';
import '../model/question_model.dart';

class QuestionController extends GetxController {
  var questionList = <QuestionModel>[].obs;
  var currentPage = 0.obs;
  final pageController = PageController();
  final box = Hive.box('answersBox');


  void fetchQuestions(String topic) {
    List<QuestionModel> questions = [];

    switch (topic) {
      case 'Biology':
        questions = [
          QuestionModel(
            questionName: 'What is the powerhouse of the cell?',
            option1: 'Nucleus',
            option2: 'Mitochondria',
            option3: 'Ribosome',
            option4: 'Chloroplast',
            correctAnswer: 'Mitochondria',
            topicName: topic,
          ),
          QuestionModel(
            questionName: 'Which blood cells fight infection?',
            option1: 'Red blood cells',
            option2: 'White blood cells',
            option3: 'Platelets',
            option4: 'Plasma',
            correctAnswer: 'White blood cells',
            topicName: topic,
          ),
          QuestionModel(
            questionName: 'What carries genetic information?',
            option1: 'RNA',
            option2: 'DNA',
            option3: 'Protein',
            option4: 'Carbohydrate',
            correctAnswer: 'DNA',
            topicName: topic,
          ),
          QuestionModel(
            questionName: 'Which organelle contains digestive enzymes?',
            option1: 'Lysosome',
            option2: 'Golgi body',
            option3: 'Endoplasmic reticulum',
            option4: 'Nucleus',
            correctAnswer: 'Lysosome',
            topicName: topic,
          ),
          QuestionModel(
            questionName: 'What process do plants use to make food?',
            option1: 'Photosynthesis',
            option2: 'Respiration',
            option3: 'Transpiration',
            option4: 'Fermentation',
            correctAnswer: 'Photosynthesis',
            topicName: topic,
          ),
        ];
        break;

      case 'Chemistry':
        questions = [
          QuestionModel(
            questionName: 'Water is a compound of?',
            option1: 'Hydrogen and Oxygen',
            option2: 'Oxygen and Carbon',
            option3: 'Hydrogen and Nitrogen',
            option4: 'Carbon and Hydrogen',
            correctAnswer: 'Hydrogen and Oxygen',
            topicName: topic,
          ),
          QuestionModel(
            questionName: 'What is the chemical symbol of Gold?',
            option1: 'Au',
            option2: 'Ag',
            option3: 'Gd',
            option4: 'Go',
            correctAnswer: 'Au',
            topicName: topic,
          ),
          QuestionModel(
            questionName: 'Acids have a pH less than?',
            option1: '7',
            option2: '14',
            option3: '0',
            option4: '1',
            correctAnswer: '7',
            topicName: topic,
          ),
          QuestionModel(
            questionName: 'NaCl is commonly known as?',
            option1: 'Sugar',
            option2: 'Salt',
            option3: 'Baking Soda',
            option4: 'Vinegar',
            correctAnswer: 'Salt',
            topicName: topic,
          ),
          QuestionModel(
            questionName: 'Which gas is released during photosynthesis?',
            option1: 'Oxygen',
            option2: 'Carbon dioxide',
            option3: 'Nitrogen',
            option4: 'Hydrogen',
            correctAnswer: 'Oxygen',
            topicName: topic,
          ),
        ];
        break;

      case 'Physics':
        questions = [
          QuestionModel(
            questionName: 'Speed is the rate of change of?',
            option1: 'Distance',
            option2: 'Time',
            option3: 'Velocity',
            option4: 'Acceleration',
            correctAnswer: 'Distance',
            topicName: topic,
          ),
          QuestionModel(
            questionName: 'Unit of force is?',
            option1: 'Newton',
            option2: 'Joule',
            option3: 'Watt',
            option4: 'Pascal',
            correctAnswer: 'Newton',
            topicName: topic,
          ),
          QuestionModel(
            questionName: 'Light travels fastest in?',
            option1: 'Air',
            option2: 'Water',
            option3: 'Vacuum',
            option4: 'Glass',
            correctAnswer: 'Vacuum',
            topicName: topic,
          ),
          QuestionModel(
            questionName: 'Unit of electric current?',
            option1: 'Volt',
            option2: 'Ampere',
            option3: 'Ohm',
            option4: 'Watt',
            correctAnswer: 'Ampere',
            topicName: topic,
          ),
          QuestionModel(
            questionName: 'Gravity on Earth acts towards?',
            option1: 'Center of Earth',
            option2: 'North Pole',
            option3: 'Equator',
            option4: 'Moon',
            correctAnswer: 'Center of Earth',
            topicName: topic,
          ),
        ];
        break;

      case 'Geography':
        questions = [
          QuestionModel(
            questionName: 'Longest river in the world?',
            option1: 'Amazon',
            option2: 'Nile',
            option3: 'Ganga',
            option4: 'Yangtze',
            correctAnswer: 'Nile',
            topicName: topic,
          ),
          QuestionModel(
            questionName: 'Largest desert in the world?',
            option1: 'Sahara',
            option2: 'Kalahari',
            option3: 'Gobi',
            option4: 'Thar',
            correctAnswer: 'Sahara',
            topicName: topic,
          ),
          QuestionModel(
            questionName: 'Highest mountain in the world?',
            option1: 'K2',
            option2: 'Mount Everest',
            option3: 'Kangchenjunga',
            option4: 'Lhotse',
            correctAnswer: 'Mount Everest',
            topicName: topic,
          ),
          QuestionModel(
            questionName: 'Capital of Australia?',
            option1: 'Sydney',
            option2: 'Canberra',
            option3: 'Melbourne',
            option4: 'Perth',
            correctAnswer: 'Canberra',
            topicName: topic,
          ),
          QuestionModel(
            questionName: 'Which continent is India in?',
            option1: 'Asia',
            option2: 'Africa',
            option3: 'Europe',
            option4: 'Australia',
            correctAnswer: 'Asia',
            topicName: topic,
          ),
        ];
        break;
    }

    questionList.value = questions;
  }

  void selectAnswer(int questionIndex, int optionIndex) {
    questionList[questionIndex].selectedIndex = optionIndex;
    questionList.refresh();
    update();
  }

  Future<void> submitAnswers(String topic) async {
    bool allAnswered = questionList.every((q) => q.selectedIndex != null);

    if (!allAnswered) {
      CustomSnackbar.show("Error", "Please answer all questions");
      return;
    }

    bool serviceEnabled = await Geolocator.isLocationServiceEnabled();

    if (!serviceEnabled) {
      CustomSnackbar.show("Location Disabled", "Please enable location services");
      return;
    }

    LocationPermission permission = await Geolocator.checkPermission();

    if (permission == LocationPermission.denied) {
      permission = await Geolocator.requestPermission();
    }

    if (permission == LocationPermission.deniedForever) {
      CustomSnackbar.show(
          "Permission Denied", "Enable location permission from settings");
      return;
    }

    if (permission == LocationPermission.denied) {
      CustomSnackbar.show(
          "Permission Denied", "Location permission is required");
      return;
    }

    Position position = await Geolocator.getCurrentPosition(
        desiredAccuracy: LocationAccuracy.high);

    double lat = position.latitude;
    double long = position.longitude;

    List<Map<String, dynamic>> answers = questionList.map((q) {

      String selectedAnswer = "";

      switch (q.selectedIndex) {
        case 0:
          selectedAnswer = q.option1;
          break;
        case 1:
          selectedAnswer = q.option2;
          break;
        case 2:
          selectedAnswer = q.option3;
          break;
        case 3:
          selectedAnswer = q.option4;
          break;
      }

      return {
        "question": q.questionName,
        "selectedAnswer": selectedAnswer
      };

    }).toList();


    String dateTime = DateTime.now().toString();


    Map<String, dynamic> data = {
      "topic": topic,
      "answers": answers,
      "latitude": lat,
      "longitude": long,
      "datetime": dateTime
    };


    var box = Hive.box('submissionBox');
    await box.add(data);

    CustomSnackbar.show("Success", "Response submitted successfully");

    Get.offAllNamed(AppRoutes.submit);
  }
}