import 'dart:typed_data';

import '../../core/api/api_client.dart';
import '../../core/api/endpoints.dart';
import '../../core/api/envelope.dart';
import 'models.dart';

/// The patient's own medical history, exactly as `/patients/me/…` offers it.
///
/// Every call is scoped by the server to whoever the token belongs to: no
/// patient id is ever sent, so there is none for a client to change. Write
/// endpoints answer with an echo of what was sent rather than the saved item,
/// so callers reload the brief or the records afterwards instead of trusting a
/// local copy.
class MedicalRepository {
  MedicalRepository(this._api);

  final ApiClient _api;

  /// `YYYY-MM-DD`, the API's date format.
  static String isoDate(DateTime d) =>
      '${d.year.toString().padLeft(4, '0')}-'
      '${d.month.toString().padLeft(2, '0')}-'
      '${d.day.toString().padLeft(2, '0')}';

  Future<ClinicalBrief> brief() async => ClinicalBrief.fromJson(
    unwrapObject(await _api.get(Endpoints.clinicalBrief)),
  );

  // --- conditions -------------------------------------------------------------

  Future<void> addCondition({required String label, DateTime? diagnosedAt}) =>
      _api.post(
        Endpoints.myConditions,
        body: {
          'label': label.trim(),
          if (diagnosedAt != null) 'diagnosed_at': isoDate(diagnosedAt),
        },
      );

  Future<void> resolveCondition(String id, {String note = ''}) =>
      _api.post(Endpoints.conditionResolve(id), body: _note(note));

  Future<void> reactivateCondition(String id, {String note = ''}) =>
      _api.post(Endpoints.conditionReactivate(id), body: _note(note));

  // --- medications ------------------------------------------------------------

  Future<void> addMedication({
    required String name,
    String dosage = '',
    String instructions = '',
  }) => _api.post(
    Endpoints.myMedications,
    body: {
      'name': name.trim(),
      'dosage': dosage.trim(),
      'instructions': instructions.trim(),
    },
  );

  /// A new dose. The name cannot change: a different drug is stopping one
  /// treatment and starting another.
  Future<void> changeMedication(
    String id, {
    String dosage = '',
    String instructions = '',
    String note = '',
  }) => _api.post(
    Endpoints.medicationChange(id),
    body: {
      'dosage': dosage.trim(),
      'instructions': instructions.trim(),
      'note': note.trim(),
    },
  );

  Future<void> stopMedication(String id, {String note = ''}) =>
      _api.post(Endpoints.medicationStop(id), body: _note(note));

  Future<void> reactivateMedication(String id, {String note = ''}) =>
      _api.post(Endpoints.medicationReactivate(id), body: _note(note));

  // --- records ----------------------------------------------------------------

  Future<Paginated<MedicalRecord>> records({
    int page = 1,
    int? pageSize,
  }) async {
    final body = await _api.get(
      Endpoints.myMedicalRecords,
      query: {'page': page, if (pageSize != null) 'page_size': pageSize},
    );
    return unwrapPaginated(body, MedicalRecord.fromJson);
  }

  /// [idempotencyKey] is one per "save" the person meant, reused on retry.
  Future<void> createRecord({
    required String clinicalDescription,
    required DateTime recordDate,
    required String idempotencyKey,
  }) => _api.post(
    Endpoints.myMedicalRecordCreate,
    body: {
      'idempotency_key': idempotencyKey,
      'clinical_description': clinicalDescription.trim(),
      'record_date': isoDate(recordDate),
    },
  );

  /// Correct one of the patient's own records. Only the fields given change.
  Future<void> editRecord(
    String id, {
    String? clinicalDescription,
    String? treatmentText,
    DateTime? recordDate,
  }) => _api.patch(
    Endpoints.myMedicalRecord(id),
    body: {
      if (clinicalDescription != null)
        'clinical_description': clinicalDescription.trim(),
      if (treatmentText != null) 'treatment_text': treatmentText.trim(),
      if (recordDate != null) 'record_date': isoDate(recordDate),
    },
  );

  Future<void> deleteRecord(String id) =>
      _api.delete(Endpoints.myMedicalRecord(id));

  /// Add a correction beneath [id]; the original stays as it was.
  Future<void> amendRecord(
    String id, {
    required String clinicalDescription,
    required String idempotencyKey,
    String treatmentText = '',
    DateTime? recordDate,
  }) => _api.post(
    Endpoints.myMedicalRecordAmend(id),
    body: {
      'idempotency_key': idempotencyKey,
      'clinical_description': clinicalDescription.trim(),
      'treatment_text': treatmentText.trim(),
      if (recordDate != null) 'record_date': isoDate(recordDate),
    },
  );

  // --- attachments --------------------------------------------------------------

  /// An attachment's file, in memory only. Always through the documented
  /// endpoint built from the id — never a path from a response — so the
  /// signed-in session is only ever sent to this API.
  Future<({Uint8List bytes, String? contentType})> attachment(String id) =>
      _api.getBytes(Endpoints.medicalAttachmentDownload(id));

  static Map<String, dynamic> _note(String note) => {'note': note.trim()};
}
