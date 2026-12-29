import 'package:flutter/foundation.dart';

import '../../domain/models/reference_entry.dart';
import '../../domain/repositories/guide_repository.dart';

class ReferenceController extends ChangeNotifier {
  ReferenceController(this._guideRepository);

  final GuideRepository _guideRepository;
  List<ReferenceEntry> entries = const [];

  Future<void> load() async {
    entries = await _guideRepository.getReferenceEntries();
    notifyListeners();
  }
}
