import 'package:flutter/foundation.dart';

import '../../domain/models/topic_module.dart';
import '../../domain/repositories/guide_repository.dart';

class LearningPathController extends ChangeNotifier {
  LearningPathController(this._guideRepository);

  final GuideRepository _guideRepository;
  List<TopicModule> modules = const [];

  Future<void> load() async {
    modules = await _guideRepository.getModules();
    notifyListeners();
  }
}
