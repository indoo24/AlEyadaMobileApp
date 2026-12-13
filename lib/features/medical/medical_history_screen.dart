import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:go_router/go_router.dart';

import '../../app/router.dart';
import '../../core/paging/paged_list.dart';
import '../../core/theme/app_palette.dart';
import '../../core/theme/tokens.dart';
import '../../core/widgets/async_value_view.dart';
import '../../l10n/app_localizations.dart';
import '../home/home_style.dart';
import '../home/widgets/home_section_message.dart';
import 'medical_format.dart';
import 'models.dart';
import 'providers.dart';
import 'widgets/medical_forms.dart';
import 'widgets/medical_tiles.dart';

/// Opens [sheet]; once it has saved, reloads what it changed and says so.
Future<void> editMedical(
  BuildContext context,
  WidgetRef ref,
  Widget sheet, {
  bool brief = false,
  bool records = false,
}) async {
  final saved = await showMedicalSheet(context, sheet);
  if (!saved || !context.mounted) return;
  // The write endpoints echo what was sent, not the saved item: the server's
  // own view is read again rather than patched in locally.
  if (brief) ref.invalidate(clinicalBriefProvider);
  if (records) ref.read(medicalRecordsProvider.notifier).reload();
  ScaffoldMessenger.of(context)
    ..hideCurrentSnackBar()
    ..showSnackBar(SnackBar(content: Text(L.of(context).mhSaved)));
}

/// The patient's medical history: a summary of what is current — conditions,
/// medications, the latest prescriptions — and the records of past visits.
///
/// Every item is the API's own, for the signed-in account only. The two halves
/// load, fail and retry independently.
class MedicalHistoryScreen extends ConsumerWidget {
  const MedicalHistoryScreen({super.key});

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final l = L.of(context);
    final records = ref.watch(medicalRecordsProvider);
    final controller = ref.read(medicalRecordsProvider.notifier);

    Future<void> refresh() async {
      ref.invalidate(clinicalBriefProvider);
      await controller.reload();
    }

    final children = <Widget>[
      Text(l.mhSubtitle, style: context.homeType.meta.copyWith(fontSize: 13.5)),
      const SizedBox(height: AppSpacing.xl),
      Semantics(
        header: true,
        child: Text(l.mhSummaryTitle, style: context.homeType.sectionTitle),
      ),
      const SizedBox(height: 4),
      MedicalMeta(l.mhSummaryNote),
      const SizedBox(height: AppSpacing.md),
      const _Summary(),
      const SizedBox(height: AppSpacing.xl),
      Row(
        children: [
          Expanded(
            child: Semantics(
              header: true,
              child: Text(
                l.mhHistoryTitle,
                style: context.homeType.sectionTitle,
              ),
            ),
          ),
          Flexible(
            child: FilledButton.icon(
              onPressed: () => editMedical(
                context,
                ref,
                const RecordFormSheet.create(),
                records: true,
              ),
              icon: const Icon(Icons.add_rounded, size: 18),
              label: Text(l.mhAddRecord, textAlign: TextAlign.center),
              style: FilledButton.styleFrom(
                minimumSize: const Size(0, 48),
                padding: const EdgeInsets.symmetric(horizontal: 16),
                textStyle: context.homeType.button.copyWith(fontSize: 13.5),
              ),
            ),
          ),
        ],
      ),
      const SizedBox(height: AppSpacing.md),
      ..._records(context, records, controller),
    ];

    return Scaffold(
      backgroundColor: context.palette.page,
      appBar: AppBar(title: Text(l.mhTitle)),
      body: RefreshIndicator(
        onRefresh: refresh,
        child: NotificationListener<ScrollNotification>(
          // The next page of records as the reader nears the end.
          onNotification: (n) {
            if (n.metrics.extentAfter < 400 &&
                records.hasMore &&
                records.moreError == null) {
              controller.loadMore();
            }
            return false;
          },
          child: ListView(
            physics: const AlwaysScrollableScrollPhysics(),
            padding: EdgeInsets.fromLTRB(
              AppSpacing.gutter,
              AppSpacing.md,
              AppSpacing.gutter,
              AppSpacing.xl + MediaQuery.paddingOf(context).bottom,
            ),
            children: children,
          ),
        ),
      ),
    );
  }

  List<Widget> _records(
    BuildContext context,
    PagedListState<MedicalRecord> s,
    PagedListController<MedicalRecord> controller,
  ) {
    final l = L.of(context);
    if (s.loading) {
      return const [
        Skeleton(height: 108, radius: homeCardRadius),
        SizedBox(height: AppSpacing.md),
        Skeleton(height: 108, radius: homeCardRadius),
      ];
    }
    if (s.error != null) {
      return [
        HomeSectionMessage(
          icon: Icons.error_outline_rounded,
          message: l.mhSectionError,
          onRetry: controller.reload,
        ),
      ];
    }
    if (s.items.isEmpty) {
      return [_EmptyRecords(message: l.mhNoRecords)];
    }
    return [
      for (final r in s.items) ...[
        _RecordCard(record: r),
        const SizedBox(height: AppSpacing.md),
      ],
      if (s.loadingMore)
        const Padding(
          padding: EdgeInsets.all(AppSpacing.sm),
          child: Center(child: CircularProgressIndicator(strokeWidth: 2)),
        )
      else if (s.moreError != null || s.hasMore)
        Center(
          child: TextButton(
            onPressed: controller.loadMore,
            child: Text(s.moreError != null ? l.actionRetry : l.actionLoadMore),
          ),
        ),
    ];
  }
}

