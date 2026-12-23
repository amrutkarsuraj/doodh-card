import 'dart:io';

import 'package:file_picker/file_picker.dart';
import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:path_provider/path_provider.dart';
import 'package:share_plus/share_plus.dart';

import '../../app/l10n_ext.dart';
import '../../app/theme.dart';
import '../../core/dates.dart';
import '../../data/backup.dart';
import '../../state/providers.dart';
import '../../widgets/common.dart';

const _undoFileName = 'dudhcard_before_restore.json';

/// "Last backup: today / 3 days ago / never".
String lastBackupText(BuildContext context, DateTime? at) {
  final l = context.l;
  if (at == null) return l.neverBackedUp;
  final days = today().difference(dateOnly(at.toLocal())).inDays;
  return days <= 0 ? l.backupToday : l.daysAgo(days);
}

/// A backup is "due" if there is none or it is older than a week.
bool backupDue(DateTime? at) => at == null || today().difference(dateOnly(at.toLocal())).inDays > 7;

class BackupScreen extends ConsumerStatefulWidget {
  const BackupScreen({super.key});
  @override
  ConsumerState<BackupScreen> createState() => _BackupScreenState();
}

class _BackupScreenState extends ConsumerState<BackupScreen> {
  bool busy = false;
  File? undoFile;
  DateTime? undoDate;

  @override
  void initState() {
    super.initState();
    _loadUndo();
  }

  Future<void> _loadUndo() async {
    final dir = await getApplicationDocumentsDirectory();
    final f = File('${dir.path}/$_undoFileName');
    if (await f.exists()) {
      final m = await f.lastModified();
      if (mounted) {
        setState(() {
          undoFile = f;
          undoDate = m;
        });
      }
    } else if (mounted) {
      setState(() {
        undoFile = null;
        undoDate = null;
      });
    }
  }

  BackupService get _service => BackupService(ref.read(databaseProvider));

  String _errorText(BackupError e) {
    final l = context.l;
    return switch (e.code) {
      'invalid' => l.backupErrInvalid,
      'corrupt' => l.backupErrCorrupt,
      'newer' => l.backupErrNewer,
      'tooLarge' => l.backupErrTooLarge,
      _ => l.backupErrData(e.detail ?? ''),
    };
  }

  void _snack(String text, {bool error = false}) => ScaffoldMessenger.of(context)
    ..hideCurrentSnackBar()
    ..showSnackBar(SnackBar(content: Text(text), backgroundColor: error ? AppColors.due : null));

  Future<void> _create(Rect origin) async {
    final l = context.l;
    setState(() => busy = true);
    try {
      final export = await _service.export();
      final dir = await getTemporaryDirectory();
      final file = File('${dir.path}/${export.fileName}');
      await file.writeAsString(export.json, flush: true);
      final result = await SharePlus.instance.share(
        ShareParams(
          files: [XFile(file.path, mimeType: 'application/json')],
          subject: export.fileName,
          sharePositionOrigin: origin,
        ),
      );
      if (result.status == ShareResultStatus.dismissed) {
        _snack(l.backupNotSaved, error: true);
      } else {
        await _service.markBackedUp();
        _snack(l.backupSaved);
      }
    } catch (e) {
      debugPrint('backup export failed: $e');
      _snack(l.errTryAgain, error: true);
    } finally {
      if (mounted) setState(() => busy = false);
    }
  }

  Future<void> _pickAndRestore() async {
    final l = context.l;
    final picked = await FilePicker.pickFile(type: FileType.any);
    if (picked == null || !mounted) return; // cancelled: nothing changes (T33)
    setState(() => busy = true);
    BackupPreview preview;
    try {
      final len = await picked.length();
      if (len != null && len > maxBackupBytes) throw BackupError('tooLarge');
      final bytes = await picked.readAsBytes();
      preview = await BackupService.inspect(bytes, currentSchema: ref.read(databaseProvider).schemaVersion);
    } on BackupError catch (e) {
      if (mounted) setState(() => busy = false);
      _snack(_errorText(e), error: true);
      return;
    } catch (_) {
      if (mounted) setState(() => busy = false);
      _snack(l.backupErrInvalid, error: true);
      return;
    }
    if (!mounted) return;
    setState(() => busy = false);
    final ok = await showModalBottomSheet<bool>(
      context: context,
      isScrollControlled: true,
      useSafeArea: true,
      builder: (_) => RestorePreviewSheet(preview: preview),
    );
    if (ok != true || !mounted) return;
    await _restore(preview, keepSafetyCopy: true);
  }

