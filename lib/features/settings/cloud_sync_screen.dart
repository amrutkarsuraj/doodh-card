import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:share_plus/share_plus.dart';

import '../../app/l10n_ext.dart';
import '../../app/theme.dart';
import '../../sync/account_service.dart';
import '../../sync/recovery_code.dart';
import '../../sync/sync_providers.dart';
import '../../widgets/common.dart';

String accountErrorText(BuildContext context, AccountError e) {
  final l = context.l;
  return switch (e.kind) {
    AccountErrorKind.badFormat => l.errCodeFormat,
    AccountErrorKind.wrongCode => l.errCodeWrong,
    AccountErrorKind.offline => l.errOffline,
    AccountErrorKind.tooMany => l.errTooMany,
    AccountErrorKind.notReady => l.errCloudNotReady,
    AccountErrorKind.unknown => l.errTryAgain,
  };
}

class CloudSyncScreen extends ConsumerStatefulWidget {
  const CloudSyncScreen({super.key});
  @override
  ConsumerState<CloudSyncScreen> createState() => _CloudSyncScreenState();
}

class _CloudSyncScreenState extends ConsumerState<CloudSyncScreen> {
  bool busy = false;

  void _snack(String text, {bool error = false}) => ScaffoldMessenger.of(context)
    ..hideCurrentSnackBar()
    ..showSnackBar(SnackBar(content: Text(text), backgroundColor: error ? AppColors.due : null));

  Future<void> _turnOn(AccountService svc) async {
    final l = context.l;
    setState(() => busy = true);
    try {
      final code = await svc.createAccount();
      if (!mounted) return;
      setState(() => busy = false);
      await showRecoveryCodeSheet(context, code, mustConfirm: true);
      _snack(l.accountCreated);
    } on AccountError catch (e) {
      if (mounted) _snack(accountErrorText(context, e), error: true);
    } finally {
      if (mounted) setState(() => busy = false);
    }
  }

  Future<void> _showCode(AccountService svc) async {
    final code = await svc.savedCode();
    if (!mounted) return;
    if (code == null) {
      _snack(context.l.codeNotOnPhone, error: true);
      return;
    }
    await showRecoveryCodeSheet(context, code, mustConfirm: false);
  }

  Future<void> _signOut(AccountService svc) async {
    final l = context.l;
    final ok = await confirmDialog(
      context,
      title: l.signOutPhone,
      message: l.signOutWarning,
      confirm: l.signOutPhone,
      destructive: true,
    );
    if (!ok || !mounted) return;
    await svc.signOut();
    _snack(l.signedOut);
  }

