import 'package:flutter_cache_manager/flutter_cache_manager.dart';

import '../models/session.dart';
import '../models/tally_component.dart';

typedef TallyIconFetcher = Future<Object?> Function(String url);

class TallyIconCache {
  static final Set<String> _cached = {};

  static Set<String> iconUrls(Iterable<Session> sessions) {
    final urls = <String>{};
    void collect(TallyComponent component) {
      final image = component.image;
      if (image != null && image.isNotEmpty) urls.add(image);
      component.children.forEach(collect);
    }

    for (final session in sessions) {
      if (session.formMode != 'tally') continue;
      for (final raw in session.components) {
        if (raw is Map<String, dynamic>) collect(TallyComponent.fromJson(raw));
      }
    }
    return urls;
  }

  static Future<void> precache(
    Iterable<Session> sessions, {
    TallyIconFetcher? fetch,
  }) async {
    final fetcher = fetch ?? DefaultCacheManager().getSingleFile;
    for (final url in iconUrls(sessions)) {
      if (_cached.contains(url)) continue;
      try {
        await fetcher(url);
        _cached.add(url);
      } catch (_) {}
    }
  }

  static void resetForTest() => _cached.clear();
}
