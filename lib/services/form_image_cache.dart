import 'package:flutter_cache_manager/flutter_cache_manager.dart';

import '../models/session.dart';
import '../models/tally_component.dart';

typedef FormImageFetcher = Future<Object?> Function(String url);

class FormImageCache {
  static final Set<String> _cached = {};

  static Set<String> imageUrls(Iterable<Session> sessions) {
    final urls = <String>{};
    void collect(TallyComponent component) {
      final image = component.image;
      if (image != null && image.isNotEmpty) urls.add(image);
      component.children.forEach(collect);
    }

    void collectImageLinks(Object? node) {
      if (node is Map) {
        final link = node['imageLink'];
        if (link is String && link.isNotEmpty) urls.add(link);
        node.values.forEach(collectImageLinks);
      } else if (node is List) {
        node.forEach(collectImageLinks);
      }
    }

    for (final session in sessions) {
      if (session.formMode == 'tally') {
        for (final raw in session.components) {
          if (raw is Map<String, dynamic>) {
            collect(TallyComponent.fromJson(raw));
          }
        }
      } else {
        collectImageLinks(session.schema);
      }
    }
    return urls;
  }

  static Future<void> precache(
    Iterable<Session> sessions, {
    FormImageFetcher? fetch,
  }) async {
    final fetcher = fetch ?? DefaultCacheManager().getSingleFile;
    for (final url in imageUrls(sessions)) {
      if (_cached.contains(url)) continue;
      try {
        await fetcher(url);
        _cached.add(url);
      } catch (_) {}
    }
  }

  static void resetForTest() => _cached.clear();
}