  Future<void> _restore(BackupPreview preview, {required bool keepSafetyCopy}) async {
    final l = context.l;
    final nav = Navigator.of(context);
    setState(() => busy = true);
    try {
      if (keepSafetyCopy) {
        // Safety copy of current data, so the restore can be undone.
        final current = await _service.export();
        final dir = await getApplicationDocumentsDirectory();
        await File('${dir.path}/$_undoFileName').writeAsString(current.json, flush: true);
      }
      await _service.restore(preview);
      if (!keepSafetyCopy) await undoFile?.delete();
      ref.read(selectedDateProvider.notifier).set(DateTime.now());
      _snack(l.restoreDone);
      nav.popUntil((r) => r.isFirst);
    } catch (_) {
      _snack(l.restoreFailed, error: true);
      if (mounted) setState(() => busy = false);
    }
  }

  Future<void> _undo() async {
    final l = context.l;
    final f = undoFile;
    if (f == null) return;
    final ok = await confirmDialog(
      context,
      title: l.undoRestore,
      message: l.undoRestoreHelp(context.fmtDate(toBiz(undoDate!))),
      confirm: l.undoRestore,
      destructive: true,
    );
    if (!ok || !mounted) return;
    setState(() => busy = true);
    try {
      final preview = await BackupService.inspect(
        await f.readAsBytes(),
        currentSchema: ref.read(databaseProvider).schemaVersion,
      );
      await _restore(preview, keepSafetyCopy: false);
    } on BackupError catch (e) {
      _snack(_errorText(e), error: true);
      if (mounted) setState(() => busy = false);
    }
  }

  @override
  Widget build(BuildContext context) {
    final l = context.l;
    final t = Theme.of(context);
    final settings = ref.watch(settingsProvider).valueOrNull;
    final last = settings?.lastBackupAt;
    final due = backupDue(last);

    return Scaffold(
      appBar: AppBar(title: Text(l.backupRestore)),
      body: AbsorbPointer(
        absorbing: busy,
        child: Stack(
          children: [
            ListView(
              padding: const EdgeInsets.fromLTRB(16, 0, 16, 32),
              children: [
                Card(
                  child: Padding(
                    padding: const EdgeInsets.all(18),
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        Row(
                          children: [
                            Icon(
                              due ? Icons.cloud_off_outlined : Icons.cloud_done_outlined,
                              color: due ? AppColors.pending : AppColors.delivered,
                              size: 32,
                            ),
                            const SizedBox(width: 12),
                            Expanded(
                              child: Column(
                                crossAxisAlignment: CrossAxisAlignment.start,
                                children: [
                                  Text(l.lastBackupLabel, style: t.textTheme.bodyLarge),
                                  Text(
                                    lastBackupText(context, last),
                                    style: t.textTheme.titleLarge?.copyWith(
                                      color: due ? AppColors.pending : AppColors.delivered,
                                    ),
                                  ),
                                ],
                              ),
                            ),
                          ],
                        ),
                        if (due) ...[const SizedBox(height: 12), Text(l.backupAdvice, style: t.textTheme.bodyMedium)],
                      ],
                    ),
                  ),
                ),
                SectionTitle(l.createBackup),
                Card(
                  child: Padding(
                    padding: const EdgeInsets.all(16),
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.stretch,
                      children: [
                        Text(l.createBackupHelp, style: t.textTheme.bodyLarge),
                        const SizedBox(height: 14),
                        Builder(
                          builder: (btnCtx) => FilledButton.icon(
                            style: FilledButton.styleFrom(minimumSize: const Size.fromHeight(56)),
                            onPressed: () {
                              final box = btnCtx.findRenderObject() as RenderBox?;
                              final origin = box == null
                                  ? const Rect.fromLTWH(0, 0, 1, 1)
                                  : box.localToGlobal(Offset.zero) & box.size;
                              _create(origin);
                            },
                            icon: const Icon(Icons.backup_outlined),
                            label: Text(l.createBackup),
                          ),
                        ),
                        const SizedBox(height: 12),
                        Row(
                          crossAxisAlignment: CrossAxisAlignment.start,
                          children: [
                            const Icon(Icons.lock_open, size: 18, color: AppColors.pending),
                            const SizedBox(width: 8),
                            Expanded(child: Text(l.backupPrivacyNote, style: t.textTheme.bodySmall)),
                          ],
                        ),
                      ],
                    ),
                  ),
                ),
                SectionTitle(l.restoreBackup),
                Card(
                  child: Padding(
                    padding: const EdgeInsets.all(16),
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.stretch,
                      children: [
                        Text(l.restoreBackupHelp, style: t.textTheme.bodyLarge),
                        const SizedBox(height: 14),
                        OutlinedButton.icon(
                          style: OutlinedButton.styleFrom(minimumSize: const Size.fromHeight(56)),
                          onPressed: _pickAndRestore,
                          icon: const Icon(Icons.restore),
                          label: Text(l.chooseBackupFile),
                        ),
                      ],
                    ),
                  ),
                ),
                if (undoFile != null && undoDate != null) ...[
                  const SizedBox(height: 12),
                  Card(
                    child: ListTile(
                      contentPadding: const EdgeInsets.symmetric(horizontal: 16, vertical: 8),
                      leading: const Icon(Icons.undo),
                      title: Text(l.undoRestore),
                      subtitle: Text(l.undoRestoreHelp(context.fmtDate(toBiz(undoDate!)))),
                      onTap: _undo,
                    ),
                  ),
                ],
              ],
            ),
            if (busy)
              Positioned.fill(
                child: ColoredBox(
                  color: Colors.black26,
                  child: Center(
                    child: Card(
                      child: Padding(
                        padding: const EdgeInsets.all(24),
                        child: Row(
                          mainAxisSize: MainAxisSize.min,
                          children: [
                            const CircularProgressIndicator(),
                            const SizedBox(width: 16),
                            Text(l.pleaseWait, style: t.textTheme.titleMedium),
                          ],
                        ),
                      ),
                    ),
                  ),
                ),
              ),
          ],
        ),
      ),
    );
  }
}

