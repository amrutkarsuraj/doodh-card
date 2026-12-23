import 'dart:async';

import 'package:cloud_firestore/cloud_firestore.dart';
import 'package:drift/drift.dart' show Value, BooleanExpressionOperators;
import 'package:flutter/foundation.dart';

import '../core/database/database.dart';
import '../core/dates.dart';
import 'mirror.dart';

enum LinkErrorKind { notSignedIn, offline, notFound, used, expired, own, unknown }

class LinkError implements Exception {
  final LinkErrorKind kind;
  final String? detail;
  const LinkError(this.kind, [this.detail]);
  @override
  String toString() => 'LinkError($kind${detail == null ? '' : ': $detail'})';
}

/// An invite as the buyer sees it before accepting.
class InviteInfo {
  final String code;
  final String linkId;
  final String sellerName;
  final String customerName;
  final BizDate startDate;
  const InviteInfo({
    required this.code,
    required this.linkId,
    required this.sellerName,
    required this.customerName,
    required this.startDate,
  });
}

/// Link state as the seller sees it on a customer.
class LinkStatus {
  final bool joined;
  const LinkStatus({required this.joined});
}

/// Firestore layout (see firestore.rules):
///   links/{linkId}            sellerUid, buyerUid, sellerName, customerName
///   links/{linkId}/rows/{id}  the customer's records, written by the seller
///   invites/{code}            one-time code → linkId, valid 7 days
class LinkService {
  final FirebaseFirestore fs;
  final AppDatabase db;
  final String uid;
  LinkService({required this.fs, required this.db, required this.uid});

  CollectionReference<Map<String, dynamic>> get _links => fs.collection('links');
  CollectionReference<Map<String, dynamic>> get _invites => fs.collection('invites');

  static LinkError _map(Object e) {
    debugPrint('link error: $e');
    if (e is LinkError) return e;
    if (e is FirebaseException) {
      if (e.code == 'unavailable' || e.code == 'deadline-exceeded') return const LinkError(LinkErrorKind.offline);
      if (e.code == 'permission-denied') return LinkError(LinkErrorKind.used, e.code);
      return LinkError(LinkErrorKind.unknown, e.code);
    }
    if (e is TimeoutException) return const LinkError(LinkErrorKind.offline);
    return LinkError(LinkErrorKind.unknown, '$e');
  }

  // ---------------------------------------------------------------- seller
  /// Creates a one-time invite for a customer, linking it first if needed.
  /// Returns the code to give the customer.
  Future<String> createInvite({required Counterparty cp, required String sellerName}) async {
    try {
      var linkId = cp.linkId;
      if (linkId == null) {
        linkId = _links.doc().id;
        await (db.update(
          db.counterparties,
        )..where((t) => t.id.equals(cp.id))).write(CounterpartiesCompanion(linkId: Value(linkId)));
      }
      final linkRef = _links.doc(linkId);
      final snap = await linkRef.get(const GetOptions(source: Source.server)).timeout(const Duration(seconds: 15));
      if (!snap.exists) {
        await linkRef
            .set({
              'sellerUid': uid,
              'buyerUid': null,
              'sellerName': sellerName,
              'customerName': cp.name,
              'createdAt': FieldValue.serverTimestamp(),
            })
            .timeout(const Duration(seconds: 15));
      } else {
        await linkRef.update({'sellerName': sellerName, 'customerName': cp.name}).timeout(const Duration(seconds: 15));
      }
      final code = InviteCode.generate();
      await _invites
          .doc(code)
          .set({
            'sellerUid': uid,
            'linkId': linkId,
            'sellerName': sellerName,
            'customerName': cp.name,
            'startDate': cp.startDate,
            'createdAt': FieldValue.serverTimestamp(),
            'expiresAt': Timestamp.fromDate(DateTime.now().add(InviteCode.inviteValidity)),
            'used': false,
          })
          .timeout(const Duration(seconds: 15));
      await pushLink(linkId, cp.id);
      return code;
    } catch (e) {
      throw _map(e);
    }
  }

  Stream<LinkStatus?> watchLink(String linkId) => _links
      .doc(linkId)
      .snapshots()
      .map((s) => s.exists ? LinkStatus(joined: s.data()?['buyerUid'] != null) : null)
      .handleError((Object e) => debugPrint('watchLink: $e'));

  /// Uploads what changed for one linked customer since the last upload.
  /// Writes are queued by Firestore and sent when online.
  Future<void> pushLink(String linkId, String cpId) async {
    final rows = await collectLinkRows(db, cpId);
    final prevRows = await (db.select(db.syncHashes)..where((t) => t.linkId.equals(linkId))).get();
    final previous = {for (final r in prevRows) r.docId: r.hash};
    final diff = diffLinkRows(rows, previous);
    if (diff.write.isEmpty && diff.delete.isEmpty) return;
    final col = _links.doc(linkId).collection('rows');
    final ops = [
      for (final r in diff.write) (WriteBatch b) => b.set(col.doc(r.docId), r.toDoc()),
      for (final id in diff.delete) (WriteBatch b) => b.delete(col.doc(id)),
    ];
    for (var i = 0; i < ops.length; i += 450) {
      final b = fs.batch();
      for (final op in ops.skip(i).take(450)) {
        op(b);
      }
      // Not awaited: offline, Firestore keeps the writes and sends them later.
      unawaited(b.commit().catchError((Object e) => debugPrint('push $linkId failed: $e')));
    }
    await db.transaction(() async {
      for (final id in diff.delete) {
        await (db.delete(db.syncHashes)..where((t) => t.linkId.equals(linkId) & t.docId.equals(id))).go();
      }
      for (final r in diff.write) {
        await db
            .into(db.syncHashes)
            .insertOnConflictUpdate(SyncHashesCompanion.insert(linkId: linkId, docId: r.docId, hash: r.hash));
      }
    });
  }

