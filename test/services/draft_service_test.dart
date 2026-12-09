import 'dart:convert';
import 'dart:io';
import 'package:flutter_test/flutter_test.dart';
import 'package:shared_preferences/shared_preferences.dart';
import 'package:fieldlog_mobile/models/session.dart';
import 'package:fieldlog_mobile/services/draft_service.dart';

Session _session(int id) => Session(
      id: id,
      name: 'Session $id',
      description: '',
      formConfig: const {'form_mode': 'formkit'},
      isActive: true,
      isPublic: false,
      createdAt: '',
    );

void main() {
  late Directory dir;

  setUp(() {
    SharedPreferences.setMockInitialValues({});
    dir = Directory.systemTemp.createTempSync('draft_test');
  });

  tearDown(() => dir.deleteSync(recursive: true));

  test('saves and restores values and page per session', () async {
    await DraftService.save(_session(1), {'species': 'Lion', 'count': 3}, 2);
    final draft = await DraftService.load(1);
    expect(draft!.data, {'species': 'Lion', 'count': 3});
    expect(draft.page, 2);
    expect(draft.session.name, 'Session 1');
    expect(draft.filledCount, 2);
    expect(await DraftService.load(2), isNull);
  });

  test('empty form removes the draft', () async {
    await DraftService.save(_session(1), {'species': 'Lion'}, 0);
    await DraftService.save(_session(1), {'species': '  ', 'tags': []}, 0);
    expect(await DraftService.load(1), isNull);
    expect(await DraftService.latest(), isNull);
  });

  test('latest returns the most recently saved draft', () async {
    await DraftService.save(_session(1), {'a': 'x'}, 0);
    await Future<void>.delayed(const Duration(milliseconds: 5));
    await DraftService.save(_session(2), {'a': 'y'}, 0);
    expect((await DraftService.latest())!.session.id, 2);
    await DraftService.clear(2);
    expect((await DraftService.latest())!.session.id, 1);
  });

  test('drops attachments whose file is gone and lists kept files', () async {
    final kept = File('${dir.path}/kept.jpg')..writeAsStringSync('x');
    await DraftService.save(_session(1), {
      'photo': {'file_path': kept.path},
      'extra': {'file_path': '${dir.path}/gone.jpg'},
      'notes': 'hi',
    }, 0);
    final draft = await DraftService.load(1);
    expect(draft!.data.keys, containsAll(['photo', 'notes']));
    expect(draft.data.containsKey('extra'), isFalse);
    expect(await DraftService.filePaths(), contains(kept.path));
  });

  test('clearAll deletes drafts and their files', () async {
    final photo = File('${dir.path}/p.jpg')..writeAsStringSync('x');
    await DraftService.save(_session(1), {
      'photo': {'file_path': photo.path},
    }, 0);
    await DraftService.save(_session(2), {'notes': 'hi'}, 0);
    await DraftService.clearAll();
    expect(photo.existsSync(), isFalse);
    expect(await DraftService.latest(), isNull);
  });

  test("hides another user's draft", () async {
    SharedPreferences.setMockInitialValues({
      'form_draft_someone-else_1': jsonEncode({
        'session': _session(1).toJson(),
        'data': {'notes': 'theirs'},
        'page': 0,
        'updated_at': DateTime.now().toIso8601String(),
        'owner': 'someone-else',
      }),
    });
    expect(await DraftService.load(1), isNull);
    expect(await DraftService.latest(), isNull);
  });

  test('latest skips a draft whose only attachment is gone', () async {
    await DraftService.save(_session(1), {
      'photo': {'file_path': '${dir.path}/gone.jpg'},
    }, 0);
    expect(await DraftService.latest(), isNull);
  });
}
