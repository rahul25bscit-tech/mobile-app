import 'package:flutter/foundation.dart';

import '../../domain/models/learning_path.dart';
import '../../domain/repositories/guide_repository.dart';

class HomeController extends ChangeNotifier {
  HomeController(this._guideRepository);

  final GuideRepository _guideRepository;
  LearningPath? learningPath;

  Future<void> load() async {
    learningPath = await _guideRepository.getLearningPath();
    notifyListeners();
  }
}