  @override
  Widget build(BuildContext context) {
    final l = context.l;
    final t = Theme.of(context);
    final svc = ref.watch(accountServiceProvider);
    final account = ref.watch(cloudAccountProvider);

    Widget body;
    if (svc == null) {
      body = ListView(
        padding: const EdgeInsets.all(16),
        children: [WarningBanner(text: l.cloudUnavailable)],
      );
    } else {
      body = AsyncView<CloudAccount?>(
        value: account,
        builder: (acc) => ListView(
          padding: const EdgeInsets.fromLTRB(16, 8, 16, 32),
          children: acc == null ? _signedOut(context, svc) : _signedIn(context, svc, acc),
        ),
      );
    }

    return Scaffold(
      appBar: AppBar(title: Text(l.cloudSync)),
      body: AbsorbPointer(
        absorbing: busy,
        child: Stack(
          children: [
            body,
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

  List<Widget> _signedOut(BuildContext context, AccountService svc) {
    final l = context.l;
    final t = Theme.of(context);
    return [
      Card(
        child: Padding(
          padding: const EdgeInsets.all(20),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              const Icon(Icons.cloud_sync_outlined, size: 40, color: AppColors.brand),
              const SizedBox(height: 12),
              Text(l.cloudIntroTitle, style: t.textTheme.titleLarge),
              const SizedBox(height: 8),
              Text(l.cloudIntroBody, style: t.textTheme.bodyLarge),
            ],
          ),
        ),
      ),
      const SizedBox(height: 16),
      FilledButton.icon(
        style: FilledButton.styleFrom(minimumSize: const Size.fromHeight(56)),
        onPressed: () => _turnOn(svc),
        icon: const Icon(Icons.cloud_upload_outlined),
        label: Text(l.turnOnSync),
      ),
      const SizedBox(height: 12),
      OutlinedButton.icon(
        style: OutlinedButton.styleFrom(minimumSize: const Size.fromHeight(56)),
        onPressed: () async {
          final ok = await Navigator.push<bool>(
            context,
            MaterialPageRoute(builder: (_) => const EnterRecoveryCodeScreen()),
          );
          if (ok == true && mounted) _snack(this.context.l.accountRestored);
        },
        icon: const Icon(Icons.key_outlined),
        label: Text(l.haveRecoveryCode),
      ),
    ];
  }

  List<Widget> _signedIn(BuildContext context, AccountService svc, CloudAccount acc) {
    final l = context.l;
    final t = Theme.of(context);
    return [
      Card(
        child: Padding(
          padding: const EdgeInsets.all(20),
          child: Row(
            children: [
              const Icon(Icons.cloud_done_outlined, size: 36, color: AppColors.delivered),
              const SizedBox(width: 14),
              Expanded(
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Text(l.syncOnTitle, style: t.textTheme.titleLarge?.copyWith(color: AppColors.delivered)),
                    const SizedBox(height: 2),
                    Text('${l.accountLabel}: ${acc.accountId}', style: t.textTheme.bodyLarge),
                  ],
                ),
              ),
            ],
          ),
        ),
      ),
      const SizedBox(height: 12),
      Card(
        child: Column(
          children: [
            ListTile(
              contentPadding: const EdgeInsets.symmetric(horizontal: 16, vertical: 6),
              leading: const Icon(Icons.key_outlined),
              title: Text(l.showRecoveryCode),
              subtitle: Text(l.showCodeWarning),
              trailing: const Icon(Icons.chevron_right),
              onTap: () => _showCode(svc),
            ),
            const Divider(height: 1),
            ListTile(
              contentPadding: const EdgeInsets.symmetric(horizontal: 16, vertical: 6),
              leading: const Icon(Icons.logout, color: AppColors.due),
              title: Text(l.signOutPhone, style: const TextStyle(color: AppColors.due)),
              onTap: () => _signOut(svc),
            ),
          ],
        ),
      ),
      const SizedBox(height: 16),
      Row(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Icon(Icons.info_outline, size: 18, color: t.colorScheme.onSurfaceVariant),
          const SizedBox(width: 8),
          Expanded(
            child: Text(
              l.comingNextNote,
              style: t.textTheme.bodyMedium?.copyWith(color: t.colorScheme.onSurfaceVariant),
            ),
          ),
        ],
      ),
    ];
  }
}

/// Shows the recovery code with copy and share. With [mustConfirm], the sheet
/// can only be closed after ticking "I have saved this code".
Future<void> showRecoveryCodeSheet(BuildContext context, RecoveryCode code, {required bool mustConfirm}) {
  return showModalBottomSheet<void>(
    context: context,
    isScrollControlled: true,
    useSafeArea: true,
    isDismissible: !mustConfirm,
    enableDrag: !mustConfirm,
    builder: (_) => PopScope(
      canPop: !mustConfirm,
      child: RecoveryCodeSheet(code: code, mustConfirm: mustConfirm),
    ),
  );
}

class RecoveryCodeSheet extends StatefulWidget {
  final RecoveryCode code;
  final bool mustConfirm;
  const RecoveryCodeSheet({super.key, required this.code, required this.mustConfirm});
  @override
  State<RecoveryCodeSheet> createState() => _RecoveryCodeSheetState();
}

