import '../core/storage/local_storage_service.dart';
import '../data/content/bundled_content_source.dart';
import '../data/local/local_progress_repository.dart';
import '../data/repositories/bundled_guide_repository.dart';
import '../domain/repositories/guide_repository.dart';
import '../domain/repositories/progress_repository.dart';

/// Small dependency container; can be replaced by a provider package later.
class AppProviders {
  AppProviders({
    LocalStorageService? storage,
    BundledContentSource? contentSource,
    GuideRepository? guideRepository,
  }) : storage = storage ?? SharedPreferencesLocalStorageService() {
    this.guideRepository =
        guideRepository ??
        BundledGuideRepository(contentSource ?? BundledContentSource());
    progressRepository = LocalProgressRepository(this.storage);
  }

  final LocalStorageService storage;
  late final GuideRepository guideRepository;
  late final ProgressRepository progressRepository;
}
