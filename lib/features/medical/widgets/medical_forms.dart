import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';

import '../../../core/api/api_error.dart';
import '../../../core/errors/error_messages.dart';
import '../../../core/theme/app_palette.dart';
import '../../../core/theme/tokens.dart';
import '../../../core/utils/idempotency_key.dart';
import '../../../core/widgets/form_fields.dart';
import '../../../l10n/app_localizations.dart';
import '../../home/home_style.dart';
import '../medical_format.dart';
import '../models.dart';
import '../providers.dart';

/// Opens [sheet] over the tab shell. Resolves to true once it has saved.
Future<bool> showMedicalSheet(BuildContext context, Widget sheet) async {
  final saved = await showModalBottomSheet<bool>(
    context: context,
    useRootNavigator: true,
    isScrollControlled: true,
    useSafeArea: true,
    showDragHandle: true,
    backgroundColor: context.palette.surfaceRaised,
    shape: const RoundedRectangleBorder(
      borderRadius: BorderRadius.vertical(top: Radius.circular(24)),
    ),
    builder: (_) => sheet,
  );
  return saved == true;
}

/// The frame every medical form shares: a title, its fields, the server's
/// message when it refused, and one save button that cannot be pressed twice.
class _SheetFrame extends StatelessWidget {
  const _SheetFrame({
    required this.title,
    required this.children,
    required this.saving,
    required this.onSave,
    this.formError,
    this.saveLabel,
  });

  final String title;
  final List<Widget> children;
  final bool saving;
  final VoidCallback onSave;
  final String? formError;
  final String? saveLabel;

  @override
  Widget build(BuildContext context) {
    final l = L.of(context);
    return Padding(
      // Above the keyboard and the system navigation bar.
      padding: EdgeInsets.fromLTRB(
        AppSpacing.gutter,
        0,
        AppSpacing.gutter,
        MediaQuery.viewInsetsOf(context).bottom +
            MediaQuery.paddingOf(context).bottom +
            AppSpacing.xl,
      ),
      child: SingleChildScrollView(
        child: Column(
          mainAxisSize: MainAxisSize.min,
          crossAxisAlignment: CrossAxisAlignment.stretch,
          children: [
            Semantics(
              header: true,
              child: Text(
                title,
                style: context.homeType.sectionTitle.copyWith(fontSize: 18),
              ),
            ),
            const SizedBox(height: AppSpacing.lg),
            FormErrorBanner(message: formError),
            ...children,
            const SizedBox(height: AppSpacing.lg),
            FilledButton(
              onPressed: saving ? null : onSave,
              style: FilledButton.styleFrom(
                minimumSize: const Size.fromHeight(52),
                textStyle: context.homeType.button.copyWith(fontSize: 15),
              ),
              child: saving
                  ? const SizedBox(
                      width: 22,
                      height: 22,
                      child: CircularProgressIndicator(strokeWidth: 2.2),
                    )
                  : Text(saveLabel ?? l.actionSave),
            ),
          ],
        ),
      ),
    );
  }
}

/// Field errors and a form-level message from a refused save.
mixin _Submitting<T extends ConsumerStatefulWidget> on ConsumerState<T> {
  bool saving = false;
  String? formError;
  Map<String, String> fieldErrors = const {};

  /// Checks done before anything is sent, as field → message.
  Map<String, String> validate();

  /// Runs [send]; closes the sheet with `true` once it has been accepted.
  Future<void> submit(Future<void> Function() send) async {
    if (saving) return;
    final errors = validate();
    setState(() {
      fieldErrors = errors;
      formError = null;
    });
    if (errors.isNotEmpty) return;

    setState(() => saving = true);
    try {
      await send();
      if (mounted) Navigator.of(context).pop(true);
    } on ApiException catch (e) {
      if (!mounted) return;
      setState(() {
        saving = false;
        fieldErrors = e.fieldErrors;
        formError = e.fieldErrors.isEmpty ? messageForError(context, e) : null;
      });
    } catch (_) {
      if (!mounted) return;
      setState(() {
        saving = false;
        formError = L.of(context).errorGeneric;
      });
    }
  }

  /// "Required" and "too long" for one text field.
  void requireText(
    Map<String, String> out,
    String key,
    String value, {
    required int max,
    bool required = true,
  }) {
    final l = L.of(context);
    final v = value.trim();
    if (required && v.isEmpty) {
      out[key] = l.mhFieldRequired;
    } else if (v.length > max) {
      out[key] = l.mhTooLong(max);
    }
  }
}

/// A text field capped at the API's length for it.
class _Field extends StatelessWidget {
  const _Field({
    required this.label,
    required this.controller,
    required this.maxLength,
    this.hint,
    this.errorText,
    this.required = false,
    this.maxLines = 1,
    this.enabled = true,
  });

