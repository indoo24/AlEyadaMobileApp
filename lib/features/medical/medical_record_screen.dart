import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:go_router/go_router.dart';

import '../../app/router.dart';
import '../../core/api/api_error.dart';
import '../../core/errors/error_messages.dart';
import '../../core/theme/app_palette.dart';
import '../../core/theme/tokens.dart';
import '../../core/widgets/async_value_view.dart';
import '../../core/widgets/form_fields.dart';
import '../../l10n/app_localizations.dart';
import '../home/home_style.dart';
import 'medical_format.dart';
import 'medical_history_screen.dart' show editMedical;
import 'models.dart';
import 'providers.dart';
import 'widgets/medical_forms.dart';
import 'widgets/medical_tiles.dart';

/// One record in full: what was documented, the treatment, its files, the
/// visit it came from and any corrections beneath it.
///
/// There is no endpoint for a single record, so it is read from the history
/// already loaded — and reloaded with it after any change. Edit, delete and
/// correct appear only where the server says this patient may.
class MedicalRecordScreen extends ConsumerStatefulWidget {
  const MedicalRecordScreen({super.key, required this.id});

  final String id;

  @override
  ConsumerState<MedicalRecordScreen> createState() =>
      _MedicalRecordScreenState();
}

class _MedicalRecordScreenState extends ConsumerState<MedicalRecordScreen> {
  bool _deleting = false;

  Future<void> _delete(MedicalRecord record) async {
    if (_deleting || !await confirmDeleteRecord(context) || !mounted) return;
    final l = L.of(context);
    final messenger = ScaffoldMessenger.of(context);
    setState(() => _deleting = true);
    try {
      await ref.read(medicalRepositoryProvider).deleteRecord(record.id);
      if (!mounted) return;
      ref.read(medicalRecordsProvider.notifier).reload();
      messenger.showSnackBar(SnackBar(content: Text(l.mhDeleted)));
      context.pop();
    } on ApiException catch (e) {
      if (!mounted) return;
      setState(() => _deleting = false);
      messenger.showSnackBar(
        SnackBar(content: Text(messageForError(context, e))),
      );
    }
  }

  @override
  Widget build(BuildContext context) {
    final l = L.of(context);
    final s = ref.watch(medicalRecordsProvider);
    final controller = ref.read(medicalRecordsProvider.notifier);
    final record = findRecord(s.items, widget.id);

    final Widget body;
    if (record != null) {
      body = _RecordBody(record: record);
    } else if (s.loading) {
      body = const AppLoading();
    } else if (s.error != null) {
      body = AppErrorView(error: s.error!, onRetry: controller.reload);
    } else {
      // Deleted, or on a page not loaded: say so rather than show nothing.
      body = AppEmptyView(
        icon: Icons.folder_off_outlined,
        title: l.mhRecordGone,
      );
    }

    final actions = <(String, IconData, VoidCallback)>[
      if (record != null && record.canEdit && !record.isLocked) ...[
        (
          l.mhEdit,
          Icons.edit_outlined,
          () => editMedical(
            context,
            ref,
            RecordFormSheet.edit(record),
            records: true,
          ),
        ),
        (l.mhDelete, Icons.delete_outline_rounded, () => _delete(record)),
      ],
      if (record != null && record.canAmend)
        (
          l.mhAmend,
          Icons.post_add_rounded,
          () => editMedical(
            context,
            ref,
            RecordFormSheet.amend(record),
            records: true,
          ),
        ),
    ];

    return Scaffold(
      backgroundColor: context.palette.page,
      appBar: AppBar(
        title: Text(l.mhRecordTitle),
        actions: [
          if (actions.isNotEmpty)
            PopupMenuButton<int>(
              tooltip: l.mhActions,
              enabled: !_deleting,
              onSelected: (i) => actions[i].$3(),
              itemBuilder: (_) => [
                for (var i = 0; i < actions.length; i++)
                  PopupMenuItem(
                    value: i,
                    child: Row(
                      children: [
                        Icon(actions[i].$2, size: 20),
                        const SizedBox(width: 12),
                        Text(actions[i].$1),
                      ],
                    ),
                  ),
              ],
            ),
        ],
      ),
      body: body,
    );
  }
}

