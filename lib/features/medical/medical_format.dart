import 'package:flutter/widgets.dart';
import 'package:intl/intl.dart' show DateFormat;

import '../../l10n/app_localizations.dart';
import 'models.dart';

/// A calendar day as "14 مارس 2026" / "14 March 2026", in Western digits like
/// the rest of the app. Date-only fields have no time zone, so none is applied.
String medicalDay(BuildContext context, DateTime d) {
  final locale = Localizations.localeOf(context).languageCode;
  return '${d.day} ${DateFormat.MMMM(locale).format(d)} ${d.year}';
}

/// A moment (a timestamp from the server), as the reader's own calendar day.
String medicalMoment(BuildContext context, DateTime utc) {
  final local = utc.toLocal();
  return medicalDay(context, DateTime(local.year, local.month, local.day));
}

String attachmentKindLabel(L l, AttachmentKind kind) => switch (kind) {
  AttachmentKind.prescription => l.mhKindPrescription,
  AttachmentKind.labReport => l.mhKindLabReport,
  AttachmentKind.imaging => l.mhKindImaging,
  AttachmentKind.other => l.mhKindOther,
};

/// The status word for a medication that is no longer current, or null.
String? medicationStatusLabel(L l, MedicationStatus s) => switch (s) {
  MedicationStatus.stopped => l.mhStatusStopped,
  MedicationStatus.superseded => l.mhStatusSuperseded,
  _ => null,
};
