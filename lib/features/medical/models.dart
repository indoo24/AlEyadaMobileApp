import '../../core/api/envelope.dart';

/// Who an item came from. The backend also sends the words to show beside it
/// ([attribution]), so "patient reported" never quietly reads as "diagnosed".
enum MedicalSource {
  doctor,
  patient,
  unknown;

  static MedicalSource parse(Object? v) => switch (v) {
    'doctor' => MedicalSource.doctor,
    'patient' => MedicalSource.patient,
    _ => MedicalSource.unknown,
  };
}

enum ConditionStatus {
  active,
  resolved,
  unknown;

  static ConditionStatus parse(Object? v) => switch (v) {
    'active' => ConditionStatus.active,
    'resolved' => ConditionStatus.resolved,
    _ => ConditionStatus.unknown,
  };
}

enum MedicationStatus {
  active,
  stopped,
  superseded,
  unknown;

  static MedicationStatus parse(Object? v) => switch (v) {
    'active' => MedicationStatus.active,
    'stopped' => MedicationStatus.stopped,
    'superseded' => MedicationStatus.superseded,
    _ => MedicationStatus.unknown,
  };
}

/// What a clinical file is. Anything unrecognised reads as [other].
enum AttachmentKind {
  prescription,
  labReport,
  imaging,
  other;

  static AttachmentKind parse(Object? v) => switch (v) {
    'prescription' => AttachmentKind.prescription,
    'lab_report' => AttachmentKind.labReport,
    'imaging' => AttachmentKind.imaging,
    _ => AttachmentKind.other,
  };
}

/// The id every medical item must have; an item without one is malformed.
String _id(Map<String, dynamic> j) {
  final id = parseString(j['id']);
  if (id.isEmpty) throw const FormatException('A medical item has no id.');
  return id;
}

/// A date-only field (`YYYY-MM-DD`) as a calendar day, with no time zone.
DateTime? _day(Object? v) {
  if (v is! String || v.isEmpty) return null;
  final d = DateTime.tryParse(v);
  return d == null ? null : DateTime(d.year, d.month, d.day);
}

/// Parse each item of [raw] that is an object, skipping malformed ones rather
/// than losing the whole list to one bad entry.
List<T> _listOf<T>(Object? raw, T Function(Map<String, dynamic>) parse) {
  if (raw is! List) return const [];
  final out = <T>[];
  for (final item in raw) {
    if (item is! Map) continue;
    try {
      out.add(parse(Map<String, dynamic>.from(item)));
    } on FormatException {
      // Skipped: one malformed item.
    }
  }
  return out;
}

String? _optional(Object? v) {
  final s = v?.toString().trim() ?? '';
  return s.isEmpty ? null : s;
}

/// A clinical file's metadata. There is deliberately no URL: the file is only
/// reachable through the download endpoint, which checks permission again.
class MedicalAttachment {
  const MedicalAttachment({
    required this.id,
    required this.kind,
    this.createdAt,
  });

  final String id;
  final AttachmentKind kind;
  final DateTime? createdAt;

  factory MedicalAttachment.fromJson(Map<String, dynamic> j) =>
      MedicalAttachment(
        id: _id(j),
        kind: AttachmentKind.parse(j['kind']),
        createdAt: parseUtc(j['created_at']),
      );
}

class MedicalCondition {
  const MedicalCondition({
    required this.id,
    required this.label,
    required this.status,
    required this.source,
    required this.attribution,
    required this.isDoctorConfirmed,
    required this.canChangeStatus,
    this.doctorName,
    this.diagnosedAt,
    this.statusChangedAt,
    this.statusChangedByName,
    this.statusNote,
  });

  final String id;

  /// Free text; there is no coding system.
  final String label;
  final ConditionStatus status;
  final MedicalSource source;
  final String? doctorName;

  /// The server's own wording for where this came from.
  final String attribution;
  final bool isDoctorConfirmed;
  final DateTime? diagnosedAt;
  final DateTime? statusChangedAt;
  final String? statusChangedByName;
  final String? statusNote;

  /// Whether this patient may resolve or reactivate it — the server's decision.
  final bool canChangeStatus;

  factory MedicalCondition.fromJson(Map<String, dynamic> j) => MedicalCondition(
    id: _id(j),
    label: parseString(j['label']),
    status: ConditionStatus.parse(j['status']),
    source: MedicalSource.parse(j['source']),
    doctorName: _optional(j['doctor_name']),
    attribution: parseString(j['attribution']),
    isDoctorConfirmed: j['is_doctor_confirmed'] == true,
    diagnosedAt: _day(j['diagnosed_at']),
    statusChangedAt: parseUtc(j['status_changed_at']),
    statusChangedByName: _optional(j['status_changed_by_name']),
    statusNote: _optional(j['status_note']),
    canChangeStatus: j['can_change_status'] == true,
  );
}

