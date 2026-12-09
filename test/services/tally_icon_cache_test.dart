import 'package:flutter_test/flutter_test.dart';
import 'package:fieldlog_mobile/models/session.dart';
import 'package:fieldlog_mobile/services/tally_icon_cache.dart';

Session _session(String mode, List<Map<String, dynamic>> components) =>
    Session(
      id: 1,
      name: 's',
      description: '',
      formConfig: <String, dynamic>{
        'form_mode': mode,
        'components': components,
      },
      isActive: true,
      isPublic: false,
      createdAt: '',
    );

void main() {
  setUp(TallyIconCache.resetForTest);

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
    expect(TallyIconCache.iconUrls([tally]), {
      'https://x/buffalo.svg',
      'https://x/zebra.png',
      'https://x/lion.svg',
    });
  });

  test('ignores non-tally sessions', () {
    final form = _session('formkit', [
      <String, dynamic>{'key': 'a', 'image': 'https://x/a.png'},
    ]);
    expect(TallyIconCache.iconUrls([form]), isEmpty);
  });

  test('fetches each icon once and retries failures', () async {
    final fetched = <String>[];
    var offline = true;
    Future<Object?> fetch(String url) async {
      fetched.add(url);
      if (offline && url.endsWith('lion.svg')) throw Exception('offline');
      return null;
    }

    await TallyIconCache.precache([tally], fetch: fetch);
    expect(fetched.length, 3);

    fetched.clear();
    offline = false;
    await TallyIconCache.precache([tally], fetch: fetch);
    expect(fetched, ['https://x/lion.svg']);

    fetched.clear();
    await TallyIconCache.precache([tally], fetch: fetch);
    expect(fetched, isEmpty);
  });
}