class _EmptyRecords extends StatelessWidget {
  const _EmptyRecords({required this.message});

  final String message;

  @override
  Widget build(BuildContext context) => Container(
    width: double.infinity,
    padding: const EdgeInsets.symmetric(
      horizontal: AppSpacing.lg,
      vertical: 28,
    ),
    decoration: BoxDecoration(
      color: context.palette.surface,
      borderRadius: BorderRadius.circular(homeCardRadius),
      border: Border.all(color: context.palette.border),
    ),
    child: Text(
      message,
      textAlign: TextAlign.center,
      style: context.homeType.meta.copyWith(fontSize: 13),
    ),
  );
}

// --- summary -------------------------------------------------------------------

class _Summary extends ConsumerWidget {
  const _Summary();

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final l = L.of(context);
    final brief = ref.watch(clinicalBriefProvider);
    return brief.when(
      skipLoadingOnRefresh: true,
      skipLoadingOnReload: true,
      loading: () => const Column(
        children: [
          Skeleton(height: 92, radius: homeCardRadius),
          SizedBox(height: AppSpacing.md),
          Skeleton(height: 92, radius: homeCardRadius),
          SizedBox(height: AppSpacing.md),
          Skeleton(height: 92, radius: homeCardRadius),
        ],
      ),
      error: (_, __) => HomeSectionMessage(
        icon: Icons.error_outline_rounded,
        message: l.mhSectionError,
        onRetry: () => ref.invalidate(clinicalBriefProvider),
      ),
      data: (b) => Column(
        children: [
          _ConditionsCard(brief: b),
          const SizedBox(height: AppSpacing.md),
          _MedicationsCard(brief: b),
          const SizedBox(height: AppSpacing.md),
          _PrescriptionsCard(brief: b),
        ],
      ),
    );
  }
}

/// Empty-state text inside a summary card.
class _None extends StatelessWidget {
  const _None(this.text);

  final String text;

  @override
  Widget build(BuildContext context) => Padding(
    padding: const EdgeInsets.only(bottom: 4),
    child: Text(text, style: context.homeType.meta.copyWith(fontSize: 13)),
  );
}

/// The "more" menu on an item, with only the actions the server allows.
class _ItemMenu extends StatelessWidget {
  const _ItemMenu({required this.actions});

  final List<(String, VoidCallback)> actions;

  @override
  Widget build(BuildContext context) {
    if (actions.isEmpty) return const SizedBox.shrink();
    return PopupMenuButton<int>(
      tooltip: L.of(context).mhActions,
      icon: const Icon(Icons.more_vert_rounded, size: 20),
      onSelected: (i) => actions[i].$2(),
      itemBuilder: (_) => [
        for (var i = 0; i < actions.length; i++)
          PopupMenuItem(value: i, child: Text(actions[i].$1)),
      ],
    );
  }
}

/// One condition or medication: its name, details, who it came from, and its
/// actions.
class _ItemRow extends StatelessWidget {
  const _ItemRow({
    required this.title,
    required this.meta,
    this.details,
    this.badges = const [],
    this.actions = const [],
  });

  final String title;
  final String? details;
  final String meta;
  final List<Widget> badges;
  final List<(String, VoidCallback)> actions;

  @override
  Widget build(BuildContext context) => Padding(
    padding: const EdgeInsets.symmetric(vertical: 6),
    child: Row(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Expanded(
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Text(
                title,
                style: context.homeType.cardTitle.copyWith(fontSize: 14),
              ),
              if (details != null && details!.isNotEmpty)
                Text(details!, style: context.homeType.doctorSpecialty),
              if (meta.isNotEmpty) MedicalMeta(meta),
              if (badges.isNotEmpty) ...[
                const SizedBox(height: 4),
                Wrap(spacing: 6, runSpacing: 4, children: badges),
              ],
            ],
          ),
        ),
        _ItemMenu(actions: actions),
      ],
    ),
  );
}

