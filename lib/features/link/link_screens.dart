import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:share_plus/share_plus.dart';

import '../../app/l10n_ext.dart';
import '../../app/theme.dart';
import '../../data/models.dart';
import '../../state/providers.dart';
import '../../sync/link_service.dart';
import '../../sync/mirror.dart';
import '../../sync/sync_providers.dart';
import '../settings/cloud_sync_screen.dart';

String linkErrorText(BuildContext context, LinkError e) {
  final l = context.l;
  return switch (e.kind) {
    LinkErrorKind.notFound => l.errInviteNotFound,
    LinkErrorKind.used => l.errInviteUsed,
    LinkErrorKind.expired => l.errInviteExpired,
    LinkErrorKind.own => l.errInviteOwn,
    LinkErrorKind.offline => l.errOffline,
    LinkErrorKind.notSignedIn => l.needCloudSyncHelp,
    LinkErrorKind.unknown => l.errTryAgain,
  };
}

/// Seller, on a customer: invite them, or show that they are linked.
class LinkCard extends ConsumerStatefulWidget {
  final CounterpartyView cp;
  final String sellerName;
  const LinkCard({super.key, required this.cp, required this.sellerName});
  @override
  ConsumerState<LinkCard> createState() => _LinkCardState();
}

class _LinkCardState extends ConsumerState<LinkCard> {
  bool busy = false;

  Future<void> _invite(LinkService links) async {
    setState(() => busy = true);
    try {
      final code = await links.createInvite(cp: widget.cp.cp, sellerName: widget.sellerName);
      if (!mounted) return;
      await showModalBottomSheet<void>(
        context: context,
        isScrollControlled: true,
        useSafeArea: true,
        builder: (_) => InviteSheet(code: code, customerName: widget.cp.name, sellerName: widget.sellerName),
      );
    } on LinkError catch (e) {
      if (mounted) {
        ScaffoldMessenger.of(
          context,
        ).showSnackBar(SnackBar(content: Text(linkErrorText(context, e)), backgroundColor: AppColors.due));
      }
    } finally {
      if (mounted) setState(() => busy = false);
    }
  }

  @override
  Widget build(BuildContext context) {
    final l = context.l;
    final t = Theme.of(context);
    if (!cloudAvailable) return const SizedBox.shrink();
    final links = ref.watch(linkServiceProvider);
    final linkId = widget.cp.cp.linkId;
    final status = linkId == null ? null : ref.watch(linkStatusProvider(linkId)).valueOrNull;
    final joined = status?.joined ?? false;

    final (IconData icon, Color? color, String title, String sub) = switch ((links, linkId, joined)) {
      (null, _, _) => (Icons.link_off, null, l.inviteCustomer, l.needCloudSyncHelp),
      (_, _, true) => (Icons.link, AppColors.delivered, l.linkJoined, l.linkJoinedHelp),
      (_, String _, false) => (Icons.hourglass_top, AppColors.pending, l.linkWaiting, l.inviteCustomerHelp),
      _ => (Icons.person_add_alt, AppColors.brand, l.inviteCustomer, l.inviteCustomerHelp),
    };

    return Card(
      child: Padding(
        padding: const EdgeInsets.fromLTRB(16, 14, 16, 14),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.stretch,
          children: [
            Row(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Icon(icon, color: color),
                const SizedBox(width: 12),
                Expanded(
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Text(title, style: t.textTheme.titleMedium?.copyWith(color: color)),
                      const SizedBox(height: 2),
                      Text(sub, style: t.textTheme.bodyMedium),
                    ],
                  ),
                ),
              ],
            ),
            const SizedBox(height: 12),
            if (links == null)
              OutlinedButton.icon(
                style: OutlinedButton.styleFrom(minimumSize: const Size.fromHeight(48)),
                onPressed: () => Navigator.push(context, MaterialPageRoute(builder: (_) => const CloudSyncScreen())),
                icon: const Icon(Icons.cloud_upload_outlined),
                label: Text(l.turnOnSync),
              )
            else
              (joined ? OutlinedButton.icon : FilledButton.icon)(
                style: ButtonStyle(minimumSize: WidgetStateProperty.all(const Size.fromHeight(48))),
                onPressed: busy ? null : () => _invite(links),
                icon: busy
                    ? const SizedBox.square(dimension: 18, child: CircularProgressIndicator(strokeWidth: 2))
                    : const Icon(Icons.qr_code_2),
                label: Text(linkId == null ? l.inviteCustomer : l.newInviteCode),
              ),
          ],
        ),
      ),
    );
  }
}