class RestorePreviewSheet extends StatelessWidget {
  final BackupPreview preview;
  const RestorePreviewSheet({super.key, required this.preview});

  @override
  Widget build(BuildContext context) {
    final l = context.l;
    final t = Theme.of(context);
    final made = preview.createdAt.toLocal();
    return SingleChildScrollView(
      padding: const EdgeInsets.fromLTRB(20, 0, 20, 24),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.stretch,
        children: [
          Text(l.restorePreviewTitle, style: t.textTheme.titleLarge),
          const SizedBox(height: 4),
          Text(
            l.backupMadeOn(context.fmtDate(toBiz(made))),
            style: t.textTheme.bodyLarge?.copyWith(color: t.colorScheme.onSurfaceVariant),
          ),
          const SizedBox(height: 16),
          if (preview.isEmpty) Text(l.backupEmpty, style: t.textTheme.bodyLarge),
          for (final w in preview.workspaces)
            Card(
              margin: const EdgeInsets.only(bottom: 10),
              child: ListTile(
                contentPadding: const EdgeInsets.symmetric(horizontal: 16, vertical: 6),
                leading: CircleAvatar(
                  child: Icon(w.role == 'supplier' ? Icons.local_shipping_outlined : Icons.home_outlined),
                ),
                title: Text(
                  [
                    w.role == 'supplier' ? l.supplierMode : l.customerMode,
                    if (w.displayName.isNotEmpty) w.displayName,
                  ].join(' · '),
                  style: t.textTheme.titleMedium,
                ),
                subtitle: Text(l.previewCounts(w.people, w.deliveries, w.payments)),
              ),
            ),
          if (preview.firstDate != null && preview.lastDate != null)
            Padding(
              padding: const EdgeInsets.only(bottom: 12),
              child: Row(
                children: [
                  const Icon(Icons.date_range, size: 20),
                  const SizedBox(width: 8),
                  Expanded(
                    child: Text(
                      l.previewDates(context.fmtDate(preview.firstDate!), context.fmtDate(preview.lastDate!)),
                    ),
                  ),
                ],
              ),
            ),
          WarningBanner(text: l.restoreWarning),
          const SizedBox(height: 16),
          FilledButton.icon(
            style: FilledButton.styleFrom(backgroundColor: AppColors.due, minimumSize: const Size.fromHeight(56)),
            onPressed: preview.isEmpty ? null : () => Navigator.pop(context, true),
            icon: const Icon(Icons.restore),
            label: Text(l.replaceAndRestore),
          ),
          const SizedBox(height: 8),
          TextButton(onPressed: () => Navigator.pop(context, false), child: Text(l.cancel)),
        ],
      ),
    );
  }
}
