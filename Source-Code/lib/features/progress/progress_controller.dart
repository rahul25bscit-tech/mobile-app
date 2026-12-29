import 'package:flutter/foundation.dart';

import '../../domain/models/user_progress.dart';
import '../../domain/repositories/progress_repository.dart';

class ProgressController extends ChangeNotifier {
  ProgressController(this._progressRepository);

  final ProgressRepository _progressRepository;
  UserProgress progress = const UserProgress();

  Future<void> load() async {
    progress = await _progressRepository.loadProgress();
    notifyListeners();
  }
}
