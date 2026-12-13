import 'dart:typed_data';

import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';

import '../../../core/theme/app_palette.dart';
import '../../../core/theme/tokens.dart';
import '../../../core/widgets/async_value_view.dart';
import '../../../l10n/app_localizations.dart';
import '../medical_format.dart';
import '../models.dart';
import '../providers.dart';

/// Opens [attachment] full screen.
Future<void> openAttachment(
  BuildContext context,
  MedicalAttachment attachment,
) => Navigator.of(context, rootNavigator: true).push(
  MaterialPageRoute<void>(
    fullscreenDialog: true,
    builder: (_) => AttachmentViewer(attachment: attachment),
  ),
);

/// Whether [bytes] are an image Flutter can show: by the declared type, or
/// failing that by the file's own signature.
bool isPreviewableImage(Uint8List bytes, String? contentType) {
  final type = contentType?.toLowerCase() ?? '';
  if (type.startsWith('image/') && !type.contains('svg')) return true;
  bool starts(List<int> sig, [int at = 0]) =>
      bytes.length >= at + sig.length &&
      Iterable<int>.generate(sig.length).every((i) => bytes[at + i] == sig[i]);
  return starts(const [0xFF, 0xD8, 0xFF]) || // JPEG
      starts(const [0x89, 0x50, 0x4E, 0x47]) || // PNG
      starts(const [0x47, 0x49, 0x46, 0x38]) || // GIF
      (starts(const [0x52, 0x49, 0x46, 0x46]) &&
          starts(const [0x57, 0x45, 0x42, 0x50], 8)); // WebP
}

/// A clinical file, downloaded through the signed-in session into memory only.
///
/// An image is shown and can be zoomed. Anything else (a PDF, say) is not
/// written to disk to hand to another app: the screen says it can't be shown
/// here. The file is dropped when the screen closes.
class AttachmentViewer extends ConsumerStatefulWidget {
  const AttachmentViewer({super.key, required this.attachment});

  final MedicalAttachment attachment;

  @override
  ConsumerState<AttachmentViewer> createState() => _AttachmentViewerState();
}

class _AttachmentViewerState extends ConsumerState<AttachmentViewer> {
  Uint8List? _shown;

  @override
  void dispose() {
    // Flutter keeps decoded images in memory for reuse; this one is not kept.
    final shown = _shown;
    if (shown != null) MemoryImage(shown).evict();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    final l = L.of(context);
    final a = widget.attachment;
    final provider = medicalAttachmentProvider(a.id);
    final created = a.createdAt;

    return Scaffold(
      backgroundColor: context.palette.page,
      appBar: AppBar(
        title: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Text(attachmentKindLabel(l, a.kind)),
            if (created != null)
              Text(
                medicalMoment(context, created),
                style: TextStyle(fontSize: 12, color: context.palette.muted),
              ),
          ],
        ),
      ),
      body: AsyncValueView<({Uint8List bytes, String? contentType})>(
        value: ref.watch(provider),
        onRetry: () => ref.invalidate(provider),
        data: (file) {
          if (!isPreviewableImage(file.bytes, file.contentType)) {
            return AppEmptyView(
              icon: Icons.insert_drive_file_outlined,
              title: l.mhCannotPreview,
            );
          }
          _shown = file.bytes;
          return InteractiveViewer(
            maxScale: 5,
            child: Center(
              child: Padding(
                padding: const EdgeInsets.all(AppSpacing.gutter),
                child: Image.memory(
                  file.bytes,
                  semanticLabel: attachmentKindLabel(l, a.kind),
                  errorBuilder: (_, __, ___) => AppEmptyView(
                    icon: Icons.broken_image_outlined,
                    title: l.mhCannotPreview,
                  ),
                ),
              ),
            ),
          );
        },
      ),
    );
  }
}