  /// Uploads every linked customer of the seller workspace on this phone.
  Future<void> pushAll() async {
    final rows = await db
        .customSelect(
          "SELECT c.id AS id, c.link_id AS link FROM counterparties c JOIN workspaces w ON w.id = c.workspace_id "
          "WHERE w.role = 'supplier' AND c.link_id IS NOT NULL",
        )
        .get();
    for (final r in rows) {
      await pushLink(r.read<String>('link'), r.read<String>('id'));
    }
  }

  // ----------------------------------------------------------------- buyer
  Future<InviteInfo> fetchInvite(String input) async {
    final code = InviteCode.normalize(input);
    if (code == null) throw const LinkError(LinkErrorKind.notFound);
    try {
      final s = await _invites
          .doc(code)
          .get(const GetOptions(source: Source.server))
          .timeout(const Duration(seconds: 15));
      final d = s.data();
      if (!s.exists || d == null) throw const LinkError(LinkErrorKind.notFound);
      if (d['sellerUid'] == uid) throw const LinkError(LinkErrorKind.own);
      if (d['used'] == true) throw const LinkError(LinkErrorKind.used);
      final exp = d['expiresAt'];
      if (exp is Timestamp && exp.toDate().isBefore(DateTime.now())) throw const LinkError(LinkErrorKind.expired);
      return InviteInfo(
        code: code,
        linkId: d['linkId'] as String,
        sellerName: (d['sellerName'] as String?) ?? '',
        customerName: (d['customerName'] as String?) ?? '',
        startDate: (d['startDate'] as String?) ?? todayBiz(),
      );
    } on FirebaseException catch (e) {
      // Reading a missing invite is also denied by the rules.
      if (e.code == 'permission-denied') throw const LinkError(LinkErrorKind.notFound);
      throw _map(e);
    } catch (e) {
      throw _map(e);
    }
  }

  /// Uses the invite and creates the read-only milkman on this phone.
  Future<void> acceptInvite(InviteInfo inv) async {
    try {
      final b = fs.batch();
      b.update(_invites.doc(inv.code), {'used': true, 'usedBy': uid, 'usedAt': FieldValue.serverTimestamp()});
      b.update(_links.doc(inv.linkId), {
        'buyerUid': uid,
        'buyerInvite': inv.code,
        'joinedAt': FieldValue.serverTimestamp(),
      });
      await b.commit().timeout(const Duration(seconds: 20));
    } catch (e) {
      throw _map(e);
    }
    final wsId = await ensureCustomerWorkspace(db);
    await ensureMirrorCounterparty(
      db,
      wsId: wsId,
      linkId: inv.linkId,
      sellerName: inv.sellerName,
      startDate: inv.startDate,
    );
  }
}

/// Keeps links in step while signed in: uploads the seller's changes and
/// copies linked sellers' records into the buyer's diary as they change.
class SyncController {
  final LinkService links;
  final AppDatabase db;
  SyncController(this.links, this.db);

  StreamSubscription<void>? _dbSub;
  StreamSubscription<QuerySnapshot<Map<String, dynamic>>>? _linksSub;
  final _rowSubs = <String, StreamSubscription<QuerySnapshot<Map<String, dynamic>>>>{};
  Timer? _debounce;
  bool _pushing = false, _again = false, _stopped = false;

  void start() {
    _dbSub = db.tableUpdates().listen((_) => _schedulePush());
    _schedulePush(immediate: true);
    _linksSub = links.fs
        .collection('links')
        .where('buyerUid', isEqualTo: links.uid)
        .snapshots()
        .listen(_onBuyerLinks, onError: (Object e) => debugPrint('buyer links: $e'));
  }

  void _schedulePush({bool immediate = false}) {
    _debounce?.cancel();
    _debounce = Timer(immediate ? Duration.zero : const Duration(milliseconds: 1500), _push);
  }

  Future<void> _push() async {
    if (_stopped) return;
    if (_pushing) {
      _again = true;
      return;
    }
    _pushing = true;
    try {
      await links.pushAll();
    } catch (e) {
      debugPrint('pushAll: $e');
    } finally {
      _pushing = false;
      if (_again && !_stopped) {
        _again = false;
        _schedulePush();
      }
    }
  }

  Future<void> _onBuyerLinks(QuerySnapshot<Map<String, dynamic>> snap) async {
    final live = <String>{};
    for (final doc in snap.docs) {
      final linkId = doc.id;
      live.add(linkId);
      final d = doc.data();
      // Recreate the milkman after a reinstall, keep its name current.
      final wsId = await ensureCustomerWorkspace(db);
      await ensureMirrorCounterparty(
        db,
        wsId: wsId,
        linkId: linkId,
        sellerName: (d['sellerName'] as String?) ?? '',
        startDate: todayBiz(),
      );
      _rowSubs[linkId] ??= doc.reference
          .collection('rows')
          .snapshots()
          .listen(
            (rows) => applyMirror(
              db,
              linkId: linkId,
              rows: rows.docs.map((r) => LinkRow.fromDoc(r.data())).whereType<LinkRow>(),
            ).catchError((Object e) => debugPrint('apply $linkId: $e')),
            onError: (Object e) => debugPrint('rows $linkId: $e'),
          );
    }
    for (final id in _rowSubs.keys.where((k) => !live.contains(k)).toList()) {
      await _rowSubs.remove(id)?.cancel();
    }
  }

  Future<void> stop() async {
    _stopped = true;
    _debounce?.cancel();
    await _dbSub?.cancel();
    await _linksSub?.cancel();
    for (final s in _rowSubs.values) {
      await s.cancel();
    }
    _rowSubs.clear();
  }
}
