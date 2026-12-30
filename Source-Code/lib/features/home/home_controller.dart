import 'package:flutter/foundation.dart';

import '../../domain/models/learning_path.dart';
import '../../domain/repositories/guide_repository.dart';

class HomeController extends ChangeNotifier {
  HomeController(this._guideRepository);

  final GuideRepository _guideRepository;
  List<LearningPath> learningPaths = const [];

  Future<void> load() async {
    learningPaths = await _guideRepository.getLearningPaths();
    notifyListeners();
  }
}
