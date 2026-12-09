import 'package:flutter_cache_manager/flutter_cache_manager.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:fieldlog_mobile/models/session.dart';
import 'package:fieldlog_mobile/services/form_image_cache.dart';

Session _session(
  String mode,
  List<Map<String, dynamic>> components, {
  Map<String, dynamic>? schema,
}) =>
    Session(
      id: 1,
      name: 's',
      description: '',
      formConfig: <String, dynamic>{
        'form_mode': mode,
        'components': components,
        'schema': ?schema,
      },
      isActive: true,
      isPublic: false,
      createdAt: '',
    );

void main() {
  final tally = _session('tally', [
    <String, dynamic>{
      'key': 'grazers',
      'type': 'group',
      'image': 'https://x/buffalo.svg',
      'children': [
        <String, dynamic>{'key': 'buffalo', 'image': 'https://x/buffalo.svg'},
        <String, dynamic>{'key': 'zebra', 'image': 'https://x/zebra.png'},
      ],
    },
    <String, dynamic>{'key': 'lion', 'image': 'https://x/lion.svg'},
    <String, dynamic>{'key': 'noimage'},
  ]);

  test('collects group and child icon urls once', () {
    expect(FormImageCache.imageUrls([tally]), {
      'https://x/buffalo.svg',
      'https://x/zebra.png',
      'https://x/lion.svg',
    });
  });

  test('collects surveyjs image and choice image links', () {
    final survey = _session('surveyjs', [], schema: <String, dynamic>{
      'pages': [
        <String, dynamic>{
          'elements': [
            <String, dynamic>{'type': 'image', 'imageLink': 'https://x/map.jpg'},
            <String, dynamic>{
              'type': 'imagepicker',
              'choices': [
                <String, dynamic>{'value': 'a', 'imageLink': 'https://x/a.svg'},
                <String, dynamic>{'value': 'b', 'imageLink': 'https://x/b.png'},
                'plain',
              ],
            },
            <String, dynamic>{'type': 'text', 'name': 'q'},
          ],
        },
      ],
    });
    expect(FormImageCache.imageUrls([survey]), {
      'https://x/map.jpg',
      'https://x/a.svg',
      'https://x/b.png',
    });
  });

  test('fetches each uncached icon and retries failures', () async {
    final cache = <String, DateTime>{};
    final fetched = <String>[];
    var offline = true;
    Future<Object?> fetch(String url) async {
      fetched.add(url);
      if (offline && url.endsWith('lion.svg')) throw Exception('offline');
      cache[url] = DateTime.now().add(const Duration(days: 1));
      return null;
    }

    final file = await MemoryCacheSystem().createFile('icon');
    Future<FileInfo?> lookup(String url) async => cache.containsKey(url)
        ? FileInfo(file, FileSource.Cache, cache[url]!, url)
        : null;

    await FormImageCache.precache([tally], fetch: fetch, lookup: lookup);
    expect(fetched, unorderedEquals([
      'https://x/buffalo.svg',
      'https://x/zebra.png',
      'https://x/lion.svg',
    ]));

    fetched.clear();
    offline = false;
    await FormImageCache.precache([tally], fetch: fetch, lookup: lookup);
    expect(fetched, ['https://x/lion.svg']);

    fetched.clear();
    await FormImageCache.precache([tally], fetch: fetch, lookup: lookup);
    expect(fetched, isEmpty);

    cache.remove('https://x/zebra.png');
    await FormImageCache.precache([tally], fetch: fetch, lookup: lookup);
    expect(fetched, ['https://x/zebra.png']);

    fetched.clear();
    cache['https://x/lion.svg'] = DateTime.now().subtract(
      const Duration(days: 1),
    );
    await FormImageCache.precache([tally], fetch: fetch, lookup: lookup);
    expect(fetched, ['https://x/lion.svg']);
  });
}
