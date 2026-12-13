import 'dart:convert';

import 'package:aleyada_mobile/core/api/api_error.dart';
import 'package:aleyada_mobile/core/utils/idempotency_key.dart';
import 'package:aleyada_mobile/features/medical/models.dart';
import 'package:aleyada_mobile/features/medical/providers.dart';
import 'package:aleyada_mobile/features/medical/repository.dart';
import 'package:aleyada_mobile/features/medical/widgets/attachment_viewer.dart';
import 'package:flutter_test/flutter_test.dart';

import '../fixtures/medical_fixtures.dart';
import '../widget/harness.dart';

void main() {
  group('parsing', () {
    test('the clinical brief: every list, every field the schema has', () {
      final b = ClinicalBrief.fromJson(
        briefJson(
          conditions: [
            conditionJson(
              'c1',
              source: 'doctor',
              doctorName: 'د. سارة',
              attribution: 'شخّصها د. سارة',
              confirmed: true,
              canChangeStatus: false,
            ),
          ],
          resolved: [
            conditionJson('c2', status: 'resolved', statusNote: 'تحسّن'),
          ],
          medications: [
            medicationJson('m1'),
            medicationJson(
              'm2',
              status: 'stopped',
              source: 'doctor',
              prescriberName: 'د. سارة',
            ),
          ],
          prescriptions: [attachmentJson('a1')],
        ),
      );

      final c = b.conditions.single;
      expect(c.id, 'c1');
      expect(c.source, MedicalSource.doctor);
      expect(c.doctorName, 'د. سارة');
      expect(c.attribution, 'شخّصها د. سارة');
      expect(c.isDoctorConfirmed, isTrue);
      expect(c.canChangeStatus, isFalse);
      expect(c.diagnosedAt, DateTime(2025, 1, 10));
      expect(b.resolvedConditions.single.status, ConditionStatus.resolved);
      expect(b.resolvedConditions.single.statusNote, 'تحسّن');

      expect(b.medications.first.isActive, isTrue);
      expect(
        b.medications.first.canChangeDose,
        isTrue,
        reason: 'patient-reported',
      );
      expect(b.medications.first.dosage, '500 مجم');
      expect(b.medications.first.startedAt, DateTime(2025, 2, 1));
      final stopped = b.medications.last;
      expect(stopped.status, MedicationStatus.stopped);
      expect(stopped.canChangeDose, isFalse);
      expect(stopped.prescriberName, 'د. سارة');

      expect(b.recentPrescriptions.single.kind, AttachmentKind.prescription);
      expect(
        b.recentPrescriptions.single.createdAt,
        DateTime.utc(2026, 3, 14, 9),
      );
    });

    test(
      'a doctor-prescribed active medication is not offered a dose change',
      () {
        final m = MedicalMedication.fromJson(
          medicationJson('m', source: 'doctor'),
        );
        expect(m.isActive, isTrue);
        expect(m.canChangeDose, isFalse);
      },
    );

    test('a record, its files, its corrections and its permissions', () {
      final r = MedicalRecord.fromJson(
        recordJson(
          'r1',
          treatment: 'باراسيتامول',
          source: 'doctor',
          doctorName: 'د. سارة',
          booking: 'b-9',
          attachments: [attachmentJson('a1', kind: 'lab_report')],
          amendments: [recordJson('r2', amends: 'r1', description: 'تصحيح')],
          locked: true,
          canEdit: false,
          canAmend: true,
        ),
      );
      expect(r.treatmentText, 'باراسيتامول');
      expect(r.recordDate, DateTime(2026, 3, 14));
      expect(r.booking, 'b-9');
      expect(r.attachments.single.kind, AttachmentKind.labReport);
      expect(r.amendments.single.amends, 'r1');
      expect(r.isLocked, isTrue);
      expect(r.canEdit, isFalse);
      expect(r.canAmend, isTrue);
    });

    test('unknown values degrade; a malformed item is skipped, not fatal', () {
      final b = ClinicalBrief.fromJson({
        'conditions': [
          {'label': 'بلا معرّف'}, // no id
          conditionJson('ok', status: 'something-new'),
          'not an object',
        ],
        'medications': null,
        'recent_prescriptions': [attachmentJson('a', kind: 'video')],
      });
      expect(b.conditions.map((c) => c.id), ['ok']);
      expect(b.conditions.single.status, ConditionStatus.unknown);
      expect(b.medications, isEmpty);
      expect(b.resolvedConditions, isEmpty);
      expect(b.recentPrescriptions.single.kind, AttachmentKind.other);
      expect(
        () => MedicalRecord.fromJson({'clinical_description': 'x'}),
        throwsFormatException,
      );
    });

    test('a record found among pages, and the record a file belongs to', () {
      final records = [
        MedicalRecord.fromJson(
          recordJson(
            'r1',
            amendments: [
              recordJson('r1a', attachments: [attachmentJson('fa')]),
            ],
          ),
        ),
        MedicalRecord.fromJson(
          recordJson('r2', attachments: [attachmentJson('f2')]),
        ),
      ];
      expect(findRecord(records, 'r2')?.id, 'r2');
      expect(findRecord(records, 'r1a')?.id, 'r1a');
      expect(findRecord(records, 'nope'), isNull);
      expect(recordWithAttachment(records, 'f2')?.id, 'r2');
      expect(recordWithAttachment(records, 'fa')?.id, 'r1a');
      expect(recordWithAttachment(records, 'none'), isNull);
    });
  });

  group('repository: exactly the documented requests', () {
    late TestHarness h;
    late MedicalServer server;
    late MedicalRepository repo;

    setUp(() {
      h = TestHarness(refreshToken: 'r');
      server = MedicalServer(h.dio);
      repo = MedicalRepository(h.client);
    });

    Object? bodyOf(String method, String path) =>
        server.to(method, path).single.body;

    test(
      'reads use the caller\'s own paths, with no patient id anywhere',
      () async {
        server.records = [for (var i = 0; i < 3; i++) recordJson('r$i')];
        await repo.brief();
        final page = await repo.records(page: 2, pageSize: 2);
        expect(page.items.single.id, 'r2');
        expect(server.requests.map((r) => r.path), [
          '/patients/me/clinical-brief/',
          '/patients/me/medical-records/',
        ]);
        expect(server.requests.last.query, {'page': 2, 'page_size': 2});
        for (final r in server.requests) {
          expect(jsonEncode(r.query), isNot(contains('patient')));
        }
      },
    );

    test('conditions: add, resolve, reactivate', () async {
      await repo.addCondition(
        label: '  سكري  ',
        diagnosedAt: DateTime(2024, 5, 3),
      );
      await repo.addCondition(label: 'ربو');
      await repo.resolveCondition('c1', note: ' تحسّن ');
      await repo.reactivateCondition('c1');
      final adds = server
          .to('POST', '/patients/me/conditions/')
          .map((r) => r.body)
          .toList();
      expect(adds, [
        {'label': 'سكري', 'diagnosed_at': '2024-05-03'},
        {'label': 'ربو'},
      ]);
      expect(bodyOf('POST', '/patients/me/conditions/c1/resolve/'), {
        'note': 'تحسّن',
      });
      expect(bodyOf('POST', '/patients/me/conditions/c1/reactivate/'), {
        'note': '',
      });
    });

    test('medications: add, change dose (no name), stop, restart', () async {
      await repo.addMedication(
        name: 'ميتفورمين',
        dosage: '500',
        instructions: 'بعد الأكل',
      );
      await repo.changeMedication('m1', dosage: '850', note: 'بأمر الطبيب');
      await repo.stopMedication('m1', note: 'آثار جانبية');
      await repo.reactivateMedication('m1');
      expect(bodyOf('POST', '/patients/me/medications/'), {
        'name': 'ميتفورمين',
        'dosage': '500',
        'instructions': 'بعد الأكل',
      });
      expect(bodyOf('POST', '/patients/me/medications/m1/change/'), {
        'dosage': '850',
        'instructions': '',
        'note': 'بأمر الطبيب',
      });
      expect(bodyOf('POST', '/patients/me/medications/m1/stop/'), {
        'note': 'آثار جانبية',
      });
      expect(bodyOf('POST', '/patients/me/medications/m1/reactivate/'), {
        'note': '',
      });
    });

    test('records: create, edit, amend, delete', () async {
      await repo.createRecord(
        clinicalDescription: ' زيارة ',
        recordDate: DateTime(2026, 1, 2),
        idempotencyKey: 'key-1',
      );
      await repo.editRecord('r1', clinicalDescription: 'معدّل');
      await repo.amendRecord(
        'r1',
        clinicalDescription: 'تصحيح',
        idempotencyKey: 'key-2',
      );
      await repo.deleteRecord('r1');
      expect(bodyOf('POST', '/patients/me/medical-records/create/'), {
        'idempotency_key': 'key-1',
        'clinical_description': 'زيارة',
        'record_date': '2026-01-02',
      });
      expect(bodyOf('PATCH', '/patients/me/medical-records/r1/'), {
        'clinical_description': 'معدّل',
      }, reason: 'only what changed');
      expect(bodyOf('POST', '/patients/me/medical-records/r1/amend/'), {
        'idempotency_key': 'key-2',
        'clinical_description': 'تصحيح',
        'treatment_text': '',
      });
      expect(
        server.to('DELETE', '/patients/me/medical-records/r1/'),
        hasLength(1),
      );
    });

    test(
      'an attachment downloads as bytes from the documented endpoint',
      () async {
        server.files['a1'] = (pngBytes, 'image/png');
        final file = await repo.attachment('a1');
        expect(file.bytes, pngBytes);
        expect(file.contentType, 'image/png');
        expect(
          server.requests.single.path,
          '/medical-records/attachments/a1/download/',
        );
      },
    );

    test(
      'a refused download keeps the server\'s error, though it came as bytes',
      () async {
        server.failures['/medical-records/attachments/a1/download/'] = (
          403,
          utf8.encode(
            jsonEncode({
              'data': null,
              'meta': {},
              'errors': [
                {
                  'code': 'permission_denied',
                  'detail': 'ليس لك',
                  'field': null,
                },
              ],
            }),
          ),
        );
        await expectLater(
          repo.attachment('a1'),
          throwsA(
            isA<ApiException>()
                .having((e) => e.failure, 'failure', ApiFailure.forbidden)
                .having((e) => e.hasCode('permission_denied'), 'code', isTrue),
          ),
        );
      },
    );

    test('a validation error names its field', () async {
      server.failures['/patients/me/conditions/'] = (
        400,
        {
          'data': null,
          'meta': {},
          'errors': [
            {'code': 'blank', 'detail': 'مطلوب', 'field': 'label'},
          ],
        },
      );
      await expectLater(
        repo.addCondition(label: 'x'),
        throwsA(
          isA<ApiException>().having((e) => e.fieldErrors, 'fields', {
            'label': 'مطلوب',
          }),
        ),
      );
    });
  });

  test('idempotency keys are random version-4 UUIDs', () {
    final keys = {for (var i = 0; i < 50; i++) newIdempotencyKey()};
    expect(keys, hasLength(50));
    for (final k in keys) {
      expect(
        k,
        matches(
          RegExp(
            r'^[0-9a-f]{8}-[0-9a-f]{4}-4[0-9a-f]{3}-[89ab][0-9a-f]{3}-[0-9a-f]{12}$',
          ),
        ),
      );
    }
  });

  test('dates go out as YYYY-MM-DD', () {
    expect(MedicalRepository.isoDate(DateTime(2026, 3, 4)), '2026-03-04');
  });

  test('images are recognised by type or by signature; PDFs are not', () {
    expect(isPreviewableImage(pngBytes, 'image/png'), isTrue);
    expect(isPreviewableImage(pngBytes, 'application/octet-stream'), isTrue);
    expect(isPreviewableImage(pngBytes, null), isTrue);
    final pdf = utf8.encode('%PDF-1.7 ...');
    expect(isPreviewableImage(pdf, 'application/pdf'), isFalse);
    expect(isPreviewableImage(pdf, 'application/octet-stream'), isFalse);
    expect(isPreviewableImage(utf8.encode('<svg/>'), 'image/svg+xml'), isFalse);
  });
}
