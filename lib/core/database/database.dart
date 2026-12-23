import 'package:drift/drift.dart';
import 'package:drift_flutter/drift_flutter.dart';

part 'database.g.dart';

/// Unified local schema for both roles (PRD §8). Money in paise, volume in ml,
/// business dates as ISO `YYYY-MM-DD` text, audit timestamps in UTC.

class Workspaces extends Table {
  TextColumn get id => text()();
  TextColumn get role => text().unique()(); // customer | supplier
  TextColumn get displayName => text().withDefault(const Constant(''))();
  TextColumn get timezone => text().withDefault(const Constant('Asia/Kolkata'))();
  DateTimeColumn get createdAt => dateTime()();
  @override
  Set<Column> get primaryKey => {id};
}

@DataClassName('DeliveryRoute')
class Routes extends Table {
  TextColumn get id => text()();
  TextColumn get workspaceId => text().references(Workspaces, #id)();
  TextColumn get name => text()();
  IntColumn get sortOrder => integer().withDefault(const Constant(0))();
  DateTimeColumn get archivedAt => dateTime().nullable()();
  @override
  Set<Column> get primaryKey => {id};
}

class Counterparties extends Table {
  TextColumn get id => text()();
  TextColumn get workspaceId => text().references(Workspaces, #id)();
  TextColumn get name => text()();
  TextColumn get phone => text().nullable()();
  TextColumn get address => text().nullable()();
  TextColumn get note => text().nullable()();
  TextColumn get routeId => text().nullable().references(Routes, #id)();
  IntColumn get stopOrder => integer().withDefault(const Constant(0))();
  IntColumn get localCode => integer()();
  TextColumn get startDate => text()();
  TextColumn get archivedFrom => text().nullable()();
  DateTimeColumn get createdAt => dateTime()();

  /// Cloud link with the other side (schema v3). On a seller's customer it
  /// names the link they created; on a buyer's milkman it marks a read-only
  /// mirror of the seller's records.
  TextColumn get linkId => text().nullable()();
  @override
  Set<Column> get primaryKey => {id};
  @override
  List<Set<Column>> get uniqueKeys => [
    {workspaceId, localCode},
  ];
}

class MilkItems extends Table {
  TextColumn get id => text()();
  TextColumn get counterpartyId => text().references(Counterparties, #id)();
  TextColumn get type => text()(); // cow | buffalo | mixed | packet | custom
  TextColumn get label => text().withDefault(const Constant(''))();
  TextColumn get startDate => text()();
  TextColumn get archivedFrom => text().nullable()();
  @override
  Set<Column> get primaryKey => {id};
}

@DataClassName('RateRow')
class Rates extends Table {
  TextColumn get id => text()();
  TextColumn get milkItemId => text().references(MilkItems, #id)();
  TextColumn get effectiveFrom => text()();
  IntColumn get ratePaisePerLitre => integer()();
  DateTimeColumn get createdAt => dateTime()();
  @override
  Set<Column> get primaryKey => {id};
  @override
  List<Set<Column>> get uniqueKeys => [
    {milkItemId, effectiveFrom},
  ];
}

@DataClassName('ScheduleRow')
class ScheduleVersions extends Table {
  TextColumn get id => text()();
  TextColumn get milkItemId => text().references(MilkItems, #id)();
  TextColumn get shift => text()(); // morning | evening
  TextColumn get effectiveFrom => text()();
  IntColumn get expectedMl => integer()();
  IntColumn get weekdayMask => integer().withDefault(const Constant(127))();
  BoolColumn get active => boolean().withDefault(const Constant(true))();
  @override
  Set<Column> get primaryKey => {id};
  @override
  List<Set<Column>> get uniqueKeys => [
    {milkItemId, shift, effectiveFrom},
  ];
}

@DataClassName('PauseRow')
class Pauses extends Table {
  TextColumn get id => text()();
  TextColumn get milkItemId => text().references(MilkItems, #id)();
  TextColumn get startDate => text()();
  TextColumn get endDate => text()(); // inclusive
  TextColumn get note => text().nullable()();
  @override
  Set<Column> get primaryKey => {id};
}

class DeliveryEntries extends Table {
  TextColumn get id => text()();
  TextColumn get milkItemId => text().references(MilkItems, #id)();
  TextColumn get businessDate => text()();
  TextColumn get shift => text()(); // morning | evening | custom
  TextColumn get kind => text()(); // scheduled | extra
  TextColumn get status => text()(); // delivered | skipped
  IntColumn get quantityMl => integer()();
  IntColumn get snapshotRatePaisePerLitre => integer().nullable()();
  IntColumn get amountPaise => integer()();
  TextColumn get note => text().nullable()();
  DateTimeColumn get voidedAt => dateTime().nullable()();
  IntColumn get revision => integer().withDefault(const Constant(1))();
  DateTimeColumn get createdAt => dateTime()();
  DateTimeColumn get updatedAt => dateTime()();
  @override
  Set<Column> get primaryKey => {id};
}

class Payments extends Table {
  TextColumn get id => text()();
  TextColumn get counterpartyId => text().references(Counterparties, #id)();
  TextColumn get businessDate => text()();
  IntColumn get amountPaise => integer()();
  TextColumn get mode => text()(); // cash | upi | bank | other
  TextColumn get note => text().nullable()();
  DateTimeColumn get voidedAt => dateTime().nullable()();
  IntColumn get revision => integer().withDefault(const Constant(1))();
  DateTimeColumn get createdAt => dateTime()();
  @override
  Set<Column> get primaryKey => {id};
}

class PaymentReversals extends Table {
  TextColumn get id => text()();
  TextColumn get paymentId => text().references(Payments, #id)();
  TextColumn get businessDate => text()();
  IntColumn get amountPaise => integer()();
  TextColumn get reason => text().nullable()();
  DateTimeColumn get voidedAt => dateTime().nullable()();
  DateTimeColumn get createdAt => dateTime()();
  @override
  Set<Column> get primaryKey => {id};
}

class Adjustments extends Table {
  TextColumn get id => text()();
  TextColumn get counterpartyId => text().references(Counterparties, #id)();
  TextColumn get businessDate => text()();
  IntColumn get signedAmountPaise => integer()();
  TextColumn get type => text()(); // opening | correction
  TextColumn get reason => text().nullable()();
  DateTimeColumn get voidedAt => dateTime().nullable()();
  DateTimeColumn get createdAt => dateTime()();
  @override
  Set<Column> get primaryKey => {id};
}

class ChangeEvents extends Table {
  IntColumn get id => integer().autoIncrement()();
  TextColumn get workspaceId => text()();
  TextColumn get entityType => text()();
  TextColumn get entityId => text()();
  TextColumn get action => text()();
  TextColumn get details => text().nullable()();
  DateTimeColumn get changedAt => dateTime()();
}

/// What the seller last uploaded for each link (schema v3), so only changed
/// rows are written again. A cache: safe to clear, never backed up.
class SyncHashes extends Table {
  TextColumn get linkId => text()();
  TextColumn get docId => text()();
  TextColumn get hash => text()();
  @override
  Set<Column> get primaryKey => {linkId, docId};
}

class AppSettings extends Table {
  IntColumn get id => integer().withDefault(const Constant(1))();
  TextColumn get language => text().nullable()(); // en | mr | hi
  TextColumn get activeWorkspaceId => text().nullable()();
  BoolColumn get onboardingComplete => boolean().withDefault(const Constant(false))();
  TextColumn get themeMode => text().withDefault(const Constant('system'))();
  BoolColumn get largeText => boolean().withDefault(const Constant(false))();
  DateTimeColumn get lastBackupAt => dateTime().nullable()(); // schema v2
  @override
  Set<Column> get primaryKey => {id};
}

@DriftDatabase(
  tables: [
    Workspaces,
    Routes,
    Counterparties,
    MilkItems,
    Rates,
    ScheduleVersions,
    Pauses,
    DeliveryEntries,
    Payments,
    PaymentReversals,
    Adjustments,
    ChangeEvents,
    AppSettings,
    SyncHashes,
  ],
)
class AppDatabase extends _$AppDatabase {
  AppDatabase([QueryExecutor? executor]) : super(executor ?? _open());

  static QueryExecutor _open() => driftDatabase(name: 'milk_diary');

  @override
  int get schemaVersion => 3;

  @override
  MigrationStrategy get migration => MigrationStrategy(
    onCreate: (m) async {
      await m.createAll();
      // One active scheduled entry per item/date/shift (PRD §8, T04).
      await customStatement(
        "CREATE UNIQUE INDEX ux_scheduled_slot ON delivery_entries(milk_item_id, business_date, shift) "
        "WHERE kind = 'scheduled' AND voided_at IS NULL",
      );
      await customStatement('CREATE INDEX ix_deliveries_item_date ON delivery_entries(milk_item_id, business_date)');
      await customStatement('CREATE INDEX ix_payments_cp_date ON payments(counterparty_id, business_date)');
      await customStatement('CREATE INDEX ix_cp_ws ON counterparties(workspace_id, archived_from, route_id)');
      await customStatement('CREATE INDEX ix_adj_cp_date ON adjustments(counterparty_id, business_date)');
      await into(appSettings).insert(AppSettingsCompanion.insert());
    },
    onUpgrade: (m, from, to) async {
      if (from < 2) {
        await m.addColumn(appSettings, appSettings.lastBackupAt);
      }
      if (from < 3) {
        await m.addColumn(counterparties, counterparties.linkId);
        await m.createTable(syncHashes);
      }
    },
    beforeOpen: (details) async {
      await customStatement('PRAGMA foreign_keys = ON');
    },
  );
}