class _RecoveryCodeSheetState extends State<RecoveryCodeSheet> {
  bool saved = false;

  @override
  Widget build(BuildContext context) {
    final l = context.l;
    final t = Theme.of(context);
    final code = widget.code.display;
    return SingleChildScrollView(
      padding: const EdgeInsets.fromLTRB(20, 8, 20, 24),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.stretch,
        children: [
          Row(
            children: [
              const Icon(Icons.key, color: AppColors.brand),
              const SizedBox(width: 10),
              Expanded(child: Text(l.recoveryCodeTitle, style: t.textTheme.titleLarge)),
            ],
          ),
          const SizedBox(height: 8),
          Text(l.recoveryCodeBody, style: t.textTheme.bodyLarge),
          const SizedBox(height: 16),
          Container(
            padding: const EdgeInsets.symmetric(vertical: 18, horizontal: 12),
            decoration: BoxDecoration(
              color: AppColors.brand.withValues(alpha: 0.08),
              border: Border.all(color: AppColors.brand, width: 1.5),
              borderRadius: BorderRadius.circular(14),
            ),
            child: FittedBox(
              fit: BoxFit.scaleDown,
              child: SelectableText(
                code,
                key: const Key('recoveryCodeText'),
                style: t.textTheme.headlineSmall?.copyWith(
                  fontFamily: 'monospace',
                  fontFamilyFallback: const ['Courier', 'Menlo'],
                  fontWeight: FontWeight.w700,
                  letterSpacing: 1.5,
                ),
              ),
            ),
          ),
          const SizedBox(height: 12),
          Row(
            children: [
              Expanded(
                child: OutlinedButton.icon(
                  style: OutlinedButton.styleFrom(minimumSize: const Size.fromHeight(52)),
                  onPressed: () async {
                    await Clipboard.setData(ClipboardData(text: code));
                    if (context.mounted) {
                      ScaffoldMessenger.of(context).showSnackBar(SnackBar(content: Text(l.codeCopied)));
                    }
                  },
                  icon: const Icon(Icons.copy),
                  label: Text(l.copyCode),
                ),
              ),
              const SizedBox(width: 10),
              Expanded(
                flex: 2,
                child: Builder(
                  builder: (btnCtx) => FilledButton.tonalIcon(
                    style: FilledButton.styleFrom(minimumSize: const Size.fromHeight(52)),
                    onPressed: () {
                      final box = btnCtx.findRenderObject() as RenderBox?;
                      SharePlus.instance.share(
                        ShareParams(
                          text: l.recoveryShareText(code),
                          sharePositionOrigin: box == null
                              ? const Rect.fromLTWH(0, 0, 1, 1)
                              : box.localToGlobal(Offset.zero) & box.size,
                        ),
                      );
                    },
                    icon: const Icon(Icons.send_outlined),
                    label: Text(l.shareCode, maxLines: 1, overflow: TextOverflow.ellipsis),
                  ),
                ),
              ),
            ],
          ),
          const SizedBox(height: 8),
          if (widget.mustConfirm)
            CheckboxListTile(
              key: const Key('savedCodeCheck'),
              contentPadding: EdgeInsets.zero,
              controlAffinity: ListTileControlAffinity.leading,
              value: saved,
              onChanged: (v) => setState(() => saved = v ?? false),
              title: Text(l.savedCodeCheck),
            ),
          const SizedBox(height: 8),
          FilledButton(
            style: FilledButton.styleFrom(minimumSize: const Size.fromHeight(56)),
            onPressed: !widget.mustConfirm || saved ? () => Navigator.pop(context) : null,
            child: Text(l.done),
          ),
        ],
      ),
    );
  }
}

class EnterRecoveryCodeScreen extends ConsumerStatefulWidget {
  const EnterRecoveryCodeScreen({super.key});
  @override
  ConsumerState<EnterRecoveryCodeScreen> createState() => _EnterRecoveryCodeScreenState();
}

