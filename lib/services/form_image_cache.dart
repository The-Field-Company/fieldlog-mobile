import 'package:flutter_cache_manager/flutter_cache_manager.dart';

import '../models/session.dart';
import '../models/tally_component.dart';

typedef FormImageFetcher = Future<Object?> Function(String url);
typedef FormImageLookup = Future<FileInfo?> Function(String url);

class FormImageCache {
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
    FormImageLookup? lookup,
  }) async {
    final fetcher = fetch ?? DefaultCacheManager().getSingleFile;
    final cached = lookup ?? DefaultCacheManager().getFileFromCache;
    for (final url in imageUrls(sessions)) {
      try {
        final entry = await cached(url);
        if (entry != null && entry.validTill.isAfter(DateTime.now())) continue;
        await fetcher(url);
      } catch (_) {}
    }
  }
}
