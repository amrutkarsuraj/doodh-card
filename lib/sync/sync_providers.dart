import 'package:cloud_firestore/cloud_firestore.dart';
import 'package:firebase_auth/firebase_auth.dart';
import 'package:firebase_core/firebase_core.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';

import '../state/providers.dart';
import 'account_service.dart';
import 'link_service.dart';

/// True once Firebase has started. The app works fully without it (offline
/// mode, tests), and cloud features then simply stay hidden or off.
bool get cloudAvailable => Firebase.apps.isNotEmpty;

final accountServiceProvider = Provider<AccountService?>((ref) {
  if (!cloudAvailable) return null;
  return AccountService(auth: FirebaseAuth.instance, firestore: FirebaseFirestore.instance);
});

final cloudAccountProvider = StreamProvider<CloudAccount?>((ref) {
  final svc = ref.watch(accountServiceProvider);
  if (svc == null) return Stream.value(null);
  return svc.watch();
});

final linkServiceProvider = Provider<LinkService?>((ref) {
  final uid = ref.watch(cloudAccountProvider.select((a) => a.valueOrNull?.uid));
  if (uid == null || !cloudAvailable) return null;
  return LinkService(fs: FirebaseFirestore.instance, db: ref.watch(databaseProvider), uid: uid);
});

/// Watched by the app root: runs link sync while signed in.
final syncRunnerProvider = Provider<void>((ref) {
  final links = ref.watch(linkServiceProvider);
  if (links == null) return;
  final c = SyncController(links, links.db)..start();
  ref.onDispose(c.stop);
});

final linkStatusProvider = StreamProvider.family<LinkStatus?, String>((ref, linkId) {
  final links = ref.watch(linkServiceProvider);
  if (links == null) return Stream.value(null);
  return links.watchLink(linkId);
});
