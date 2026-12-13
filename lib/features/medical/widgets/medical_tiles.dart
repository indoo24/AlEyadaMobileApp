import 'package:flutter/material.dart';

import '../../../core/theme/app_palette.dart';
import '../../../core/theme/tokens.dart';
import '../../../l10n/app_localizations.dart';
import '../../home/home_style.dart';
import '../medical_format.dart';
import '../models.dart';
import 'attachment_viewer.dart';

/// A rounded, bordered panel with a title and an optional "+ add" action.
class MedicalCard extends StatelessWidget {
  const MedicalCard({
    super.key,
    required this.title,
    required this.child,
    this.actionLabel,
    this.onAction,
  });

  final String title;
  final Widget child;
  final String? actionLabel;
  final VoidCallback? onAction;

  @override
  Widget build(BuildContext context) {
    final p = context.palette;
    // A Material surface rather than a decorated box, so the ripples of what is
    // inside (the fold of past items, tappable rows) draw on the card itself.
    return Material(
      color: p.surface,
      shape: RoundedRectangleBorder(
        borderRadius: BorderRadius.circular(homeCardRadius),
        side: BorderSide(color: p.border),
      ),
      clipBehavior: Clip.antiAlias,
      child: Padding(
        padding: const EdgeInsets.fromLTRB(
          AppSpacing.lg,
          6,
          AppSpacing.lg,
          AppSpacing.lg,
        ),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.stretch,
          children: [
            Row(
              children: [
                Expanded(
                  child: Padding(
                    padding: const EdgeInsets.symmetric(vertical: 10),
                    child: Semantics(
                      header: true,
                      child: Text(title, style: context.homeType.cardTitle),
                    ),
                  ),
                ),
                // Shares the width with the title, wrapping rather than
                // overflowing on a narrow screen or at a large text size.
                if (actionLabel != null && onAction != null)
                  Flexible(
                    child: TextButton.icon(
                      onPressed: onAction,
                      icon: const Icon(Icons.add_rounded, size: 18),
                      label: Text(actionLabel!, textAlign: TextAlign.center),
                      style: TextButton.styleFrom(
                        minimumSize: const Size(48, 48),
                        padding: const EdgeInsets.symmetric(horizontal: 6),
                        textStyle: context.homeType.seeAll.copyWith(
                          fontSize: 12.5,
                        ),
                      ),
                    ),
                  ),
              ],
            ),
            child,
          ],
        ),
      ),
    );
  }
}

/// The muted line under an item: who it came from, as the server words it.
class MedicalMeta extends StatelessWidget {
  const MedicalMeta(this.text, {super.key});

  final String text;

  @override
  Widget build(BuildContext context) =>
      Text(text, style: context.homeType.meta.copyWith(fontSize: 12.5));
}

/// A small rounded label: "confirmed by a doctor", "stopped", "corrected".
class MedicalBadge extends StatelessWidget {
  const MedicalBadge({super.key, required this.label, this.icon, this.color});

  final String label;
  final IconData? icon;
  final Color? color;

  @override
  Widget build(BuildContext context) {
    final c = color ?? context.palette.muted;
    return Container(
      padding: const EdgeInsets.symmetric(horizontal: 8, vertical: 3),
      decoration: BoxDecoration(
        color: c.withValues(alpha: 0.1),
        borderRadius: AppRadii.pillRadius,
      ),
      child: Row(
        mainAxisSize: MainAxisSize.min,
        children: [
          if (icon != null) ...[
            Icon(icon, size: 13, color: c),
            const SizedBox(width: 4),
          ],
          Flexible(
            child: Text(
              label,
              style: context.homeType.status.copyWith(color: c),
            ),
          ),
        ],
      ),
    );
  }
}

/// "Confirmed by a doctor", when the server says so.
class DoctorConfirmedBadge extends StatelessWidget {
  const DoctorConfirmedBadge({super.key});

  @override
  Widget build(BuildContext context) => MedicalBadge(
    label: L.of(context).mhDoctorConfirmed,
    icon: Icons.verified_outlined,
    color: context.palette.success,
  );
}

/// A clinical file: its kind and date. Opens it; [trailing] adds a second
/// action, such as opening the record it belongs to.
class AttachmentTile extends StatelessWidget {
  const AttachmentTile({
    super.key,
    required this.attachment,
    this.subtitle,
    this.trailing,
  });

  final MedicalAttachment attachment;
  final String? subtitle;
  final Widget? trailing;

  @override
  Widget build(BuildContext context) {
    final l = L.of(context);
    final p = context.palette;
    final created = attachment.createdAt;
    final details = [
      if (created != null) medicalMoment(context, created),
      if (subtitle != null) subtitle!,
    ];
    // Announced as a button: tapping it opens the file.
    return Semantics(
      button: true,
      child: Material(
        color: Colors.transparent,
        child: InkWell(
          borderRadius: BorderRadius.circular(12),
          onTap: () => openAttachment(context, attachment),
          child: Padding(
            padding: const EdgeInsets.symmetric(vertical: 8),
            child: Row(
              children: [
                Container(
                  width: 40,
                  height: 40,
                  decoration: BoxDecoration(
                    color: p.pageSoft,
                    borderRadius: BorderRadius.circular(12),
                  ),
                  child: Icon(
                    attachment.kind == AttachmentKind.prescription
                        ? Icons.receipt_long_outlined
                        : Icons.description_outlined,
                    color: p.primary,
                    size: 20,
                  ),
                ),
                const SizedBox(width: 12),
                Expanded(
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Text(
                        attachmentKindLabel(l, attachment.kind),
                        style: context.homeType.cardTitle.copyWith(
                          fontSize: 14,
                        ),
                      ),
                      if (details.isNotEmpty) MedicalMeta(details.join(' · ')),
                    ],
                  ),
                ),
                if (trailing != null) trailing!,
              ],
            ),
          ),
        ),
      ),
    );
  }
}
