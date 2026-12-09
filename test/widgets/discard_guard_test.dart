import 'package:flutter/material.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:shared_preferences/shared_preferences.dart';
import 'package:fieldlog_mobile/models/session.dart';
import 'package:fieldlog_mobile/services/draft_service.dart';
import 'package:fieldlog_mobile/widgets/discard_guard.dart';
import 'package:fieldlog_mobile/widgets/formkit_renderer.dart';

void main() {
  late bool dirty;
  late int discards;
  late bool busy;
  late int saves;
  late bool canSave;
  late Map<String, dynamic> data;

  final session = Session(
    id: 1,
    name: 'Session 1',
    description: '',
    formConfig: const {'form_mode': 'formkit'},
    isActive: true,
    isPublic: false,
    createdAt: '',
  );

  Future<void> openForm(
    WidgetTester tester, {
    bool drafts = false,
    Map<String, dynamic>? restored,
  }) async {
    await tester.pumpWidget(
      MaterialApp(
        home: Builder(
          builder: (context) => Scaffold(
            body: Center(
              child: ElevatedButton(
                onPressed: () => Navigator.push(
                  context,
                  MaterialPageRoute<void>(
                    builder: (_) => DiscardGuard(
                      needsConfirm: () => dirty,
                      onDiscard: () async => discards++,
                      isBusy: () => busy,
                      onSaveDraft: drafts
                          ? () async {
                              saves++;
                              await DraftService.save(session, data, 0);
                            }
                          : null,
                      canSaveDraft: () => canSave,
                      child: Scaffold(
                        appBar: AppBar(title: const Text('Form')),
                        body: FormkitRenderer(
                          components: const [
                            {'type': 'textfield', 'key': 'notes', 'label': 'Notes'},
                          ],
                          initialData: restored,
                          onSubmit: (_) async {
                            busy = true;
                            await Future<void>.delayed(
                              const Duration(seconds: 5),
                            );
                            busy = false;
                          },
                          onDataChanged: (d) {
                            data = d;
                            dirty =
                                (d['notes'] as String?)?.isNotEmpty ?? false;
                          },
                        ),
                      ),
                    ),
                  ),
                ),
                child: const Text('Open'),
              ),
            ),
          ),
        ),
      ),
    );
    await tester.tap(find.text('Open'));
    await tester.pumpAndSettle();
  }

  setUp(() {
    SharedPreferences.setMockInitialValues({});
    data = {};
    dirty = false;
    discards = 0;
    busy = false;
    saves = 0;
    canSave = true;
  });

  testWidgets('empty form leaves at once', (tester) async {
    await openForm(tester);
    await tester.pageBack();
    await tester.pumpAndSettle();
    expect(find.text('Open'), findsOneWidget);
    expect(find.text('Discard this observation?'), findsNothing);
  });

  testWidgets('filled form asks; Keep editing stays', (tester) async {
    await openForm(tester);
    await tester.enterText(find.byType(TextFormField), 'zebra');
    await tester.pageBack();
    await tester.pumpAndSettle();
    expect(find.text('Discard this observation?'), findsOneWidget);
    await tester.tap(find.text('Keep editing'));
    await tester.pumpAndSettle();
    expect(find.text('Form'), findsOneWidget);
    expect(find.text('zebra'), findsOneWidget);
    expect(discards, 0);
    expect(find.text('Save as draft'), findsNothing);
  });

  testWidgets('Save as draft keeps the value for the next open',
      (tester) async {
    await openForm(tester, drafts: true);
    await tester.enterText(find.byType(TextFormField), 'zebra');
    await tester.pageBack();
    await tester.pumpAndSettle();
    expect(find.text('Leave this observation?'), findsOneWidget);
    await tester.tap(find.text('Save as draft'));
    await tester.pumpAndSettle();
    expect(find.text('Open'), findsOneWidget);
    expect(saves, 1);
    expect(discards, 0);

    final draft = await DraftService.load(session.id);
    expect(draft!.data, {'notes': 'zebra'});
    await openForm(tester, drafts: true, restored: draft.data);
    expect(find.text('zebra'), findsOneWidget);

    await DraftService.clear(session.id);
    expect(await DraftService.load(session.id), isNull);
  });

  testWidgets('Save as draft is hidden while it cannot keep the data',
      (tester) async {
    canSave = false;
    await openForm(tester, drafts: true);
    await tester.enterText(find.byType(TextFormField), 'zebra');
    await tester.pageBack();
    await tester.pumpAndSettle();
    expect(find.text('Discard this observation?'), findsOneWidget);
    expect(find.text('Save as draft'), findsNothing);
  });

  testWidgets('filled form asks; Discard leaves', (tester) async {
    await openForm(tester);
    await tester.enterText(find.byType(TextFormField), 'zebra');
    await tester.binding.handlePopRoute();
    await tester.pumpAndSettle();
    expect(find.text('Discard this observation?'), findsOneWidget);
    await tester.tap(find.text('Discard'));
    await tester.pumpAndSettle();
    expect(find.text('Open'), findsOneWidget);
    expect(discards, 1);
  });

  testWidgets('Back is ignored while submitting', (tester) async {
    await openForm(tester);
    await tester.enterText(find.byType(TextFormField), 'zebra');
    await tester.tap(find.text('Submit'));
    await tester.pump();
    await tester.binding.handlePopRoute();
    await tester.pump(const Duration(seconds: 1));
    expect(find.text('Discard this observation?'), findsNothing);
    expect(find.text('Form'), findsOneWidget);
    expect(discards, 0);
    await tester.pump(const Duration(seconds: 5));
    await tester.pumpAndSettle();
    await tester.binding.handlePopRoute();
    await tester.pumpAndSettle();
    expect(find.text('Discard this observation?'), findsOneWidget);
  });
}