/// Earlier items, folded away under a count.
class _Past extends StatelessWidget {
  const _Past({required this.title, required this.children});

  final String title;
  final List<Widget> children;

  @override
  Widget build(BuildContext context) => Theme(
    // No divider lines around the fold: it sits inside a card.
    data: Theme.of(context).copyWith(dividerColor: Colors.transparent),
    child: ExpansionTile(
      tilePadding: EdgeInsets.zero,
      childrenPadding: EdgeInsets.zero,
      title: Text(title, style: context.homeType.seeAll.copyWith(fontSize: 13)),
      children: children,
    ),
  );
}

String _join(Iterable<String?> parts) =>
    parts.where((p) => p != null && p.trim().isNotEmpty).join(' · ');

class _ConditionsCard extends ConsumerWidget {
  const _ConditionsCard({required this.brief});

  final ClinicalBrief brief;

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final l = L.of(context);
    final repo = ref.read(medicalRepositoryProvider);
    final active = brief.conditions
        .where((c) => c.status != ConditionStatus.resolved)
        .toList();
    final past = [
      ...brief.resolvedConditions,
      ...brief.conditions.where((c) => c.status == ConditionStatus.resolved),
    ];

    Widget row(MedicalCondition c) {
      final resolved = c.status == ConditionStatus.resolved;
      return _ItemRow(
        title: c.label,
        meta: _join([
          c.attribution,
          if (c.diagnosedAt != null)
            l.mhDiagnosedOn(medicalDay(context, c.diagnosedAt!)),
          if (resolved) c.statusNote,
        ]),
        badges: [
          if (c.isDoctorConfirmed) const DoctorConfirmedBadge(),
          if (resolved) MedicalBadge(label: l.mhStatusResolved),
        ],
        actions: [
          if (c.canChangeStatus)
            resolved
                ? (
                    l.mhReactivate,
                    () => editMedical(
                      context,
                      ref,
                      StatusChangeSheet(
                        title: l.mhReactivate,
                        subject: c.label,
                        send: (note) =>
                            repo.reactivateCondition(c.id, note: note),
                      ),
                      brief: true,
                    ),
                  )
                : (
                    l.mhResolve,
                    () => editMedical(
                      context,
                      ref,
                      StatusChangeSheet(
                        title: l.mhResolve,
                        subject: c.label,
                        send: (note) => repo.resolveCondition(c.id, note: note),
                      ),
                      brief: true,
                    ),
                  ),
        ],
      );
    }

    return MedicalCard(
      title: l.mhConditionsTitle,
      actionLabel: l.mhAddCondition,
      onAction: () =>
          editMedical(context, ref, const ConditionFormSheet(), brief: true),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.stretch,
        children: [
          if (active.isEmpty) _None(l.mhNoConditions),
          for (final c in active) row(c),
          if (past.isNotEmpty)
            _Past(
              title: l.mhPastConditions(past.length),
              children: [for (final c in past) row(c)],
            ),
        ],
      ),
    );
  }
}

class _MedicationsCard extends ConsumerWidget {
  const _MedicationsCard({required this.brief});

  final ClinicalBrief brief;

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final l = L.of(context);
    final repo = ref.read(medicalRepositoryProvider);
    final active = brief.medications.where((m) => m.isActive).toList();
    final past = brief.medications.where((m) => !m.isActive).toList();

    Widget row(MedicalMedication m) {
      final status = medicationStatusLabel(l, m.status);
      return _ItemRow(
        title: m.name,
        details: _join([m.dosage, m.instructions]),
        meta: _join([
          m.attribution,
          if (m.startedAt != null)
            l.mhStartedOn(medicalDay(context, m.startedAt!)),
          if (!m.isActive) m.statusNote,
        ]),
        badges: [
          if (m.isDoctorConfirmed) const DoctorConfirmedBadge(),
          if (status != null) MedicalBadge(label: status),
        ],
        actions: [
          if (m.canChangeDose)
            (
              l.mhChangeDose,
              () => editMedical(
                context,
                ref,
                MedicationFormSheet(changing: m),
                brief: true,
              ),
            ),
          if (m.isActive)
            (
              l.mhStop,
              () => editMedical(
                context,
                ref,
                StatusChangeSheet(
                  title: l.mhStop,
                  subject: m.name,
                  send: (note) => repo.stopMedication(m.id, note: note),
                ),
                brief: true,
              ),
            ),
          // A superseded dose is history; only a stopped medication restarts.
          if (m.status == MedicationStatus.stopped)
            (
              l.mhRestart,
              () => editMedical(
                context,
                ref,
                StatusChangeSheet(
                  title: l.mhRestart,
                  subject: m.name,
                  send: (note) => repo.reactivateMedication(m.id, note: note),
                ),
                brief: true,
              ),
            ),
        ],
      );
    }