  final String label;
  final TextEditingController controller;
  final int maxLength;
  final String? hint;
  final String? errorText;
  final bool required;
  final int maxLines;
  final bool enabled;

  @override
  Widget build(BuildContext context) => Padding(
    padding: const EdgeInsets.only(bottom: AppSpacing.md),
    child: AppTextField(
      label: label,
      controller: controller,
      hint: hint,
      errorText: errorText,
      required: required,
      enabled: enabled,
      maxLines: maxLines,
      minLines: maxLines > 1 ? 3 : null,
      textCapitalization: TextCapitalization.sentences,
      inputFormatters: [LengthLimitingTextInputFormatter(maxLength)],
      // Medical details are not offered to the keyboard's suggestions.
      private: true,
    ),
  );
}

/// A day picker field. With [onClear], the date is optional.
class _DateField extends StatelessWidget {
  const _DateField({
    required this.label,
    required this.value,
    required this.onChanged,
    this.onClear,
    this.errorText,
  });

  final String label;
  final DateTime? value;
  final ValueChanged<DateTime> onChanged;
  final VoidCallback? onClear;
  final String? errorText;

  @override
  Widget build(BuildContext context) {
    final l = L.of(context);
    final today = DateUtils.dateOnly(DateTime.now());

    Future<void> pick() async {
      final picked = await showDatePicker(
        context: context,
        initialDate: value ?? today,
        firstDate: DateTime(1900),
        // History is in the past.
        lastDate: today,
        helpText: label,
      );
      if (picked != null) onChanged(DateUtils.dateOnly(picked));
    }

    return Padding(
      padding: const EdgeInsets.only(bottom: AppSpacing.md),
      // Announced as a button that opens the calendar; the label and the
      // chosen date are read from the field itself.
      child: Semantics(
        button: true,
        child: InkWell(
          onTap: pick,
          borderRadius: BorderRadius.circular(AppRadii.input),
          child: InputDecorator(
            decoration: InputDecoration(
              labelText: label,
              errorText: errorText,
              prefixIcon: const Icon(Icons.calendar_today_outlined, size: 20),
              suffixIcon: value != null && onClear != null
                  ? IconButton(
                      tooltip: l.mhClearDate,
                      onPressed: onClear,
                      icon: const Icon(Icons.close_rounded, size: 20),
                    )
                  : null,
            ),
            child: Text(
              value == null ? l.mhPickDate : medicalDay(context, value!),
              style: TextStyle(
                color: value == null
                    ? context.palette.muted
                    : context.palette.heading,
              ),
            ),
          ),
        ),
      ),
    );
  }
}

// --- conditions ---------------------------------------------------------------

class ConditionFormSheet extends ConsumerStatefulWidget {
  const ConditionFormSheet({super.key});

  @override
  ConsumerState<ConditionFormSheet> createState() => _ConditionFormSheetState();
}

class _ConditionFormSheetState extends ConsumerState<ConditionFormSheet>
    with _Submitting {
  final _label = TextEditingController();
  DateTime? _diagnosedAt;

  @override
  void dispose() {
    _label.dispose();
    super.dispose();
  }

  @override
  Map<String, String> validate() {
    final out = <String, String>{};
    requireText(out, 'label', _label.text, max: 200);
    return out;
  }

  @override
  Widget build(BuildContext context) {
    final l = L.of(context);
    return _SheetFrame(
      title: l.mhAddCondition,
      saving: saving,
      formError: formError,
      onSave: () => submit(
        () => ref
            .read(medicalRepositoryProvider)
            .addCondition(label: _label.text, diagnosedAt: _diagnosedAt),
      ),
      children: [
        _Field(
          label: l.mhConditionLabel,
          hint: l.mhConditionHint,
          controller: _label,
          maxLength: 200,
          required: true,
          errorText: fieldErrors['label'],
        ),
        _DateField(
          label: l.mhDiagnosedAt,
          value: _diagnosedAt,
          errorText: fieldErrors['diagnosed_at'],
          onChanged: (d) => setState(() => _diagnosedAt = d),
          onClear: () => setState(() => _diagnosedAt = null),
        ),
      ],
    );
  }
}

// --- medications ----------------------------------------------------------------

/// Adds a medication, or — given [changing] — records a new dose of it. The
/// name of a medication cannot change; it is shown, not edited.
class MedicationFormSheet extends ConsumerStatefulWidget {
  const MedicationFormSheet({super.key, this.changing});

  final MedicalMedication? changing;

  @override
  ConsumerState<MedicationFormSheet> createState() =>
      _MedicationFormSheetState();
}

