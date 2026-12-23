import 'dart:convert';

import 'package:drift/drift.dart' show driftRuntimeOptions;
import 'package:drift/native.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:milk_diary/core/database/database.dart';
import 'package:milk_diary/core/dates.dart';
import 'package:milk_diary/core/schedule.dart';
import 'package:milk_diary/data/backup.dart';
import 'package:milk_diary/data/models.dart';
import 'package:milk_diary/data/repository.dart';
import 'package:sqlite3/sqlite3.dart' as sqlite;

final start = toBiz(addDays(today(), -10));
final yesterday = toBiz(addDays(today(), -1));
final endEx = toBiz(addDays(today(), 1));

Future<(AppDatabase, LedgerRepository)> seeded() async {
  final db = AppDatabase(NativeDatabase.memory());
  final repo = LedgerRepository(db);
  final sup = (await repo.activateRole(Role.supplier, displayName: 'श्री डेअरी')).id;
  await repo.addRoute(sup, 'स्टेशन रोड');
  var wd = await repo.loadWorkspace(sup);
  await repo.addCounterparty(
    sup,
    CounterpartyDraft(
      name: 'रमेश पाटील',
      routeId: wd.routes.first.id,
      milkType: 'cow',
      morningMl: 1000,
      eveningMl: 500,
      ratePaise: 6050,
      startDate: start,
      openingBalancePaise: 10000,
    ),
  );
  wd = await repo.loadWorkspace(sup);
  final item = wd.counterparties.first.items.first;
  await repo.recordSlot(wsId: sup, itemId: item.id, date: yesterday, shift: Shift.morning, ml: 1250, ratePaise: 6050);
  await repo.recordSlot(wsId: sup, itemId: item.id, date: yesterday, shift: Shift.evening, ml: 0, ratePaise: 6050);
  await repo.addExtra(wsId: sup, itemId: item.id, date: yesterday, ml: 333, ratePaise: 6050, note: 'सण, "quoted"');
  await repo.addPayment(wsId: sup, cpId: wd.counterparties.first.id, date: yesterday, paise: 5000, mode: 'upi');
  final cus = (await repo.activateRole(Role.customer)).id;
  await repo.addCounterparty(
    cus,
    CounterpartyDraft(
      name: 'Ganesh',
      milkType: 'buffalo',
      morningMl: 500,
      eveningMl: 0,
      ratePaise: 7200,
      startDate: start,
    ),
  );
  await repo.setLanguage('mr');
  return (db, repo);
}

Future<Map<String, int>> closings(LedgerRepository repo, Role role) async {
  final ws = (await repo.workspaceForRole(role))!;
  final t = await repo.totalsByCounterparty(ws.id, start, endEx);
  return {for (final e in t.entries) e.key: e.value.closingPaise};
}

