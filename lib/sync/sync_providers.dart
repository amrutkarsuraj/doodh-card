import 'package:cloud_firestore/cloud_firestore.dart';
import 'package:firebase_auth/firebase_auth.dart';
import 'package:firebase_core/firebase_core.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';

import 'account_service.dart';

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
