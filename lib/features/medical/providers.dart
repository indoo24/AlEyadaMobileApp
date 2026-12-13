import 'dart:typed_data';

import 'package:flutter_riverpod/flutter_riverpod.dart';

import '../../core/paging/paged_list.dart';
import '../../core/providers.dart';
import 'models.dart';
import 'repository.dart';

final medicalRepositoryProvider = Provider<MedicalRepository>(
  (ref) => MedicalRepository(ref.watch(apiClientProvider)),
);

/// The signed-in account. Every medical provider below watches it, so a
/// different account — or none — starts from nothing: one person's history is
/// never on screen, even for a frame, under another's session. Answers to the
/// old session are refused by the API client as well.
final _accountId = Provider.autoDispose<String?>(
  (ref) => ref.watch(authControllerProvider.select((s) => s.user?.id)),
);

/// Conditions, medications and recent prescriptions. Kept only while a screen
/// shows it; nothing medical is cached on disk.
final clinicalBriefProvider = FutureProvider.autoDispose<ClinicalBrief>((ref) {
  ref.watch(_accountId);
  return ref.watch(medicalRepositoryProvider).brief();
});

/// The medical history, a page at a time.
final medicalRecordsProvider =
    StateNotifierProvider.autoDispose<
      PagedListController<MedicalRecord>,
      PagedListState<MedicalRecord>
    >((ref) {
      ref.watch(_accountId);
      final repo = ref.watch(medicalRepositoryProvider);
      return PagedListController(
        (page) => repo.records(page: page, pageSize: 20),
        idOf: (r) => r.id,
      );
    });

/// One attachment's file, held in memory while it is on screen and dropped
/// when it is closed.
final medicalAttachmentProvider = FutureProvider.autoDispose
    .family<({Uint8List bytes, String? contentType}), String>((ref, id) {
      ref.watch(_accountId);
      return ref.watch(medicalRepositoryProvider).attachment(id);
    });

/// The record with [id], from the pages loaded so far — top level or a
/// correction beneath one. There is no endpoint for a single record.
MedicalRecord? findRecord(List<MedicalRecord> records, String id) {
  for (final r in records) {
    if (r.id == id) return r;
    for (final a in r.amendments) {
      if (a.id == id) return a;
    }
  }
  return null;
}

/// The record a prescription file belongs to, if that record has loaded — so
/// the prescription can name its doctor and open the visit.
MedicalRecord? recordWithAttachment(
  List<MedicalRecord> records,
  String attachmentId,
) {
  for (final r in records) {
    if (r.attachments.any((a) => a.id == attachmentId)) return r;
    for (final a in r.amendments) {
      if (a.attachments.any((x) => x.id == attachmentId)) return a;
    }
  }
  return null;
}