class MedicalMedication {
  const MedicalMedication({
    required this.id,
    required this.name,
    required this.dosage,
    required this.instructions,
    required this.status,
    required this.source,
    required this.attribution,
    required this.isDoctorConfirmed,
    this.prescriberName,
    this.startedAt,
    this.supersedes,
    this.statusChangedAt,
    this.statusChangedByName,
    this.statusNote,
  });

  final String id;

  /// Free text; there is no drug database.
  final String name;
  final String dosage;
  final String instructions;
  final MedicationStatus status;
  final MedicalSource source;
  final String? prescriberName;
  final String attribution;
  final bool isDoctorConfirmed;
  final DateTime? startedAt;

  /// The earlier dose this one replaced.
  final String? supersedes;
  final DateTime? statusChangedAt;
  final String? statusChangedByName;
  final String? statusNote;

  bool get isActive => status == MedicationStatus.active;

  /// "Change my own medication": a dose change is offered only on what the
  /// patient reported themselves. Stopping and restarting are offered on any
  /// medication, and the server decides.
  bool get canChangeDose => isActive && source == MedicalSource.patient;

  factory MedicalMedication.fromJson(Map<String, dynamic> j) =>
      MedicalMedication(
        id: _id(j),
        name: parseString(j['name']),
        dosage: parseString(j['dosage']).trim(),
        instructions: parseString(j['instructions']).trim(),
        status: MedicationStatus.parse(j['status']),
        source: MedicalSource.parse(j['source']),
        prescriberName: _optional(j['prescriber_name']),
        attribution: parseString(j['attribution']),
        isDoctorConfirmed: j['is_doctor_confirmed'] == true,
        startedAt: _day(j['started_at']),
        supersedes: _optional(j['supersedes']),
        statusChangedAt: parseUtc(j['status_changed_at']),
        statusChangedByName: _optional(j['status_changed_by_name']),
        statusNote: _optional(j['status_note']),
      );
}

/// The summary a doctor reads before prescribing — and the patient's own view
/// of it: three lists, each item with its own provenance and status.
class ClinicalBrief {
  const ClinicalBrief({
    required this.conditions,
    required this.resolvedConditions,
    required this.medications,
    required this.recentPrescriptions,
  });

  final List<MedicalCondition> conditions;
  final List<MedicalCondition> resolvedConditions;
  final List<MedicalMedication> medications;

  /// Prescription files: metadata only, opened through the download endpoint.
  final List<MedicalAttachment> recentPrescriptions;

  factory ClinicalBrief.fromJson(Map<String, dynamic> j) => ClinicalBrief(
    conditions: _listOf(j['conditions'], MedicalCondition.fromJson),
    resolvedConditions: _listOf(
      j['resolved_conditions'],
      MedicalCondition.fromJson,
    ),
    medications: _listOf(j['medications'], MedicalMedication.fromJson),
    recentPrescriptions: _listOf(
      j['recent_prescriptions'],
      MedicalAttachment.fromJson,
    ),
  );
}

/// One entry in the patient's medical history: a visit a doctor documented, or
/// something the patient added themselves.
class MedicalRecord {
  const MedicalRecord({
    required this.id,
    required this.clinicalDescription,
    required this.treatmentText,
    required this.source,
    required this.attribution,
    required this.isDoctorConfirmed,
    required this.attachments,
    required this.amendments,
    required this.isLocked,
    required this.canEdit,
    required this.canAmend,
    this.recordDate,
    this.doctorName,
    this.booking,
    this.amends,
    this.createdAt,
  });

  final String id;
  final String clinicalDescription;

  /// What the doctor prescribed or advised; empty on patient-added records.
  final String treatmentText;
  final DateTime? recordDate;
  final MedicalSource source;

  /// The clinical author; null on what the patient added themselves.
  final String? doctorName;
  final String attribution;
  final bool isDoctorConfirmed;

  /// The visit this documents, when there is one.
  final String? booking;
  final List<MedicalAttachment> attachments;

  /// Corrections, nested beneath the record they correct.
  final List<MedicalRecord> amendments;

  /// The record this one corrects, when it is a correction.
  final String? amends;
  final bool isLocked;

  /// The server's decision on what this patient may do with it.
  final bool canEdit;
  final bool canAmend;
  final DateTime? createdAt;

  factory MedicalRecord.fromJson(Map<String, dynamic> j) => MedicalRecord(
    id: _id(j),
    clinicalDescription: parseString(j['clinical_description']).trim(),
    treatmentText: parseString(j['treatment_text']).trim(),
    recordDate: _day(j['record_date']),
    source: MedicalSource.parse(j['source']),
    doctorName: _optional(j['doctor_name']),
    attribution: parseString(j['attribution']),
    isDoctorConfirmed: j['is_doctor_confirmed'] == true,
    booking: _optional(j['booking']),
    attachments: _listOf(j['attachments'], MedicalAttachment.fromJson),
    amendments: _listOf(j['amendments'], MedicalRecord.fromJson),
    amends: _optional(j['amends']),
    isLocked: j['is_locked'] == true,
    canEdit: j['can_edit'] == true,
    canAmend: j['can_amend'] == true,
    createdAt: parseUtc(j['created_at']),
  );
}
