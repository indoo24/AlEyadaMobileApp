import 'dart:async';
import 'dart:convert';

import 'package:aleyada_mobile/app/router.dart';
import 'package:aleyada_mobile/core/auth/models.dart';
import 'package:aleyada_mobile/core/providers.dart';
import 'package:aleyada_mobile/core/theme/app_theme.dart';
import 'package:aleyada_mobile/core/widgets/async_value_view.dart';
import 'package:aleyada_mobile/features/medical/medical_history_screen.dart';
import 'package:aleyada_mobile/features/medical/medical_record_screen.dart';
import 'package:aleyada_mobile/features/medical/repository.dart';
import 'package:aleyada_mobile/features/medical/widgets/attachment_viewer.dart';
import 'package:aleyada_mobile/l10n/app_localizations.dart';
import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:go_router/go_router.dart';
import 'package:shared_preferences/shared_preferences.dart';

import '../fixtures/management_fixtures.dart' show patientUser;
import '../fixtures/medical_fixtures.dart';
import 'harness.dart';

void main() {
  late TestHarness h;
  late MedicalServer server;
  late ProviderContainer container;

  setUpAll(() async {
    final cairo = FontLoader('Cairo')
      ..addFont(rootBundle.load('assets/fonts/Cairo-Variable.ttf'));
    await cairo.load();
  });

  setUp(() async {
    SharedPreferences.setMockInitialValues({});
    h = TestHarness();
    server = MedicalServer(h.dio)..me = patientUser(id: 'patient-a');
    container = ProviderContainer(overrides: h.overrides);
    await container
        .read(authControllerProvider.notifier)
        .adoptSession(
          const AuthTokens(access: 'a', refresh: 'r'),
          user: Me.fromJson(patientUser(id: 'patient-a')),
        );
  });

  tearDown(() => container.dispose());

  Future<void> settle(WidgetTester tester, [int steps = 10]) async {
    for (var i = 0; i < steps; i++) {
      await tester.pump(const Duration(milliseconds: 100));
    }
  }

  Future<void> pump(
    WidgetTester tester, {
    Locale locale = const Locale('ar'),
    Size size = const Size(390, 844),
    double textScale = 1,
  }) async {
    tester.view
      ..physicalSize = size * 2
      ..devicePixelRatio = 2;
    addTearDown(tester.view.reset);
    final router = GoRouter(
      initialLocation: Routes.medicalHistory,
      routes: [
        GoRoute(
          path: Routes.medicalHistory,
          builder: (_, __) => const MedicalHistoryScreen(),
        ),
        GoRoute(
          path: Routes.medicalRecord,
          builder: (_, s) => MedicalRecordScreen(id: s.pathParameters['id']!),
        ),
        GoRoute(
          path: Routes.bookingDetail,
          builder: (_, s) =>
              Scaffold(body: Text('booking ${s.pathParameters['id']}')),
        ),
      ],
    );
    await tester.pumpWidget(
      UncontrolledProviderScope(
        container: container,
        child: MaterialApp.router(
          routerConfig: router,
          locale: locale,
          theme: AppTheme.light(),
          localizationsDelegates: L.localizationsDelegates,
          supportedLocales: L.supportedLocales,
          builder: (context, child) => MediaQuery(
            data: MediaQuery.of(
              context,
            ).copyWith(textScaler: TextScaler.linear(textScale)),
            child: child!,
          ),
        ),
      ),
    );
    await settle(tester);
  }

  Future<void> tap(WidgetTester tester, Finder f) async {
    await tester.ensureVisible(f);
    await tester.pump();
    await tester.tap(f);
    await settle(tester);
  }

  Finder inSheet(Finder f) =>
      find.descendant(of: find.byType(BottomSheet), matching: f);

  /// The "more" menu on the summary row titled [title].
  Finder menuOf(String title) => find.descendant(
    of: find.ancestor(of: find.text(title), matching: find.byType(Row)).first,
    matching: find.byType(PopupMenuButton<int>),
  );

  Future<void> choose(WidgetTester tester, String title, String action) async {
    await tap(tester, menuOf(title));
    await tap(tester, find.text(action).last);
  }

  Future<void> enter(WidgetTester tester, String label, String text) async {
    final field = find.descendant(
      of: find
          .ancestor(of: find.text(label), matching: find.byType(Column))
          .first,
      matching: find.byType(EditableText),
    );
    await tester.enterText(field.first, text);
    await tester.pump();
  }

  Iterable<Object?> bodies(String method, String path) =>
      server.to(method, path).map((r) => r.body);

  void doctorHistory() {
    server.brief = briefJson(
      conditions: [
        conditionJson(
          'c1',
          label: 'سكري من النوع الثاني',
          source: 'doctor',
          doctorName: 'د. سارة علي',
          attribution: 'شخّصها د. سارة علي',
          confirmed: true,
          canChangeStatus: false,
        ),
        conditionJson('c2', label: 'صداع نصفي'),
      ],
      resolved: [
        conditionJson('c3', label: 'التهاب الحلق', status: 'resolved'),
      ],
      medications: [
        medicationJson('m1', name: 'فيتامين د'),
        medicationJson(
          'm2',
          name: 'ميتفورمين',
          source: 'doctor',
          prescriberName: 'د. سارة علي',
          attribution: 'وصفه د. سارة علي',
        ),
        medicationJson('m3', name: 'إيبوبروفين', status: 'stopped'),
      ],
      prescriptions: [attachmentJson('rx1')],
    );
    server.records = [
      recordJson(
        'r1',
        description: 'متابعة السكر. النتائج مستقرة.',
        treatment: 'الاستمرار على ميتفورمين ٨٥٠ مجم.',
        source: 'doctor',
        doctorName: 'د. سارة علي',
        attribution: 'وثّقه د. سارة علي',
        confirmed: true,
        booking: 'b-9',
        attachments: [attachmentJson('rx1')],
        locked: true,
        canEdit: false,
        canAmend: true,
      ),
      recordJson(
        'r2',
        description: 'زكام خفيف تحسّن خلال أيام.',
        recordDate: '2026-02-01',
      ),
    ];
  }

  group('the summary and history', () {
    testWidgets(
      'empty: every section says so, and only the caller\'s own paths are read',
      (tester) async {
        await pump(tester);

        expect(find.text('التاريخ الطبي'), findsOneWidget);
        expect(
          find.text('ملخص حالتك الحالية وسجل زياراتك ووصفاتك.'),
          findsOneWidget,
        );
        expect(find.text('الملخص الطبي'), findsOneWidget);
        expect(find.text('لا توجد حالات مسجّلة.'), findsOneWidget);
        expect(find.text('لا توجد أدوية مسجّلة.'), findsOneWidget);
        expect(find.text('لا توجد روشتات.'), findsOneWidget);
        expect(find.text('التاريخ المرضي'), findsOneWidget);
        expect(find.text('لا توجد سجلات طبية بعد.'), findsOneWidget);
        expect(server.requests.map((r) => r.path).toSet(), {
          '/patients/me/clinical-brief/',
          '/patients/me/medical-records/',
        });
        expect(tester.takeException(), isNull);
      },
    );

    testWidgets('shows the server\'s data, with who each item came from', (
      tester,
    ) async {
      doctorHistory();
      await pump(tester);

      // Conditions: provenance in the server's own words.
      expect(find.text('سكري من النوع الثاني'), findsOneWidget);
      expect(find.textContaining('شخّصها د. سارة علي'), findsOneWidget);
      expect(find.text('مؤكَّد من الطبيب'), findsWidgets);
      expect(find.text('حالات سابقة (1)'), findsOneWidget);
      expect(find.text('التهاب الحلق'), findsNothing, reason: 'folded away');
      await tap(tester, find.text('حالات سابقة (1)'));
      expect(find.text('التهاب الحلق'), findsOneWidget);

      // Medications, current and past.
      expect(find.text('فيتامين د'), findsOneWidget);
      expect(find.text('ميتفورمين'), findsOneWidget);
      expect(find.text('أدوية سابقة (1)'), findsOneWidget);

      // The prescription names its doctor through the record it belongs to.
      final rx = find
          .ancestor(of: find.text('روشتة'), matching: find.byType(Row))
          .first;
      expect(
        find.descendant(of: rx, matching: find.textContaining('د. سارة علي')),
        findsOneWidget,
      );

      // Records.
      await tester.scrollUntilVisible(
        find.text('زكام خفيف تحسّن خلال أيام.'),
        300,
        scrollable: find.byType(Scrollable).first,
      );
      expect(find.text('14 مارس 2026'), findsOneWidget);
      expect(find.text('مرفقات: 1'), findsOneWidget);
      expect(tester.takeException(), isNull);
    });

    testWidgets('a failing summary says so on its own; retry recovers it', (
      tester,
    ) async {
      doctorHistory();
      server.failures['/patients/me/clinical-brief/'] = (500, null);
      await pump(tester);

      expect(find.text('تعذّر تحميل هذا القسم.'), findsOneWidget);
      expect(find.text('لا توجد روشتات.'), findsNothing);
      // The history still loaded.
      await tester.scrollUntilVisible(
        find.text('زكام خفيف تحسّن خلال أيام.'),
        300,
        scrollable: find.byType(Scrollable).first,
      );

      server.failures.clear();
      await tap(tester, find.text('إعادة المحاولة'));
      expect(find.text('تعذّر تحميل هذا القسم.'), findsNothing);
      expect(find.text('سكري من النوع الثاني'), findsOneWidget);
    });

    testWidgets('failing records say so; retry recovers them', (tester) async {
      doctorHistory();
      server.failures['GET /patients/me/medical-records/'] = (500, null);
      await pump(tester);
      await tester.scrollUntilVisible(
        find.text('إعادة المحاولة'),
        300,
        scrollable: find.byType(Scrollable).first,
      );
      server.failures.clear();
      await tap(tester, find.text('إعادة المحاولة'));
      expect(find.text('زكام خفيف تحسّن خلال أيام.'), findsOneWidget);
    });

    testWidgets('more records load as the list is scrolled', (tester) async {
      server.records = [
        for (var i = 1; i <= 25; i++)
          recordJson('r$i', description: 'سجل رقم $i'),
      ];
      await pump(tester);
      await tester.scrollUntilVisible(
        find.text('سجل رقم 25'),
        400,
        scrollable: find.byType(Scrollable).first,
      );
      expect(
        server
            .to('GET', '/patients/me/medical-records/')
            .map((r) => r.query['page']),
        [1, 2],
      );
    });
  });

  group('conditions and medications', () {
    testWidgets(
      'adding a condition: checked first, the server\'s field error, then saved',
      (tester) async {
        await pump(tester);
        await tap(tester, find.text('إضافة حالة'));

        await tap(tester, inSheet(find.widgetWithText(FilledButton, 'حفظ')));
        expect(inSheet(find.text('هذا الحقل مطلوب.')), findsOneWidget);
        expect(bodies('POST', '/patients/me/conditions/'), isEmpty);

        await enter(tester, 'اسم الحالة', 'ربو');
        server.failures['/patients/me/conditions/'] = (
          400,
          {
            'data': null,
            'meta': {},
            'errors': [
              {
                'code': 'invalid',
                'detail': 'هذه الحالة مسجّلة بالفعل.',
                'field': 'label',
              },
            ],
          },
        );
        await tap(tester, inSheet(find.widgetWithText(FilledButton, 'حفظ')));
        expect(inSheet(find.text('هذه الحالة مسجّلة بالفعل.')), findsOneWidget);

        server
          ..failures.clear()
          ..brief = briefJson(conditions: [conditionJson('c9', label: 'ربو')]);
        await tap(tester, inSheet(find.widgetWithText(FilledButton, 'حفظ')));
        expect(bodies('POST', '/patients/me/conditions/').last, {
          'label': 'ربو',
        });
        expect(find.byType(BottomSheet), findsNothing);
        expect(find.text('تم الحفظ.'), findsOneWidget);
        expect(
          find.text('ربو'),
          findsOneWidget,
          reason: 'reloaded from the server',
        );
        expect(server.to('GET', '/patients/me/clinical-brief/'), hasLength(2));
      },
    );

    testWidgets(
      'resolve is offered only where the server allows, and sends the note',
      (tester) async {
        doctorHistory();
        await pump(tester);
        expect(
          menuOf('سكري من النوع الثاني'),
          findsNothing,
          reason: 'can_change_status: false',
        );

        await choose(tester, 'صداع نصفي', 'تم الشفاء منها');
        await enter(tester, 'ملاحظة (اختياري)', 'لم يتكرر منذ شهر');
        await tap(
          tester,
          inSheet(find.widgetWithText(FilledButton, 'تم الشفاء منها')),
        );
        expect(bodies('POST', '/patients/me/conditions/c2/resolve/').single, {
          'note': 'لم يتكرر منذ شهر',
        });
      },
    );

    testWidgets('a dose change only on what the patient reported; stop on any', (
      tester,
    ) async {
      doctorHistory();
      await pump(tester);

      await tap(tester, menuOf('ميتفورمين'));
      expect(
        find.text('تغيير الجرعة'),
        findsNothing,
        reason: 'prescribed by a doctor',
      );
      expect(find.text('إيقاف الدواء'), findsOneWidget);
      await tester.tapAt(const Offset(10, 10)); // close the menu
      await settle(tester);

      await choose(tester, 'فيتامين د', 'تغيير الجرعة');
      // The name is shown, not editable: a different drug is a new medication.
      final name = tester.widget<TextField>(
        find
            .descendant(
              of: find.byType(BottomSheet),
              matching: find.byType(TextField),
            )
            .first,
      );
      expect(name.enabled, isFalse);
      await enter(tester, 'الجرعة (اختياري)', '1000 وحدة');
      await tap(tester, inSheet(find.widgetWithText(FilledButton, 'حفظ')));
      expect(bodies('POST', '/patients/me/medications/m1/change/').single, {
        'dosage': '1000 وحدة',
        'instructions': 'قرص بعد الإفطار',
        'note': '',
      });

      await choose(tester, 'ميتفورمين', 'إيقاف الدواء');
      await tap(
        tester,
        inSheet(find.widgetWithText(FilledButton, 'إيقاف الدواء')),
      );
      expect(bodies('POST', '/patients/me/medications/m2/stop/').single, {
        'note': '',
      });
    });
  });

  group('records', () {
    testWidgets(
      'adding a record: required text, today\'s date, one key across a retry',
      (tester) async {
        await pump(tester);
        await tap(tester, find.text('إضافة سجل طبي'));
        await tap(tester, inSheet(find.widgetWithText(FilledButton, 'حفظ')));
        expect(inSheet(find.text('هذا الحقل مطلوب.')), findsOneWidget);

        await enter(tester, 'ماذا حدث؟', 'كشف عيون دوري، النظر سليم.');
        server.failures['/patients/me/medical-records/create/'] = (500, null);
        await tap(tester, inSheet(find.widgetWithText(FilledButton, 'حفظ')));
        expect(
          find.byType(BottomSheet),
          findsOneWidget,
          reason: 'still open to retry',
        );

        server
          ..failures.clear()
          ..records = [
            recordJson('n1', description: 'كشف عيون دوري، النظر سليم.'),
          ];
        await tap(tester, inSheet(find.widgetWithText(FilledButton, 'حفظ')));

        final sent = bodies(
          'POST',
          '/patients/me/medical-records/create/',
        ).toList();
        expect(sent, hasLength(2));
        final first = sent.first! as Map, second = sent.last! as Map;
        expect(
          first['idempotency_key'],
          second['idempotency_key'],
          reason: 'one intent',
        );
        expect(
          second['record_date'],
          MedicalRepository.isoDate(DateTime.now()),
        );
        expect(second['clinical_description'], 'كشف عيون دوري، النظر سليم.');
        expect(find.byType(BottomSheet), findsNothing);
        expect(find.text('كشف عيون دوري، النظر سليم.'), findsOneWidget);
      },
    );

    testWidgets(
      'a doctor\'s record: full content, its visit, and only a correction allowed',
      (tester) async {
        doctorHistory();
        await pump(tester);
        await tester.scrollUntilVisible(
          find.text('متابعة السكر. النتائج مستقرة.'),
          300,
          scrollable: find.byType(Scrollable).first,
        );
        await tap(tester, find.text('متابعة السكر. النتائج مستقرة.'));

        expect(find.text('السجل الطبي'), findsOneWidget);
        expect(find.text('الاستمرار على ميتفورمين ٨٥٠ مجم.'), findsOneWidget);
        expect(find.text('هذا السجل مقفل ولا يمكن تعديله.'), findsOneWidget);
        expect(find.text('روشتة'), findsOneWidget);

        await tap(tester, find.byTooltip('خيارات'));
        expect(find.text('إضافة تصحيح'), findsOneWidget);
        expect(find.text('تعديل'), findsNothing);
        expect(find.text('حذف'), findsNothing);
        await tap(tester, find.text('إضافة تصحيح'));
        await enter(tester, 'ماذا حدث؟', 'الجرعة الصحيحة ١٠٠٠ مجم.');
        await tap(tester, inSheet(find.widgetWithText(FilledButton, 'حفظ')));
        final amend =
            bodies('POST', '/patients/me/medical-records/r1/amend/').single!
                as Map;
        expect(amend['clinical_description'], 'الجرعة الصحيحة ١٠٠٠ مجم.');
        expect(amend['idempotency_key'], isNotEmpty);

        await tap(tester, find.text('عرض الحجز'));
        expect(find.text('booking b-9'), findsOneWidget);
      },
    );

    testWidgets('editing one\'s own record sends the corrected fields', (
      tester,
    ) async {
      doctorHistory();
      await pump(tester);
      await tester.scrollUntilVisible(
        find.text('زكام خفيف تحسّن خلال أيام.'),
        300,
        scrollable: find.byType(Scrollable).first,
      );
      await tap(tester, find.text('زكام خفيف تحسّن خلال أيام.'));
      await tap(tester, find.byTooltip('خيارات'));
      await tap(tester, find.text('تعديل'));
      await enter(tester, 'ماذا حدث؟', 'زكام خفيف، تحسّن خلال ثلاثة أيام.');
      await tap(tester, inSheet(find.widgetWithText(FilledButton, 'حفظ')));
      expect(bodies('PATCH', '/patients/me/medical-records/r2/').single, {
        'clinical_description': 'زكام خفيف، تحسّن خلال ثلاثة أيام.',
        'record_date': '2026-02-01',
      });
    });

    testWidgets(
      'delete asks first: cancel sends nothing; confirm deletes and returns',
      (tester) async {
        doctorHistory();
        await pump(tester);
        await tester.scrollUntilVisible(
          find.text('زكام خفيف تحسّن خلال أيام.'),
          300,
          scrollable: find.byType(Scrollable).first,
        );
        await tap(tester, find.text('زكام خفيف تحسّن خلال أيام.'));

        await tap(tester, find.byTooltip('خيارات'));
        await tap(tester, find.text('حذف'));
        expect(find.text('حذف هذا السجل؟'), findsOneWidget);
        await tap(tester, find.text('إلغاء'));
        expect(
          server.to('DELETE', '/patients/me/medical-records/r2/'),
          isEmpty,
        );

        server.records.removeLast();
        await tap(tester, find.byTooltip('خيارات'));
        await tap(tester, find.text('حذف'));
        await tap(tester, find.widgetWithText(FilledButton, 'حذف'));
        expect(
          server.to('DELETE', '/patients/me/medical-records/r2/'),
          hasLength(1),
        );
        expect(find.byType(MedicalRecordScreen), findsNothing);
        expect(find.text('تم حذف السجل.'), findsOneWidget);
        expect(find.text('زكام خفيف تحسّن خلال أيام.'), findsNothing);
      },
    );
  });

  group('attachments', () {
    testWidgets(
      'an image opens in the app; a PDF says it can\'t; a failure can be retried',
      (tester) async {
        doctorHistory();
        server.brief = briefJson(
          prescriptions: [
            attachmentJson('img'),
            attachmentJson('pdf'),
            attachmentJson('bad'),
          ],
        );
        server.files['img'] = (pngBytes, 'image/png');
        server.files['pdf'] = (utf8.encode('%PDF-1.7'), 'application/pdf');
        await pump(tester);

        Future<void> open(int i) => tap(tester, find.text('روشتة').at(i));
        Future<void> close() async {
          await tester.binding.handlePopRoute();
          await settle(tester);
        }

        await open(0);
        expect(find.byType(AttachmentViewer), findsOneWidget);
        expect(find.byType(Image), findsOneWidget);
        expect(
          server.requests.last.path,
          '/medical-records/attachments/img/download/',
        );
        await close();

        await open(1);
        expect(
          find.text('لا يمكن عرض هذا النوع من الملفات داخل التطبيق.'),
          findsOneWidget,
        );
        await close();

        server.failures['/medical-records/attachments/bad/download/'] = (
          500,
          null,
        );
        await open(2);
        expect(find.byType(AppErrorView), findsOneWidget);
        server
          ..failures.clear()
          ..files['bad'] = (pngBytes, 'image/png');
        await tap(tester, find.text('إعادة المحاولة'));
        expect(find.byType(Image), findsOneWidget);
      },
    );
  });

  group('sessions', () {
    testWidgets(
      'another account never sees the previous one\'s history, even late',
      (tester) async {
        server.briefByToken['Bearer a'] = briefJson(
          conditions: [conditionJson('ca', label: 'حالة الحساب الأول')],
        );
        server.briefByToken['Bearer b'] = briefJson(
          conditions: [conditionJson('cb', label: 'حالة الحساب الثاني')],
        );
        // The first account's summary is still on its way…
        final gate = server.gates['/patients/me/clinical-brief/'] =
            Completer<void>();
        await pump(tester);

        // …when someone else signs in.
        final switched = container
            .read(authControllerProvider.notifier)
            .adoptSession(
              const AuthTokens(access: 'b', refresh: 'rb'),
              user: Me.fromJson(patientUser(id: 'patient-b')),
            );
        await settle(tester, 3);
        await switched;
        gate.complete();
        for (var i = 0; i < 10; i++) {
          await tester.pump(const Duration(milliseconds: 100));
          expect(find.text('حالة الحساب الأول'), findsNothing);
        }
        expect(find.text('حالة الحساب الثاني'), findsOneWidget);
      },
    );
  });

  group('layout', () {
    for (final locale in const [Locale('ar'), Locale('en')]) {
      testWidgets(
        '${locale.languageCode}: a small phone at the largest text size, no overflow',
        (tester) async {
          doctorHistory();
          await pump(
            tester,
            locale: locale,
            size: const Size(320, 640),
            textScale: 2.0,
          );
          expect(
            find.text(
              locale.languageCode == 'ar' ? 'التاريخ الطبي' : 'Medical history',
            ),
            findsOneWidget,
          );
          // The record text is the API's own (Arabic) in either language.
          const record = 'متابعة السكر. النتائج مستقرة.';
          await tester.scrollUntilVisible(
            find.text(record),
            300,
            scrollable: find.byType(Scrollable).first,
          );
          expect(tester.takeException(), isNull);

          // Its details, scrolled to the end.
          await tap(tester, find.text(record));
          expect(find.byType(MedicalRecordScreen), findsOneWidget);
          await tester.drag(
            find.byType(Scrollable).first,
            const Offset(0, -3000),
          );
          await settle(tester);
          expect(tester.takeException(), isNull);

          // And the history, to the end.
          await tester.binding.handlePopRoute();
          await settle(tester);
          await tester.drag(
            find.byType(Scrollable).first,
            const Offset(0, -3000),
          );
          await settle(tester);
          expect(tester.takeException(), isNull);
        },
      );
    }

    testWidgets(
      'every form at the largest text size, keyboard up: no overflow, '
      'save reachable',
      (tester) async {
        doctorHistory();
        await pump(tester, size: const Size(320, 640), textScale: 2.0);
        tester.view.viewInsets = const FakeViewPadding(bottom: 280 * 2);
        addTearDown(tester.view.resetViewInsets);

        for (final open in ['إضافة حالة', 'إضافة دواء', 'إضافة سجل طبي']) {
          await tester.scrollUntilVisible(
            find.text(open),
            200,
            scrollable: find.byType(Scrollable).first,
          );
          await tap(tester, find.text(open));
          expect(find.byType(BottomSheet), findsOneWidget, reason: open);
          final save = inSheet(find.widgetWithText(FilledButton, 'حفظ'));
          await tester.ensureVisible(save);
          await settle(tester, 3);
          expect(
            tester.getRect(save).bottom,
            lessThanOrEqualTo(640 - 280),
            reason: open,
          );
          expect(tester.takeException(), isNull, reason: open);
          await tester.binding.handlePopRoute();
          await settle(tester);
          await tester.drag(
            find.byType(Scrollable).first,
            const Offset(0, 3000),
          );
          await settle(tester);
        }
      },
    );

    testWidgets('English reads left to right', (tester) async {
      await pump(tester, locale: const Locale('en'));
      expect(find.text('Medical summary'), findsOneWidget);
      expect(find.text('No conditions recorded.'), findsOneWidget);
      expect(
        Directionality.of(tester.element(find.text('Medical summary'))),
        TextDirection.ltr,
      );
    });
  });
}