class _RecordBody extends StatelessWidget {
  const _RecordBody({required this.record});

  final MedicalRecord record;

  @override
  Widget build(BuildContext context) {
    final l = L.of(context);
    final r = record;
    return ListView(
      padding: EdgeInsets.fromLTRB(
        AppSpacing.gutter,
        AppSpacing.lg,
        AppSpacing.gutter,
        AppSpacing.xl + MediaQuery.paddingOf(context).bottom,
      ),
      children: [
        _Entry(record: r, headline: true),
        if (r.isLocked) ...[
          const SizedBox(height: AppSpacing.md),
          InfoNote(text: l.mhLocked, icon: Icons.lock_outline_rounded),
        ],
        if (r.booking != null) ...[
          const SizedBox(height: AppSpacing.md),
          Align(
            alignment: AlignmentDirectional.centerStart,
            child: OutlinedButton.icon(
              onPressed: () => context.push(Routes.bookingPath(r.booking!)),
              icon: const Icon(Icons.event_note_outlined, size: 18),
              label: Text(l.mhViewBooking),
            ),
          ),
        ],
        if (r.amendments.isNotEmpty) ...[
          const SizedBox(height: AppSpacing.xl),
          Semantics(
            header: true,
            child: Text(l.mhAmendments, style: context.homeType.sectionTitle),
          ),
          const SizedBox(height: AppSpacing.md),
          for (final a in r.amendments) ...[
            Container(
              padding: const EdgeInsets.all(AppSpacing.lg),
              decoration: BoxDecoration(
                color: context.palette.surface,
                borderRadius: BorderRadius.circular(homeCardRadius),
                border: Border.all(color: context.palette.border),
              ),
              child: _Entry(record: a),
            ),
            const SizedBox(height: AppSpacing.md),
          ],
        ],
      ],
    );
  }
}

/// A record's own content: date, author, badges, description, treatment and
/// files. Used for the record and for each correction beneath it.
class _Entry extends StatelessWidget {
  const _Entry({required this.record, this.headline = false});

  final MedicalRecord record;
  final bool headline;

  @override
  Widget build(BuildContext context) {
    final l = L.of(context);
    final r = record;
    final date = r.recordDate ?? r.createdAt;
    final body = context.homeType.doctorSpecialty.copyWith(
      fontSize: 14.5,
      height: 1.75,
    );

    Widget heading(String text) => Padding(
      padding: const EdgeInsets.only(top: AppSpacing.lg, bottom: 6),
      child: Semantics(
        header: true,
        child: Text(text, style: context.homeType.cardTitle),
      ),
    );

    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        if (date != null)
          Text(
            medicalDay(context, date),
            style: headline
                ? context.homeType.sectionTitle
                : context.homeType.cardTitle.copyWith(fontSize: 14),
          ),
        MedicalMeta(r.doctorName ?? r.attribution),
        if (r.isDoctorConfirmed || r.amends != null) ...[
          const SizedBox(height: 6),
          Wrap(
            spacing: 6,
            runSpacing: 4,
            children: [
              if (r.isDoctorConfirmed) const DoctorConfirmedBadge(),
              if (r.amends != null && headline)
                MedicalBadge(label: l.mhAmendmentOf),
            ],
          ),
        ],
        if (r.clinicalDescription.isNotEmpty) ...[
          heading(l.mhDescription),
          SelectableText(r.clinicalDescription, style: body),
        ],
        if (r.treatmentText.isNotEmpty) ...[
          heading(l.mhTreatment),
          SelectableText(r.treatmentText, style: body),
        ],
        if (r.attachments.isNotEmpty) ...[
          heading(l.mhAttachments),
          for (final a in r.attachments) AttachmentTile(attachment: a),
        ],
      ],
    );
  }
}
