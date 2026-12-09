import 'package:flutter/material.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:fieldlog_mobile/widgets/field_widgets/text_field_widget.dart';
import 'package:fieldlog_mobile/widgets/formkit_renderer.dart';
import 'package:fieldlog_mobile/widgets/surveyjs_renderer.dart';

void main() {
  testWidgets('FormKit shows restored values', (tester) async {
    Map<String, dynamic>? submitted;
    await tester.pumpWidget(
      MaterialApp(
        home: Scaffold(
          body: FormkitRenderer(
            components: const [
              {'type': 'textfield', 'key': 'species', 'label': 'Species'},
              {'type': 'number', 'key': 'count', 'label': 'Count'},
              {
                'type': 'select',
                'key': 'sex',
                'label': 'Sex',
                'data': {
                  'values': [
                    {'label': 'Male', 'value': 'male'},
                    {'label': 'Female', 'value': 'female'},
                  ],
                },
              },
            ],
            initialData: const {'species': 'Lion', 'count': 4, 'sex': 'female'},
            onSubmit: (data) async => submitted = data,
          ),
        ),
      ),
    );
    expect(find.text('Lion'), findsOneWidget);
    expect(find.text('4'), findsOneWidget);
    expect(find.text('Female'), findsOneWidget);
    await tester.tap(find.text('Submit'));
    await tester.pumpAndSettle();
    expect(submitted, {'species': 'Lion', 'count': 4, 'sex': 'female'});
  });

  testWidgets('FormKit drops a removed choice and clamps the slider',
      (tester) async {
    Map<String, dynamic>? submitted;
    await tester.pumpWidget(
      MaterialApp(
        home: Scaffold(
          body: FormkitRenderer(
            components: const [
              {
                'type': 'select',
                'key': 'habitat',
                'label': 'Habitat',
                'data': {
                  'values': [
                    {'label': 'Riverine', 'value': 'riverine'},
                  ],
                },
              },
              {
                'type': 'range',
                'key': 'confidence',
                'label': 'Confidence',
                'min': 0,
                'max': 50,
                'step': 10,
              },
            ],
            initialData: const {'habitat': 'wetland', 'confidence': 70},
            onSubmit: (data) async => submitted = data,
          ),
        ),
      ),
    );
    expect(tester.takeException(), isNull);
    await tester.tap(find.text('Submit'));
    await tester.pumpAndSettle();
    expect(submitted, {'confidence': 50.0});
  });

  testWidgets('FormKit drops a choice removed by a session refresh',
      (tester) async {
    Map<String, dynamic>? latest;
    Widget form(List<String> values) => MaterialApp(
          home: Scaffold(
            body: FormkitRenderer(
              components: [
                {
                  'type': 'select',
                  'key': 'habitat',
                  'label': 'Habitat',
                  'data': {
                    'values': [
                      for (final v in values) {'label': v, 'value': v},
                    ],
                  },
                },
              ],
              initialData: const {'habitat': 'wetland'},
              onDataChanged: (d) => latest = d,
              onSubmit: (_) async {},
            ),
          ),
        );
    await tester.pumpWidget(form(['wetland', 'riverine']));
    expect(find.text('wetland'), findsOneWidget);
    await tester.pumpWidget(form(['riverine']));
    await tester.pump();
    expect(tester.takeException(), isNull);
    expect(find.text('wetland'), findsNothing);
    expect(latest, isNot(contains('habitat')));
  });

  testWidgets('FormKit refresh drops removed fields and keeps unchanged ones',
      (tester) async {
    Map<String, dynamic>? latest;
    Widget form(List<Map<String, dynamic>> extra) => MaterialApp(
          home: Scaffold(
            body: FormkitRenderer(
              components: [
                {'type': 'text', 'key': 'notes', 'label': 'Notes'},
                ...extra,
              ],
              initialData: const {'notes': 'Tracks', 'old': 'gone'},
              onDataChanged: (d) => latest = d,
              onSubmit: (_) async {},
            ),
          ),
        );
    await tester.pumpWidget(
      form([
        {'type': 'text', 'key': 'old', 'label': 'Old'},
      ]),
    );
    final notes = tester.element(find.byType(FieldTextInput).first);
    await tester.pumpWidget(form([]));
    await tester.pump();
    expect(tester.element(find.byType(FieldTextInput)), same(notes));
    expect(latest, {'notes': 'Tracks'});
  });

  testWidgets('SurveyJS reopens on the saved page with its values',
      (tester) async {
    final pages = <int>[];
    await tester.pumpWidget(
      MaterialApp(
        home: Scaffold(
          body: SurveyjsRenderer(
            schema: const {
              'pages': [
                {
                  'name': 'p1',
                  'elements': [
                    {'type': 'text', 'name': 'site', 'title': 'Site'},
                  ],
                },
                {
                  'name': 'p2',
                  'elements': [
                    {'type': 'text', 'name': 'notes', 'title': 'Notes'},
                  ],
                },
              ],
            },
            initialData: const {'site': 'North gate', 'notes': 'Tracks'},
            initialPage: 1,
            onPageChanged: pages.add,
            onSubmit: (_) async {},
          ),
        ),
      ),
    );
    expect(find.text('Tracks'), findsOneWidget);
    expect(find.text('Previous'), findsOneWidget);
    await tester.tap(find.text('Previous'));
    await tester.pumpAndSettle();
    expect(find.text('North gate'), findsOneWidget);
    expect(pages, [0]);
  });
}
