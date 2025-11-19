class CompetitionsResponseModel {
  String id;
  String title;
  String description;
  String? imageUrl;
  String? imagePublicId;
  int totalQuestions;
  String prizeAmount;
  bool isActive;
  List<QuestionModel> questions;
  DateTime createdAt;
  DateTime updatedAt;

  CompetitionsResponseModel({
    required this.id,
    required this.title,
    required this.description,
    this.imageUrl,
    this.imagePublicId,
    required this.totalQuestions,
    required this.prizeAmount,
    required this.isActive,
    required this.questions,
    required this.createdAt,
    required this.updatedAt,
  });

  factory CompetitionsResponseModel.fromJson(Map<String, dynamic> json) =>
      CompetitionsResponseModel(
        id: json["id"],
        title: json["title"],
        description: json["description"],
        imageUrl: json["imageUrl"],
        imagePublicId: json["imagePublicId"],
        totalQuestions: json["totalQuestions"],
        prizeAmount: json["prizeAmount"],
        isActive: json["isActive"],
        questions: List<QuestionModel>.from(
            json["questions"].map((x) => QuestionModel.fromJson(x))),
        createdAt: DateTime.parse(json["createdAt"]),
        updatedAt: DateTime.parse(json["updatedAt"]),
      );

  Map<String, dynamic> toJson() => {
        "id": id,
        "title": title,
        "description": description,
        "imageUrl": imageUrl,
        "imagePublicId": imagePublicId,
        "totalQuestions": totalQuestions,
        "prizeAmount": prizeAmount,
        "isActive": isActive,
        "questions": List<dynamic>.from(questions.map((x) => x.toJson())),
        "createdAt": createdAt.toIso8601String(),
        "updatedAt": updatedAt.toIso8601String(),
      };
}

 
class QuestionModel {
  String id;
  String questionText;
  String type;
  String? correctAnswer;
  String contestId;
  List<AnswerModel> answers;

  QuestionModel({
    required this.id,
    required this.questionText,
    required this.type,
    this.correctAnswer,
    required this.contestId,
    required this.answers,
  });

  factory QuestionModel.fromJson(Map<String, dynamic> json) => QuestionModel(
        id: json["id"],
        questionText: json["questionText"],
        type: json["type"],
        correctAnswer: json["correctAnswer"],
        contestId: json["contestId"],
        answers: List<AnswerModel>.from(
            json["answers"].map((x) => AnswerModel.fromJson(x))),
      );

  Map<String, dynamic> toJson() => {
        "id": id,
        "questionText": questionText,
        "type": type,
        "correctAnswer": correctAnswer,
        "contestId": contestId,
        "answers": List<dynamic>.from(answers.map((x) => x.toJson())),
      };
}


class AnswerModel {
  String id;
  String answerText;
  bool isCorrect;
  String questionId;

  AnswerModel({
    required this.id,
    required this.answerText,
    required this.isCorrect,
    required this.questionId,
  });

  factory AnswerModel.fromJson(Map<String, dynamic> json) => AnswerModel(
        id: json["id"],
        answerText: json["answerText"],
        isCorrect: json["isCorrect"],
        questionId: json["questionId"],
      );

  Map<String, dynamic> toJson() => {
        "id": id,
        "answerText": answerText,
        "isCorrect": isCorrect,
        "questionId": questionId,
      };
}