class _EnterRecoveryCodeScreenState extends ConsumerState<EnterRecoveryCodeScreen> {
  final ctrl = TextEditingController();
  bool busy = false;
  String? error;
  RecoveryCode? saved;

  @override
  void initState() {
    super.initState();
    ref.read(accountServiceProvider)?.savedCode().then((c) {
      if (mounted) setState(() => saved = c);
    });
  }

  @override
  void dispose() {
    ctrl.dispose();
    super.dispose();
  }

  Future<void> _submit() async {
    final svc = ref.read(accountServiceProvider);
    if (svc == null) return;
    if (RecoveryCode.tryParse(ctrl.text) == null) {
      setState(() => error = context.l.errCodeFormat);
      return;
    }
    setState(() {
      busy = true;
      error = null;
    });
    try {
      await svc.restore(ctrl.text);
      if (mounted) Navigator.pop(context, true);
    } on AccountError catch (e) {
      if (mounted) setState(() => error = accountErrorText(context, e));
    } finally {
      if (mounted) setState(() => busy = false);
    }
  }

  @override
  Widget build(BuildContext context) {
    final l = context.l;
    final t = Theme.of(context);
    final typed = RecoveryCode.typedLength(ctrl.text);
    return Scaffold(
      appBar: AppBar(title: Text(l.enterCodeTitle)),
      body: ListView(
        padding: const EdgeInsets.fromLTRB(16, 8, 16, 32),
        children: [
          Text(l.enterCodeHelp, style: t.textTheme.bodyLarge),
          const SizedBox(height: 16),
          TextField(
            key: const Key('recoveryCodeField'),
            controller: ctrl,
            enabled: !busy,
            autofocus: saved == null,
            textCapitalization: TextCapitalization.characters,
            autocorrect: false,
            enableSuggestions: false,
            keyboardType: TextInputType.visiblePassword,
            maxLength: 29, // 20 characters plus dashes and a few spaces
            inputFormatters: [FilteringTextInputFormatter.allow(RegExp(r'[0-9A-Za-z\s\-]'))],
            style: t.textTheme.titleLarge?.copyWith(fontFamily: 'monospace', letterSpacing: 1.2),
            decoration: InputDecoration(
              hintText: 'XXXXX-XXXXX-XXXXX-XXXXX',
              errorText: error,
              errorMaxLines: 3,
              counterText: l.codeProgress(typed),
              suffixIcon: IconButton(
                tooltip: l.paste,
                icon: const Icon(Icons.content_paste),
                onPressed: () async {
                  final data = await Clipboard.getData(Clipboard.kTextPlain);
                  final text = data?.text?.trim();
                  if (text != null && text.isNotEmpty) {
                    setState(() {
                      ctrl.text = text.length > 29 ? text.substring(0, 29) : text;
                      error = null;
                    });
                  }
                },
              ),
            ),
            onChanged: (_) => setState(() => error = null),
            onSubmitted: (_) => _submit(),
          ),
          if (saved != null && ctrl.text.isEmpty) ...[
            const SizedBox(height: 4),
            OutlinedButton.icon(
              style: OutlinedButton.styleFrom(minimumSize: const Size.fromHeight(52)),
              onPressed: () => setState(() => ctrl.text = saved!.display),
              icon: const Icon(Icons.key_outlined),
              label: Text(l.useSavedCode),
            ),
          ],
          const SizedBox(height: 16),
          FilledButton(
            style: FilledButton.styleFrom(minimumSize: const Size.fromHeight(56)),
            onPressed: busy || typed < RecoveryCode.length ? null : _submit,
            child: busy
                ? const SizedBox.square(dimension: 24, child: CircularProgressIndicator(strokeWidth: 2.5))
                : Text(l.restoreAccount),
          ),
        ],
      ),
    );
  }
}
