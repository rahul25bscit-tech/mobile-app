import 'dart:convert';

import 'package:flutter/services.dart' show rootBundle;

import '../../domain/models/civpath_catalog.dart';

/// Loads the versioned, jurisdiction-neutral learning sample shipped offline.
class BundledContentSource {
  BundledContentSource({this.assetPath = catalogAssetPath});

  static const catalogAssetPath = 'assets/content/civpath_catalog_v1.json';

  final String assetPath;
  Future<CivpathCatalog>? _catalogFuture;

  Future<CivpathCatalog> loadCatalog() => _catalogFuture ??= _readCatalog();

  Future<CivpathCatalog> _readCatalog() async {
    final content = await rootBundle.loadString(assetPath);
    final decoded = jsonDecode(content);
    if (decoded is! Map<String, Object?>) {
      throw const FormatException(
        'Civpath catalog root must be a JSON object.',
      );
    }
    return CivpathCatalog.fromJson(decoded);
  }
}
