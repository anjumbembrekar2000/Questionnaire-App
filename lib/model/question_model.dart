class QuestionModel {
  String questionName;
  String option1;
  String option2;
  String option3;
  String option4;
  String correctAnswer;
  String topicName;
  int? selectedIndex;

  QuestionModel({
    required this.questionName,
    required this.option1,
    required this.option2,
    required this.option3,
    required this.option4,
    required this.correctAnswer,
    required this.topicName,
    this.selectedIndex,
  });

  /// Convert Firebase/Hive Map to QuestionModel
  factory QuestionModel.fromMap(Map<String, dynamic> map) {
    return QuestionModel(
      questionName: map['question_name'] ?? '',
      option1: map['option_1'] ?? '',
      option2: map['option_2'] ?? '',
      option3: map['option_3'] ?? '',
      option4: map['option_4'] ?? '',
      correctAnswer: map['correctAnswer'] ?? '',
      topicName: map['topic_name'] ?? '',
      selectedIndex: map['selectedIndex'], // optional
    );
  }

  /// Convert QuestionModel to Map (for Hive storage)
  Map<String, dynamic> toMap() {
    return {
      'question_name': questionName,
      'option_1': option1,
      'option_2': option2,
      'option_3': option3,
      'option_4': option4,
      'correctAnswer': correctAnswer,
      'topic_name': topicName,
      'selectedIndex': selectedIndex,
    };
  }
}