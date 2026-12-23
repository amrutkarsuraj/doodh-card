import 'dart:async';

import 'package:cloud_firestore/cloud_firestore.dart';
import 'package:firebase_auth/firebase_auth.dart';
import 'package:flutter/foundation.dart';
import 'package:flutter_secure_storage/flutter_secure_storage.dart';

import 'recovery_code.dart';

/// Why an account action failed, in terms the UI can explain.
enum AccountErrorKind {
  /// The code is not a valid DudhCard code (typo or check character wrong).
  badFormat,

  /// Valid-looking code, but no account matches it.
  wrongCode,

  /// No internet connection.
  offline,

  /// Too many wrong attempts; the server asks to wait.
  tooMany,

  /// Cloud sign-in is not switched on for this Firebase project yet.
  notReady,

  /// Anything else.
  unknown,
}

class AccountError implements Exception {
  final AccountErrorKind kind;
  final String? detail;
  const AccountError(this.kind, [this.detail]);
  @override
  String toString() => 'AccountError($kind${detail == null ? '' : ': $detail'})';
}

/// The signed-in cloud account, as the UI sees it.
class CloudAccount {
  final String uid;
  final String accountId;
  const CloudAccount({required this.uid, required this.accountId});
}

/// Cloud accounts secured by a recovery code (no phone number, no SMS).
///
/// The code is kept in the phone's secure storage (Keychain / Keystore) so
/// the person can view it again, and is never put in backup files or logs.
class AccountService {
  final FirebaseAuth auth;
  final FirebaseFirestore firestore;
  final FlutterSecureStorage storage;

  AccountService({required this.auth, required this.firestore, FlutterSecureStorage? storage})
    : storage = storage ?? const FlutterSecureStorage();

  static const _codeKey = 'dudhcard.recoveryCode';

  static String _accountIdOf(User u) => (u.email ?? '').split('@').first.toUpperCase();

  Stream<CloudAccount?> watch() =>
      auth.authStateChanges().map((u) => u == null ? null : CloudAccount(uid: u.uid, accountId: _accountIdOf(u)));

  CloudAccount? get current {
    final u = auth.currentUser;
    return u == null ? null : CloudAccount(uid: u.uid, accountId: _accountIdOf(u));
  }

  /// Creates a new account and returns its recovery code. The person must
  /// save this code: it is the only way back into the account.
  Future<RecoveryCode> createAccount() async {
    for (var attempt = 0; attempt < 3; attempt++) {
      final code = RecoveryCode.generate();
      try {
        final cred = await auth.createUserWithEmailAndPassword(email: code.loginEmail, password: code.password);
        await _saveCode(code);
        await _touchProfile(cred.user!.uid, code, created: true);
        return code;
      } on FirebaseAuthException catch (e) {
        // Account id collision (1 in 10^12): just draw a new code.
        if (e.code == 'email-already-in-use') continue;
        throw _map(e);
      }
    }
    throw const AccountError(AccountErrorKind.unknown, 'id collisions');
  }

  /// Signs in on this phone with a code the person typed or pasted.
  Future<CloudAccount> restore(String input) async {
    final code = RecoveryCode.tryParse(input);
    if (code == null) throw const AccountError(AccountErrorKind.badFormat);
    try {
      final cred = await auth.signInWithEmailAndPassword(email: code.loginEmail, password: code.password);
      await _saveCode(code);
      await _touchProfile(cred.user!.uid, code, created: false);
      return CloudAccount(uid: cred.user!.uid, accountId: code.accountId);
    } on FirebaseAuthException catch (e) {
      throw _map(e);
    }
  }

  /// The code saved on this phone, if any. After a reinstall on iPhone the
  /// Keychain may still hold it, which lets the restore screen offer it.
  Future<RecoveryCode?> savedCode() async {
    try {
      final v = await storage.read(key: _codeKey);
      return v == null ? null : RecoveryCode.tryParse(v);
    } catch (e) {
      debugPrint('secure storage read failed: $e');
      return null;
    }
  }

  /// Signs out on this phone only. The cloud account and its data stay;
  /// the recovery code brings them back.
  Future<void> signOut() async {
    await auth.signOut();
    try {
      await storage.delete(key: _codeKey);
    } catch (e) {
      debugPrint('secure storage delete failed: $e');
    }
  }

  Future<void> _saveCode(RecoveryCode code) async {
    try {
      await storage.write(key: _codeKey, value: code.value);
    } catch (e) {
      // Not fatal: the person has been shown the code to save themselves.
      debugPrint('secure storage write failed: $e');
    }
  }

  /// users/{uid}: a small profile so the account exists on the server.
  /// Written without waiting for the server, so it also works offline.
  Future<void> _touchProfile(String uid, RecoveryCode code, {required bool created}) async {
    final doc = firestore.collection('users').doc(uid);
    final data = <String, Object>{
      'accountId': code.accountId,
      'lastSignInAt': FieldValue.serverTimestamp(),
      if (created) 'createdAt': FieldValue.serverTimestamp(),
    };
    unawaited(doc.set(data, SetOptions(merge: true)).catchError((Object e) => debugPrint('profile write failed: $e')));
  }

  static AccountError _map(FirebaseAuthException e) {
    debugPrint('auth error: ${e.code} ${e.message}');
    // Some server errors arrive as code 'unknown' with the reason in the text.
    final msg = e.message ?? '';
    if (msg.contains('CONFIGURATION_NOT_FOUND') || msg.contains('OPERATION_NOT_ALLOWED')) {
      return AccountError(AccountErrorKind.notReady, msg);
    }
    return switch (e.code) {
      'invalid-credential' ||
      'wrong-password' ||
      'user-not-found' ||
      'invalid-email' => const AccountError(AccountErrorKind.wrongCode),
      'network-request-failed' => const AccountError(AccountErrorKind.offline),
      'too-many-requests' => const AccountError(AccountErrorKind.tooMany),
      'operation-not-allowed' ||
      'configuration-not-found' ||
      'admin-restricted-operation' => AccountError(AccountErrorKind.notReady, e.code),
      _ => AccountError(AccountErrorKind.unknown, e.code),
    };
  }
}
