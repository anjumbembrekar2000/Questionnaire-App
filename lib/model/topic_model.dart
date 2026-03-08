class QuestionnaireModel {

  final String title;
  final String description;
  final String image;
  final String topicId;
  final bool isSubmitted;


  QuestionnaireModel({
    required this.title,
    required this.description,
    required this.image,
    required this.topicId,
    this.isSubmitted = false,

  });

}