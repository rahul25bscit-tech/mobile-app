import 'package:flutter/foundation.dart';

import '../../domain/models/topic.dart';
import '../../domain/repositories/guide_repository.dart';

class LearningPathController extends ChangeNotifier {
  LearningPathController(this._guideRepository);

  final GuideRepository _guideRepository;
  List<Topic> topics = const [];

  Future<void> load() async {
    topics = await _guideRepository.getTopics();
    notifyListeners();
  }
}