void main() {
  driftRuntimeOptions.dontWarnAboutMultipleDatabases = true;
  final schema = AppDatabase(NativeDatabase.memory()).schemaVersion;

  test('T31: export → restore into a clean install gives an identical ledger', () async {
    final (src, srcRepo) = await seeded();
    final export = await BackupService(src).export();
    expect(export.fileName, startsWith('DudhCard-backup-'));

    final dst = AppDatabase(NativeDatabase.memory());
    final dstRepo = LedgerRepository(dst);
    await dstRepo.activateRole(Role.customer); // something to be replaced
    final preview = await BackupService.inspect(utf8.encode(export.json), currentSchema: dst.schemaVersion);
    expect(preview.workspaces.length, 2);
    expect(preview.workspaces.firstWhere((w) => w.role == 'supplier').people, 1);
    expect(preview.lastDate, yesterday);
    await BackupService(dst).restore(preview);

    for (final role in Role.values) {
      expect(await closings(dstRepo, role), await closings(srcRepo, role));
    }
    final settings = await dst.select(dst.appSettings).getSingle();
    expect(settings.language, 'mr');
    final again = await BackupService(dst).export(now: DateTime(2026));
    final orig = await BackupService(src).export(now: DateTime(2026));
    expect(jsonDecode(again.json)['payload'], jsonDecode(orig.json)['payload']);
    await src.close();
    await dst.close();
  });

  group('T32: bad files are rejected', () {
    late String good;
    setUpAll(() async {
      final (db, _) = await seeded();
      good = (await BackupService(db).export()).json;
      await db.close();
    });
    Future<String> code(String text) async {
      try {
        await BackupService.inspect(utf8.encode(text), currentSchema: schema);
        return 'ok';
      } on BackupError catch (e) {
        return e.code;
      }
    }

    test('valid file passes', () async => expect(await code(good), 'ok'));
    test('not JSON', () async => expect(await code('hello'), 'invalid'));
    test('other JSON', () async => expect(await code('{"a":1}'), 'invalid'));
    test('tampered amount', () async {
      expect(await code(good.replaceFirst('"amountPaise":5000', '"amountPaise":500')), 'corrupt');
    });
    test('newer format', () async {
      final d = jsonDecode(good) as Map<String, dynamic>..['formatVersion'] = 99;
      expect(await code(jsonEncode(d)), 'newer');
    });
    test('newer schema', () async {
      final d = jsonDecode(good) as Map<String, dynamic>..['schemaVersion'] = 99;
      expect(await code(jsonEncode(d)), 'newer');
    });
    test('broken reference with a valid checksum', () async {
      final d = jsonDecode(good) as Map<String, dynamic>;
      final payload = d['payload'] as Map<String, dynamic>;
      (payload['payments'] as List).first['counterpartyId'] = 'nope';
      d['checksum'] = encodeBackupChecksum(payload);
      expect(await code(jsonEncode(d)), 'data');
    });
    test('too large', () async {
      expect(
        () => BackupService.inspect(List.filled(maxBackupBytes + 1, 32), currentSchema: schema),
        throwsA(isA<BackupError>().having((e) => e.code, 'code', 'tooLarge')),
      );
    });
  });

  test('T34: a restore that fails midway rolls back and keeps existing data', () async {
    final (src, _) = await seeded();
    final export = await BackupService(src).export();
    final d = jsonDecode(export.json) as Map<String, dynamic>;
    final preview = validateBackup(utf8.encode(export.json), currentSchema: schema);
    // Break it after validation: a delivery pointing at a missing item fails
    // the foreign key inside the transaction.
    final bad = Map<String, List<Map<String, dynamic>>>.from(preview.payload);
    bad['deliveryEntries'] = [
      for (final r in preview.payload['deliveryEntries']!) {...r, 'milkItemId': 'missing'},
    ];
    final broken = BackupPreview(
      createdAt: preview.createdAt,
      schemaVersion: schema,
      counts: preview.counts,
      workspaces: preview.workspaces,
      firstDate: null,
      lastDate: null,
      payload: bad,
    );
    expect(d['format'], backupFormatId);

    final (dst, dstRepo) = await seeded();
    final before = await closings(dstRepo, Role.supplier);
    await expectLater(BackupService(dst).restore(broken), throwsA(anything));
    expect(await closings(dstRepo, Role.supplier), before);
    await src.close();
    await dst.close();
  });

  test('schema v1 database upgrades to v2 without data loss', () async {
    // Build a v1 file: create current schema, drop the v2 column, mark v1.
    final raw = sqlite.sqlite3.openInMemory();
    final v1 = AppDatabase(NativeDatabase.opened(raw, closeUnderlyingOnClose: false));
    final repo = LedgerRepository(v1);
    await repo.activateRole(Role.customer, displayName: 'home');
    await v1.close();
    raw.execute('ALTER TABLE app_settings DROP COLUMN last_backup_at');
    // Also remove what schema v3 added, so this really is a v1 file.
    raw.execute('ALTER TABLE counterparties DROP COLUMN link_id');
    raw.execute('DROP TABLE sync_hashes');
    raw.execute('PRAGMA user_version = 1');

    final v2 = AppDatabase(NativeDatabase.opened(raw));
    final s = await v2.select(v2.appSettings).getSingle();
    expect(s.onboardingComplete, isTrue);
    expect(s.lastBackupAt, isNull);
    await BackupService(v2).markBackedUp();
    expect((await v2.select(v2.appSettings).getSingle()).lastBackupAt, isNotNull);
    await v2.close();
  });
}