class _MedicationFormSheetState extends ConsumerState<MedicationFormSheet>
    with _Submitting {
  late final _name = TextEditingController(text: widget.changing?.name);
  late final _dosage = TextEditingController(text: widget.changing?.dosage);
  late final _instructions = TextEditingController(
    text: widget.changing?.instructions,
  );
  final _note = TextEditingController();

  bool get _isChange => widget.changing != null;

  @override
  void dispose() {
    _name.dispose();
    _dosage.dispose();
    _instructions.dispose();
    _note.dispose();
    super.dispose();
  }

  @override
  Map<String, String> validate() {
    final out = <String, String>{};
    if (!_isChange) {
      requireText(out, 'name', _name.text, max: 200);
    }
    requireText(out, 'dosage', _dosage.text, max: 100, required: false);
    requireText(
      out,
      'instructions',
      _instructions.text,
      max: 200,
      required: false,
    );
    if (_isChange) {
      requireText(out, 'note', _note.text, max: 300, required: false);
    }
    return out;
  }

  @override
  Widget build(BuildContext context) {
    final l = L.of(context);
    final repo = ref.read(medicalRepositoryProvider);
    return _SheetFrame(
      title: _isChange ? l.mhChangeDose : l.mhAddMedication,
      saving: saving,
      formError: formError,
      onSave: () => submit(
        () => _isChange
            ? repo.changeMedication(
                widget.changing!.id,
                dosage: _dosage.text,
                instructions: _instructions.text,
                note: _note.text,
              )
            : repo.addMedication(
                name: _name.text,
                dosage: _dosage.text,
                instructions: _instructions.text,
              ),
      ),
      children: [
        _Field(
          label: l.mhMedicationName,
          controller: _name,
          maxLength: 200,
          required: !_isChange,
          enabled: !_isChange,
          errorText: fieldErrors['name'],
        ),
        _Field(
          label: l.mhDosage,
          hint: l.mhDosageHint,
          controller: _dosage,
          maxLength: 100,
          errorText: fieldErrors['dosage'],
        ),
        _Field(
          label: l.mhInstructions,
          hint: l.mhInstructionsHint,
          controller: _instructions,
          maxLength: 200,
          errorText: fieldErrors['instructions'],
        ),
        if (_isChange)
          _Field(
            label: l.mhNote,
            controller: _note,
            maxLength: 300,
            errorText: fieldErrors['note'],
          ),
      ],
    );
  }
}

// --- status changes -----------------------------------------------------------------

/// Confirms a status change — resolving a condition, stopping a medication —
/// with an optional short reason.
class StatusChangeSheet extends ConsumerStatefulWidget {
  const StatusChangeSheet({
    super.key,
    required this.title,
    required this.subject,
    required this.send,
  });

  final String title;

  /// What is being changed, e.g. the condition's name.
  final String subject;
  final Future<void> Function(String note) send;

  @override
  ConsumerState<StatusChangeSheet> createState() => _StatusChangeSheetState();
}

class _StatusChangeSheetState extends ConsumerState<StatusChangeSheet>
    with _Submitting {
  final _note = TextEditingController();

  @override
  void dispose() {
    _note.dispose();
    super.dispose();
  }

  @override
  Map<String, String> validate() {
    final out = <String, String>{};
    requireText(out, 'note', _note.text, max: 300, required: false);
    return out;
  }

  @override
  Widget build(BuildContext context) {
    final l = L.of(context);
    return _SheetFrame(
      title: widget.title,
      saveLabel: widget.title,
      saving: saving,
      formError: formError,
      onSave: () => submit(() => widget.send(_note.text)),
      children: [
        Padding(
          padding: const EdgeInsets.only(bottom: AppSpacing.md),
          child: Text(widget.subject, style: context.homeType.cardTitle),
        ),
        _Field(
          label: l.mhNote,
          controller: _note,
          maxLength: 300,
          errorText: fieldErrors['note'],
        ),
      ],
    );
  }
}

// --- records -------------------------------------------------------------------------

enum RecordFormMode { create, edit, amend }

/// Adds a record, corrects one ([RecordFormMode.edit]) or adds a correction
/// beneath one ([RecordFormMode.amend]). Only the fields the API takes for
/// each are shown: a patient's own record has no separate "treatment".
class RecordFormSheet extends ConsumerStatefulWidget {
  const RecordFormSheet.create({super.key})
    : mode = RecordFormMode.create,
      record = null;
  const RecordFormSheet.edit(MedicalRecord this.record, {super.key})
    : mode = RecordFormMode.edit;
  const RecordFormSheet.amend(MedicalRecord this.record, {super.key})
    : mode = RecordFormMode.amend;