class InviteSheet extends StatelessWidget {
  final String code;
  final String customerName;
  final String sellerName;
  const InviteSheet({super.key, required this.code, required this.customerName, required this.sellerName});

  @override
  Widget build(BuildContext context) {
    final l = context.l;
    final t = Theme.of(context);
    final shown = InviteCode.display(code);
    return SingleChildScrollView(
      padding: const EdgeInsets.fromLTRB(20, 8, 20, 24),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.stretch,
        children: [
          Text(l.inviteCodeTitle(customerName), style: t.textTheme.titleLarge),
          const SizedBox(height: 8),
          Text(l.inviteCodeHelp, style: t.textTheme.bodyLarge),
          const SizedBox(height: 16),
          Container(
            padding: const EdgeInsets.symmetric(vertical: 20),
            decoration: BoxDecoration(
              color: AppColors.brand.withValues(alpha: 0.08),
              border: Border.all(color: AppColors.brand, width: 1.5),
              borderRadius: BorderRadius.circular(14),
            ),
            alignment: Alignment.center,
            child: SelectableText(
              shown,
              key: const Key('inviteCodeText'),
              style: t.textTheme.displaySmall?.copyWith(
                fontFamily: 'monospace',
                fontFamilyFallback: const ['Courier', 'Menlo'],
                fontWeight: FontWeight.w700,
                letterSpacing: 4,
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
                    await Clipboard.setData(ClipboardData(text: shown));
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
                  builder: (btnCtx) => FilledButton.icon(
                    style: FilledButton.styleFrom(minimumSize: const Size.fromHeight(52)),
                    onPressed: () {
                      final box = btnCtx.findRenderObject() as RenderBox?;
                      SharePlus.instance.share(
                        ShareParams(
                          text: l.inviteShareText(sellerName, shown),
                          sharePositionOrigin: box == null
                              ? const Rect.fromLTWH(0, 0, 1, 1)
                              : box.localToGlobal(Offset.zero) & box.size,
                        ),
                      );
                    },
                    icon: const Icon(Icons.send_outlined),
                    label: Text(l.sendCode, maxLines: 1, overflow: TextOverflow.ellipsis),
                  ),
                ),
              ),
            ],
          ),
          const SizedBox(height: 8),
          TextButton(onPressed: () => Navigator.pop(context), child: Text(l.done)),
        ],
      ),
    );
  }
}

/// Buyer: enter the seller's code, see who it is, and join.
class JoinWithCodeScreen extends ConsumerStatefulWidget {
  const JoinWithCodeScreen({super.key});
  @override
  ConsumerState<JoinWithCodeScreen> createState() => _JoinWithCodeScreenState();
}

class _JoinWithCodeScreenState extends ConsumerState<JoinWithCodeScreen> {
  final ctrl = TextEditingController();
  bool busy = false;
  String? error;
  InviteInfo? invite;

  @override
  void dispose() {
    ctrl.dispose();
    super.dispose();
  }

  Future<void> _check(LinkService links) async {
    setState(() {
      busy = true;
      error = null;
    });
    try {
      final inv = await links.fetchInvite(ctrl.text);
      if (mounted) setState(() => invite = inv);
    } on LinkError catch (e) {
      if (mounted) setState(() => error = linkErrorText(context, e));
    } finally {
      if (mounted) setState(() => busy = false);
    }
  }

  Future<void> _join(LinkService links, InviteInfo inv) async {
    final l = context.l;
    final nav = Navigator.of(context);
    final messenger = ScaffoldMessenger.of(context);
    setState(() => busy = true);
    try {
      await links.acceptInvite(inv);
      // Show the household diary, where the new milkman now appears.
      final repo = ref.read(repoProvider);
      await repo.activateRole(Role.customer);
      messenger.showSnackBar(SnackBar(content: Text(l.joinedDone(inv.sellerName))));
      nav.popUntil((r) => r.isFirst);
    } on LinkError catch (e) {
      if (mounted) {
        setState(() {
          error = linkErrorText(context, e);
          invite = null;
          busy = false;
        });
      }
    }
  }