    return MedicalCard(
      title: l.mhMedicationsTitle,
      actionLabel: l.mhAddMedication,
      onAction: () =>
          editMedical(context, ref, const MedicationFormSheet(), brief: true),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.stretch,
        children: [
          if (active.isEmpty) _None(l.mhNoMedications),
          for (final m in active) row(m),
          if (past.isNotEmpty)
            _Past(
              title: l.mhPastMedications(past.length),
              children: [for (final m in past) row(m)],
            ),
        ],
      ),
    );
  }
}

class _PrescriptionsCard extends ConsumerWidget {
  const _PrescriptionsCard({required this.brief});

  final ClinicalBrief brief;

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final l = L.of(context);
    // A prescription names its doctor only through the record it belongs to,
    // when that record has loaded.
    final loaded = ref.watch(medicalRecordsProvider.select((s) => s.items));
    return MedicalCard(
      title: l.mhPrescriptionsTitle,
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.stretch,
        children: [
          if (brief.recentPrescriptions.isEmpty) _None(l.mhNoPrescriptions),
          for (final p in brief.recentPrescriptions)
            Builder(
              builder: (context) {
                final record = recordWithAttachment(loaded, p.id);
                return AttachmentTile(
                  attachment: p,
                  subtitle: record == null
                      ? null
                      : (record.doctorName ?? record.attribution),
                  trailing: record == null
                      ? null
                      : IconButton(
                          tooltip: l.mhOpenRecord,
                          icon: const Icon(Icons.chevron_right_rounded),
                          onPressed: () =>
                              context.push(Routes.medicalRecordPath(record.id)),
                        ),
                );
              },
            ),
        ],
      ),
    );
  }
}

// --- records ---------------------------------------------------------------------

class _RecordCard extends StatelessWidget {
  const _RecordCard({required this.record});

  final MedicalRecord record;

  @override
  Widget build(BuildContext context) {
    final l = L.of(context);
    final p = context.palette;
    final r = record;
    final date = r.recordDate ?? r.createdAt;
    // Announced as one button: tapping it opens the record.
    return Semantics(
      button: true,
      child: Material(
        color: p.surface,
        borderRadius: BorderRadius.circular(homeCardRadius),
        child: InkWell(
          borderRadius: BorderRadius.circular(homeCardRadius),
          onTap: () => context.push(Routes.medicalRecordPath(r.id)),
          child: Container(
            padding: const EdgeInsets.all(AppSpacing.lg),
            decoration: BoxDecoration(
              borderRadius: BorderRadius.circular(homeCardRadius),
              border: Border.all(color: p.border),
            ),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Row(
                  children: [
                    Expanded(
                      child: Text(
                        date == null ? '' : medicalDay(context, date),
                        style: context.homeType.cardTitle.copyWith(
                          fontSize: 14,
                        ),
                      ),
                    ),
                    if (r.isLocked)
                      Icon(
                        Icons.lock_outline_rounded,
                        size: 16,
                        color: p.muted,
                        semanticLabel: l.mhLocked,
                      ),
                    const SizedBox(width: 4),
                    Icon(Icons.chevron_right_rounded, color: p.muted),
                  ],
                ),
                MedicalMeta(r.doctorName ?? r.attribution),
                if (r.clinicalDescription.isNotEmpty) ...[
                  const SizedBox(height: 6),
                  Text(
                    r.clinicalDescription,
                    maxLines: 3,
                    overflow: TextOverflow.ellipsis,
                    style: context.homeType.doctorSpecialty.copyWith(
                      height: 1.6,
                    ),
                  ),
                ],
                if (r.isDoctorConfirmed ||
                    r.amendments.isNotEmpty ||
                    r.attachments.isNotEmpty) ...[
                  const SizedBox(height: 8),
                  Wrap(
                    spacing: 6,
                    runSpacing: 4,
                    children: [
                      if (r.isDoctorConfirmed) const DoctorConfirmedBadge(),
                      if (r.amendments.isNotEmpty)
                        MedicalBadge(label: l.mhAmendedBadge),
                      if (r.attachments.isNotEmpty)
                        MedicalBadge(
                          label: l.mhAttachmentCount(r.attachments.length),
                          icon: Icons.attach_file_rounded,
                        ),
                    ],
                  ),
                ],
              ],
            ),
          ),
        ),
      ),
    );
  }
}
