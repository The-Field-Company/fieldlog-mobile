import 'package:flutter/material.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:fieldlog_mobile/widgets/discard_guard.dart';
import 'package:fieldlog_mobile/widgets/formkit_renderer.dart';

void main() {
  late bool dirty;
  late int discards;

  Future<void> openForm(WidgetTester tester) async {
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
                      child: Scaffold(
                        appBar: AppBar(title: const Text('Form')),
                        body: FormkitRenderer(
                          components: const [
                            {'type': 'textfield', 'key': 'notes', 'label': 'Notes'},
                          ],
                          onSubmit: (_) async {},
                          onDataChanged: (data) => dirty =
                              (data['notes'] as String?)?.isNotEmpty ?? false,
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
    dirty = false;
    discards = 0;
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
}