  @override
  Widget build(BuildContext context) {
    final l = context.l;
    final t = Theme.of(context);
    final links = ref.watch(linkServiceProvider);
    final inv = invite;
    final typed = ctrl.text.replaceAll(RegExp(r'[\s\-]'), '').length;

    return Scaffold(
      appBar: AppBar(title: Text(l.joinTitle)),
      body: ListView(
        padding: const EdgeInsets.fromLTRB(16, 8, 16, 32),
        children: [
          if (links == null) ...[
            Text(l.needCloudSyncHelp, style: t.textTheme.bodyLarge),
            const SizedBox(height: 16),
            FilledButton.icon(
              style: FilledButton.styleFrom(minimumSize: const Size.fromHeight(56)),
              onPressed: () => Navigator.push(context, MaterialPageRoute(builder: (_) => const CloudSyncScreen())),
              icon: const Icon(Icons.cloud_upload_outlined),
              label: Text(l.turnOnSync),
            ),
          ] else if (inv == null) ...[
            Text(l.joinHelp, style: t.textTheme.bodyLarge),
            const SizedBox(height: 16),
            TextField(
              key: const Key('inviteCodeField'),
              controller: ctrl,
              enabled: !busy,
              autofocus: true,
              textCapitalization: TextCapitalization.characters,
              autocorrect: false,
              enableSuggestions: false,
              keyboardType: TextInputType.visiblePassword,
              maxLength: 12,
              inputFormatters: [FilteringTextInputFormatter.allow(RegExp(r'[0-9A-Za-z\s\-]'))],
              style: t.textTheme.headlineSmall?.copyWith(fontFamily: 'monospace', letterSpacing: 3),
              decoration: InputDecoration(
                hintText: 'XXXX-XXXX',
                errorText: error,
                errorMaxLines: 3,
                counterText: '$typed / ${InviteCode.length}',
                suffixIcon: IconButton(
                  tooltip: l.paste,
                  icon: const Icon(Icons.content_paste),
                  onPressed: () async {
                    final data = await Clipboard.getData(Clipboard.kTextPlain);
                    final text = data?.text ?? '';
                    // Accept a whole pasted WhatsApp message: find the code in it.
                    final m = RegExp(r'\b[0-9A-Za-z]{4}-?[0-9A-Za-z]{4}\b').firstMatch(text);
                    if (m != null) {
                      setState(() {
                        ctrl.text = m.group(0)!.toUpperCase();
                        error = null;
                      });
                    }
                  },
                ),
              ),
              onChanged: (_) => setState(() => error = null),
              onSubmitted: (_) => _check(links),
            ),
            const SizedBox(height: 16),
            FilledButton(
              style: FilledButton.styleFrom(minimumSize: const Size.fromHeight(56)),
              onPressed: busy || typed < InviteCode.length ? null : () => _check(links),
              child: busy
                  ? const SizedBox.square(dimension: 24, child: CircularProgressIndicator(strokeWidth: 2.5))
                  : Text(l.checkCode),
            ),
          ] else ...[
            Card(
              child: Padding(
                padding: const EdgeInsets.all(20),
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    const CircleAvatar(radius: 28, child: Icon(Icons.local_shipping_outlined, size: 30)),
                    const SizedBox(height: 12),
                    Text(inv.sellerName.isEmpty ? l.supplier : inv.sellerName, style: t.textTheme.headlineSmall),
                    const SizedBox(height: 6),
                    Text(l.joinPreview, style: t.textTheme.bodyLarge),
                    const SizedBox(height: 12),
                    Text(l.joinPreviewHelp, style: t.textTheme.bodyMedium),
                  ],
                ),
              ),
            ),
            const SizedBox(height: 16),
            FilledButton.icon(
              key: const Key('acceptJoin'),
              style: FilledButton.styleFrom(minimumSize: const Size.fromHeight(56)),
              onPressed: busy ? null : () => _join(links, inv),
              icon: busy
                  ? const SizedBox.square(dimension: 20, child: CircularProgressIndicator(strokeWidth: 2.5))
                  : const Icon(Icons.link),
              label: Text(l.acceptJoin),
            ),
            const SizedBox(height: 8),
            TextButton(onPressed: busy ? null : () => setState(() => invite = null), child: Text(l.cancel)),
          ],
        ],
      ),
    );
  }
}

/// Buyer, on a linked milkman: where the entries come from.
class MirrorBanner extends StatelessWidget {
  final String sellerName;
  const MirrorBanner({super.key, required this.sellerName});
  @override
  Widget build(BuildContext context) {
    final t = Theme.of(context);
    return Container(
      padding: const EdgeInsets.all(12),
      decoration: BoxDecoration(
        color: AppColors.delivered.withValues(alpha: 0.10),
        borderRadius: BorderRadius.circular(12),
      ),
      child: Row(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          const Icon(Icons.link, color: AppColors.delivered, size: 20),
          const SizedBox(width: 10),
          Expanded(child: Text(context.l.mirrorBanner(sellerName), style: t.textTheme.bodyMedium)),
        ],
      ),
    );
  }
}
