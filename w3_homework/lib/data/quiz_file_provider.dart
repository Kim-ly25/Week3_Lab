import 'dart:io';
import 'dart:convert';
import '../domain/quiz.dart';

class QuizFileProvider {
  final String filePath;

  QuizFileProvider(this.filePath);

  Quiz loadQuiz() {
    final file = File(filePath);
    final content = file.readAsStringSync();
    Map<String, dynamic> data = jsonDecode(content);

    var questionsJson = data['questions'] as List;
    var questions = questionsJson.map((q) {
      return Question(
        title: q['title'],
        choices: List<String>.from(q['choices']),
        goodChoice: q['goodChoice'],
        point: q['points'] ?? 1,
      );
    }).toList();

    return Quiz(questions: questions);
  }
}
