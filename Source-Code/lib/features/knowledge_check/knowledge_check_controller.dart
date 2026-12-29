import 'package:flutter/foundation.dart';

import '../../domain/models/quiz_question.dart';
import '../../domain/repositories/guide_repository.dart';

class KnowledgeCheckController extends ChangeNotifier {
  KnowledgeCheckController(this._guideRepository);

  final GuideRepository _guideRepository;
  List<QuizQuestion> questions = const [];

  Future<void> load(String topicId) async {
    questions = await _guideRepository.getQuestions(topicId);
    notifyListeners();
  }
}
