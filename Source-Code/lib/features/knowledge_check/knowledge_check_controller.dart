import 'package:flutter/foundation.dart';

import '../../domain/models/quiz_question.dart';
import '../../domain/repositories/guide_repository.dart';

class KnowledgeCheckController extends ChangeNotifier {
  KnowledgeCheckController(this._guideRepository);

  final GuideRepository _guideRepository;
  List<QuizQuestion> questions = const [];

  Future<void> load(String moduleId) async {
    questions = await _guideRepository.getQuestions(moduleId);
    notifyListeners();
  }
}