  final RecordFormMode mode;
  final MedicalRecord? record;

  @override
  ConsumerState<RecordFormSheet> createState() => _RecordFormSheetState();
}

class _RecordFormSheetState extends ConsumerState<RecordFormSheet>
    with _Submitting {
  late final _description = TextEditingController(
    text: widget.mode == RecordFormMode.edit
        ? widget.record!.clinicalDescription
        : null,
  );
  late final _treatment = TextEditingController(
    text: widget.mode == RecordFormMode.edit
        ? widget.record!.treatmentText
        : null,
  );
  late DateTime? _date = switch (widget.mode) {
    RecordFormMode.create => DateUtils.dateOnly(DateTime.now()),
    RecordFormMode.edit => widget.record!.recordDate,
    RecordFormMode.amend => null,
  };

  /// One per "save" the person meant, reused if it is retried.
  final _idempotencyKey = newIdempotencyKey();

  /// A treatment field is offered where a record has one: an edit of a record
  /// that already carries it, or a correction.
  bool get _hasTreatment => switch (widget.mode) {
    RecordFormMode.create => false,
    RecordFormMode.edit => widget.record!.treatmentText.isNotEmpty,
    RecordFormMode.amend => true,
  };

  @override
  void dispose() {
    _description.dispose();
    _treatment.dispose();
    super.dispose();
  }

  @override
  Map<String, String> validate() {
    final l = L.of(context);
    final out = <String, String>{};
    requireText(out, 'clinical_description', _description.text, max: 5000);
    if (_hasTreatment) {
      requireText(
        out,
        'treatment_text',
        _treatment.text,
        max: 5000,
        required: false,
      );
    }
    if (widget.mode == RecordFormMode.create && _date == null) {
      out['record_date'] = l.mhFieldRequired;
    }
    return out;
  }

  Future<void> _send() {
    final repo = ref.read(medicalRepositoryProvider);
    return switch (widget.mode) {
      RecordFormMode.create => repo.createRecord(
        clinicalDescription: _description.text,
        recordDate: _date!,
        idempotencyKey: _idempotencyKey,
      ),
      RecordFormMode.edit => repo.editRecord(
        widget.record!.id,
        clinicalDescription: _description.text,
        treatmentText: _hasTreatment ? _treatment.text : null,
        recordDate: _date,
      ),
      RecordFormMode.amend => repo.amendRecord(
        widget.record!.id,
        clinicalDescription: _description.text,
        treatmentText: _treatment.text,
        recordDate: _date,
        idempotencyKey: _idempotencyKey,
      ),
    };
  }

  @override
  Widget build(BuildContext context) {
    final l = L.of(context);
    return _SheetFrame(
      title: switch (widget.mode) {
        RecordFormMode.create => l.mhAddRecord,
        RecordFormMode.edit => l.mhEdit,
        RecordFormMode.amend => l.mhAmend,
      },
      saving: saving,
      formError: formError,
      onSave: () => submit(_send),
      children: [
        _Field(
          label: l.mhRecordDescription,
          hint: l.mhRecordDescriptionHint,
          controller: _description,
          maxLength: 5000,
          maxLines: 8,
          required: true,
          errorText: fieldErrors['clinical_description'],
        ),
        if (_hasTreatment)
          _Field(
            label: l.mhTreatment,
            controller: _treatment,
            maxLength: 5000,
            maxLines: 5,
            errorText: fieldErrors['treatment_text'],
          ),
        _DateField(
          label: l.mhRecordDate,
          value: _date,
          errorText: fieldErrors['record_date'],
          onChanged: (d) => setState(() => _date = d),
          // A new record needs its date; a correction may leave it unchanged.
          onClear: widget.mode == RecordFormMode.amend
              ? () => setState(() => _date = null)
              : null,
        ),
      ],
    );
  }
}

/// Asks before deleting a record. Resolves to true when confirmed.
Future<bool> confirmDeleteRecord(BuildContext context) async {
  final l = L.of(context);
  final ok = await showDialog<bool>(
    context: context,
    builder: (ctx) => AlertDialog(
      title: Text(l.mhDeleteConfirmTitle),
      content: Text(l.mhDeleteConfirmBody),
      actions: [
        TextButton(
          onPressed: () => Navigator.of(ctx).pop(false),
          child: Text(l.actionCancel),
        ),
        FilledButton(
          onPressed: () => Navigator.of(ctx).pop(true),
          style: FilledButton.styleFrom(
            backgroundColor: context.palette.dangerFill,
          ),
          child: Text(l.mhDelete),
        ),
      ],
    ),
  );
  return ok == true;
}
