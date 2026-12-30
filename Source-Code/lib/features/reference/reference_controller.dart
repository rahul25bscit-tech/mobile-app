import 'package:flutter/foundation.dart';

import '../../domain/models/reference_card.dart';
import '../../domain/repositories/guide_repository.dart';

class ReferenceController extends ChangeNotifier {
  ReferenceController(this._guideRepository);

  final GuideRepository _guideRepository;
  List<ReferenceCard> cards = const [];

  Future<void> load() async {
    cards = await _guideRepository.getReferenceCards();
    notifyListeners();
  }
}
