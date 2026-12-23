// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'database.dart';

// ignore_for_file: type=lint
class $WorkspacesTable extends Workspaces with TableInfo<$WorkspacesTable, Workspace> {
  @override
  final GeneratedDatabase attachedDatabase;
  final String? _alias;
  $WorkspacesTable(this.attachedDatabase, [this._alias]);
  static const VerificationMeta _idMeta = const VerificationMeta('id');
  @override
  late final GeneratedColumn<String> id = GeneratedColumn<String>(
    'id',
    aliasedName,
    false,
    type: DriftSqlType.string,
    requiredDuringInsert: true,
  );
  static const VerificationMeta _roleMeta = const VerificationMeta('role');
  @override
  late final GeneratedColumn<String> role = GeneratedColumn<String>(
    'role',
    aliasedName,
    false,
    type: DriftSqlType.string,
    requiredDuringInsert: true,
    defaultConstraints: GeneratedColumn.constraintIsAlways('UNIQUE'),
  );
  static const VerificationMeta _displayNameMeta = const VerificationMeta('displayName');
  @override
  late final GeneratedColumn<String> displayName = GeneratedColumn<String>(
    'display_name',
    aliasedName,
    false,
    type: DriftSqlType.string,
    requiredDuringInsert: false,
    defaultValue: const Constant(''),
  );
  static const VerificationMeta _timezoneMeta = const VerificationMeta('timezone');
  @override
  late final GeneratedColumn<String> timezone = GeneratedColumn<String>(
    'timezone',
    aliasedName,
    false,
    type: DriftSqlType.string,
    requiredDuringInsert: false,
    defaultValue: const Constant('Asia/Kolkata'),
  );
  static const VerificationMeta _createdAtMeta = const VerificationMeta('createdAt');
  @override
  late final GeneratedColumn<DateTime> createdAt = GeneratedColumn<DateTime>(
    'created_at',
    aliasedName,
    false,
    type: DriftSqlType.dateTime,
    requiredDuringInsert: true,
  );
  @override
  List<GeneratedColumn> get $columns => [id, role, displayName, timezone, createdAt];
  @override
  String get aliasedName => _alias ?? actualTableName;
  @override
  String get actualTableName => $name;
  static const String $name = 'workspaces';
  @override
  VerificationContext validateIntegrity(Insertable<Workspace> instance, {bool isInserting = false}) {
    final context = VerificationContext();
    final data = instance.toColumns(true);
    if (data.containsKey('id')) {
      context.handle(_idMeta, id.isAcceptableOrUnknown(data['id']!, _idMeta));
    } else if (isInserting) {
      context.missing(_idMeta);
    }
    if (data.containsKey('role')) {
      context.handle(_roleMeta, role.isAcceptableOrUnknown(data['role']!, _roleMeta));
    } else if (isInserting) {
      context.missing(_roleMeta);
    }
    if (data.containsKey('display_name')) {
      context.handle(_displayNameMeta, displayName.isAcceptableOrUnknown(data['display_name']!, _displayNameMeta));
    }
    if (data.containsKey('timezone')) {
      context.handle(_timezoneMeta, timezone.isAcceptableOrUnknown(data['timezone']!, _timezoneMeta));
    }
    if (data.containsKey('created_at')) {
      context.handle(_createdAtMeta, createdAt.isAcceptableOrUnknown(data['created_at']!, _createdAtMeta));
    } else if (isInserting) {
      context.missing(_createdAtMeta);
    }
    return context;
  }

  @override
  Set<GeneratedColumn> get $primaryKey => {id};
  @override
  Workspace map(Map<String, dynamic> data, {String? tablePrefix}) {
    final effectivePrefix = tablePrefix != null ? '$tablePrefix.' : '';
    return Workspace(
      id: attachedDatabase.typeMapping.read(DriftSqlType.string, data['${effectivePrefix}id'])!,
      role: attachedDatabase.typeMapping.read(DriftSqlType.string, data['${effectivePrefix}role'])!,
      displayName: attachedDatabase.typeMapping.read(DriftSqlType.string, data['${effectivePrefix}display_name'])!,
      timezone: attachedDatabase.typeMapping.read(DriftSqlType.string, data['${effectivePrefix}timezone'])!,
      createdAt: attachedDatabase.typeMapping.read(DriftSqlType.dateTime, data['${effectivePrefix}created_at'])!,
    );
  }

  @override
  $WorkspacesTable createAlias(String alias) {
    return $WorkspacesTable(attachedDatabase, alias);
  }
}

class Workspace extends DataClass implements Insertable<Workspace> {
  final String id;
  final String role;
  final String displayName;
  final String timezone;
  final DateTime createdAt;
  const Workspace({
    required this.id,
    required this.role,
    required this.displayName,
    required this.timezone,
    required this.createdAt,
  });
  @override
  Map<String, Expression> toColumns(bool nullToAbsent) {
    final map = <String, Expression>{};
    map['id'] = Variable<String>(id);
    map['role'] = Variable<String>(role);
    map['display_name'] = Variable<String>(displayName);
    map['timezone'] = Variable<String>(timezone);
    map['created_at'] = Variable<DateTime>(createdAt);
    return map;
  }

  WorkspacesCompanion toCompanion(bool nullToAbsent) {
    return WorkspacesCompanion(
      id: Value(id),
      role: Value(role),
      displayName: Value(displayName),
      timezone: Value(timezone),
      createdAt: Value(createdAt),
    );
  }

  factory Workspace.fromJson(Map<String, dynamic> json, {ValueSerializer? serializer}) {
    serializer ??= driftRuntimeOptions.defaultSerializer;
    return Workspace(
      id: serializer.fromJson<String>(json['id']),
      role: serializer.fromJson<String>(json['role']),
      displayName: serializer.fromJson<String>(json['displayName']),
      timezone: serializer.fromJson<String>(json['timezone']),
      createdAt: serializer.fromJson<DateTime>(json['createdAt']),
    );
  }
  @override
  Map<String, dynamic> toJson({ValueSerializer? serializer}) {
    serializer ??= driftRuntimeOptions.defaultSerializer;
    return <String, dynamic>{
      'id': serializer.toJson<String>(id),
      'role': serializer.toJson<String>(role),
      'displayName': serializer.toJson<String>(displayName),
      'timezone': serializer.toJson<String>(timezone),
      'createdAt': serializer.toJson<DateTime>(createdAt),
    };
  }

  Workspace copyWith({String? id, String? role, String? displayName, String? timezone, DateTime? createdAt}) =>
      Workspace(
        id: id ?? this.id,
        role: role ?? this.role,
        displayName: displayName ?? this.displayName,
        timezone: timezone ?? this.timezone,
        createdAt: createdAt ?? this.createdAt,
      );
  Workspace copyWithCompanion(WorkspacesCompanion data) {
    return Workspace(
      id: data.id.present ? data.id.value : this.id,
      role: data.role.present ? data.role.value : this.role,
      displayName: data.displayName.present ? data.displayName.value : this.displayName,
      timezone: data.timezone.present ? data.timezone.value : this.timezone,
      createdAt: data.createdAt.present ? data.createdAt.value : this.createdAt,
    );
  }

  @override
  String toString() {
    return (StringBuffer('Workspace(')
          ..write('id: $id, ')
          ..write('role: $role, ')
          ..write('displayName: $displayName, ')
          ..write('timezone: $timezone, ')
          ..write('createdAt: $createdAt')
          ..write(')'))
        .toString();
  }

  @override
  int get hashCode => Object.hash(id, role, displayName, timezone, createdAt);
  @override
  bool operator ==(Object other) =>
      identical(this, other) ||
      (other is Workspace &&
          other.id == this.id &&
          other.role == this.role &&
          other.displayName == this.displayName &&
          other.timezone == this.timezone &&
          other.createdAt == this.createdAt);
}

class WorkspacesCompanion extends UpdateCompanion<Workspace> {
  final Value<String> id;
  final Value<String> role;
  final Value<String> displayName;
  final Value<String> timezone;
  final Value<DateTime> createdAt;
  final Value<int> rowid;
  const WorkspacesCompanion({
    this.id = const Value.absent(),
    this.role = const Value.absent(),
    this.displayName = const Value.absent(),
    this.timezone = const Value.absent(),
    this.createdAt = const Value.absent(),
    this.rowid = const Value.absent(),
  });
  WorkspacesCompanion.insert({
    required String id,
    required String role,
    this.displayName = const Value.absent(),
    this.timezone = const Value.absent(),
    required DateTime createdAt,
    this.rowid = const Value.absent(),
  }) : id = Value(id),
       role = Value(role),
       createdAt = Value(createdAt);
  static Insertable<Workspace> custom({
    Expression<String>? id,
    Expression<String>? role,
    Expression<String>? displayName,
    Expression<String>? timezone,
    Expression<DateTime>? createdAt,
    Expression<int>? rowid,
  }) {
    return RawValuesInsertable({
      if (id != null) 'id': id,
      if (role != null) 'role': role,
      if (displayName != null) 'display_name': displayName,
      if (timezone != null) 'timezone': timezone,
      if (createdAt != null) 'created_at': createdAt,
      if (rowid != null) 'rowid': rowid,
    });
  }

  WorkspacesCompanion copyWith({
    Value<String>? id,
    Value<String>? role,
    Value<String>? displayName,
    Value<String>? timezone,
    Value<DateTime>? createdAt,
    Value<int>? rowid,
  }) {
    return WorkspacesCompanion(
      id: id ?? this.id,
      role: role ?? this.role,
      displayName: displayName ?? this.displayName,
      timezone: timezone ?? this.timezone,
      createdAt: createdAt ?? this.createdAt,
      rowid: rowid ?? this.rowid,
    );
  }

  @override
  Map<String, Expression> toColumns(bool nullToAbsent) {
    final map = <String, Expression>{};
    if (id.present) {
      map['id'] = Variable<String>(id.value);
    }
    if (role.present) {
      map['role'] = Variable<String>(role.value);
    }
    if (displayName.present) {
      map['display_name'] = Variable<String>(displayName.value);
    }
    if (timezone.present) {
      map['timezone'] = Variable<String>(timezone.value);
    }
    if (createdAt.present) {
      map['created_at'] = Variable<DateTime>(createdAt.value);
    }
    if (rowid.present) {
      map['rowid'] = Variable<int>(rowid.value);
    }
    return map;
  }

  @override
  String toString() {
    return (StringBuffer('WorkspacesCompanion(')
          ..write('id: $id, ')
          ..write('role: $role, ')
          ..write('displayName: $displayName, ')
          ..write('timezone: $timezone, ')
          ..write('createdAt: $createdAt, ')
          ..write('rowid: $rowid')
          ..write(')'))
        .toString();
  }
}

class $RoutesTable extends Routes with TableInfo<$RoutesTable, DeliveryRoute> {
  @override
  final GeneratedDatabase attachedDatabase;
  final String? _alias;
  $RoutesTable(this.attachedDatabase, [this._alias]);
  static const VerificationMeta _idMeta = const VerificationMeta('id');
  @override
  late final GeneratedColumn<String> id = GeneratedColumn<String>(
    'id',
    aliasedName,
    false,
    type: DriftSqlType.string,
    requiredDuringInsert: true,
  );
  static const VerificationMeta _workspaceIdMeta = const VerificationMeta('workspaceId');
  @override
  late final GeneratedColumn<String> workspaceId = GeneratedColumn<String>(
    'workspace_id',
    aliasedName,
    false,
    type: DriftSqlType.string,
    requiredDuringInsert: true,
    defaultConstraints: GeneratedColumn.constraintIsAlways('REFERENCES workspaces (id)'),
  );
  static const VerificationMeta _nameMeta = const VerificationMeta('name');
  @override
  late final GeneratedColumn<String> name = GeneratedColumn<String>(
    'name',
    aliasedName,
    false,
    type: DriftSqlType.string,
    requiredDuringInsert: true,
  );
  static const VerificationMeta _sortOrderMeta = const VerificationMeta('sortOrder');
  @override
  late final GeneratedColumn<int> sortOrder = GeneratedColumn<int>(
    'sort_order',
    aliasedName,
    false,
    type: DriftSqlType.int,
    requiredDuringInsert: false,
    defaultValue: const Constant(0),
  );
  static const VerificationMeta _archivedAtMeta = const VerificationMeta('archivedAt');
  @override
  late final GeneratedColumn<DateTime> archivedAt = GeneratedColumn<DateTime>(
    'archived_at',
    aliasedName,
    true,
    type: DriftSqlType.dateTime,
    requiredDuringInsert: false,
  );
  @override
  List<GeneratedColumn> get $columns => [id, workspaceId, name, sortOrder, archivedAt];
  @override
  String get aliasedName => _alias ?? actualTableName;
  @override
  String get actualTableName => $name;
  static const String $name = 'routes';
  @override
  VerificationContext validateIntegrity(Insertable<DeliveryRoute> instance, {bool isInserting = false}) {
    final context = VerificationContext();
    final data = instance.toColumns(true);
    if (data.containsKey('id')) {
      context.handle(_idMeta, id.isAcceptableOrUnknown(data['id']!, _idMeta));
    } else if (isInserting) {
      context.missing(_idMeta);
    }
    if (data.containsKey('workspace_id')) {
      context.handle(_workspaceIdMeta, workspaceId.isAcceptableOrUnknown(data['workspace_id']!, _workspaceIdMeta));
    } else if (isInserting) {
      context.missing(_workspaceIdMeta);
    }
    if (data.containsKey('name')) {
      context.handle(_nameMeta, name.isAcceptableOrUnknown(data['name']!, _nameMeta));
    } else if (isInserting) {
      context.missing(_nameMeta);
    }
    if (data.containsKey('sort_order')) {
      context.handle(_sortOrderMeta, sortOrder.isAcceptableOrUnknown(data['sort_order']!, _sortOrderMeta));
    }
    if (data.containsKey('archived_at')) {
      context.handle(_archivedAtMeta, archivedAt.isAcceptableOrUnknown(data['archived_at']!, _archivedAtMeta));
    }
    return context;
  }

  @override
  Set<GeneratedColumn> get $primaryKey => {id};
  @override
  DeliveryRoute map(Map<String, dynamic> data, {String? tablePrefix}) {
    final effectivePrefix = tablePrefix != null ? '$tablePrefix.' : '';
    return DeliveryRoute(
      id: attachedDatabase.typeMapping.read(DriftSqlType.string, data['${effectivePrefix}id'])!,
      workspaceId: attachedDatabase.typeMapping.read(DriftSqlType.string, data['${effectivePrefix}workspace_id'])!,
      name: attachedDatabase.typeMapping.read(DriftSqlType.string, data['${effectivePrefix}name'])!,
      sortOrder: attachedDatabase.typeMapping.read(DriftSqlType.int, data['${effectivePrefix}sort_order'])!,
      archivedAt: attachedDatabase.typeMapping.read(DriftSqlType.dateTime, data['${effectivePrefix}archived_at']),
    );
  }

  @override
  $RoutesTable createAlias(String alias) {
    return $RoutesTable(attachedDatabase, alias);
  }
}

class DeliveryRoute extends DataClass implements Insertable<DeliveryRoute> {
  final String id;
  final String workspaceId;
  final String name;
  final int sortOrder;
  final DateTime? archivedAt;
  const DeliveryRoute({
    required this.id,
    required this.workspaceId,
    required this.name,
    required this.sortOrder,
    this.archivedAt,
  });
  @override
  Map<String, Expression> toColumns(bool nullToAbsent) {
    final map = <String, Expression>{};
    map['id'] = Variable<String>(id);
    map['workspace_id'] = Variable<String>(workspaceId);
    map['name'] = Variable<String>(name);
    map['sort_order'] = Variable<int>(sortOrder);
    if (!nullToAbsent || archivedAt != null) {
      map['archived_at'] = Variable<DateTime>(archivedAt);
    }
    return map;
  }

  RoutesCompanion toCompanion(bool nullToAbsent) {
    return RoutesCompanion(
      id: Value(id),
      workspaceId: Value(workspaceId),
      name: Value(name),
      sortOrder: Value(sortOrder),
      archivedAt: archivedAt == null && nullToAbsent ? const Value.absent() : Value(archivedAt),
    );
  }

  factory DeliveryRoute.fromJson(Map<String, dynamic> json, {ValueSerializer? serializer}) {
    serializer ??= driftRuntimeOptions.defaultSerializer;
    return DeliveryRoute(
      id: serializer.fromJson<String>(json['id']),
      workspaceId: serializer.fromJson<String>(json['workspaceId']),
      name: serializer.fromJson<String>(json['name']),
      sortOrder: serializer.fromJson<int>(json['sortOrder']),
      archivedAt: serializer.fromJson<DateTime?>(json['archivedAt']),
    );
  }
  @override
  Map<String, dynamic> toJson({ValueSerializer? serializer}) {
    serializer ??= driftRuntimeOptions.defaultSerializer;
    return <String, dynamic>{
      'id': serializer.toJson<String>(id),
      'workspaceId': serializer.toJson<String>(workspaceId),
      'name': serializer.toJson<String>(name),
      'sortOrder': serializer.toJson<int>(sortOrder),
      'archivedAt': serializer.toJson<DateTime?>(archivedAt),
    };
  }

  DeliveryRoute copyWith({
    String? id,
    String? workspaceId,
    String? name,
    int? sortOrder,
    Value<DateTime?> archivedAt = const Value.absent(),
  }) => DeliveryRoute(
    id: id ?? this.id,
    workspaceId: workspaceId ?? this.workspaceId,
    name: name ?? this.name,
    sortOrder: sortOrder ?? this.sortOrder,
    archivedAt: archivedAt.present ? archivedAt.value : this.archivedAt,
  );
  DeliveryRoute copyWithCompanion(RoutesCompanion data) {
    return DeliveryRoute(
      id: data.id.present ? data.id.value : this.id,
      workspaceId: data.workspaceId.present ? data.workspaceId.value : this.workspaceId,
      name: data.name.present ? data.name.value : this.name,
      sortOrder: data.sortOrder.present ? data.sortOrder.value : this.sortOrder,
      archivedAt: data.archivedAt.present ? data.archivedAt.value : this.archivedAt,
    );
  }

  @override
  String toString() {
    return (StringBuffer('DeliveryRoute(')
          ..write('id: $id, ')
          ..write('workspaceId: $workspaceId, ')
          ..write('name: $name, ')
          ..write('sortOrder: $sortOrder, ')
          ..write('archivedAt: $archivedAt')
          ..write(')'))
        .toString();
  }

  @override
  int get hashCode => Object.hash(id, workspaceId, name, sortOrder, archivedAt);
  @override
  bool operator ==(Object other) =>
      identical(this, other) ||
      (other is DeliveryRoute &&
          other.id == this.id &&
          other.workspaceId == this.workspaceId &&
          other.name == this.name &&
          other.sortOrder == this.sortOrder &&
          other.archivedAt == this.archivedAt);
}

class RoutesCompanion extends UpdateCompanion<DeliveryRoute> {
  final Value<String> id;
  final Value<String> workspaceId;
  final Value<String> name;
  final Value<int> sortOrder;
  final Value<DateTime?> archivedAt;
  final Value<int> rowid;
  const RoutesCompanion({
    this.id = const Value.absent(),
    this.workspaceId = const Value.absent(),
    this.name = const Value.absent(),
    this.sortOrder = const Value.absent(),
    this.archivedAt = const Value.absent(),
    this.rowid = const Value.absent(),
  });
  RoutesCompanion.insert({
    required String id,
    required String workspaceId,
    required String name,
    this.sortOrder = const Value.absent(),
    this.archivedAt = const Value.absent(),
    this.rowid = const Value.absent(),
  }) : id = Value(id),
       workspaceId = Value(workspaceId),
       name = Value(name);
  static Insertable<DeliveryRoute> custom({
    Expression<String>? id,
    Expression<String>? workspaceId,
    Expression<String>? name,
    Expression<int>? sortOrder,
    Expression<DateTime>? archivedAt,
    Expression<int>? rowid,
  }) {
    return RawValuesInsertable({
      if (id != null) 'id': id,
      if (workspaceId != null) 'workspace_id': workspaceId,
      if (name != null) 'name': name,
      if (sortOrder != null) 'sort_order': sortOrder,
      if (archivedAt != null) 'archived_at': archivedAt,
      if (rowid != null) 'rowid': rowid,
    });
  }

  RoutesCompanion copyWith({
    Value<String>? id,
    Value<String>? workspaceId,
    Value<String>? name,
    Value<int>? sortOrder,
    Value<DateTime?>? archivedAt,
    Value<int>? rowid,
  }) {
    return RoutesCompanion(
      id: id ?? this.id,
      workspaceId: workspaceId ?? this.workspaceId,
      name: name ?? this.name,
      sortOrder: sortOrder ?? this.sortOrder,
      archivedAt: archivedAt ?? this.archivedAt,
      rowid: rowid ?? this.rowid,
    );
  }

  @override
  Map<String, Expression> toColumns(bool nullToAbsent) {
    final map = <String, Expression>{};
    if (id.present) {
      map['id'] = Variable<String>(id.value);
    }
    if (workspaceId.present) {
      map['workspace_id'] = Variable<String>(workspaceId.value);
    }
    if (name.present) {
      map['name'] = Variable<String>(name.value);
    }
    if (sortOrder.present) {
      map['sort_order'] = Variable<int>(sortOrder.value);
    }
    if (archivedAt.present) {
      map['archived_at'] = Variable<DateTime>(archivedAt.value);
    }
    if (rowid.present) {
      map['rowid'] = Variable<int>(rowid.value);
    }
    return map;
  }

  @override
  String toString() {
    return (StringBuffer('RoutesCompanion(')
          ..write('id: $id, ')
          ..write('workspaceId: $workspaceId, ')
          ..write('name: $name, ')
          ..write('sortOrder: $sortOrder, ')
          ..write('archivedAt: $archivedAt, ')
          ..write('rowid: $rowid')
          ..write(')'))
        .toString();
  }
}

class $CounterpartiesTable extends Counterparties with TableInfo<$CounterpartiesTable, Counterparty> {
  @override
  final GeneratedDatabase attachedDatabase;
  final String? _alias;
  $CounterpartiesTable(this.attachedDatabase, [this._alias]);
  static const VerificationMeta _idMeta = const VerificationMeta('id');
  @override
  late final GeneratedColumn<String> id = GeneratedColumn<String>(
    'id',
    aliasedName,
    false,
    type: DriftSqlType.string,
    requiredDuringInsert: true,
  );
  static const VerificationMeta _workspaceIdMeta = const VerificationMeta('workspaceId');
  @override
  late final GeneratedColumn<String> workspaceId = GeneratedColumn<String>(
    'workspace_id',
    aliasedName,
    false,
    type: DriftSqlType.string,
    requiredDuringInsert: true,
    defaultConstraints: GeneratedColumn.constraintIsAlways('REFERENCES workspaces (id)'),
  );
  static const VerificationMeta _nameMeta = const VerificationMeta('name');
  @override
  late final GeneratedColumn<String> name = GeneratedColumn<String>(
    'name',
    aliasedName,
    false,
    type: DriftSqlType.string,
    requiredDuringInsert: true,
  );
  static const VerificationMeta _phoneMeta = const VerificationMeta('phone');
  @override
  late final GeneratedColumn<String> phone = GeneratedColumn<String>(
    'phone',
    aliasedName,
    true,
    type: DriftSqlType.string,
    requiredDuringInsert: false,
  );
  static const VerificationMeta _addressMeta = const VerificationMeta('address');
  @override
  late final GeneratedColumn<String> address = GeneratedColumn<String>(
    'address',
    aliasedName,
    true,
    type: DriftSqlType.string,
    requiredDuringInsert: false,
  );
  static const VerificationMeta _noteMeta = const VerificationMeta('note');
  @override
  late final GeneratedColumn<String> note = GeneratedColumn<String>(
    'note',
    aliasedName,
    true,
    type: DriftSqlType.string,
    requiredDuringInsert: false,
  );
  static const VerificationMeta _routeIdMeta = const VerificationMeta('routeId');
  @override
  late final GeneratedColumn<String> routeId = GeneratedColumn<String>(
    'route_id',
    aliasedName,
    true,
    type: DriftSqlType.string,
    requiredDuringInsert: false,
    defaultConstraints: GeneratedColumn.constraintIsAlways('REFERENCES routes (id)'),
  );
  static const VerificationMeta _stopOrderMeta = const VerificationMeta('stopOrder');
  @override
  late final GeneratedColumn<int> stopOrder = GeneratedColumn<int>(
    'stop_order',
    aliasedName,
    false,
    type: DriftSqlType.int,
    requiredDuringInsert: false,
    defaultValue: const Constant(0),
  );
  static const VerificationMeta _localCodeMeta = const VerificationMeta('localCode');
  @override
  late final GeneratedColumn<int> localCode = GeneratedColumn<int>(
    'local_code',
    aliasedName,
    false,
    type: DriftSqlType.int,
    requiredDuringInsert: true,
  );
  static const VerificationMeta _startDateMeta = const VerificationMeta('startDate');
  @override
  late final GeneratedColumn<String> startDate = GeneratedColumn<String>(
    'start_date',
    aliasedName,
    false,
    type: DriftSqlType.string,
    requiredDuringInsert: true,
  );
  static const VerificationMeta _archivedFromMeta = const VerificationMeta('archivedFrom');
  @override
  late final GeneratedColumn<String> archivedFrom = GeneratedColumn<String>(
    'archived_from',
    aliasedName,
    true,
    type: DriftSqlType.string,
    requiredDuringInsert: false,
  );
  static const VerificationMeta _createdAtMeta = const VerificationMeta('createdAt');
  @override
  late final GeneratedColumn<DateTime> createdAt = GeneratedColumn<DateTime>(
    'created_at',
    aliasedName,
    false,
    type: DriftSqlType.dateTime,
    requiredDuringInsert: true,
  );
  static const VerificationMeta _linkIdMeta = const VerificationMeta('linkId');
  @override
  late final GeneratedColumn<String> linkId = GeneratedColumn<String>(
    'link_id',
    aliasedName,
    true,
    type: DriftSqlType.string,
    requiredDuringInsert: false,
  );
  @override
  List<GeneratedColumn> get $columns => [
    id,
    workspaceId,
    name,
    phone,
    address,
    note,
    routeId,
    stopOrder,
    localCode,
    startDate,
    archivedFrom,
    createdAt,
    linkId,
  ];
  @override
  String get aliasedName => _alias ?? actualTableName;
  @override
  String get actualTableName => $name;
  static const String $name = 'counterparties';
  @override
  VerificationContext validateIntegrity(Insertable<Counterparty> instance, {bool isInserting = false}) {
    final context = VerificationContext();
    final data = instance.toColumns(true);
    if (data.containsKey('id')) {
      context.handle(_idMeta, id.isAcceptableOrUnknown(data['id']!, _idMeta));
    } else if (isInserting) {
      context.missing(_idMeta);
    }
    if (data.containsKey('workspace_id')) {
      context.handle(_workspaceIdMeta, workspaceId.isAcceptableOrUnknown(data['workspace_id']!, _workspaceIdMeta));
    } else if (isInserting) {
      context.missing(_workspaceIdMeta);
    }
    if (data.containsKey('name')) {
      context.handle(_nameMeta, name.isAcceptableOrUnknown(data['name']!, _nameMeta));
    } else if (isInserting) {
      context.missing(_nameMeta);
    }
    if (data.containsKey('phone')) {
      context.handle(_phoneMeta, phone.isAcceptableOrUnknown(data['phone']!, _phoneMeta));
    }
    if (data.containsKey('address')) {
      context.handle(_addressMeta, address.isAcceptableOrUnknown(data['address']!, _addressMeta));
    }
    if (data.containsKey('note')) {
      context.handle(_noteMeta, note.isAcceptableOrUnknown(data['note']!, _noteMeta));
    }
    if (data.containsKey('route_id')) {
      context.handle(_routeIdMeta, routeId.isAcceptableOrUnknown(data['route_id']!, _routeIdMeta));
    }
    if (data.containsKey('stop_order')) {
      context.handle(_stopOrderMeta, stopOrder.isAcceptableOrUnknown(data['stop_order']!, _stopOrderMeta));
    }
    if (data.containsKey('local_code')) {
      context.handle(_localCodeMeta, localCode.isAcceptableOrUnknown(data['local_code']!, _localCodeMeta));
    } else if (isInserting) {
      context.missing(_localCodeMeta);
    }
    if (data.containsKey('start_date')) {
      context.handle(_startDateMeta, startDate.isAcceptableOrUnknown(data['start_date']!, _startDateMeta));
    } else if (isInserting) {
      context.missing(_startDateMeta);
    }
    if (data.containsKey('archived_from')) {
      context.handle(_archivedFromMeta, archivedFrom.isAcceptableOrUnknown(data['archived_from']!, _archivedFromMeta));
    }
    if (data.containsKey('created_at')) {
      context.handle(_createdAtMeta, createdAt.isAcceptableOrUnknown(data['created_at']!, _createdAtMeta));
    } else if (isInserting) {
      context.missing(_createdAtMeta);
    }
    if (data.containsKey('link_id')) {
      context.handle(_linkIdMeta, linkId.isAcceptableOrUnknown(data['link_id']!, _linkIdMeta));
    }
    return context;
  }

  @override
  Set<GeneratedColumn> get $primaryKey => {id};
  @override
  List<Set<GeneratedColumn>> get uniqueKeys => [
    {workspaceId, localCode},
  ];
  @override
  Counterparty map(Map<String, dynamic> data, {String? tablePrefix}) {
    final effectivePrefix = tablePrefix != null ? '$tablePrefix.' : '';
    return Counterparty(
      id: attachedDatabase.typeMapping.read(DriftSqlType.string, data['${effectivePrefix}id'])!,
      workspaceId: attachedDatabase.typeMapping.read(DriftSqlType.string, data['${effectivePrefix}workspace_id'])!,
      name: attachedDatabase.typeMapping.read(DriftSqlType.string, data['${effectivePrefix}name'])!,
      phone: attachedDatabase.typeMapping.read(DriftSqlType.string, data['${effectivePrefix}phone']),
      address: attachedDatabase.typeMapping.read(DriftSqlType.string, data['${effectivePrefix}address']),
      note: attachedDatabase.typeMapping.read(DriftSqlType.string, data['${effectivePrefix}note']),
      routeId: attachedDatabase.typeMapping.read(DriftSqlType.string, data['${effectivePrefix}route_id']),
      stopOrder: attachedDatabase.typeMapping.read(DriftSqlType.int, data['${effectivePrefix}stop_order'])!,
      localCode: attachedDatabase.typeMapping.read(DriftSqlType.int, data['${effectivePrefix}local_code'])!,
      startDate: attachedDatabase.typeMapping.read(DriftSqlType.string, data['${effectivePrefix}start_date'])!,
      archivedFrom: attachedDatabase.typeMapping.read(DriftSqlType.string, data['${effectivePrefix}archived_from']),
      createdAt: attachedDatabase.typeMapping.read(DriftSqlType.dateTime, data['${effectivePrefix}created_at'])!,
      linkId: attachedDatabase.typeMapping.read(DriftSqlType.string, data['${effectivePrefix}link_id']),
    );
  }

  @override
  $CounterpartiesTable createAlias(String alias) {
    return $CounterpartiesTable(attachedDatabase, alias);
  }
}

class Counterparty extends DataClass implements Insertable<Counterparty> {
  final String id;
  final String workspaceId;
  final String name;
  final String? phone;
  final String? address;
  final String? note;
  final String? routeId;
  final int stopOrder;
  final int localCode;
  final String startDate;
  final String? archivedFrom;
  final DateTime createdAt;

  /// Cloud link with the other side (schema v3). On a seller's customer it
  /// names the link they created; on a buyer's milkman it marks a read-only
  /// mirror of the seller's records.
  final String? linkId;
  const Counterparty({
    required this.id,
    required this.workspaceId,
    required this.name,
    this.phone,
    this.address,
    this.note,
    this.routeId,
    required this.stopOrder,
    required this.localCode,
    required this.startDate,
    this.archivedFrom,
    required this.createdAt,
    this.linkId,
  });
  @override
  Map<String, Expression> toColumns(bool nullToAbsent) {
    final map = <String, Expression>{};
    map['id'] = Variable<String>(id);
    map['workspace_id'] = Variable<String>(workspaceId);
    map['name'] = Variable<String>(name);
    if (!nullToAbsent || phone != null) {
      map['phone'] = Variable<String>(phone);
    }
    if (!nullToAbsent || address != null) {
      map['address'] = Variable<String>(address);
    }
    if (!nullToAbsent || note != null) {
      map['note'] = Variable<String>(note);
    }
    if (!nullToAbsent || routeId != null) {
      map['route_id'] = Variable<String>(routeId);
    }
    map['stop_order'] = Variable<int>(stopOrder);
    map['local_code'] = Variable<int>(localCode);
    map['start_date'] = Variable<String>(startDate);
    if (!nullToAbsent || archivedFrom != null) {
      map['archived_from'] = Variable<String>(archivedFrom);
    }
    map['created_at'] = Variable<DateTime>(createdAt);
    if (!nullToAbsent || linkId != null) {
      map['link_id'] = Variable<String>(linkId);
    }
    return map;
  }

  CounterpartiesCompanion toCompanion(bool nullToAbsent) {
    return CounterpartiesCompanion(
      id: Value(id),
      workspaceId: Value(workspaceId),
      name: Value(name),
      phone: phone == null && nullToAbsent ? const Value.absent() : Value(phone),
      address: address == null && nullToAbsent ? const Value.absent() : Value(address),
      note: note == null && nullToAbsent ? const Value.absent() : Value(note),
      routeId: routeId == null && nullToAbsent ? const Value.absent() : Value(routeId),
      stopOrder: Value(stopOrder),
      localCode: Value(localCode),
      startDate: Value(startDate),
      archivedFrom: archivedFrom == null && nullToAbsent ? const Value.absent() : Value(archivedFrom),
      createdAt: Value(createdAt),
      linkId: linkId == null && nullToAbsent ? const Value.absent() : Value(linkId),
    );
  }

  factory Counterparty.fromJson(Map<String, dynamic> json, {ValueSerializer? serializer}) {
    serializer ??= driftRuntimeOptions.defaultSerializer;
    return Counterparty(
      id: serializer.fromJson<String>(json['id']),
      workspaceId: serializer.fromJson<String>(json['workspaceId']),
      name: serializer.fromJson<String>(json['name']),
      phone: serializer.fromJson<String?>(json['phone']),
      address: serializer.fromJson<String?>(json['address']),
      note: serializer.fromJson<String?>(json['note']),
      routeId: serializer.fromJson<String?>(json['routeId']),
      stopOrder: serializer.fromJson<int>(json['stopOrder']),
      localCode: serializer.fromJson<int>(json['localCode']),
      startDate: serializer.fromJson<String>(json['startDate']),
      archivedFrom: serializer.fromJson<String?>(json['archivedFrom']),
      createdAt: serializer.fromJson<DateTime>(json['createdAt']),
      linkId: serializer.fromJson<String?>(json['linkId']),
    );
  }
  @override
  Map<String, dynamic> toJson({ValueSerializer? serializer}) {
    serializer ??= driftRuntimeOptions.defaultSerializer;
    return <String, dynamic>{
      'id': serializer.toJson<String>(id),
      'workspaceId': serializer.toJson<String>(workspaceId),
      'name': serializer.toJson<String>(name),
      'phone': serializer.toJson<String?>(phone),
      'address': serializer.toJson<String?>(address),
      'note': serializer.toJson<String?>(note),
      'routeId': serializer.toJson<String?>(routeId),
      'stopOrder': serializer.toJson<int>(stopOrder),
      'localCode': serializer.toJson<int>(localCode),
      'startDate': serializer.toJson<String>(startDate),
      'archivedFrom': serializer.toJson<String?>(archivedFrom),
      'createdAt': serializer.toJson<DateTime>(createdAt),
      'linkId': serializer.toJson<String?>(linkId),
    };
  }

  Counterparty copyWith({
    String? id,
    String? workspaceId,
    String? name,
    Value<String?> phone = const Value.absent(),
    Value<String?> address = const Value.absent(),
    Value<String?> note = const Value.absent(),
    Value<String?> routeId = const Value.absent(),
    int? stopOrder,
    int? localCode,
    String? startDate,
    Value<String?> archivedFrom = const Value.absent(),
    DateTime? createdAt,
    Value<String?> linkId = const Value.absent(),
  }) => Counterparty(
    id: id ?? this.id,
    workspaceId: workspaceId ?? this.workspaceId,
    name: name ?? this.name,
    phone: phone.present ? phone.value : this.phone,
    address: address.present ? address.value : this.address,
    note: note.present ? note.value : this.note,
    routeId: routeId.present ? routeId.value : this.routeId,
    stopOrder: stopOrder ?? this.stopOrder,
    localCode: localCode ?? this.localCode,
    startDate: startDate ?? this.startDate,
    archivedFrom: archivedFrom.present ? archivedFrom.value : this.archivedFrom,
    createdAt: createdAt ?? this.createdAt,
    linkId: linkId.present ? linkId.value : this.linkId,
  );
  Counterparty copyWithCompanion(CounterpartiesCompanion data) {
    return Counterparty(
      id: data.id.present ? data.id.value : this.id,
      workspaceId: data.workspaceId.present ? data.workspaceId.value : this.workspaceId,
      name: data.name.present ? data.name.value : this.name,
      phone: data.phone.present ? data.phone.value : this.phone,
      address: data.address.present ? data.address.value : this.address,
      note: data.note.present ? data.note.value : this.note,
      routeId: data.routeId.present ? data.routeId.value : this.routeId,
      stopOrder: data.stopOrder.present ? data.stopOrder.value : this.stopOrder,
      localCode: data.localCode.present ? data.localCode.value : this.localCode,
      startDate: data.startDate.present ? data.startDate.value : this.startDate,
      archivedFrom: data.archivedFrom.present ? data.archivedFrom.value : this.archivedFrom,
      createdAt: data.createdAt.present ? data.createdAt.value : this.createdAt,
      linkId: data.linkId.present ? data.linkId.value : this.linkId,
    );
  }

  @override
  String toString() {
    return (StringBuffer('Counterparty(')
          ..write('id: $id, ')
          ..write('workspaceId: $workspaceId, ')
          ..write('name: $name, ')
          ..write('phone: $phone, ')
          ..write('address: $address, ')
          ..write('note: $note, ')
          ..write('routeId: $routeId, ')
          ..write('stopOrder: $stopOrder, ')
          ..write('localCode: $localCode, ')
          ..write('startDate: $startDate, ')
          ..write('archivedFrom: $archivedFrom, ')
          ..write('createdAt: $createdAt, ')
          ..write('linkId: $linkId')
          ..write(')'))
        .toString();
  }

  @override
  int get hashCode => Object.hash(
    id,
    workspaceId,
    name,
    phone,
    address,
    note,
    routeId,
    stopOrder,
    localCode,
    startDate,
    archivedFrom,
    createdAt,
    linkId,
  );
  @override
  bool operator ==(Object other) =>
      identical(this, other) ||
      (other is Counterparty &&
          other.id == this.id &&
          other.workspaceId == this.workspaceId &&
          other.name == this.name &&
          other.phone == this.phone &&
          other.address == this.address &&
          other.note == this.note &&
          other.routeId == this.routeId &&
          other.stopOrder == this.stopOrder &&
          other.localCode == this.localCode &&
          other.startDate == this.startDate &&
          other.archivedFrom == this.archivedFrom &&
          other.createdAt == this.createdAt &&
          other.linkId == this.linkId);
}

class CounterpartiesCompanion extends UpdateCompanion<Counterparty> {
  final Value<String> id;
  final Value<String> workspaceId;
  final Value<String> name;
  final Value<String?> phone;
  final Value<String?> address;
  final Value<String?> note;
  final Value<String?> routeId;
  final Value<int> stopOrder;
  final Value<int> localCode;
  final Value<String> startDate;
  final Value<String?> archivedFrom;
  final Value<DateTime> createdAt;
  final Value<String?> linkId;
  final Value<int> rowid;
  const CounterpartiesCompanion({
    this.id = const Value.absent(),
    this.workspaceId = const Value.absent(),
    this.name = const Value.absent(),
    this.phone = const Value.absent(),
    this.address = const Value.absent(),
    this.note = const Value.absent(),
    this.routeId = const Value.absent(),
    this.stopOrder = const Value.absent(),
    this.localCode = const Value.absent(),
    this.startDate = const Value.absent(),
    this.archivedFrom = const Value.absent(),
    this.createdAt = const Value.absent(),
    this.linkId = const Value.absent(),
    this.rowid = const Value.absent(),
  });
  CounterpartiesCompanion.insert({
    required String id,
    required String workspaceId,
    required String name,
    this.phone = const Value.absent(),
    this.address = const Value.absent(),
    this.note = const Value.absent(),
    this.routeId = const Value.absent(),
    this.stopOrder = const Value.absent(),
    required int localCode,
    required String startDate,
    this.archivedFrom = const Value.absent(),
    required DateTime createdAt,
    this.linkId = const Value.absent(),
    this.rowid = const Value.absent(),
  }) : id = Value(id),
       workspaceId = Value(workspaceId),
       name = Value(name),
       localCode = Value(localCode),
       startDate = Value(startDate),
       createdAt = Value(createdAt);
  static Insertable<Counterparty> custom({
    Expression<String>? id,
    Expression<String>? workspaceId,
    Expression<String>? name,
    Expression<String>? phone,
    Expression<String>? address,
    Expression<String>? note,
    Expression<String>? routeId,
    Expression<int>? stopOrder,
    Expression<int>? localCode,
    Expression<String>? startDate,
    Expression<String>? archivedFrom,
    Expression<DateTime>? createdAt,
    Expression<String>? linkId,
    Expression<int>? rowid,
  }) {
    return RawValuesInsertable({
      if (id != null) 'id': id,
      if (workspaceId != null) 'workspace_id': workspaceId,
      if (name != null) 'name': name,
      if (phone != null) 'phone': phone,
      if (address != null) 'address': address,
      if (note != null) 'note': note,
      if (routeId != null) 'route_id': routeId,
      if (stopOrder != null) 'stop_order': stopOrder,
      if (localCode != null) 'local_code': localCode,
      if (startDate != null) 'start_date': startDate,
      if (archivedFrom != null) 'archived_from': archivedFrom,
      if (createdAt != null) 'created_at': createdAt,
      if (linkId != null) 'link_id': linkId,
      if (rowid != null) 'rowid': rowid,
    });
  }

  CounterpartiesCompanion copyWith({
    Value<String>? id,
    Value<String>? workspaceId,
    Value<String>? name,
    Value<String?>? phone,
    Value<String?>? address,
    Value<String?>? note,
    Value<String?>? routeId,
    Value<int>? stopOrder,
    Value<int>? localCode,
    Value<String>? startDate,
    Value<String?>? archivedFrom,
    Value<DateTime>? createdAt,
    Value<String?>? linkId,
    Value<int>? rowid,
  }) {
    return CounterpartiesCompanion(
      id: id ?? this.id,
      workspaceId: workspaceId ?? this.workspaceId,
      name: name ?? this.name,
      phone: phone ?? this.phone,
      address: address ?? this.address,
      note: note ?? this.note,
      routeId: routeId ?? this.routeId,
      stopOrder: stopOrder ?? this.stopOrder,
      localCode: localCode ?? this.localCode,
      startDate: startDate ?? this.startDate,
      archivedFrom: archivedFrom ?? this.archivedFrom,
      createdAt: createdAt ?? this.createdAt,
      linkId: linkId ?? this.linkId,
      rowid: rowid ?? this.rowid,
    );
  }

  @override
  Map<String, Expression> toColumns(bool nullToAbsent) {
    final map = <String, Expression>{};
    if (id.present) {
      map['id'] = Variable<String>(id.value);
    }
    if (workspaceId.present) {
      map['workspace_id'] = Variable<String>(workspaceId.value);
    }
    if (name.present) {
      map['name'] = Variable<String>(name.value);
    }
    if (phone.present) {
      map['phone'] = Variable<String>(phone.value);
    }
    if (address.present) {
      map['address'] = Variable<String>(address.value);
    }
    if (note.present) {
      map['note'] = Variable<String>(note.value);
    }
    if (routeId.present) {
      map['route_id'] = Variable<String>(routeId.value);
    }
    if (stopOrder.present) {
      map['stop_order'] = Variable<int>(stopOrder.value);
    }
    if (localCode.present) {
      map['local_code'] = Variable<int>(localCode.value);
    }
    if (startDate.present) {
      map['start_date'] = Variable<String>(startDate.value);
    }
    if (archivedFrom.present) {
      map['archived_from'] = Variable<String>(archivedFrom.value);
    }
    if (createdAt.present) {
      map['created_at'] = Variable<DateTime>(createdAt.value);
    }
    if (linkId.present) {
      map['link_id'] = Variable<String>(linkId.value);
    }
    if (rowid.present) {
      map['rowid'] = Variable<int>(rowid.value);
    }
    return map;
  }

  @override
  String toString() {
    return (StringBuffer('CounterpartiesCompanion(')
          ..write('id: $id, ')
          ..write('workspaceId: $workspaceId, ')
          ..write('name: $name, ')
          ..write('phone: $phone, ')
          ..write('address: $address, ')
          ..write('note: $note, ')
          ..write('routeId: $routeId, ')
          ..write('stopOrder: $stopOrder, ')
          ..write('localCode: $localCode, ')
          ..write('startDate: $startDate, ')
          ..write('archivedFrom: $archivedFrom, ')
          ..write('createdAt: $createdAt, ')
          ..write('linkId: $linkId, ')
          ..write('rowid: $rowid')
          ..write(')'))
        .toString();
  }
}

class $MilkItemsTable extends MilkItems with TableInfo<$MilkItemsTable, MilkItem> {
  @override
  final GeneratedDatabase attachedDatabase;
  final String? _alias;
  $MilkItemsTable(this.attachedDatabase, [this._alias]);
  static const VerificationMeta _idMeta = const VerificationMeta('id');
  @override
  late final GeneratedColumn<String> id = GeneratedColumn<String>(
    'id',
    aliasedName,
    false,
    type: DriftSqlType.string,
    requiredDuringInsert: true,
  );
  static const VerificationMeta _counterpartyIdMeta = const VerificationMeta('counterpartyId');
  @override
  late final GeneratedColumn<String> counterpartyId = GeneratedColumn<String>(
    'counterparty_id',
    aliasedName,
    false,
    type: DriftSqlType.string,
    requiredDuringInsert: true,
    defaultConstraints: GeneratedColumn.constraintIsAlways('REFERENCES counterparties (id)'),
  );
  static const VerificationMeta _typeMeta = const VerificationMeta('type');
  @override
  late final GeneratedColumn<String> type = GeneratedColumn<String>(
    'type',
    aliasedName,
    false,
    type: DriftSqlType.string,
    requiredDuringInsert: true,
  );
  static const VerificationMeta _labelMeta = const VerificationMeta('label');
  @override
  late final GeneratedColumn<String> label = GeneratedColumn<String>(
    'label',
    aliasedName,
    false,
    type: DriftSqlType.string,
    requiredDuringInsert: false,
    defaultValue: const Constant(''),
  );
  static const VerificationMeta _startDateMeta = const VerificationMeta('startDate');
  @override
  late final GeneratedColumn<String> startDate = GeneratedColumn<String>(
    'start_date',
    aliasedName,
    false,
    type: DriftSqlType.string,
    requiredDuringInsert: true,
  );
  static const VerificationMeta _archivedFromMeta = const VerificationMeta('archivedFrom');
  @override
  late final GeneratedColumn<String> archivedFrom = GeneratedColumn<String>(
    'archived_from',
    aliasedName,
    true,
    type: DriftSqlType.string,
    requiredDuringInsert: false,
  );
  @override
  List<GeneratedColumn> get $columns => [id, counterpartyId, type, label, startDate, archivedFrom];
  @override
  String get aliasedName => _alias ?? actualTableName;
  @override
  String get actualTableName => $name;
  static const String $name = 'milk_items';
  @override
  VerificationContext validateIntegrity(Insertable<MilkItem> instance, {bool isInserting = false}) {
    final context = VerificationContext();
    final data = instance.toColumns(true);
    if (data.containsKey('id')) {
      context.handle(_idMeta, id.isAcceptableOrUnknown(data['id']!, _idMeta));
    } else if (isInserting) {
      context.missing(_idMeta);
    }
    if (data.containsKey('counterparty_id')) {
      context.handle(
        _counterpartyIdMeta,
        counterpartyId.isAcceptableOrUnknown(data['counterparty_id']!, _counterpartyIdMeta),
      );
    } else if (isInserting) {
      context.missing(_counterpartyIdMeta);
    }
    if (data.containsKey('type')) {
      context.handle(_typeMeta, type.isAcceptableOrUnknown(data['type']!, _typeMeta));
    } else if (isInserting) {
      context.missing(_typeMeta);
    }
    if (data.containsKey('label')) {
      context.handle(_labelMeta, label.isAcceptableOrUnknown(data['label']!, _labelMeta));
    }
    if (data.containsKey('start_date')) {
      context.handle(_startDateMeta, startDate.isAcceptableOrUnknown(data['start_date']!, _startDateMeta));
    } else if (isInserting) {
      context.missing(_startDateMeta);
    }
    if (data.containsKey('archived_from')) {
      context.handle(_archivedFromMeta, archivedFrom.isAcceptableOrUnknown(data['archived_from']!, _archivedFromMeta));
    }
    return context;
  }

  @override
  Set<GeneratedColumn> get $primaryKey => {id};
  @override
  MilkItem map(Map<String, dynamic> data, {String? tablePrefix}) {
    final effectivePrefix = tablePrefix != null ? '$tablePrefix.' : '';
    return MilkItem(
      id: attachedDatabase.typeMapping.read(DriftSqlType.string, data['${effectivePrefix}id'])!,
      counterpartyId: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}counterparty_id'],
      )!,
      type: attachedDatabase.typeMapping.read(DriftSqlType.string, data['${effectivePrefix}type'])!,
      label: attachedDatabase.typeMapping.read(DriftSqlType.string, data['${effectivePrefix}label'])!,
      startDate: attachedDatabase.typeMapping.read(DriftSqlType.string, data['${effectivePrefix}start_date'])!,
      archivedFrom: attachedDatabase.typeMapping.read(DriftSqlType.string, data['${effectivePrefix}archived_from']),
    );
  }

  @override
  $MilkItemsTable createAlias(String alias) {
    return $MilkItemsTable(attachedDatabase, alias);
  }
}

class MilkItem extends DataClass implements Insertable<MilkItem> {
  final String id;
  final String counterpartyId;
  final String type;
  final String label;
  final String startDate;
  final String? archivedFrom;
  const MilkItem({
    required this.id,
    required this.counterpartyId,
    required this.type,
    required this.label,
    required this.startDate,
    this.archivedFrom,
  });
  @override
  Map<String, Expression> toColumns(bool nullToAbsent) {
    final map = <String, Expression>{};
    map['id'] = Variable<String>(id);
    map['counterparty_id'] = Variable<String>(counterpartyId);
    map['type'] = Variable<String>(type);
    map['label'] = Variable<String>(label);
    map['start_date'] = Variable<String>(startDate);
    if (!nullToAbsent || archivedFrom != null) {
      map['archived_from'] = Variable<String>(archivedFrom);
    }
    return map;
  }

  MilkItemsCompanion toCompanion(bool nullToAbsent) {
    return MilkItemsCompanion(
      id: Value(id),
      counterpartyId: Value(counterpartyId),
      type: Value(type),
      label: Value(label),
      startDate: Value(startDate),
      archivedFrom: archivedFrom == null && nullToAbsent ? const Value.absent() : Value(archivedFrom),
    );
  }

  factory MilkItem.fromJson(Map<String, dynamic> json, {ValueSerializer? serializer}) {
    serializer ??= driftRuntimeOptions.defaultSerializer;
    return MilkItem(
      id: serializer.fromJson<String>(json['id']),
      counterpartyId: serializer.fromJson<String>(json['counterpartyId']),
      type: serializer.fromJson<String>(json['type']),
      label: serializer.fromJson<String>(json['label']),
      startDate: serializer.fromJson<String>(json['startDate']),
      archivedFrom: serializer.fromJson<String?>(json['archivedFrom']),
    );
  }
  @override
  Map<String, dynamic> toJson({ValueSerializer? serializer}) {
    serializer ??= driftRuntimeOptions.defaultSerializer;
    return <String, dynamic>{
      'id': serializer.toJson<String>(id),
      'counterpartyId': serializer.toJson<String>(counterpartyId),
      'type': serializer.toJson<String>(type),
      'label': serializer.toJson<String>(label),
      'startDate': serializer.toJson<String>(startDate),
      'archivedFrom': serializer.toJson<String?>(archivedFrom),
    };
  }

  MilkItem copyWith({
    String? id,
    String? counterpartyId,
    String? type,
    String? label,
    String? startDate,
    Value<String?> archivedFrom = const Value.absent(),
  }) => MilkItem(
    id: id ?? this.id,
    counterpartyId: counterpartyId ?? this.counterpartyId,
    type: type ?? this.type,
    label: label ?? this.label,
    startDate: startDate ?? this.startDate,
    archivedFrom: archivedFrom.present ? archivedFrom.value : this.archivedFrom,
  );
  MilkItem copyWithCompanion(MilkItemsCompanion data) {
    return MilkItem(
      id: data.id.present ? data.id.value : this.id,
      counterpartyId: data.counterpartyId.present ? data.counterpartyId.value : this.counterpartyId,
      type: data.type.present ? data.type.value : this.type,
      label: data.label.present ? data.label.value : this.label,
      startDate: data.startDate.present ? data.startDate.value : this.startDate,
      archivedFrom: data.archivedFrom.present ? data.archivedFrom.value : this.archivedFrom,
    );
  }

  @override
  String toString() {
    return (StringBuffer('MilkItem(')
          ..write('id: $id, ')
          ..write('counterpartyId: $counterpartyId, ')
          ..write('type: $type, ')
          ..write('label: $label, ')
          ..write('startDate: $startDate, ')
          ..write('archivedFrom: $archivedFrom')
          ..write(')'))
        .toString();
  }

  @override
  int get hashCode => Object.hash(id, counterpartyId, type, label, startDate, archivedFrom);
  @override
  bool operator ==(Object other) =>
      identical(this, other) ||
      (other is MilkItem &&
          other.id == this.id &&
          other.counterpartyId == this.counterpartyId &&
          other.type == this.type &&
          other.label == this.label &&
          other.startDate == this.startDate &&
          other.archivedFrom == this.archivedFrom);
}

class MilkItemsCompanion extends UpdateCompanion<MilkItem> {
  final Value<String> id;
  final Value<String> counterpartyId;
  final Value<String> type;
  final Value<String> label;
  final Value<String> startDate;
  final Value<String?> archivedFrom;
  final Value<int> rowid;
  const MilkItemsCompanion({
    this.id = const Value.absent(),
    this.counterpartyId = const Value.absent(),
    this.type = const Value.absent(),
    this.label = const Value.absent(),
    this.startDate = const Value.absent(),
    this.archivedFrom = const Value.absent(),
    this.rowid = const Value.absent(),
  });
  MilkItemsCompanion.insert({
    required String id,
    required String counterpartyId,
    required String type,
    this.label = const Value.absent(),
    required String startDate,
    this.archivedFrom = const Value.absent(),
    this.rowid = const Value.absent(),
  }) : id = Value(id),
       counterpartyId = Value(counterpartyId),
       type = Value(type),
       startDate = Value(startDate);
  static Insertable<MilkItem> custom({
    Expression<String>? id,
    Expression<String>? counterpartyId,
    Expression<String>? type,
    Expression<String>? label,
    Expression<String>? startDate,
    Expression<String>? archivedFrom,
    Expression<int>? rowid,
  }) {
    return RawValuesInsertable({
      if (id != null) 'id': id,
      if (counterpartyId != null) 'counterparty_id': counterpartyId,
      if (type != null) 'type': type,
      if (label != null) 'label': label,
      if (startDate != null) 'start_date': startDate,
      if (archivedFrom != null) 'archived_from': archivedFrom,
      if (rowid != null) 'rowid': rowid,
    });
  }

  MilkItemsCompanion copyWith({
    Value<String>? id,
    Value<String>? counterpartyId,
    Value<String>? type,
    Value<String>? label,
    Value<String>? startDate,
    Value<String?>? archivedFrom,
    Value<int>? rowid,
  }) {
    return MilkItemsCompanion(
      id: id ?? this.id,
      counterpartyId: counterpartyId ?? this.counterpartyId,
      type: type ?? this.type,
      label: label ?? this.label,
      startDate: startDate ?? this.startDate,
      archivedFrom: archivedFrom ?? this.archivedFrom,
      rowid: rowid ?? this.rowid,
    );
  }

  @override
  Map<String, Expression> toColumns(bool nullToAbsent) {
    final map = <String, Expression>{};
    if (id.present) {
      map['id'] = Variable<String>(id.value);
    }
    if (counterpartyId.present) {
      map['counterparty_id'] = Variable<String>(counterpartyId.value);
    }
    if (type.present) {
      map['type'] = Variable<String>(type.value);
    }
    if (label.present) {
      map['label'] = Variable<String>(label.value);
    }
    if (startDate.present) {
      map['start_date'] = Variable<String>(startDate.value);
    }
    if (archivedFrom.present) {
      map['archived_from'] = Variable<String>(archivedFrom.value);
    }
    if (rowid.present) {
      map['rowid'] = Variable<int>(rowid.value);
    }
    return map;
  }

  @override
  String toString() {
    return (StringBuffer('MilkItemsCompanion(')
          ..write('id: $id, ')
          ..write('counterpartyId: $counterpartyId, ')
          ..write('type: $type, ')
          ..write('label: $label, ')
          ..write('startDate: $startDate, ')
          ..write('archivedFrom: $archivedFrom, ')
          ..write('rowid: $rowid')
          ..write(')'))
        .toString();
  }
}

class $RatesTable extends Rates with TableInfo<$RatesTable, RateRow> {
  @override
  final GeneratedDatabase attachedDatabase;
  final String? _alias;
  $RatesTable(this.attachedDatabase, [this._alias]);
  static const VerificationMeta _idMeta = const VerificationMeta('id');
  @override
  late final GeneratedColumn<String> id = GeneratedColumn<String>(
    'id',
    aliasedName,
    false,
    type: DriftSqlType.string,
    requiredDuringInsert: true,
  );
  static const VerificationMeta _milkItemIdMeta = const VerificationMeta('milkItemId');
  @override
  late final GeneratedColumn<String> milkItemId = GeneratedColumn<String>(
    'milk_item_id',
    aliasedName,
    false,
    type: DriftSqlType.string,
    requiredDuringInsert: true,
    defaultConstraints: GeneratedColumn.constraintIsAlways('REFERENCES milk_items (id)'),
  );
  static const VerificationMeta _effectiveFromMeta = const VerificationMeta('effectiveFrom');
  @override
  late final GeneratedColumn<String> effectiveFrom = GeneratedColumn<String>(
    'effective_from',
    aliasedName,
    false,
    type: DriftSqlType.string,
    requiredDuringInsert: true,
  );
  static const VerificationMeta _ratePaisePerLitreMeta = const VerificationMeta('ratePaisePerLitre');
  @override
  late final GeneratedColumn<int> ratePaisePerLitre = GeneratedColumn<int>(
    'rate_paise_per_litre',
    aliasedName,
    false,
    type: DriftSqlType.int,
    requiredDuringInsert: true,
  );
  static const VerificationMeta _createdAtMeta = const VerificationMeta('createdAt');
  @override
  late final GeneratedColumn<DateTime> createdAt = GeneratedColumn<DateTime>(
    'created_at',
    aliasedName,
    false,
    type: DriftSqlType.dateTime,
    requiredDuringInsert: true,
  );
  @override
  List<GeneratedColumn> get $columns => [id, milkItemId, effectiveFrom, ratePaisePerLitre, createdAt];
  @override
  String get aliasedName => _alias ?? actualTableName;
  @override
  String get actualTableName => $name;
  static const String $name = 'rates';
  @override
  VerificationContext validateIntegrity(Insertable<RateRow> instance, {bool isInserting = false}) {
    final context = VerificationContext();
    final data = instance.toColumns(true);
    if (data.containsKey('id')) {
      context.handle(_idMeta, id.isAcceptableOrUnknown(data['id']!, _idMeta));
    } else if (isInserting) {
      context.missing(_idMeta);
    }
    if (data.containsKey('milk_item_id')) {
      context.handle(_milkItemIdMeta, milkItemId.isAcceptableOrUnknown(data['milk_item_id']!, _milkItemIdMeta));
    } else if (isInserting) {
      context.missing(_milkItemIdMeta);
    }
    if (data.containsKey('effective_from')) {
      context.handle(
        _effectiveFromMeta,
        effectiveFrom.isAcceptableOrUnknown(data['effective_from']!, _effectiveFromMeta),
      );
    } else if (isInserting) {
      context.missing(_effectiveFromMeta);
    }
    if (data.containsKey('rate_paise_per_litre')) {
      context.handle(
        _ratePaisePerLitreMeta,
        ratePaisePerLitre.isAcceptableOrUnknown(data['rate_paise_per_litre']!, _ratePaisePerLitreMeta),
      );
    } else if (isInserting) {
      context.missing(_ratePaisePerLitreMeta);
    }
    if (data.containsKey('created_at')) {
      context.handle(_createdAtMeta, createdAt.isAcceptableOrUnknown(data['created_at']!, _createdAtMeta));
    } else if (isInserting) {
      context.missing(_createdAtMeta);
    }
    return context;
  }

  @override
  Set<GeneratedColumn> get $primaryKey => {id};
  @override
  List<Set<GeneratedColumn>> get uniqueKeys => [
    {milkItemId, effectiveFrom},
  ];
  @override
  RateRow map(Map<String, dynamic> data, {String? tablePrefix}) {
    final effectivePrefix = tablePrefix != null ? '$tablePrefix.' : '';
    return RateRow(
      id: attachedDatabase.typeMapping.read(DriftSqlType.string, data['${effectivePrefix}id'])!,
      milkItemId: attachedDatabase.typeMapping.read(DriftSqlType.string, data['${effectivePrefix}milk_item_id'])!,
      effectiveFrom: attachedDatabase.typeMapping.read(DriftSqlType.string, data['${effectivePrefix}effective_from'])!,
      ratePaisePerLitre: attachedDatabase.typeMapping.read(
        DriftSqlType.int,
        data['${effectivePrefix}rate_paise_per_litre'],
      )!,
      createdAt: attachedDatabase.typeMapping.read(DriftSqlType.dateTime, data['${effectivePrefix}created_at'])!,
    );
  }

  @override
  $RatesTable createAlias(String alias) {
    return $RatesTable(attachedDatabase, alias);
  }
}

class RateRow extends DataClass implements Insertable<RateRow> {
  final String id;
  final String milkItemId;
  final String effectiveFrom;
  final int ratePaisePerLitre;
  final DateTime createdAt;
  const RateRow({
    required this.id,
    required this.milkItemId,
    required this.effectiveFrom,
    required this.ratePaisePerLitre,
    required this.createdAt,
  });
  @override
  Map<String, Expression> toColumns(bool nullToAbsent) {
    final map = <String, Expression>{};
    map['id'] = Variable<String>(id);
    map['milk_item_id'] = Variable<String>(milkItemId);
    map['effective_from'] = Variable<String>(effectiveFrom);
    map['rate_paise_per_litre'] = Variable<int>(ratePaisePerLitre);
    map['created_at'] = Variable<DateTime>(createdAt);
    return map;
  }

  RatesCompanion toCompanion(bool nullToAbsent) {
    return RatesCompanion(
      id: Value(id),
      milkItemId: Value(milkItemId),
      effectiveFrom: Value(effectiveFrom),
      ratePaisePerLitre: Value(ratePaisePerLitre),
      createdAt: Value(createdAt),
    );
  }

  factory RateRow.fromJson(Map<String, dynamic> json, {ValueSerializer? serializer}) {
    serializer ??= driftRuntimeOptions.defaultSerializer;
    return RateRow(
      id: serializer.fromJson<String>(json['id']),
      milkItemId: serializer.fromJson<String>(json['milkItemId']),
      effectiveFrom: serializer.fromJson<String>(json['effectiveFrom']),
      ratePaisePerLitre: serializer.fromJson<int>(json['ratePaisePerLitre']),
      createdAt: serializer.fromJson<DateTime>(json['createdAt']),
    );
  }
  @override
  Map<String, dynamic> toJson({ValueSerializer? serializer}) {
    serializer ??= driftRuntimeOptions.defaultSerializer;
    return <String, dynamic>{
      'id': serializer.toJson<String>(id),
      'milkItemId': serializer.toJson<String>(milkItemId),
      'effectiveFrom': serializer.toJson<String>(effectiveFrom),
      'ratePaisePerLitre': serializer.toJson<int>(ratePaisePerLitre),
      'createdAt': serializer.toJson<DateTime>(createdAt),
    };
  }

  RateRow copyWith({
    String? id,
    String? milkItemId,
    String? effectiveFrom,
    int? ratePaisePerLitre,
    DateTime? createdAt,
  }) => RateRow(
    id: id ?? this.id,
    milkItemId: milkItemId ?? this.milkItemId,
    effectiveFrom: effectiveFrom ?? this.effectiveFrom,
    ratePaisePerLitre: ratePaisePerLitre ?? this.ratePaisePerLitre,
    createdAt: createdAt ?? this.createdAt,
  );
  RateRow copyWithCompanion(RatesCompanion data) {
    return RateRow(
      id: data.id.present ? data.id.value : this.id,
      milkItemId: data.milkItemId.present ? data.milkItemId.value : this.milkItemId,
      effectiveFrom: data.effectiveFrom.present ? data.effectiveFrom.value : this.effectiveFrom,
      ratePaisePerLitre: data.ratePaisePerLitre.present ? data.ratePaisePerLitre.value : this.ratePaisePerLitre,
      createdAt: data.createdAt.present ? data.createdAt.value : this.createdAt,
    );
  }

  @override
  String toString() {
    return (StringBuffer('RateRow(')
          ..write('id: $id, ')
          ..write('milkItemId: $milkItemId, ')
          ..write('effectiveFrom: $effectiveFrom, ')
          ..write('ratePaisePerLitre: $ratePaisePerLitre, ')
          ..write('createdAt: $createdAt')
          ..write(')'))
        .toString();
  }

  @override
  int get hashCode => Object.hash(id, milkItemId, effectiveFrom, ratePaisePerLitre, createdAt);
  @override
  bool operator ==(Object other) =>
      identical(this, other) ||
      (other is RateRow &&
          other.id == this.id &&
          other.milkItemId == this.milkItemId &&
          other.effectiveFrom == this.effectiveFrom &&
          other.ratePaisePerLitre == this.ratePaisePerLitre &&
          other.createdAt == this.createdAt);
}

class RatesCompanion extends UpdateCompanion<RateRow> {
  final Value<String> id;
  final Value<String> milkItemId;
  final Value<String> effectiveFrom;
  final Value<int> ratePaisePerLitre;
  final Value<DateTime> createdAt;
  final Value<int> rowid;
  const RatesCompanion({
    this.id = const Value.absent(),
    this.milkItemId = const Value.absent(),
    this.effectiveFrom = const Value.absent(),
    this.ratePaisePerLitre = const Value.absent(),
    this.createdAt = const Value.absent(),
    this.rowid = const Value.absent(),
  });
  RatesCompanion.insert({
    required String id,
    required String milkItemId,
    required String effectiveFrom,
    required int ratePaisePerLitre,
    required DateTime createdAt,
    this.rowid = const Value.absent(),
  }) : id = Value(id),
       milkItemId = Value(milkItemId),
       effectiveFrom = Value(effectiveFrom),
       ratePaisePerLitre = Value(ratePaisePerLitre),
       createdAt = Value(createdAt);
  static Insertable<RateRow> custom({
    Expression<String>? id,
    Expression<String>? milkItemId,
    Expression<String>? effectiveFrom,
    Expression<int>? ratePaisePerLitre,
    Expression<DateTime>? createdAt,
    Expression<int>? rowid,
  }) {
    return RawValuesInsertable({
      if (id != null) 'id': id,
      if (milkItemId != null) 'milk_item_id': milkItemId,
      if (effectiveFrom != null) 'effective_from': effectiveFrom,
      if (ratePaisePerLitre != null) 'rate_paise_per_litre': ratePaisePerLitre,
      if (createdAt != null) 'created_at': createdAt,
      if (rowid != null) 'rowid': rowid,
    });
  }

  RatesCompanion copyWith({
    Value<String>? id,
    Value<String>? milkItemId,
    Value<String>? effectiveFrom,
    Value<int>? ratePaisePerLitre,
    Value<DateTime>? createdAt,
    Value<int>? rowid,
  }) {
    return RatesCompanion(
      id: id ?? this.id,
      milkItemId: milkItemId ?? this.milkItemId,
      effectiveFrom: effectiveFrom ?? this.effectiveFrom,
      ratePaisePerLitre: ratePaisePerLitre ?? this.ratePaisePerLitre,
      createdAt: createdAt ?? this.createdAt,
      rowid: rowid ?? this.rowid,
    );
  }

  @override
  Map<String, Expression> toColumns(bool nullToAbsent) {
    final map = <String, Expression>{};
    if (id.present) {
      map['id'] = Variable<String>(id.value);
    }
    if (milkItemId.present) {
      map['milk_item_id'] = Variable<String>(milkItemId.value);
    }
    if (effectiveFrom.present) {
      map['effective_from'] = Variable<String>(effectiveFrom.value);
    }
    if (ratePaisePerLitre.present) {
      map['rate_paise_per_litre'] = Variable<int>(ratePaisePerLitre.value);
    }
    if (createdAt.present) {
      map['created_at'] = Variable<DateTime>(createdAt.value);
    }
    if (rowid.present) {
      map['rowid'] = Variable<int>(rowid.value);
    }
    return map;
  }

  @override
  String toString() {
    return (StringBuffer('RatesCompanion(')
          ..write('id: $id, ')
          ..write('milkItemId: $milkItemId, ')
          ..write('effectiveFrom: $effectiveFrom, ')
          ..write('ratePaisePerLitre: $ratePaisePerLitre, ')
          ..write('createdAt: $createdAt, ')
          ..write('rowid: $rowid')
          ..write(')'))
        .toString();
  }
}

class $ScheduleVersionsTable extends ScheduleVersions with TableInfo<$ScheduleVersionsTable, ScheduleRow> {
  @override
  final GeneratedDatabase attachedDatabase;
  final String? _alias;
  $ScheduleVersionsTable(this.attachedDatabase, [this._alias]);
  static const VerificationMeta _idMeta = const VerificationMeta('id');
  @override
  late final GeneratedColumn<String> id = GeneratedColumn<String>(
    'id',
    aliasedName,
    false,
    type: DriftSqlType.string,
    requiredDuringInsert: true,
  );
  static const VerificationMeta _milkItemIdMeta = const VerificationMeta('milkItemId');
  @override
  late final GeneratedColumn<String> milkItemId = GeneratedColumn<String>(
    'milk_item_id',
    aliasedName,
    false,
    type: DriftSqlType.string,
    requiredDuringInsert: true,
    defaultConstraints: GeneratedColumn.constraintIsAlways('REFERENCES milk_items (id)'),
  );
  static const VerificationMeta _shiftMeta = const VerificationMeta('shift');
  @override
  late final GeneratedColumn<String> shift = GeneratedColumn<String>(
    'shift',
    aliasedName,
    false,
    type: DriftSqlType.string,
    requiredDuringInsert: true,
  );
  static const VerificationMeta _effectiveFromMeta = const VerificationMeta('effectiveFrom');
  @override
  late final GeneratedColumn<String> effectiveFrom = GeneratedColumn<String>(
    'effective_from',
    aliasedName,
    false,
    type: DriftSqlType.string,
    requiredDuringInsert: true,
  );
  static const VerificationMeta _expectedMlMeta = const VerificationMeta('expectedMl');
  @override
  late final GeneratedColumn<int> expectedMl = GeneratedColumn<int>(
    'expected_ml',
    aliasedName,
    false,
    type: DriftSqlType.int,
    requiredDuringInsert: true,
  );
  static const VerificationMeta _weekdayMaskMeta = const VerificationMeta('weekdayMask');
  @override
  late final GeneratedColumn<int> weekdayMask = GeneratedColumn<int>(
    'weekday_mask',
    aliasedName,
    false,
    type: DriftSqlType.int,
    requiredDuringInsert: false,
    defaultValue: const Constant(127),
  );
  static const VerificationMeta _activeMeta = const VerificationMeta('active');
  @override
  late final GeneratedColumn<bool> active = GeneratedColumn<bool>(
    'active',
    aliasedName,
    false,
    type: DriftSqlType.bool,
    requiredDuringInsert: false,
    defaultConstraints: GeneratedColumn.constraintIsAlways('CHECK ("active" IN (0, 1))'),
    defaultValue: const Constant(true),
  );
  @override
  List<GeneratedColumn> get $columns => [id, milkItemId, shift, effectiveFrom, expectedMl, weekdayMask, active];
  @override
  String get aliasedName => _alias ?? actualTableName;
  @override
  String get actualTableName => $name;
  static const String $name = 'schedule_versions';
  @override
  VerificationContext validateIntegrity(Insertable<ScheduleRow> instance, {bool isInserting = false}) {
    final context = VerificationContext();
    final data = instance.toColumns(true);
    if (data.containsKey('id')) {
      context.handle(_idMeta, id.isAcceptableOrUnknown(data['id']!, _idMeta));
    } else if (isInserting) {
      context.missing(_idMeta);
    }
    if (data.containsKey('milk_item_id')) {
      context.handle(_milkItemIdMeta, milkItemId.isAcceptableOrUnknown(data['milk_item_id']!, _milkItemIdMeta));
    } else if (isInserting) {
      context.missing(_milkItemIdMeta);
    }
    if (data.containsKey('shift')) {
      context.handle(_shiftMeta, shift.isAcceptableOrUnknown(data['shift']!, _shiftMeta));
    } else if (isInserting) {
      context.missing(_shiftMeta);
    }
    if (data.containsKey('effective_from')) {
      context.handle(
        _effectiveFromMeta,
        effectiveFrom.isAcceptableOrUnknown(data['effective_from']!, _effectiveFromMeta),
      );
    } else if (isInserting) {
      context.missing(_effectiveFromMeta);
    }
    if (data.containsKey('expected_ml')) {
      context.handle(_expectedMlMeta, expectedMl.isAcceptableOrUnknown(data['expected_ml']!, _expectedMlMeta));
    } else if (isInserting) {
      context.missing(_expectedMlMeta);
    }
    if (data.containsKey('weekday_mask')) {
      context.handle(_weekdayMaskMeta, weekdayMask.isAcceptableOrUnknown(data['weekday_mask']!, _weekdayMaskMeta));
    }
    if (data.containsKey('active')) {
      context.handle(_activeMeta, active.isAcceptableOrUnknown(data['active']!, _activeMeta));
    }
    return context;
  }

  @override
  Set<GeneratedColumn> get $primaryKey => {id};
  @override
  List<Set<GeneratedColumn>> get uniqueKeys => [
    {milkItemId, shift, effectiveFrom},
  ];
  @override
  ScheduleRow map(Map<String, dynamic> data, {String? tablePrefix}) {
    final effectivePrefix = tablePrefix != null ? '$tablePrefix.' : '';
    return ScheduleRow(
      id: attachedDatabase.typeMapping.read(DriftSqlType.string, data['${effectivePrefix}id'])!,
      milkItemId: attachedDatabase.typeMapping.read(DriftSqlType.string, data['${effectivePrefix}milk_item_id'])!,
      shift: attachedDatabase.typeMapping.read(DriftSqlType.string, data['${effectivePrefix}shift'])!,
      effectiveFrom: attachedDatabase.typeMapping.read(DriftSqlType.string, data['${effectivePrefix}effective_from'])!,
      expectedMl: attachedDatabase.typeMapping.read(DriftSqlType.int, data['${effectivePrefix}expected_ml'])!,
      weekdayMask: attachedDatabase.typeMapping.read(DriftSqlType.int, data['${effectivePrefix}weekday_mask'])!,
      active: attachedDatabase.typeMapping.read(DriftSqlType.bool, data['${effectivePrefix}active'])!,
    );
  }

  @override
  $ScheduleVersionsTable createAlias(String alias) {
    return $ScheduleVersionsTable(attachedDatabase, alias);
  }
}

class ScheduleRow extends DataClass implements Insertable<ScheduleRow> {
  final String id;
  final String milkItemId;
  final String shift;
  final String effectiveFrom;
  final int expectedMl;
  final int weekdayMask;
  final bool active;
  const ScheduleRow({
    required this.id,
    required this.milkItemId,
    required this.shift,
    required this.effectiveFrom,
    required this.expectedMl,
    required this.weekdayMask,
    required this.active,
  });
  @override
  Map<String, Expression> toColumns(bool nullToAbsent) {
    final map = <String, Expression>{};
    map['id'] = Variable<String>(id);
    map['milk_item_id'] = Variable<String>(milkItemId);
    map['shift'] = Variable<String>(shift);
    map['effective_from'] = Variable<String>(effectiveFrom);
    map['expected_ml'] = Variable<int>(expectedMl);
    map['weekday_mask'] = Variable<int>(weekdayMask);
    map['active'] = Variable<bool>(active);
    return map;
  }

  ScheduleVersionsCompanion toCompanion(bool nullToAbsent) {
    return ScheduleVersionsCompanion(
      id: Value(id),
      milkItemId: Value(milkItemId),
      shift: Value(shift),
      effectiveFrom: Value(effectiveFrom),
      expectedMl: Value(expectedMl),
      weekdayMask: Value(weekdayMask),
      active: Value(active),
    );
  }

  factory ScheduleRow.fromJson(Map<String, dynamic> json, {ValueSerializer? serializer}) {
    serializer ??= driftRuntimeOptions.defaultSerializer;
    return ScheduleRow(
      id: serializer.fromJson<String>(json['id']),
      milkItemId: serializer.fromJson<String>(json['milkItemId']),
      shift: serializer.fromJson<String>(json['shift']),
      effectiveFrom: serializer.fromJson<String>(json['effectiveFrom']),
      expectedMl: serializer.fromJson<int>(json['expectedMl']),
      weekdayMask: serializer.fromJson<int>(json['weekdayMask']),
      active: serializer.fromJson<bool>(json['active']),
    );
  }
  @override
  Map<String, dynamic> toJson({ValueSerializer? serializer}) {
    serializer ??= driftRuntimeOptions.defaultSerializer;
    return <String, dynamic>{
      'id': serializer.toJson<String>(id),
      'milkItemId': serializer.toJson<String>(milkItemId),
      'shift': serializer.toJson<String>(shift),
      'effectiveFrom': serializer.toJson<String>(effectiveFrom),
      'expectedMl': serializer.toJson<int>(expectedMl),
      'weekdayMask': serializer.toJson<int>(weekdayMask),
      'active': serializer.toJson<bool>(active),
    };
  }

  ScheduleRow copyWith({
    String? id,
    String? milkItemId,
    String? shift,
    String? effectiveFrom,
    int? expectedMl,
    int? weekdayMask,
    bool? active,
  }) => ScheduleRow(
    id: id ?? this.id,
    milkItemId: milkItemId ?? this.milkItemId,
    shift: shift ?? this.shift,
    effectiveFrom: effectiveFrom ?? this.effectiveFrom,
    expectedMl: expectedMl ?? this.expectedMl,
    weekdayMask: weekdayMask ?? this.weekdayMask,
    active: active ?? this.active,
  );
  ScheduleRow copyWithCompanion(ScheduleVersionsCompanion data) {
    return ScheduleRow(
      id: data.id.present ? data.id.value : this.id,
      milkItemId: data.milkItemId.present ? data.milkItemId.value : this.milkItemId,
      shift: data.shift.present ? data.shift.value : this.shift,
      effectiveFrom: data.effectiveFrom.present ? data.effectiveFrom.value : this.effectiveFrom,
      expectedMl: data.expectedMl.present ? data.expectedMl.value : this.expectedMl,
      weekdayMask: data.weekdayMask.present ? data.weekdayMask.value : this.weekdayMask,
      active: data.active.present ? data.active.value : this.active,
    );
  }

  @override
  String toString() {
    return (StringBuffer('ScheduleRow(')
          ..write('id: $id, ')
          ..write('milkItemId: $milkItemId, ')
          ..write('shift: $shift, ')
          ..write('effectiveFrom: $effectiveFrom, ')
          ..write('expectedMl: $expectedMl, ')
          ..write('weekdayMask: $weekdayMask, ')
          ..write('active: $active')
          ..write(')'))
        .toString();
  }

  @override
  int get hashCode => Object.hash(id, milkItemId, shift, effectiveFrom, expectedMl, weekdayMask, active);
  @override
  bool operator ==(Object other) =>
      identical(this, other) ||
      (other is ScheduleRow &&
          other.id == this.id &&
          other.milkItemId == this.milkItemId &&
          other.shift == this.shift &&
          other.effectiveFrom == this.effectiveFrom &&
          other.expectedMl == this.expectedMl &&
          other.weekdayMask == this.weekdayMask &&
          other.active == this.active);
}

class ScheduleVersionsCompanion extends UpdateCompanion<ScheduleRow> {
  final Value<String> id;
  final Value<String> milkItemId;
  final Value<String> shift;
  final Value<String> effectiveFrom;
  final Value<int> expectedMl;
  final Value<int> weekdayMask;
  final Value<bool> active;
  final Value<int> rowid;
  const ScheduleVersionsCompanion({
    this.id = const Value.absent(),
    this.milkItemId = const Value.absent(),
    this.shift = const Value.absent(),
    this.effectiveFrom = const Value.absent(),
    this.expectedMl = const Value.absent(),
    this.weekdayMask = const Value.absent(),
    this.active = const Value.absent(),
    this.rowid = const Value.absent(),
  });
  ScheduleVersionsCompanion.insert({
    required String id,
    required String milkItemId,
    required String shift,
    required String effectiveFrom,
    required int expectedMl,
    this.weekdayMask = const Value.absent(),
    this.active = const Value.absent(),
    this.rowid = const Value.absent(),
  }) : id = Value(id),
       milkItemId = Value(milkItemId),
       shift = Value(shift),
       effectiveFrom = Value(effectiveFrom),
       expectedMl = Value(expectedMl);
  static Insertable<ScheduleRow> custom({
    Expression<String>? id,
    Expression<String>? milkItemId,
    Expression<String>? shift,
    Expression<String>? effectiveFrom,
    Expression<int>? expectedMl,
    Expression<int>? weekdayMask,
    Expression<bool>? active,
    Expression<int>? rowid,
  }) {
    return RawValuesInsertable({
      if (id != null) 'id': id,
      if (milkItemId != null) 'milk_item_id': milkItemId,
      if (shift != null) 'shift': shift,
      if (effectiveFrom != null) 'effective_from': effectiveFrom,
      if (expectedMl != null) 'expected_ml': expectedMl,
      if (weekdayMask != null) 'weekday_mask': weekdayMask,
      if (active != null) 'active': active,
      if (rowid != null) 'rowid': rowid,
    });
  }

  ScheduleVersionsCompanion copyWith({
    Value<String>? id,
    Value<String>? milkItemId,
    Value<String>? shift,
    Value<String>? effectiveFrom,
    Value<int>? expectedMl,
    Value<int>? weekdayMask,
    Value<bool>? active,
    Value<int>? rowid,
  }) {
    return ScheduleVersionsCompanion(
      id: id ?? this.id,
      milkItemId: milkItemId ?? this.milkItemId,
      shift: shift ?? this.shift,
      effectiveFrom: effectiveFrom ?? this.effectiveFrom,
      expectedMl: expectedMl ?? this.expectedMl,
      weekdayMask: weekdayMask ?? this.weekdayMask,
      active: active ?? this.active,
      rowid: rowid ?? this.rowid,
    );
  }

  @override
  Map<String, Expression> toColumns(bool nullToAbsent) {
    final map = <String, Expression>{};
    if (id.present) {
      map['id'] = Variable<String>(id.value);
    }
    if (milkItemId.present) {
      map['milk_item_id'] = Variable<String>(milkItemId.value);
    }
    if (shift.present) {
      map['shift'] = Variable<String>(shift.value);
    }
    if (effectiveFrom.present) {
      map['effective_from'] = Variable<String>(effectiveFrom.value);
    }
    if (expectedMl.present) {
      map['expected_ml'] = Variable<int>(expectedMl.value);
    }
    if (weekdayMask.present) {
      map['weekday_mask'] = Variable<int>(weekdayMask.value);
    }
    if (active.present) {
      map['active'] = Variable<bool>(active.value);
    }
    if (rowid.present) {
      map['rowid'] = Variable<int>(rowid.value);
    }
    return map;
  }

  @override
  String toString() {
    return (StringBuffer('ScheduleVersionsCompanion(')
          ..write('id: $id, ')
          ..write('milkItemId: $milkItemId, ')
          ..write('shift: $shift, ')
          ..write('effectiveFrom: $effectiveFrom, ')
          ..write('expectedMl: $expectedMl, ')
          ..write('weekdayMask: $weekdayMask, ')
          ..write('active: $active, ')
          ..write('rowid: $rowid')
          ..write(')'))
        .toString();
  }
}

class $PausesTable extends Pauses with TableInfo<$PausesTable, PauseRow> {
  @override
  final GeneratedDatabase attachedDatabase;
  final String? _alias;
  $PausesTable(this.attachedDatabase, [this._alias]);
  static const VerificationMeta _idMeta = const VerificationMeta('id');
  @override
  late final GeneratedColumn<String> id = GeneratedColumn<String>(
    'id',
    aliasedName,
    false,
    type: DriftSqlType.string,
    requiredDuringInsert: true,
  );
  static const VerificationMeta _milkItemIdMeta = const VerificationMeta('milkItemId');
  @override
  late final GeneratedColumn<String> milkItemId = GeneratedColumn<String>(
    'milk_item_id',
    aliasedName,
    false,
    type: DriftSqlType.string,
    requiredDuringInsert: true,
    defaultConstraints: GeneratedColumn.constraintIsAlways('REFERENCES milk_items (id)'),
  );
  static const VerificationMeta _startDateMeta = const VerificationMeta('startDate');
  @override
  late final GeneratedColumn<String> startDate = GeneratedColumn<String>(
    'start_date',
    aliasedName,
    false,
    type: DriftSqlType.string,
    requiredDuringInsert: true,
  );
  static const VerificationMeta _endDateMeta = const VerificationMeta('endDate');
  @override
  late final GeneratedColumn<String> endDate = GeneratedColumn<String>(
    'end_date',
    aliasedName,
    false,
    type: DriftSqlType.string,
    requiredDuringInsert: true,
  );
  static const VerificationMeta _noteMeta = const VerificationMeta('note');
  @override
  late final GeneratedColumn<String> note = GeneratedColumn<String>(
    'note',
    aliasedName,
    true,
    type: DriftSqlType.string,
    requiredDuringInsert: false,
  );
  @override
  List<GeneratedColumn> get $columns => [id, milkItemId, startDate, endDate, note];
  @override
  String get aliasedName => _alias ?? actualTableName;
  @override
  String get actualTableName => $name;
  static const String $name = 'pauses';
  @override
  VerificationContext validateIntegrity(Insertable<PauseRow> instance, {bool isInserting = false}) {
    final context = VerificationContext();
    final data = instance.toColumns(true);
    if (data.containsKey('id')) {
      context.handle(_idMeta, id.isAcceptableOrUnknown(data['id']!, _idMeta));
    } else if (isInserting) {
      context.missing(_idMeta);
    }
    if (data.containsKey('milk_item_id')) {
      context.handle(_milkItemIdMeta, milkItemId.isAcceptableOrUnknown(data['milk_item_id']!, _milkItemIdMeta));
    } else if (isInserting) {
      context.missing(_milkItemIdMeta);
    }
    if (data.containsKey('start_date')) {
      context.handle(_startDateMeta, startDate.isAcceptableOrUnknown(data['start_date']!, _startDateMeta));
    } else if (isInserting) {
      context.missing(_startDateMeta);
    }
    if (data.containsKey('end_date')) {
      context.handle(_endDateMeta, endDate.isAcceptableOrUnknown(data['end_date']!, _endDateMeta));
    } else if (isInserting) {
      context.missing(_endDateMeta);
    }
    if (data.containsKey('note')) {
      context.handle(_noteMeta, note.isAcceptableOrUnknown(data['note']!, _noteMeta));
    }
    return context;
  }

  @override
  Set<GeneratedColumn> get $primaryKey => {id};
  @override
  PauseRow map(Map<String, dynamic> data, {String? tablePrefix}) {
    final effectivePrefix = tablePrefix != null ? '$tablePrefix.' : '';
    return PauseRow(
      id: attachedDatabase.typeMapping.read(DriftSqlType.string, data['${effectivePrefix}id'])!,
      milkItemId: attachedDatabase.typeMapping.read(DriftSqlType.string, data['${effectivePrefix}milk_item_id'])!,
      startDate: attachedDatabase.typeMapping.read(DriftSqlType.string, data['${effectivePrefix}start_date'])!,
      endDate: attachedDatabase.typeMapping.read(DriftSqlType.string, data['${effectivePrefix}end_date'])!,
      note: attachedDatabase.typeMapping.read(DriftSqlType.string, data['${effectivePrefix}note']),
    );
  }

  @override
  $PausesTable createAlias(String alias) {
    return $PausesTable(attachedDatabase, alias);
  }
}

class PauseRow extends DataClass implements Insertable<PauseRow> {
  final String id;
  final String milkItemId;
  final String startDate;
  final String endDate;
  final String? note;
  const PauseRow({
    required this.id,
    required this.milkItemId,
    required this.startDate,
    required this.endDate,
    this.note,
  });
  @override
  Map<String, Expression> toColumns(bool nullToAbsent) {
    final map = <String, Expression>{};
    map['id'] = Variable<String>(id);
    map['milk_item_id'] = Variable<String>(milkItemId);
    map['start_date'] = Variable<String>(startDate);
    map['end_date'] = Variable<String>(endDate);
    if (!nullToAbsent || note != null) {
      map['note'] = Variable<String>(note);
    }
    return map;
  }

  PausesCompanion toCompanion(bool nullToAbsent) {
    return PausesCompanion(
      id: Value(id),
      milkItemId: Value(milkItemId),
      startDate: Value(startDate),
      endDate: Value(endDate),
      note: note == null && nullToAbsent ? const Value.absent() : Value(note),
    );
  }

  factory PauseRow.fromJson(Map<String, dynamic> json, {ValueSerializer? serializer}) {
    serializer ??= driftRuntimeOptions.defaultSerializer;
    return PauseRow(
      id: serializer.fromJson<String>(json['id']),
      milkItemId: serializer.fromJson<String>(json['milkItemId']),
      startDate: serializer.fromJson<String>(json['startDate']),
      endDate: serializer.fromJson<String>(json['endDate']),
      note: serializer.fromJson<String?>(json['note']),
    );
  }
  @override
  Map<String, dynamic> toJson({ValueSerializer? serializer}) {
    serializer ??= driftRuntimeOptions.defaultSerializer;
    return <String, dynamic>{
      'id': serializer.toJson<String>(id),
      'milkItemId': serializer.toJson<String>(milkItemId),
      'startDate': serializer.toJson<String>(startDate),
      'endDate': serializer.toJson<String>(endDate),
      'note': serializer.toJson<String?>(note),
    };
  }

  PauseRow copyWith({
    String? id,
    String? milkItemId,
    String? startDate,
    String? endDate,
    Value<String?> note = const Value.absent(),
  }) => PauseRow(
    id: id ?? this.id,
    milkItemId: milkItemId ?? this.milkItemId,
    startDate: startDate ?? this.startDate,
    endDate: endDate ?? this.endDate,
    note: note.present ? note.value : this.note,
  );
  PauseRow copyWithCompanion(PausesCompanion data) {
    return PauseRow(
      id: data.id.present ? data.id.value : this.id,
      milkItemId: data.milkItemId.present ? data.milkItemId.value : this.milkItemId,
      startDate: data.startDate.present ? data.startDate.value : this.startDate,
      endDate: data.endDate.present ? data.endDate.value : this.endDate,
      note: data.note.present ? data.note.value : this.note,
    );
  }

  @override
  String toString() {
    return (StringBuffer('PauseRow(')
          ..write('id: $id, ')
          ..write('milkItemId: $milkItemId, ')
          ..write('startDate: $startDate, ')
          ..write('endDate: $endDate, ')
          ..write('note: $note')
          ..write(')'))
        .toString();
  }

  @override
  int get hashCode => Object.hash(id, milkItemId, startDate, endDate, note);
  @override
  bool operator ==(Object other) =>
      identical(this, other) ||
      (other is PauseRow &&
          other.id == this.id &&
          other.milkItemId == this.milkItemId &&
          other.startDate == this.startDate &&
          other.endDate == this.endDate &&
          other.note == this.note);
}

class PausesCompanion extends UpdateCompanion<PauseRow> {
  final Value<String> id;
  final Value<String> milkItemId;
  final Value<String> startDate;
  final Value<String> endDate;
  final Value<String?> note;
  final Value<int> rowid;
  const PausesCompanion({
    this.id = const Value.absent(),
    this.milkItemId = const Value.absent(),
    this.startDate = const Value.absent(),
    this.endDate = const Value.absent(),
    this.note = const Value.absent(),
    this.rowid = const Value.absent(),
  });
  PausesCompanion.insert({
    required String id,
    required String milkItemId,
    required String startDate,
    required String endDate,
    this.note = const Value.absent(),
    this.rowid = const Value.absent(),
  }) : id = Value(id),
       milkItemId = Value(milkItemId),
       startDate = Value(startDate),
       endDate = Value(endDate);
  static Insertable<PauseRow> custom({
    Expression<String>? id,
    Expression<String>? milkItemId,
    Expression<String>? startDate,
    Expression<String>? endDate,
    Expression<String>? note,
    Expression<int>? rowid,
  }) {
    return RawValuesInsertable({
      if (id != null) 'id': id,
      if (milkItemId != null) 'milk_item_id': milkItemId,
      if (startDate != null) 'start_date': startDate,
      if (endDate != null) 'end_date': endDate,
      if (note != null) 'note': note,
      if (rowid != null) 'rowid': rowid,
    });
  }

  PausesCompanion copyWith({
    Value<String>? id,
    Value<String>? milkItemId,
    Value<String>? startDate,
    Value<String>? endDate,
    Value<String?>? note,
    Value<int>? rowid,
  }) {
    return PausesCompanion(
      id: id ?? this.id,
      milkItemId: milkItemId ?? this.milkItemId,
      startDate: startDate ?? this.startDate,
      endDate: endDate ?? this.endDate,
      note: note ?? this.note,
      rowid: rowid ?? this.rowid,
    );
  }

  @override
  Map<String, Expression> toColumns(bool nullToAbsent) {
    final map = <String, Expression>{};
    if (id.present) {
      map['id'] = Variable<String>(id.value);
    }
    if (milkItemId.present) {
      map['milk_item_id'] = Variable<String>(milkItemId.value);
    }
    if (startDate.present) {
      map['start_date'] = Variable<String>(startDate.value);
    }
    if (endDate.present) {
      map['end_date'] = Variable<String>(endDate.value);
    }
    if (note.present) {
      map['note'] = Variable<String>(note.value);
    }
    if (rowid.present) {
      map['rowid'] = Variable<int>(rowid.value);
    }
    return map;
  }

  @override
  String toString() {
    return (StringBuffer('PausesCompanion(')
          ..write('id: $id, ')
          ..write('milkItemId: $milkItemId, ')
          ..write('startDate: $startDate, ')
          ..write('endDate: $endDate, ')
          ..write('note: $note, ')
          ..write('rowid: $rowid')
          ..write(')'))
        .toString();
  }
}

class $DeliveryEntriesTable extends DeliveryEntries with TableInfo<$DeliveryEntriesTable, DeliveryEntry> {
  @override
  final GeneratedDatabase attachedDatabase;
  final String? _alias;
  $DeliveryEntriesTable(this.attachedDatabase, [this._alias]);
  static const VerificationMeta _idMeta = const VerificationMeta('id');
  @override
  late final GeneratedColumn<String> id = GeneratedColumn<String>(
    'id',
    aliasedName,
    false,
    type: DriftSqlType.string,
    requiredDuringInsert: true,
  );
  static const VerificationMeta _milkItemIdMeta = const VerificationMeta('milkItemId');
  @override
  late final GeneratedColumn<String> milkItemId = GeneratedColumn<String>(
    'milk_item_id',
    aliasedName,
    false,
    type: DriftSqlType.string,
    requiredDuringInsert: true,
    defaultConstraints: GeneratedColumn.constraintIsAlways('REFERENCES milk_items (id)'),
  );
  static const VerificationMeta _businessDateMeta = const VerificationMeta('businessDate');
  @override
  late final GeneratedColumn<String> businessDate = GeneratedColumn<String>(
    'business_date',
    aliasedName,
    false,
    type: DriftSqlType.string,
    requiredDuringInsert: true,
  );
  static const VerificationMeta _shiftMeta = const VerificationMeta('shift');
  @override
  late final GeneratedColumn<String> shift = GeneratedColumn<String>(
    'shift',
    aliasedName,
    false,
    type: DriftSqlType.string,
    requiredDuringInsert: true,
  );
  static const VerificationMeta _kindMeta = const VerificationMeta('kind');
  @override
  late final GeneratedColumn<String> kind = GeneratedColumn<String>(
    'kind',
    aliasedName,
    false,
    type: DriftSqlType.string,
    requiredDuringInsert: true,
  );
  static const VerificationMeta _statusMeta = const VerificationMeta('status');
  @override
  late final GeneratedColumn<String> status = GeneratedColumn<String>(
    'status',
    aliasedName,
    false,
    type: DriftSqlType.string,
    requiredDuringInsert: true,
  );
  static const VerificationMeta _quantityMlMeta = const VerificationMeta('quantityMl');
  @override
  late final GeneratedColumn<int> quantityMl = GeneratedColumn<int>(
    'quantity_ml',
    aliasedName,
    false,
    type: DriftSqlType.int,
    requiredDuringInsert: true,
  );
  static const VerificationMeta _snapshotRatePaisePerLitreMeta = const VerificationMeta('snapshotRatePaisePerLitre');
  @override
  late final GeneratedColumn<int> snapshotRatePaisePerLitre = GeneratedColumn<int>(
    'snapshot_rate_paise_per_litre',
    aliasedName,
    true,
    type: DriftSqlType.int,
    requiredDuringInsert: false,
  );
  static const VerificationMeta _amountPaiseMeta = const VerificationMeta('amountPaise');
  @override
  late final GeneratedColumn<int> amountPaise = GeneratedColumn<int>(
    'amount_paise',
    aliasedName,
    false,
    type: DriftSqlType.int,
    requiredDuringInsert: true,
  );
  static const VerificationMeta _noteMeta = const VerificationMeta('note');
  @override
  late final GeneratedColumn<String> note = GeneratedColumn<String>(
    'note',
    aliasedName,
    true,
    type: DriftSqlType.string,
    requiredDuringInsert: false,
  );
  static const VerificationMeta _voidedAtMeta = const VerificationMeta('voidedAt');
  @override
  late final GeneratedColumn<DateTime> voidedAt = GeneratedColumn<DateTime>(
    'voided_at',
    aliasedName,
    true,
    type: DriftSqlType.dateTime,
    requiredDuringInsert: false,
  );
  static const VerificationMeta _revisionMeta = const VerificationMeta('revision');
  @override
  late final GeneratedColumn<int> revision = GeneratedColumn<int>(
    'revision',
    aliasedName,
    false,
    type: DriftSqlType.int,
    requiredDuringInsert: false,
    defaultValue: const Constant(1),
  );
  static const VerificationMeta _createdAtMeta = const VerificationMeta('createdAt');
  @override
  late final GeneratedColumn<DateTime> createdAt = GeneratedColumn<DateTime>(
    'created_at',
    aliasedName,
    false,
    type: DriftSqlType.dateTime,
    requiredDuringInsert: true,
  );
  static const VerificationMeta _updatedAtMeta = const VerificationMeta('updatedAt');
  @override
  late final GeneratedColumn<DateTime> updatedAt = GeneratedColumn<DateTime>(
    'updated_at',
    aliasedName,
    false,
    type: DriftSqlType.dateTime,
    requiredDuringInsert: true,
  );
  @override
  List<GeneratedColumn> get $columns => [
    id,
    milkItemId,
    businessDate,
    shift,
    kind,
    status,
    quantityMl,
    snapshotRatePaisePerLitre,
    amountPaise,
    note,
    voidedAt,
    revision,
    createdAt,
    updatedAt,
  ];
  @override
  String get aliasedName => _alias ?? actualTableName;
  @override
  String get actualTableName => $name;
  static const String $name = 'delivery_entries';
  @override
  VerificationContext validateIntegrity(Insertable<DeliveryEntry> instance, {bool isInserting = false}) {
    final context = VerificationContext();
    final data = instance.toColumns(true);
    if (data.containsKey('id')) {
      context.handle(_idMeta, id.isAcceptableOrUnknown(data['id']!, _idMeta));
    } else if (isInserting) {
      context.missing(_idMeta);
    }
    if (data.containsKey('milk_item_id')) {
      context.handle(_milkItemIdMeta, milkItemId.isAcceptableOrUnknown(data['milk_item_id']!, _milkItemIdMeta));
    } else if (isInserting) {
      context.missing(_milkItemIdMeta);
    }
    if (data.containsKey('business_date')) {
      context.handle(_businessDateMeta, businessDate.isAcceptableOrUnknown(data['business_date']!, _businessDateMeta));
    } else if (isInserting) {
      context.missing(_businessDateMeta);
    }
    if (data.containsKey('shift')) {
      context.handle(_shiftMeta, shift.isAcceptableOrUnknown(data['shift']!, _shiftMeta));
    } else if (isInserting) {
      context.missing(_shiftMeta);
    }
    if (data.containsKey('kind')) {
      context.handle(_kindMeta, kind.isAcceptableOrUnknown(data['kind']!, _kindMeta));
    } else if (isInserting) {
      context.missing(_kindMeta);
    }
    if (data.containsKey('status')) {
      context.handle(_statusMeta, status.isAcceptableOrUnknown(data['status']!, _statusMeta));
    } else if (isInserting) {
      context.missing(_statusMeta);
    }
    if (data.containsKey('quantity_ml')) {
      context.handle(_quantityMlMeta, quantityMl.isAcceptableOrUnknown(data['quantity_ml']!, _quantityMlMeta));
    } else if (isInserting) {
      context.missing(_quantityMlMeta);
    }
    if (data.containsKey('snapshot_rate_paise_per_litre')) {
      context.handle(
        _snapshotRatePaisePerLitreMeta,
        snapshotRatePaisePerLitre.isAcceptableOrUnknown(
          data['snapshot_rate_paise_per_litre']!,
          _snapshotRatePaisePerLitreMeta,
        ),
      );
    }
    if (data.containsKey('amount_paise')) {
      context.handle(_amountPaiseMeta, amountPaise.isAcceptableOrUnknown(data['amount_paise']!, _amountPaiseMeta));
    } else if (isInserting) {
      context.missing(_amountPaiseMeta);
    }
    if (data.containsKey('note')) {
      context.handle(_noteMeta, note.isAcceptableOrUnknown(data['note']!, _noteMeta));
    }
    if (data.containsKey('voided_at')) {
      context.handle(_voidedAtMeta, voidedAt.isAcceptableOrUnknown(data['voided_at']!, _voidedAtMeta));
    }
    if (data.containsKey('revision')) {
      context.handle(_revisionMeta, revision.isAcceptableOrUnknown(data['revision']!, _revisionMeta));
    }
    if (data.containsKey('created_at')) {
      context.handle(_createdAtMeta, createdAt.isAcceptableOrUnknown(data['created_at']!, _createdAtMeta));
    } else if (isInserting) {
      context.missing(_createdAtMeta);
    }
    if (data.containsKey('updated_at')) {
      context.handle(_updatedAtMeta, updatedAt.isAcceptableOrUnknown(data['updated_at']!, _updatedAtMeta));
    } else if (isInserting) {
      context.missing(_updatedAtMeta);
    }
    return context;
  }

  @override
  Set<GeneratedColumn> get $primaryKey => {id};
  @override
  DeliveryEntry map(Map<String, dynamic> data, {String? tablePrefix}) {
    final effectivePrefix = tablePrefix != null ? '$tablePrefix.' : '';
    return DeliveryEntry(
      id: attachedDatabase.typeMapping.read(DriftSqlType.string, data['${effectivePrefix}id'])!,
      milkItemId: attachedDatabase.typeMapping.read(DriftSqlType.string, data['${effectivePrefix}milk_item_id'])!,
      businessDate: attachedDatabase.typeMapping.read(DriftSqlType.string, data['${effectivePrefix}business_date'])!,
      shift: attachedDatabase.typeMapping.read(DriftSqlType.string, data['${effectivePrefix}shift'])!,
      kind: attachedDatabase.typeMapping.read(DriftSqlType.string, data['${effectivePrefix}kind'])!,
      status: attachedDatabase.typeMapping.read(DriftSqlType.string, data['${effectivePrefix}status'])!,
      quantityMl: attachedDatabase.typeMapping.read(DriftSqlType.int, data['${effectivePrefix}quantity_ml'])!,
      snapshotRatePaisePerLitre: attachedDatabase.typeMapping.read(
        DriftSqlType.int,
        data['${effectivePrefix}snapshot_rate_paise_per_litre'],
      ),
      amountPaise: attachedDatabase.typeMapping.read(DriftSqlType.int, data['${effectivePrefix}amount_paise'])!,
      note: attachedDatabase.typeMapping.read(DriftSqlType.string, data['${effectivePrefix}note']),
      voidedAt: attachedDatabase.typeMapping.read(DriftSqlType.dateTime, data['${effectivePrefix}voided_at']),
      revision: attachedDatabase.typeMapping.read(DriftSqlType.int, data['${effectivePrefix}revision'])!,
      createdAt: attachedDatabase.typeMapping.read(DriftSqlType.dateTime, data['${effectivePrefix}created_at'])!,
      updatedAt: attachedDatabase.typeMapping.read(DriftSqlType.dateTime, data['${effectivePrefix}updated_at'])!,
    );
  }

  @override
  $DeliveryEntriesTable createAlias(String alias) {
    return $DeliveryEntriesTable(attachedDatabase, alias);
  }
}

class DeliveryEntry extends DataClass implements Insertable<DeliveryEntry> {
  final String id;
  final String milkItemId;
  final String businessDate;
  final String shift;
  final String kind;
  final String status;
  final int quantityMl;
  final int? snapshotRatePaisePerLitre;
  final int amountPaise;
  final String? note;
  final DateTime? voidedAt;
  final int revision;
  final DateTime createdAt;
  final DateTime updatedAt;
  const DeliveryEntry({
    required this.id,
    required this.milkItemId,
    required this.businessDate,
    required this.shift,
    required this.kind,
    required this.status,
    required this.quantityMl,
    this.snapshotRatePaisePerLitre,
    required this.amountPaise,
    this.note,
    this.voidedAt,
    required this.revision,
    required this.createdAt,
    required this.updatedAt,
  });
  @override
  Map<String, Expression> toColumns(bool nullToAbsent) {
    final map = <String, Expression>{};
    map['id'] = Variable<String>(id);
    map['milk_item_id'] = Variable<String>(milkItemId);
    map['business_date'] = Variable<String>(businessDate);
    map['shift'] = Variable<String>(shift);
    map['kind'] = Variable<String>(kind);
    map['status'] = Variable<String>(status);
    map['quantity_ml'] = Variable<int>(quantityMl);
    if (!nullToAbsent || snapshotRatePaisePerLitre != null) {
      map['snapshot_rate_paise_per_litre'] = Variable<int>(snapshotRatePaisePerLitre);
    }
    map['amount_paise'] = Variable<int>(amountPaise);
    if (!nullToAbsent || note != null) {
      map['note'] = Variable<String>(note);
    }
    if (!nullToAbsent || voidedAt != null) {
      map['voided_at'] = Variable<DateTime>(voidedAt);
    }
    map['revision'] = Variable<int>(revision);
    map['created_at'] = Variable<DateTime>(createdAt);
    map['updated_at'] = Variable<DateTime>(updatedAt);
    return map;
  }

  DeliveryEntriesCompanion toCompanion(bool nullToAbsent) {
    return DeliveryEntriesCompanion(
      id: Value(id),
      milkItemId: Value(milkItemId),
      businessDate: Value(businessDate),
      shift: Value(shift),
      kind: Value(kind),
      status: Value(status),
      quantityMl: Value(quantityMl),
      snapshotRatePaisePerLitre: snapshotRatePaisePerLitre == null && nullToAbsent
          ? const Value.absent()
          : Value(snapshotRatePaisePerLitre),
      amountPaise: Value(amountPaise),
      note: note == null && nullToAbsent ? const Value.absent() : Value(note),
      voidedAt: voidedAt == null && nullToAbsent ? const Value.absent() : Value(voidedAt),
      revision: Value(revision),
      createdAt: Value(createdAt),
      updatedAt: Value(updatedAt),
    );
  }

  factory DeliveryEntry.fromJson(Map<String, dynamic> json, {ValueSerializer? serializer}) {
    serializer ??= driftRuntimeOptions.defaultSerializer;
    return DeliveryEntry(
      id: serializer.fromJson<String>(json['id']),
      milkItemId: serializer.fromJson<String>(json['milkItemId']),
      businessDate: serializer.fromJson<String>(json['businessDate']),
      shift: serializer.fromJson<String>(json['shift']),
      kind: serializer.fromJson<String>(json['kind']),
      status: serializer.fromJson<String>(json['status']),
      quantityMl: serializer.fromJson<int>(json['quantityMl']),
      snapshotRatePaisePerLitre: serializer.fromJson<int?>(json['snapshotRatePaisePerLitre']),
      amountPaise: serializer.fromJson<int>(json['amountPaise']),
      note: serializer.fromJson<String?>(json['note']),
      voidedAt: serializer.fromJson<DateTime?>(json['voidedAt']),
      revision: serializer.fromJson<int>(json['revision']),
      createdAt: serializer.fromJson<DateTime>(json['createdAt']),
      updatedAt: serializer.fromJson<DateTime>(json['updatedAt']),
    );
  }
  @override
  Map<String, dynamic> toJson({ValueSerializer? serializer}) {
    serializer ??= driftRuntimeOptions.defaultSerializer;
    return <String, dynamic>{
      'id': serializer.toJson<String>(id),
      'milkItemId': serializer.toJson<String>(milkItemId),
      'businessDate': serializer.toJson<String>(businessDate),
      'shift': serializer.toJson<String>(shift),
      'kind': serializer.toJson<String>(kind),
      'status': serializer.toJson<String>(status),
      'quantityMl': serializer.toJson<int>(quantityMl),
      'snapshotRatePaisePerLitre': serializer.toJson<int?>(snapshotRatePaisePerLitre),
      'amountPaise': serializer.toJson<int>(amountPaise),
      'note': serializer.toJson<String?>(note),
      'voidedAt': serializer.toJson<DateTime?>(voidedAt),
      'revision': serializer.toJson<int>(revision),
      'createdAt': serializer.toJson<DateTime>(createdAt),
      'updatedAt': serializer.toJson<DateTime>(updatedAt),
    };
  }

  DeliveryEntry copyWith({
    String? id,
    String? milkItemId,
    String? businessDate,
    String? shift,
    String? kind,
    String? status,
    int? quantityMl,
    Value<int?> snapshotRatePaisePerLitre = const Value.absent(),
    int? amountPaise,
    Value<String?> note = const Value.absent(),
    Value<DateTime?> voidedAt = const Value.absent(),
    int? revision,
    DateTime? createdAt,
    DateTime? updatedAt,
  }) => DeliveryEntry(
    id: id ?? this.id,
    milkItemId: milkItemId ?? this.milkItemId,
    businessDate: businessDate ?? this.businessDate,
    shift: shift ?? this.shift,
    kind: kind ?? this.kind,
    status: status ?? this.status,
    quantityMl: quantityMl ?? this.quantityMl,
    snapshotRatePaisePerLitre: snapshotRatePaisePerLitre.present
        ? snapshotRatePaisePerLitre.value
        : this.snapshotRatePaisePerLitre,
    amountPaise: amountPaise ?? this.amountPaise,
    note: note.present ? note.value : this.note,
    voidedAt: voidedAt.present ? voidedAt.value : this.voidedAt,
    revision: revision ?? this.revision,
    createdAt: createdAt ?? this.createdAt,
    updatedAt: updatedAt ?? this.updatedAt,
  );
  DeliveryEntry copyWithCompanion(DeliveryEntriesCompanion data) {
    return DeliveryEntry(
      id: data.id.present ? data.id.value : this.id,
      milkItemId: data.milkItemId.present ? data.milkItemId.value : this.milkItemId,
      businessDate: data.businessDate.present ? data.businessDate.value : this.businessDate,
      shift: data.shift.present ? data.shift.value : this.shift,
      kind: data.kind.present ? data.kind.value : this.kind,
      status: data.status.present ? data.status.value : this.status,
      quantityMl: data.quantityMl.present ? data.quantityMl.value : this.quantityMl,
      snapshotRatePaisePerLitre: data.snapshotRatePaisePerLitre.present
          ? data.snapshotRatePaisePerLitre.value
          : this.snapshotRatePaisePerLitre,
      amountPaise: data.amountPaise.present ? data.amountPaise.value : this.amountPaise,
      note: data.note.present ? data.note.value : this.note,
      voidedAt: data.voidedAt.present ? data.voidedAt.value : this.voidedAt,
      revision: data.revision.present ? data.revision.value : this.revision,
      createdAt: data.createdAt.present ? data.createdAt.value : this.createdAt,
      updatedAt: data.updatedAt.present ? data.updatedAt.value : this.updatedAt,
    );
  }

  @override
  String toString() {
    return (StringBuffer('DeliveryEntry(')
          ..write('id: $id, ')
          ..write('milkItemId: $milkItemId, ')
          ..write('businessDate: $businessDate, ')
          ..write('shift: $shift, ')
          ..write('kind: $kind, ')
          ..write('status: $status, ')
          ..write('quantityMl: $quantityMl, ')
          ..write('snapshotRatePaisePerLitre: $snapshotRatePaisePerLitre, ')
          ..write('amountPaise: $amountPaise, ')
          ..write('note: $note, ')
          ..write('voidedAt: $voidedAt, ')
          ..write('revision: $revision, ')
          ..write('createdAt: $createdAt, ')
          ..write('updatedAt: $updatedAt')
          ..write(')'))
        .toString();
  }

  @override
  int get hashCode => Object.hash(
    id,
    milkItemId,
    businessDate,
    shift,
    kind,
    status,
    quantityMl,
    snapshotRatePaisePerLitre,
    amountPaise,
    note,
    voidedAt,
    revision,
    createdAt,
    updatedAt,
  );
  @override
  bool operator ==(Object other) =>
      identical(this, other) ||
      (other is DeliveryEntry &&
          other.id == this.id &&
          other.milkItemId == this.milkItemId &&
          other.businessDate == this.businessDate &&
          other.shift == this.shift &&
          other.kind == this.kind &&
          other.status == this.status &&
          other.quantityMl == this.quantityMl &&
          other.snapshotRatePaisePerLitre == this.snapshotRatePaisePerLitre &&
          other.amountPaise == this.amountPaise &&
          other.note == this.note &&
          other.voidedAt == this.voidedAt &&
          other.revision == this.revision &&
          other.createdAt == this.createdAt &&
          other.updatedAt == this.updatedAt);
}

class DeliveryEntriesCompanion extends UpdateCompanion<DeliveryEntry> {
  final Value<String> id;
  final Value<String> milkItemId;
  final Value<String> businessDate;
  final Value<String> shift;
  final Value<String> kind;
  final Value<String> status;
  final Value<int> quantityMl;
  final Value<int?> snapshotRatePaisePerLitre;
  final Value<int> amountPaise;
  final Value<String?> note;
  final Value<DateTime?> voidedAt;
  final Value<int> revision;
  final Value<DateTime> createdAt;
  final Value<DateTime> updatedAt;
  final Value<int> rowid;
  const DeliveryEntriesCompanion({
    this.id = const Value.absent(),
    this.milkItemId = const Value.absent(),
    this.businessDate = const Value.absent(),
    this.shift = const Value.absent(),
    this.kind = const Value.absent(),
    this.status = const Value.absent(),
    this.quantityMl = const Value.absent(),
    this.snapshotRatePaisePerLitre = const Value.absent(),
    this.amountPaise = const Value.absent(),
    this.note = const Value.absent(),
    this.voidedAt = const Value.absent(),
    this.revision = const Value.absent(),
    this.createdAt = const Value.absent(),
    this.updatedAt = const Value.absent(),
    this.rowid = const Value.absent(),
  });
  DeliveryEntriesCompanion.insert({
    required String id,
    required String milkItemId,
    required String businessDate,
    required String shift,
    required String kind,
    required String status,
    required int quantityMl,
    this.snapshotRatePaisePerLitre = const Value.absent(),
    required int amountPaise,
    this.note = const Value.absent(),
    this.voidedAt = const Value.absent(),
    this.revision = const Value.absent(),
    required DateTime createdAt,
    required DateTime updatedAt,
    this.rowid = const Value.absent(),
  }) : id = Value(id),
       milkItemId = Value(milkItemId),
       businessDate = Value(businessDate),
       shift = Value(shift),
       kind = Value(kind),
       status = Value(status),
       quantityMl = Value(quantityMl),
       amountPaise = Value(amountPaise),
       createdAt = Value(createdAt),
       updatedAt = Value(updatedAt);
  static Insertable<DeliveryEntry> custom({
    Expression<String>? id,
    Expression<String>? milkItemId,
    Expression<String>? businessDate,
    Expression<String>? shift,
    Expression<String>? kind,
    Expression<String>? status,
    Expression<int>? quantityMl,
    Expression<int>? snapshotRatePaisePerLitre,
    Expression<int>? amountPaise,
    Expression<String>? note,
    Expression<DateTime>? voidedAt,
    Expression<int>? revision,
    Expression<DateTime>? createdAt,
    Expression<DateTime>? updatedAt,
    Expression<int>? rowid,
  }) {
    return RawValuesInsertable({
      if (id != null) 'id': id,
      if (milkItemId != null) 'milk_item_id': milkItemId,
      if (businessDate != null) 'business_date': businessDate,
      if (shift != null) 'shift': shift,
      if (kind != null) 'kind': kind,
      if (status != null) 'status': status,
      if (quantityMl != null) 'quantity_ml': quantityMl,
      if (snapshotRatePaisePerLitre != null) 'snapshot_rate_paise_per_litre': snapshotRatePaisePerLitre,
      if (amountPaise != null) 'amount_paise': amountPaise,
      if (note != null) 'note': note,
      if (voidedAt != null) 'voided_at': voidedAt,
      if (revision != null) 'revision': revision,
      if (createdAt != null) 'created_at': createdAt,
      if (updatedAt != null) 'updated_at': updatedAt,
      if (rowid != null) 'rowid': rowid,
    });
  }

  DeliveryEntriesCompanion copyWith({
    Value<String>? id,
    Value<String>? milkItemId,
    Value<String>? businessDate,
    Value<String>? shift,
    Value<String>? kind,
    Value<String>? status,
    Value<int>? quantityMl,
    Value<int?>? snapshotRatePaisePerLitre,
    Value<int>? amountPaise,
    Value<String?>? note,
    Value<DateTime?>? voidedAt,
    Value<int>? revision,
    Value<DateTime>? createdAt,
    Value<DateTime>? updatedAt,
    Value<int>? rowid,
  }) {
    return DeliveryEntriesCompanion(
      id: id ?? this.id,
      milkItemId: milkItemId ?? this.milkItemId,
      businessDate: businessDate ?? this.businessDate,
      shift: shift ?? this.shift,
      kind: kind ?? this.kind,
      status: status ?? this.status,
      quantityMl: quantityMl ?? this.quantityMl,
      snapshotRatePaisePerLitre: snapshotRatePaisePerLitre ?? this.snapshotRatePaisePerLitre,
      amountPaise: amountPaise ?? this.amountPaise,
      note: note ?? this.note,
      voidedAt: voidedAt ?? this.voidedAt,
      revision: revision ?? this.revision,
      createdAt: createdAt ?? this.createdAt,
      updatedAt: updatedAt ?? this.updatedAt,
      rowid: rowid ?? this.rowid,
    );
  }

  @override
  Map<String, Expression> toColumns(bool nullToAbsent) {
    final map = <String, Expression>{};
    if (id.present) {
      map['id'] = Variable<String>(id.value);
    }
    if (milkItemId.present) {
      map['milk_item_id'] = Variable<String>(milkItemId.value);
    }
    if (businessDate.present) {
      map['business_date'] = Variable<String>(businessDate.value);
    }
    if (shift.present) {
      map['shift'] = Variable<String>(shift.value);
    }
    if (kind.present) {
      map['kind'] = Variable<String>(kind.value);
    }
    if (status.present) {
      map['status'] = Variable<String>(status.value);
    }
    if (quantityMl.present) {
      map['quantity_ml'] = Variable<int>(quantityMl.value);
    }
    if (snapshotRatePaisePerLitre.present) {
      map['snapshot_rate_paise_per_litre'] = Variable<int>(snapshotRatePaisePerLitre.value);
    }
    if (amountPaise.present) {
      map['amount_paise'] = Variable<int>(amountPaise.value);
    }
    if (note.present) {
      map['note'] = Variable<String>(note.value);
    }
    if (voidedAt.present) {
      map['voided_at'] = Variable<DateTime>(voidedAt.value);
    }
    if (revision.present) {
      map['revision'] = Variable<int>(revision.value);
    }
    if (createdAt.present) {
      map['created_at'] = Variable<DateTime>(createdAt.value);
    }
    if (updatedAt.present) {
      map['updated_at'] = Variable<DateTime>(updatedAt.value);
    }
    if (rowid.present) {
      map['rowid'] = Variable<int>(rowid.value);
    }
    return map;
  }

  @override
  String toString() {
    return (StringBuffer('DeliveryEntriesCompanion(')
          ..write('id: $id, ')
          ..write('milkItemId: $milkItemId, ')
          ..write('businessDate: $businessDate, ')
          ..write('shift: $shift, ')
          ..write('kind: $kind, ')
          ..write('status: $status, ')
          ..write('quantityMl: $quantityMl, ')
          ..write('snapshotRatePaisePerLitre: $snapshotRatePaisePerLitre, ')
          ..write('amountPaise: $amountPaise, ')
          ..write('note: $note, ')
          ..write('voidedAt: $voidedAt, ')
          ..write('revision: $revision, ')
          ..write('createdAt: $createdAt, ')
          ..write('updatedAt: $updatedAt, ')
          ..write('rowid: $rowid')
          ..write(')'))
        .toString();
  }
}

class $PaymentsTable extends Payments with TableInfo<$PaymentsTable, Payment> {
  @override
  final GeneratedDatabase attachedDatabase;
  final String? _alias;
  $PaymentsTable(this.attachedDatabase, [this._alias]);
  static const VerificationMeta _idMeta = const VerificationMeta('id');
  @override
  late final GeneratedColumn<String> id = GeneratedColumn<String>(
    'id',
    aliasedName,
    false,
    type: DriftSqlType.string,
    requiredDuringInsert: true,
  );
  static const VerificationMeta _counterpartyIdMeta = const VerificationMeta('counterpartyId');
  @override
  late final GeneratedColumn<String> counterpartyId = GeneratedColumn<String>(
    'counterparty_id',
    aliasedName,
    false,
    type: DriftSqlType.string,
    requiredDuringInsert: true,
    defaultConstraints: GeneratedColumn.constraintIsAlways('REFERENCES counterparties (id)'),
  );
  static const VerificationMeta _businessDateMeta = const VerificationMeta('businessDate');
  @override
  late final GeneratedColumn<String> businessDate = GeneratedColumn<String>(
    'business_date',
    aliasedName,
    false,
    type: DriftSqlType.string,
    requiredDuringInsert: true,
  );
  static const VerificationMeta _amountPaiseMeta = const VerificationMeta('amountPaise');
  @override
  late final GeneratedColumn<int> amountPaise = GeneratedColumn<int>(
    'amount_paise',
    aliasedName,
    false,
    type: DriftSqlType.int,
    requiredDuringInsert: true,
  );
  static const VerificationMeta _modeMeta = const VerificationMeta('mode');
  @override
  late final GeneratedColumn<String> mode = GeneratedColumn<String>(
    'mode',
    aliasedName,
    false,
    type: DriftSqlType.string,
    requiredDuringInsert: true,
  );
  static const VerificationMeta _noteMeta = const VerificationMeta('note');
  @override
  late final GeneratedColumn<String> note = GeneratedColumn<String>(
    'note',
    aliasedName,
    true,
    type: DriftSqlType.string,
    requiredDuringInsert: false,
  );
  static const VerificationMeta _voidedAtMeta = const VerificationMeta('voidedAt');
  @override
  late final GeneratedColumn<DateTime> voidedAt = GeneratedColumn<DateTime>(
    'voided_at',
    aliasedName,
    true,
    type: DriftSqlType.dateTime,
    requiredDuringInsert: false,
  );
  static const VerificationMeta _revisionMeta = const VerificationMeta('revision');
  @override
  late final GeneratedColumn<int> revision = GeneratedColumn<int>(
    'revision',
    aliasedName,
    false,
    type: DriftSqlType.int,
    requiredDuringInsert: false,
    defaultValue: const Constant(1),
  );
  static const VerificationMeta _createdAtMeta = const VerificationMeta('createdAt');
  @override
  late final GeneratedColumn<DateTime> createdAt = GeneratedColumn<DateTime>(
    'created_at',
    aliasedName,
    false,
    type: DriftSqlType.dateTime,
    requiredDuringInsert: true,
  );
  @override
  List<GeneratedColumn> get $columns => [
    id,
    counterpartyId,
    businessDate,
    amountPaise,
    mode,
    note,
    voidedAt,
    revision,
    createdAt,
  ];
  @override
  String get aliasedName => _alias ?? actualTableName;
  @override
  String get actualTableName => $name;
  static const String $name = 'payments';
  @override
  VerificationContext validateIntegrity(Insertable<Payment> instance, {bool isInserting = false}) {
    final context = VerificationContext();
    final data = instance.toColumns(true);
    if (data.containsKey('id')) {
      context.handle(_idMeta, id.isAcceptableOrUnknown(data['id']!, _idMeta));
    } else if (isInserting) {
      context.missing(_idMeta);
    }
    if (data.containsKey('counterparty_id')) {
      context.handle(
        _counterpartyIdMeta,
        counterpartyId.isAcceptableOrUnknown(data['counterparty_id']!, _counterpartyIdMeta),
      );
    } else if (isInserting) {
      context.missing(_counterpartyIdMeta);
    }
    if (data.containsKey('business_date')) {
      context.handle(_businessDateMeta, businessDate.isAcceptableOrUnknown(data['business_date']!, _businessDateMeta));
    } else if (isInserting) {
      context.missing(_businessDateMeta);
    }
    if (data.containsKey('amount_paise')) {
      context.handle(_amountPaiseMeta, amountPaise.isAcceptableOrUnknown(data['amount_paise']!, _amountPaiseMeta));
    } else if (isInserting) {
      context.missing(_amountPaiseMeta);
    }
    if (data.containsKey('mode')) {
      context.handle(_modeMeta, mode.isAcceptableOrUnknown(data['mode']!, _modeMeta));
    } else if (isInserting) {
      context.missing(_modeMeta);
    }
    if (data.containsKey('note')) {
      context.handle(_noteMeta, note.isAcceptableOrUnknown(data['note']!, _noteMeta));
    }
    if (data.containsKey('voided_at')) {
      context.handle(_voidedAtMeta, voidedAt.isAcceptableOrUnknown(data['voided_at']!, _voidedAtMeta));
    }
    if (data.containsKey('revision')) {
      context.handle(_revisionMeta, revision.isAcceptableOrUnknown(data['revision']!, _revisionMeta));
    }
    if (data.containsKey('created_at')) {
      context.handle(_createdAtMeta, createdAt.isAcceptableOrUnknown(data['created_at']!, _createdAtMeta));
    } else if (isInserting) {
      context.missing(_createdAtMeta);
    }
    return context;
  }

  @override
  Set<GeneratedColumn> get $primaryKey => {id};
  @override
  Payment map(Map<String, dynamic> data, {String? tablePrefix}) {
    final effectivePrefix = tablePrefix != null ? '$tablePrefix.' : '';
    return Payment(
      id: attachedDatabase.typeMapping.read(DriftSqlType.string, data['${effectivePrefix}id'])!,
      counterpartyId: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}counterparty_id'],
      )!,
      businessDate: attachedDatabase.typeMapping.read(DriftSqlType.string, data['${effectivePrefix}business_date'])!,
      amountPaise: attachedDatabase.typeMapping.read(DriftSqlType.int, data['${effectivePrefix}amount_paise'])!,
      mode: attachedDatabase.typeMapping.read(DriftSqlType.string, data['${effectivePrefix}mode'])!,
      note: attachedDatabase.typeMapping.read(DriftSqlType.string, data['${effectivePrefix}note']),
      voidedAt: attachedDatabase.typeMapping.read(DriftSqlType.dateTime, data['${effectivePrefix}voided_at']),
      revision: attachedDatabase.typeMapping.read(DriftSqlType.int, data['${effectivePrefix}revision'])!,
      createdAt: attachedDatabase.typeMapping.read(DriftSqlType.dateTime, data['${effectivePrefix}created_at'])!,
    );
  }

  @override
  $PaymentsTable createAlias(String alias) {
    return $PaymentsTable(attachedDatabase, alias);
  }
}

class Payment extends DataClass implements Insertable<Payment> {
  final String id;
  final String counterpartyId;
  final String businessDate;
  final int amountPaise;
  final String mode;
  final String? note;
  final DateTime? voidedAt;
  final int revision;
  final DateTime createdAt;
  const Payment({
    required this.id,
    required this.counterpartyId,
    required this.businessDate,
    required this.amountPaise,
    required this.mode,
    this.note,
    this.voidedAt,
    required this.revision,
    required this.createdAt,
  });
  @override
  Map<String, Expression> toColumns(bool nullToAbsent) {
    final map = <String, Expression>{};
    map['id'] = Variable<String>(id);
    map['counterparty_id'] = Variable<String>(counterpartyId);
    map['business_date'] = Variable<String>(businessDate);
    map['amount_paise'] = Variable<int>(amountPaise);
    map['mode'] = Variable<String>(mode);
    if (!nullToAbsent || note != null) {
      map['note'] = Variable<String>(note);
    }
    if (!nullToAbsent || voidedAt != null) {
      map['voided_at'] = Variable<DateTime>(voidedAt);
    }
    map['revision'] = Variable<int>(revision);
    map['created_at'] = Variable<DateTime>(createdAt);
    return map;
  }

  PaymentsCompanion toCompanion(bool nullToAbsent) {
    return PaymentsCompanion(
      id: Value(id),
      counterpartyId: Value(counterpartyId),
      businessDate: Value(businessDate),
      amountPaise: Value(amountPaise),
      mode: Value(mode),
      note: note == null && nullToAbsent ? const Value.absent() : Value(note),
      voidedAt: voidedAt == null && nullToAbsent ? const Value.absent() : Value(voidedAt),
      revision: Value(revision),
      createdAt: Value(createdAt),
    );
  }

  factory Payment.fromJson(Map<String, dynamic> json, {ValueSerializer? serializer}) {
    serializer ??= driftRuntimeOptions.defaultSerializer;
    return Payment(
      id: serializer.fromJson<String>(json['id']),
      counterpartyId: serializer.fromJson<String>(json['counterpartyId']),
      businessDate: serializer.fromJson<String>(json['businessDate']),
      amountPaise: serializer.fromJson<int>(json['amountPaise']),
      mode: serializer.fromJson<String>(json['mode']),
      note: serializer.fromJson<String?>(json['note']),
      voidedAt: serializer.fromJson<DateTime?>(json['voidedAt']),
      revision: serializer.fromJson<int>(json['revision']),
      createdAt: serializer.fromJson<DateTime>(json['createdAt']),
    );
  }
  @override
  Map<String, dynamic> toJson({ValueSerializer? serializer}) {
    serializer ??= driftRuntimeOptions.defaultSerializer;
    return <String, dynamic>{
      'id': serializer.toJson<String>(id),
      'counterpartyId': serializer.toJson<String>(counterpartyId),
      'businessDate': serializer.toJson<String>(businessDate),
      'amountPaise': serializer.toJson<int>(amountPaise),
      'mode': serializer.toJson<String>(mode),
      'note': serializer.toJson<String?>(note),
      'voidedAt': serializer.toJson<DateTime?>(voidedAt),
      'revision': serializer.toJson<int>(revision),
      'createdAt': serializer.toJson<DateTime>(createdAt),
    };
  }

  Payment copyWith({
    String? id,
    String? counterpartyId,
    String? businessDate,
    int? amountPaise,
    String? mode,
    Value<String?> note = const Value.absent(),
    Value<DateTime?> voidedAt = const Value.absent(),
    int? revision,
    DateTime? createdAt,
  }) => Payment(
    id: id ?? this.id,
    counterpartyId: counterpartyId ?? this.counterpartyId,
    businessDate: businessDate ?? this.businessDate,
    amountPaise: amountPaise ?? this.amountPaise,
    mode: mode ?? this.mode,
    note: note.present ? note.value : this.note,
    voidedAt: voidedAt.present ? voidedAt.value : this.voidedAt,
    revision: revision ?? this.revision,
    createdAt: createdAt ?? this.createdAt,
  );
  Payment copyWithCompanion(PaymentsCompanion data) {
    return Payment(
      id: data.id.present ? data.id.value : this.id,
      counterpartyId: data.counterpartyId.present ? data.counterpartyId.value : this.counterpartyId,
      businessDate: data.businessDate.present ? data.businessDate.value : this.businessDate,
      amountPaise: data.amountPaise.present ? data.amountPaise.value : this.amountPaise,
      mode: data.mode.present ? data.mode.value : this.mode,
      note: data.note.present ? data.note.value : this.note,
      voidedAt: data.voidedAt.present ? data.voidedAt.value : this.voidedAt,
      revision: data.revision.present ? data.revision.value : this.revision,
      createdAt: data.createdAt.present ? data.createdAt.value : this.createdAt,
    );
  }

  @override
  String toString() {
    return (StringBuffer('Payment(')
          ..write('id: $id, ')
          ..write('counterpartyId: $counterpartyId, ')
          ..write('businessDate: $businessDate, ')
          ..write('amountPaise: $amountPaise, ')
          ..write('mode: $mode, ')
          ..write('note: $note, ')
          ..write('voidedAt: $voidedAt, ')
          ..write('revision: $revision, ')
          ..write('createdAt: $createdAt')
          ..write(')'))
        .toString();
  }

  @override
  int get hashCode =>
      Object.hash(id, counterpartyId, businessDate, amountPaise, mode, note, voidedAt, revision, createdAt);
  @override
  bool operator ==(Object other) =>
      identical(this, other) ||
      (other is Payment &&
          other.id == this.id &&
          other.counterpartyId == this.counterpartyId &&
          other.businessDate == this.businessDate &&
          other.amountPaise == this.amountPaise &&
          other.mode == this.mode &&
          other.note == this.note &&
          other.voidedAt == this.voidedAt &&
          other.revision == this.revision &&
          other.createdAt == this.createdAt);
}

class PaymentsCompanion extends UpdateCompanion<Payment> {
  final Value<String> id;
  final Value<String> counterpartyId;
  final Value<String> businessDate;
  final Value<int> amountPaise;
  final Value<String> mode;
  final Value<String?> note;
  final Value<DateTime?> voidedAt;
  final Value<int> revision;
  final Value<DateTime> createdAt;
  final Value<int> rowid;
  const PaymentsCompanion({
    this.id = const Value.absent(),
    this.counterpartyId = const Value.absent(),
    this.businessDate = const Value.absent(),
    this.amountPaise = const Value.absent(),
    this.mode = const Value.absent(),
    this.note = const Value.absent(),
    this.voidedAt = const Value.absent(),
    this.revision = const Value.absent(),
    this.createdAt = const Value.absent(),
    this.rowid = const Value.absent(),
  });
  PaymentsCompanion.insert({
    required String id,
    required String counterpartyId,
    required String businessDate,
    required int amountPaise,
    required String mode,
    this.note = const Value.absent(),
    this.voidedAt = const Value.absent(),
    this.revision = const Value.absent(),
    required DateTime createdAt,
    this.rowid = const Value.absent(),
  }) : id = Value(id),
       counterpartyId = Value(counterpartyId),
       businessDate = Value(businessDate),
       amountPaise = Value(amountPaise),
       mode = Value(mode),
       createdAt = Value(createdAt);
  static Insertable<Payment> custom({
    Expression<String>? id,
    Expression<String>? counterpartyId,
    Expression<String>? businessDate,
    Expression<int>? amountPaise,
    Expression<String>? mode,
    Expression<String>? note,
    Expression<DateTime>? voidedAt,
    Expression<int>? revision,
    Expression<DateTime>? createdAt,
    Expression<int>? rowid,
  }) {
    return RawValuesInsertable({
      if (id != null) 'id': id,
      if (counterpartyId != null) 'counterparty_id': counterpartyId,
      if (businessDate != null) 'business_date': businessDate,
      if (amountPaise != null) 'amount_paise': amountPaise,
      if (mode != null) 'mode': mode,
      if (note != null) 'note': note,
      if (voidedAt != null) 'voided_at': voidedAt,
      if (revision != null) 'revision': revision,
      if (createdAt != null) 'created_at': createdAt,
      if (rowid != null) 'rowid': rowid,
    });
  }

  PaymentsCompanion copyWith({
    Value<String>? id,
    Value<String>? counterpartyId,
    Value<String>? businessDate,
    Value<int>? amountPaise,
    Value<String>? mode,
    Value<String?>? note,
    Value<DateTime?>? voidedAt,
    Value<int>? revision,
    Value<DateTime>? createdAt,
    Value<int>? rowid,
  }) {
    return PaymentsCompanion(
      id: id ?? this.id,
      counterpartyId: counterpartyId ?? this.counterpartyId,
      businessDate: businessDate ?? this.businessDate,
      amountPaise: amountPaise ?? this.amountPaise,
      mode: mode ?? this.mode,
      note: note ?? this.note,
      voidedAt: voidedAt ?? this.voidedAt,
      revision: revision ?? this.revision,
      createdAt: createdAt ?? this.createdAt,
      rowid: rowid ?? this.rowid,
    );
  }

  @override
  Map<String, Expression> toColumns(bool nullToAbsent) {
    final map = <String, Expression>{};
    if (id.present) {
      map['id'] = Variable<String>(id.value);
    }
    if (counterpartyId.present) {
      map['counterparty_id'] = Variable<String>(counterpartyId.value);
    }
    if (businessDate.present) {
      map['business_date'] = Variable<String>(businessDate.value);
    }
    if (amountPaise.present) {
      map['amount_paise'] = Variable<int>(amountPaise.value);
    }
    if (mode.present) {
      map['mode'] = Variable<String>(mode.value);
    }
    if (note.present) {
      map['note'] = Variable<String>(note.value);
    }
    if (voidedAt.present) {
      map['voided_at'] = Variable<DateTime>(voidedAt.value);
    }
    if (revision.present) {
      map['revision'] = Variable<int>(revision.value);
    }
    if (createdAt.present) {
      map['created_at'] = Variable<DateTime>(createdAt.value);
    }
    if (rowid.present) {
      map['rowid'] = Variable<int>(rowid.value);
    }
    return map;
  }

  @override
  String toString() {
    return (StringBuffer('PaymentsCompanion(')
          ..write('id: $id, ')
          ..write('counterpartyId: $counterpartyId, ')
          ..write('businessDate: $businessDate, ')
          ..write('amountPaise: $amountPaise, ')
          ..write('mode: $mode, ')
          ..write('note: $note, ')
          ..write('voidedAt: $voidedAt, ')
          ..write('revision: $revision, ')
          ..write('createdAt: $createdAt, ')
          ..write('rowid: $rowid')
          ..write(')'))
        .toString();
  }
}

class $PaymentReversalsTable extends PaymentReversals with TableInfo<$PaymentReversalsTable, PaymentReversal> {
  @override
  final GeneratedDatabase attachedDatabase;
  final String? _alias;
  $PaymentReversalsTable(this.attachedDatabase, [this._alias]);
  static const VerificationMeta _idMeta = const VerificationMeta('id');
  @override
  late final GeneratedColumn<String> id = GeneratedColumn<String>(
    'id',
    aliasedName,
    false,
    type: DriftSqlType.string,
    requiredDuringInsert: true,
  );
  static const VerificationMeta _paymentIdMeta = const VerificationMeta('paymentId');
  @override
  late final GeneratedColumn<String> paymentId = GeneratedColumn<String>(
    'payment_id',
    aliasedName,
    false,
    type: DriftSqlType.string,
    requiredDuringInsert: true,
    defaultConstraints: GeneratedColumn.constraintIsAlways('REFERENCES payments (id)'),
  );
  static const VerificationMeta _businessDateMeta = const VerificationMeta('businessDate');
  @override
  late final GeneratedColumn<String> businessDate = GeneratedColumn<String>(
    'business_date',
    aliasedName,
    false,
    type: DriftSqlType.string,
    requiredDuringInsert: true,
  );
  static const VerificationMeta _amountPaiseMeta = const VerificationMeta('amountPaise');
  @override
  late final GeneratedColumn<int> amountPaise = GeneratedColumn<int>(
    'amount_paise',
    aliasedName,
    false,
    type: DriftSqlType.int,
    requiredDuringInsert: true,
  );
  static const VerificationMeta _reasonMeta = const VerificationMeta('reason');
  @override
  late final GeneratedColumn<String> reason = GeneratedColumn<String>(
    'reason',
    aliasedName,
    true,
    type: DriftSqlType.string,
    requiredDuringInsert: false,
  );
  static const VerificationMeta _voidedAtMeta = const VerificationMeta('voidedAt');
  @override
  late final GeneratedColumn<DateTime> voidedAt = GeneratedColumn<DateTime>(
    'voided_at',
    aliasedName,
    true,
    type: DriftSqlType.dateTime,
    requiredDuringInsert: false,
  );
  static const VerificationMeta _createdAtMeta = const VerificationMeta('createdAt');
  @override
  late final GeneratedColumn<DateTime> createdAt = GeneratedColumn<DateTime>(
    'created_at',
    aliasedName,
    false,
    type: DriftSqlType.dateTime,
    requiredDuringInsert: true,
  );
  @override
  List<GeneratedColumn> get $columns => [id, paymentId, businessDate, amountPaise, reason, voidedAt, createdAt];
  @override
  String get aliasedName => _alias ?? actualTableName;
  @override
  String get actualTableName => $name;
  static const String $name = 'payment_reversals';
  @override
  VerificationContext validateIntegrity(Insertable<PaymentReversal> instance, {bool isInserting = false}) {
    final context = VerificationContext();
    final data = instance.toColumns(true);
    if (data.containsKey('id')) {
      context.handle(_idMeta, id.isAcceptableOrUnknown(data['id']!, _idMeta));
    } else if (isInserting) {
      context.missing(_idMeta);
    }
    if (data.containsKey('payment_id')) {
      context.handle(_paymentIdMeta, paymentId.isAcceptableOrUnknown(data['payment_id']!, _paymentIdMeta));
    } else if (isInserting) {
      context.missing(_paymentIdMeta);
    }
    if (data.containsKey('business_date')) {
      context.handle(_businessDateMeta, businessDate.isAcceptableOrUnknown(data['business_date']!, _businessDateMeta));
    } else if (isInserting) {
      context.missing(_businessDateMeta);
    }
    if (data.containsKey('amount_paise')) {
      context.handle(_amountPaiseMeta, amountPaise.isAcceptableOrUnknown(data['amount_paise']!, _amountPaiseMeta));
    } else if (isInserting) {
      context.missing(_amountPaiseMeta);
    }
    if (data.containsKey('reason')) {
      context.handle(_reasonMeta, reason.isAcceptableOrUnknown(data['reason']!, _reasonMeta));
    }
    if (data.containsKey('voided_at')) {
      context.handle(_voidedAtMeta, voidedAt.isAcceptableOrUnknown(data['voided_at']!, _voidedAtMeta));
    }
    if (data.containsKey('created_at')) {
      context.handle(_createdAtMeta, createdAt.isAcceptableOrUnknown(data['created_at']!, _createdAtMeta));
    } else if (isInserting) {
      context.missing(_createdAtMeta);
    }
    return context;
  }

  @override
  Set<GeneratedColumn> get $primaryKey => {id};
  @override
  PaymentReversal map(Map<String, dynamic> data, {String? tablePrefix}) {
    final effectivePrefix = tablePrefix != null ? '$tablePrefix.' : '';
    return PaymentReversal(
      id: attachedDatabase.typeMapping.read(DriftSqlType.string, data['${effectivePrefix}id'])!,
      paymentId: attachedDatabase.typeMapping.read(DriftSqlType.string, data['${effectivePrefix}payment_id'])!,
      businessDate: attachedDatabase.typeMapping.read(DriftSqlType.string, data['${effectivePrefix}business_date'])!,
      amountPaise: attachedDatabase.typeMapping.read(DriftSqlType.int, data['${effectivePrefix}amount_paise'])!,
      reason: attachedDatabase.typeMapping.read(DriftSqlType.string, data['${effectivePrefix}reason']),
      voidedAt: attachedDatabase.typeMapping.read(DriftSqlType.dateTime, data['${effectivePrefix}voided_at']),
      createdAt: attachedDatabase.typeMapping.read(DriftSqlType.dateTime, data['${effectivePrefix}created_at'])!,
    );
  }

  @override
  $PaymentReversalsTable createAlias(String alias) {
    return $PaymentReversalsTable(attachedDatabase, alias);
  }
}

class PaymentReversal extends DataClass implements Insertable<PaymentReversal> {
  final String id;
  final String paymentId;
  final String businessDate;
  final int amountPaise;
  final String? reason;
  final DateTime? voidedAt;
  final DateTime createdAt;
  const PaymentReversal({
    required this.id,
    required this.paymentId,
    required this.businessDate,
    required this.amountPaise,
    this.reason,
    this.voidedAt,
    required this.createdAt,
  });
  @override
  Map<String, Expression> toColumns(bool nullToAbsent) {
    final map = <String, Expression>{};
    map['id'] = Variable<String>(id);
    map['payment_id'] = Variable<String>(paymentId);
    map['business_date'] = Variable<String>(businessDate);
    map['amount_paise'] = Variable<int>(amountPaise);
    if (!nullToAbsent || reason != null) {
      map['reason'] = Variable<String>(reason);
    }
    if (!nullToAbsent || voidedAt != null) {
      map['voided_at'] = Variable<DateTime>(voidedAt);
    }
    map['created_at'] = Variable<DateTime>(createdAt);
    return map;
  }

  PaymentReversalsCompanion toCompanion(bool nullToAbsent) {
    return PaymentReversalsCompanion(
      id: Value(id),
      paymentId: Value(paymentId),
      businessDate: Value(businessDate),
      amountPaise: Value(amountPaise),
      reason: reason == null && nullToAbsent ? const Value.absent() : Value(reason),
      voidedAt: voidedAt == null && nullToAbsent ? const Value.absent() : Value(voidedAt),
      createdAt: Value(createdAt),
    );
  }

  factory PaymentReversal.fromJson(Map<String, dynamic> json, {ValueSerializer? serializer}) {
    serializer ??= driftRuntimeOptions.defaultSerializer;
    return PaymentReversal(
      id: serializer.fromJson<String>(json['id']),
      paymentId: serializer.fromJson<String>(json['paymentId']),
      businessDate: serializer.fromJson<String>(json['businessDate']),
      amountPaise: serializer.fromJson<int>(json['amountPaise']),
      reason: serializer.fromJson<String?>(json['reason']),
      voidedAt: serializer.fromJson<DateTime?>(json['voidedAt']),
      createdAt: serializer.fromJson<DateTime>(json['createdAt']),
    );
  }
  @override
  Map<String, dynamic> toJson({ValueSerializer? serializer}) {
    serializer ??= driftRuntimeOptions.defaultSerializer;
    return <String, dynamic>{
      'id': serializer.toJson<String>(id),
      'paymentId': serializer.toJson<String>(paymentId),
      'businessDate': serializer.toJson<String>(businessDate),
      'amountPaise': serializer.toJson<int>(amountPaise),
      'reason': serializer.toJson<String?>(reason),
      'voidedAt': serializer.toJson<DateTime?>(voidedAt),
      'createdAt': serializer.toJson<DateTime>(createdAt),
    };
  }

  PaymentReversal copyWith({
    String? id,
    String? paymentId,
    String? businessDate,
    int? amountPaise,
    Value<String?> reason = const Value.absent(),
    Value<DateTime?> voidedAt = const Value.absent(),
    DateTime? createdAt,
  }) => PaymentReversal(
    id: id ?? this.id,
    paymentId: paymentId ?? this.paymentId,
    businessDate: businessDate ?? this.businessDate,
    amountPaise: amountPaise ?? this.amountPaise,
    reason: reason.present ? reason.value : this.reason,
    voidedAt: voidedAt.present ? voidedAt.value : this.voidedAt,
    createdAt: createdAt ?? this.createdAt,
  );
  PaymentReversal copyWithCompanion(PaymentReversalsCompanion data) {
    return PaymentReversal(
      id: data.id.present ? data.id.value : this.id,
      paymentId: data.paymentId.present ? data.paymentId.value : this.paymentId,
      businessDate: data.businessDate.present ? data.businessDate.value : this.businessDate,
      amountPaise: data.amountPaise.present ? data.amountPaise.value : this.amountPaise,
      reason: data.reason.present ? data.reason.value : this.reason,
      voidedAt: data.voidedAt.present ? data.voidedAt.value : this.voidedAt,
      createdAt: data.createdAt.present ? data.createdAt.value : this.createdAt,
    );
  }

  @override
  String toString() {
    return (StringBuffer('PaymentReversal(')
          ..write('id: $id, ')
          ..write('paymentId: $paymentId, ')
          ..write('businessDate: $businessDate, ')
          ..write('amountPaise: $amountPaise, ')
          ..write('reason: $reason, ')
          ..write('voidedAt: $voidedAt, ')
          ..write('createdAt: $createdAt')
          ..write(')'))
        .toString();
  }

  @override
  int get hashCode => Object.hash(id, paymentId, businessDate, amountPaise, reason, voidedAt, createdAt);
  @override
  bool operator ==(Object other) =>
      identical(this, other) ||
      (other is PaymentReversal &&
          other.id == this.id &&
          other.paymentId == this.paymentId &&
          other.businessDate == this.businessDate &&
          other.amountPaise == this.amountPaise &&
          other.reason == this.reason &&
          other.voidedAt == this.voidedAt &&
          other.createdAt == this.createdAt);
}

class PaymentReversalsCompanion extends UpdateCompanion<PaymentReversal> {
  final Value<String> id;
  final Value<String> paymentId;
  final Value<String> businessDate;
  final Value<int> amountPaise;
  final Value<String?> reason;
  final Value<DateTime?> voidedAt;
  final Value<DateTime> createdAt;
  final Value<int> rowid;
  const PaymentReversalsCompanion({
    this.id = const Value.absent(),
    this.paymentId = const Value.absent(),
    this.businessDate = const Value.absent(),
    this.amountPaise = const Value.absent(),
    this.reason = const Value.absent(),
    this.voidedAt = const Value.absent(),
    this.createdAt = const Value.absent(),
    this.rowid = const Value.absent(),
  });
  PaymentReversalsCompanion.insert({
    required String id,
    required String paymentId,
    required String businessDate,
    required int amountPaise,
    this.reason = const Value.absent(),
    this.voidedAt = const Value.absent(),
    required DateTime createdAt,
    this.rowid = const Value.absent(),
  }) : id = Value(id),
       paymentId = Value(paymentId),
       businessDate = Value(businessDate),
       amountPaise = Value(amountPaise),
       createdAt = Value(createdAt);
  static Insertable<PaymentReversal> custom({
    Expression<String>? id,
    Expression<String>? paymentId,
    Expression<String>? businessDate,
    Expression<int>? amountPaise,
    Expression<String>? reason,
    Expression<DateTime>? voidedAt,
    Expression<DateTime>? createdAt,
    Expression<int>? rowid,
  }) {
    return RawValuesInsertable({
      if (id != null) 'id': id,
      if (paymentId != null) 'payment_id': paymentId,
      if (businessDate != null) 'business_date': businessDate,
      if (amountPaise != null) 'amount_paise': amountPaise,
      if (reason != null) 'reason': reason,
      if (voidedAt != null) 'voided_at': voidedAt,
      if (createdAt != null) 'created_at': createdAt,
      if (rowid != null) 'rowid': rowid,
    });
  }

  PaymentReversalsCompanion copyWith({
    Value<String>? id,
    Value<String>? paymentId,
    Value<String>? businessDate,
    Value<int>? amountPaise,
    Value<String?>? reason,
    Value<DateTime?>? voidedAt,
    Value<DateTime>? createdAt,
    Value<int>? rowid,
  }) {
    return PaymentReversalsCompanion(
      id: id ?? this.id,
      paymentId: paymentId ?? this.paymentId,
      businessDate: businessDate ?? this.businessDate,
      amountPaise: amountPaise ?? this.amountPaise,
      reason: reason ?? this.reason,
      voidedAt: voidedAt ?? this.voidedAt,
      createdAt: createdAt ?? this.createdAt,
      rowid: rowid ?? this.rowid,
    );
  }

  @override
  Map<String, Expression> toColumns(bool nullToAbsent) {
    final map = <String, Expression>{};
    if (id.present) {
      map['id'] = Variable<String>(id.value);
    }
    if (paymentId.present) {
      map['payment_id'] = Variable<String>(paymentId.value);
    }
    if (businessDate.present) {
      map['business_date'] = Variable<String>(businessDate.value);
    }
    if (amountPaise.present) {
      map['amount_paise'] = Variable<int>(amountPaise.value);
    }
    if (reason.present) {
      map['reason'] = Variable<String>(reason.value);
    }
    if (voidedAt.present) {
      map['voided_at'] = Variable<DateTime>(voidedAt.value);
    }
    if (createdAt.present) {
      map['created_at'] = Variable<DateTime>(createdAt.value);
    }
    if (rowid.present) {
      map['rowid'] = Variable<int>(rowid.value);
    }
    return map;
  }

  @override
  String toString() {
    return (StringBuffer('PaymentReversalsCompanion(')
          ..write('id: $id, ')
          ..write('paymentId: $paymentId, ')
          ..write('businessDate: $businessDate, ')
          ..write('amountPaise: $amountPaise, ')
          ..write('reason: $reason, ')
          ..write('voidedAt: $voidedAt, ')
          ..write('createdAt: $createdAt, ')
          ..write('rowid: $rowid')
          ..write(')'))
        .toString();
  }
}

class $AdjustmentsTable extends Adjustments with TableInfo<$AdjustmentsTable, Adjustment> {
  @override
  final GeneratedDatabase attachedDatabase;
  final String? _alias;
  $AdjustmentsTable(this.attachedDatabase, [this._alias]);
  static const VerificationMeta _idMeta = const VerificationMeta('id');
  @override
  late final GeneratedColumn<String> id = GeneratedColumn<String>(
    'id',
    aliasedName,
    false,
    type: DriftSqlType.string,
    requiredDuringInsert: true,
  );
  static const VerificationMeta _counterpartyIdMeta = const VerificationMeta('counterpartyId');
  @override
  late final GeneratedColumn<String> counterpartyId = GeneratedColumn<String>(
    'counterparty_id',
    aliasedName,
    false,
    type: DriftSqlType.string,
    requiredDuringInsert: true,
    defaultConstraints: GeneratedColumn.constraintIsAlways('REFERENCES counterparties (id)'),
  );
  static const VerificationMeta _businessDateMeta = const VerificationMeta('businessDate');
  @override
  late final GeneratedColumn<String> businessDate = GeneratedColumn<String>(
    'business_date',
    aliasedName,
    false,
    type: DriftSqlType.string,
    requiredDuringInsert: true,
  );
  static const VerificationMeta _signedAmountPaiseMeta = const VerificationMeta('signedAmountPaise');
  @override
  late final GeneratedColumn<int> signedAmountPaise = GeneratedColumn<int>(
    'signed_amount_paise',
    aliasedName,
    false,
    type: DriftSqlType.int,
    requiredDuringInsert: true,
  );
  static const VerificationMeta _typeMeta = const VerificationMeta('type');
  @override
  late final GeneratedColumn<String> type = GeneratedColumn<String>(
    'type',
    aliasedName,
    false,
    type: DriftSqlType.string,
    requiredDuringInsert: true,
  );
  static const VerificationMeta _reasonMeta = const VerificationMeta('reason');
  @override
  late final GeneratedColumn<String> reason = GeneratedColumn<String>(
    'reason',
    aliasedName,
    true,
    type: DriftSqlType.string,
    requiredDuringInsert: false,
  );
  static const VerificationMeta _voidedAtMeta = const VerificationMeta('voidedAt');
  @override
  late final GeneratedColumn<DateTime> voidedAt = GeneratedColumn<DateTime>(
    'voided_at',
    aliasedName,
    true,
    type: DriftSqlType.dateTime,
    requiredDuringInsert: false,
  );
  static const VerificationMeta _createdAtMeta = const VerificationMeta('createdAt');
  @override
  late final GeneratedColumn<DateTime> createdAt = GeneratedColumn<DateTime>(
    'created_at',
    aliasedName,
    false,
    type: DriftSqlType.dateTime,
    requiredDuringInsert: true,
  );
  @override
  List<GeneratedColumn> get $columns => [
    id,
    counterpartyId,
    businessDate,
    signedAmountPaise,
    type,
    reason,
    voidedAt,
    createdAt,
  ];
  @override
  String get aliasedName => _alias ?? actualTableName;
  @override
  String get actualTableName => $name;
  static const String $name = 'adjustments';
  @override
  VerificationContext validateIntegrity(Insertable<Adjustment> instance, {bool isInserting = false}) {
    final context = VerificationContext();
    final data = instance.toColumns(true);
    if (data.containsKey('id')) {
      context.handle(_idMeta, id.isAcceptableOrUnknown(data['id']!, _idMeta));
    } else if (isInserting) {
      context.missing(_idMeta);
    }
    if (data.containsKey('counterparty_id')) {
      context.handle(
        _counterpartyIdMeta,
        counterpartyId.isAcceptableOrUnknown(data['counterparty_id']!, _counterpartyIdMeta),
      );
    } else if (isInserting) {
      context.missing(_counterpartyIdMeta);
    }
    if (data.containsKey('business_date')) {
      context.handle(_businessDateMeta, businessDate.isAcceptableOrUnknown(data['business_date']!, _businessDateMeta));
    } else if (isInserting) {
      context.missing(_businessDateMeta);
    }
    if (data.containsKey('signed_amount_paise')) {
      context.handle(
        _signedAmountPaiseMeta,
        signedAmountPaise.isAcceptableOrUnknown(data['signed_amount_paise']!, _signedAmountPaiseMeta),
      );
    } else if (isInserting) {
      context.missing(_signedAmountPaiseMeta);
    }
    if (data.containsKey('type')) {
      context.handle(_typeMeta, type.isAcceptableOrUnknown(data['type']!, _typeMeta));
    } else if (isInserting) {
      context.missing(_typeMeta);
    }
    if (data.containsKey('reason')) {
      context.handle(_reasonMeta, reason.isAcceptableOrUnknown(data['reason']!, _reasonMeta));
    }
    if (data.containsKey('voided_at')) {
      context.handle(_voidedAtMeta, voidedAt.isAcceptableOrUnknown(data['voided_at']!, _voidedAtMeta));
    }
    if (data.containsKey('created_at')) {
      context.handle(_createdAtMeta, createdAt.isAcceptableOrUnknown(data['created_at']!, _createdAtMeta));
    } else if (isInserting) {
      context.missing(_createdAtMeta);
    }
    return context;
  }

  @override
  Set<GeneratedColumn> get $primaryKey => {id};
  @override
  Adjustment map(Map<String, dynamic> data, {String? tablePrefix}) {
    final effectivePrefix = tablePrefix != null ? '$tablePrefix.' : '';
    return Adjustment(
      id: attachedDatabase.typeMapping.read(DriftSqlType.string, data['${effectivePrefix}id'])!,
      counterpartyId: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}counterparty_id'],
      )!,
      businessDate: attachedDatabase.typeMapping.read(DriftSqlType.string, data['${effectivePrefix}business_date'])!,
      signedAmountPaise: attachedDatabase.typeMapping.read(
        DriftSqlType.int,
        data['${effectivePrefix}signed_amount_paise'],
      )!,
      type: attachedDatabase.typeMapping.read(DriftSqlType.string, data['${effectivePrefix}type'])!,
      reason: attachedDatabase.typeMapping.read(DriftSqlType.string, data['${effectivePrefix}reason']),
      voidedAt: attachedDatabase.typeMapping.read(DriftSqlType.dateTime, data['${effectivePrefix}voided_at']),
      createdAt: attachedDatabase.typeMapping.read(DriftSqlType.dateTime, data['${effectivePrefix}created_at'])!,
    );
  }

  @override
  $AdjustmentsTable createAlias(String alias) {
    return $AdjustmentsTable(attachedDatabase, alias);
  }
}

class Adjustment extends DataClass implements Insertable<Adjustment> {
  final String id;
  final String counterpartyId;
  final String businessDate;
  final int signedAmountPaise;
  final String type;
  final String? reason;
  final DateTime? voidedAt;
  final DateTime createdAt;
  const Adjustment({
    required this.id,
    required this.counterpartyId,
    required this.businessDate,
    required this.signedAmountPaise,
    required this.type,
    this.reason,
    this.voidedAt,
    required this.createdAt,
  });
  @override
  Map<String, Expression> toColumns(bool nullToAbsent) {
    final map = <String, Expression>{};
    map['id'] = Variable<String>(id);
    map['counterparty_id'] = Variable<String>(counterpartyId);
    map['business_date'] = Variable<String>(businessDate);
    map['signed_amount_paise'] = Variable<int>(signedAmountPaise);
    map['type'] = Variable<String>(type);
    if (!nullToAbsent || reason != null) {
      map['reason'] = Variable<String>(reason);
    }
    if (!nullToAbsent || voidedAt != null) {
      map['voided_at'] = Variable<DateTime>(voidedAt);
    }
    map['created_at'] = Variable<DateTime>(createdAt);
    return map;
  }

  AdjustmentsCompanion toCompanion(bool nullToAbsent) {
    return AdjustmentsCompanion(
      id: Value(id),
      counterpartyId: Value(counterpartyId),
      businessDate: Value(businessDate),
      signedAmountPaise: Value(signedAmountPaise),
      type: Value(type),
      reason: reason == null && nullToAbsent ? const Value.absent() : Value(reason),
      voidedAt: voidedAt == null && nullToAbsent ? const Value.absent() : Value(voidedAt),
      createdAt: Value(createdAt),
    );
  }

  factory Adjustment.fromJson(Map<String, dynamic> json, {ValueSerializer? serializer}) {
    serializer ??= driftRuntimeOptions.defaultSerializer;
    return Adjustment(
      id: serializer.fromJson<String>(json['id']),
      counterpartyId: serializer.fromJson<String>(json['counterpartyId']),
      businessDate: serializer.fromJson<String>(json['businessDate']),
      signedAmountPaise: serializer.fromJson<int>(json['signedAmountPaise']),
      type: serializer.fromJson<String>(json['type']),
      reason: serializer.fromJson<String?>(json['reason']),
      voidedAt: serializer.fromJson<DateTime?>(json['voidedAt']),
      createdAt: serializer.fromJson<DateTime>(json['createdAt']),
    );
  }
  @override
  Map<String, dynamic> toJson({ValueSerializer? serializer}) {
    serializer ??= driftRuntimeOptions.defaultSerializer;
    return <String, dynamic>{
      'id': serializer.toJson<String>(id),
      'counterpartyId': serializer.toJson<String>(counterpartyId),
      'businessDate': serializer.toJson<String>(businessDate),
      'signedAmountPaise': serializer.toJson<int>(signedAmountPaise),
      'type': serializer.toJson<String>(type),
      'reason': serializer.toJson<String?>(reason),
      'voidedAt': serializer.toJson<DateTime?>(voidedAt),
      'createdAt': serializer.toJson<DateTime>(createdAt),
    };
  }

  Adjustment copyWith({
    String? id,
    String? counterpartyId,
    String? businessDate,
    int? signedAmountPaise,
    String? type,
    Value<String?> reason = const Value.absent(),
    Value<DateTime?> voidedAt = const Value.absent(),
    DateTime? createdAt,
  }) => Adjustment(
    id: id ?? this.id,
    counterpartyId: counterpartyId ?? this.counterpartyId,
    businessDate: businessDate ?? this.businessDate,
    signedAmountPaise: signedAmountPaise ?? this.signedAmountPaise,
    type: type ?? this.type,
    reason: reason.present ? reason.value : this.reason,
    voidedAt: voidedAt.present ? voidedAt.value : this.voidedAt,
    createdAt: createdAt ?? this.createdAt,
  );
  Adjustment copyWithCompanion(AdjustmentsCompanion data) {
    return Adjustment(
      id: data.id.present ? data.id.value : this.id,
      counterpartyId: data.counterpartyId.present ? data.counterpartyId.value : this.counterpartyId,
      businessDate: data.businessDate.present ? data.businessDate.value : this.businessDate,
      signedAmountPaise: data.signedAmountPaise.present ? data.signedAmountPaise.value : this.signedAmountPaise,
      type: data.type.present ? data.type.value : this.type,
      reason: data.reason.present ? data.reason.value : this.reason,
      voidedAt: data.voidedAt.present ? data.voidedAt.value : this.voidedAt,
      createdAt: data.createdAt.present ? data.createdAt.value : this.createdAt,
    );
  }

  @override
  String toString() {
    return (StringBuffer('Adjustment(')
          ..write('id: $id, ')
          ..write('counterpartyId: $counterpartyId, ')
          ..write('businessDate: $businessDate, ')
          ..write('signedAmountPaise: $signedAmountPaise, ')
          ..write('type: $type, ')
          ..write('reason: $reason, ')
          ..write('voidedAt: $voidedAt, ')
          ..write('createdAt: $createdAt')
          ..write(')'))
        .toString();
  }

  @override
  int get hashCode =>
      Object.hash(id, counterpartyId, businessDate, signedAmountPaise, type, reason, voidedAt, createdAt);
  @override
  bool operator ==(Object other) =>
      identical(this, other) ||
      (other is Adjustment &&
          other.id == this.id &&
          other.counterpartyId == this.counterpartyId &&
          other.businessDate == this.businessDate &&
          other.signedAmountPaise == this.signedAmountPaise &&
          other.type == this.type &&
          other.reason == this.reason &&
          other.voidedAt == this.voidedAt &&
          other.createdAt == this.createdAt);
}

class AdjustmentsCompanion extends UpdateCompanion<Adjustment> {
  final Value<String> id;
  final Value<String> counterpartyId;
  final Value<String> businessDate;
  final Value<int> signedAmountPaise;
  final Value<String> type;
  final Value<String?> reason;
  final Value<DateTime?> voidedAt;
  final Value<DateTime> createdAt;
  final Value<int> rowid;
  const AdjustmentsCompanion({
    this.id = const Value.absent(),
    this.counterpartyId = const Value.absent(),
    this.businessDate = const Value.absent(),
    this.signedAmountPaise = const Value.absent(),
    this.type = const Value.absent(),
    this.reason = const Value.absent(),
    this.voidedAt = const Value.absent(),
    this.createdAt = const Value.absent(),
    this.rowid = const Value.absent(),
  });
  AdjustmentsCompanion.insert({
    required String id,
    required String counterpartyId,
    required String businessDate,
    required int signedAmountPaise,
    required String type,
    this.reason = const Value.absent(),
    this.voidedAt = const Value.absent(),
    required DateTime createdAt,
    this.rowid = const Value.absent(),
  }) : id = Value(id),
       counterpartyId = Value(counterpartyId),
       businessDate = Value(businessDate),
       signedAmountPaise = Value(signedAmountPaise),
       type = Value(type),
       createdAt = Value(createdAt);
  static Insertable<Adjustment> custom({
    Expression<String>? id,
    Expression<String>? counterpartyId,
    Expression<String>? businessDate,
    Expression<int>? signedAmountPaise,
    Expression<String>? type,
    Expression<String>? reason,
    Expression<DateTime>? voidedAt,
    Expression<DateTime>? createdAt,
    Expression<int>? rowid,
  }) {
    return RawValuesInsertable({
      if (id != null) 'id': id,
      if (counterpartyId != null) 'counterparty_id': counterpartyId,
      if (businessDate != null) 'business_date': businessDate,
      if (signedAmountPaise != null) 'signed_amount_paise': signedAmountPaise,
      if (type != null) 'type': type,
      if (reason != null) 'reason': reason,
      if (voidedAt != null) 'voided_at': voidedAt,
      if (createdAt != null) 'created_at': createdAt,
      if (rowid != null) 'rowid': rowid,
    });
  }

  AdjustmentsCompanion copyWith({
    Value<String>? id,
    Value<String>? counterpartyId,
    Value<String>? businessDate,
    Value<int>? signedAmountPaise,
    Value<String>? type,
    Value<String?>? reason,
    Value<DateTime?>? voidedAt,
    Value<DateTime>? createdAt,
    Value<int>? rowid,
  }) {
    return AdjustmentsCompanion(
      id: id ?? this.id,
      counterpartyId: counterpartyId ?? this.counterpartyId,
      businessDate: businessDate ?? this.businessDate,
      signedAmountPaise: signedAmountPaise ?? this.signedAmountPaise,
      type: type ?? this.type,
      reason: reason ?? this.reason,
      voidedAt: voidedAt ?? this.voidedAt,
      createdAt: createdAt ?? this.createdAt,
      rowid: rowid ?? this.rowid,
    );
  }

  @override
  Map<String, Expression> toColumns(bool nullToAbsent) {
    final map = <String, Expression>{};
    if (id.present) {
      map['id'] = Variable<String>(id.value);
    }
    if (counterpartyId.present) {
      map['counterparty_id'] = Variable<String>(counterpartyId.value);
    }
    if (businessDate.present) {
      map['business_date'] = Variable<String>(businessDate.value);
    }
    if (signedAmountPaise.present) {
      map['signed_amount_paise'] = Variable<int>(signedAmountPaise.value);
    }
    if (type.present) {
      map['type'] = Variable<String>(type.value);
    }
    if (reason.present) {
      map['reason'] = Variable<String>(reason.value);
    }
    if (voidedAt.present) {
      map['voided_at'] = Variable<DateTime>(voidedAt.value);
    }
    if (createdAt.present) {
      map['created_at'] = Variable<DateTime>(createdAt.value);
    }
    if (rowid.present) {
      map['rowid'] = Variable<int>(rowid.value);
    }
    return map;
  }

  @override
  String toString() {
    return (StringBuffer('AdjustmentsCompanion(')
          ..write('id: $id, ')
          ..write('counterpartyId: $counterpartyId, ')
          ..write('businessDate: $businessDate, ')
          ..write('signedAmountPaise: $signedAmountPaise, ')
          ..write('type: $type, ')
          ..write('reason: $reason, ')
          ..write('voidedAt: $voidedAt, ')
          ..write('createdAt: $createdAt, ')
          ..write('rowid: $rowid')
          ..write(')'))
        .toString();
  }
}

class $ChangeEventsTable extends ChangeEvents with TableInfo<$ChangeEventsTable, ChangeEvent> {
  @override
  final GeneratedDatabase attachedDatabase;
  final String? _alias;
  $ChangeEventsTable(this.attachedDatabase, [this._alias]);
  static const VerificationMeta _idMeta = const VerificationMeta('id');
  @override
  late final GeneratedColumn<int> id = GeneratedColumn<int>(
    'id',
    aliasedName,
    false,
    hasAutoIncrement: true,
    type: DriftSqlType.int,
    requiredDuringInsert: false,
    defaultConstraints: GeneratedColumn.constraintIsAlways('PRIMARY KEY AUTOINCREMENT'),
  );
  static const VerificationMeta _workspaceIdMeta = const VerificationMeta('workspaceId');
  @override
  late final GeneratedColumn<String> workspaceId = GeneratedColumn<String>(
    'workspace_id',
    aliasedName,
    false,
    type: DriftSqlType.string,
    requiredDuringInsert: true,
  );
  static const VerificationMeta _entityTypeMeta = const VerificationMeta('entityType');
  @override
  late final GeneratedColumn<String> entityType = GeneratedColumn<String>(
    'entity_type',
    aliasedName,
    false,
    type: DriftSqlType.string,
    requiredDuringInsert: true,
  );
  static const VerificationMeta _entityIdMeta = const VerificationMeta('entityId');
  @override
  late final GeneratedColumn<String> entityId = GeneratedColumn<String>(
    'entity_id',
    aliasedName,
    false,
    type: DriftSqlType.string,
    requiredDuringInsert: true,
  );
  static const VerificationMeta _actionMeta = const VerificationMeta('action');
  @override
  late final GeneratedColumn<String> action = GeneratedColumn<String>(
    'action',
    aliasedName,
    false,
    type: DriftSqlType.string,
    requiredDuringInsert: true,
  );
  static const VerificationMeta _detailsMeta = const VerificationMeta('details');
  @override
  late final GeneratedColumn<String> details = GeneratedColumn<String>(
    'details',
    aliasedName,
    true,
    type: DriftSqlType.string,
    requiredDuringInsert: false,
  );
  static const VerificationMeta _changedAtMeta = const VerificationMeta('changedAt');
  @override
  late final GeneratedColumn<DateTime> changedAt = GeneratedColumn<DateTime>(
    'changed_at',
    aliasedName,
    false,
    type: DriftSqlType.dateTime,
    requiredDuringInsert: true,
  );
  @override
  List<GeneratedColumn> get $columns => [id, workspaceId, entityType, entityId, action, details, changedAt];
  @override
  String get aliasedName => _alias ?? actualTableName;
  @override
  String get actualTableName => $name;
  static const String $name = 'change_events';
  @override
  VerificationContext validateIntegrity(Insertable<ChangeEvent> instance, {bool isInserting = false}) {
    final context = VerificationContext();
    final data = instance.toColumns(true);
    if (data.containsKey('id')) {
      context.handle(_idMeta, id.isAcceptableOrUnknown(data['id']!, _idMeta));
    }
    if (data.containsKey('workspace_id')) {
      context.handle(_workspaceIdMeta, workspaceId.isAcceptableOrUnknown(data['workspace_id']!, _workspaceIdMeta));
    } else if (isInserting) {
      context.missing(_workspaceIdMeta);
    }
    if (data.containsKey('entity_type')) {
      context.handle(_entityTypeMeta, entityType.isAcceptableOrUnknown(data['entity_type']!, _entityTypeMeta));
    } else if (isInserting) {
      context.missing(_entityTypeMeta);
    }
    if (data.containsKey('entity_id')) {
      context.handle(_entityIdMeta, entityId.isAcceptableOrUnknown(data['entity_id']!, _entityIdMeta));
    } else if (isInserting) {
      context.missing(_entityIdMeta);
    }
    if (data.containsKey('action')) {
      context.handle(_actionMeta, action.isAcceptableOrUnknown(data['action']!, _actionMeta));
    } else if (isInserting) {
      context.missing(_actionMeta);
    }
    if (data.containsKey('details')) {
      context.handle(_detailsMeta, details.isAcceptableOrUnknown(data['details']!, _detailsMeta));
    }
    if (data.containsKey('changed_at')) {
      context.handle(_changedAtMeta, changedAt.isAcceptableOrUnknown(data['changed_at']!, _changedAtMeta));
    } else if (isInserting) {
      context.missing(_changedAtMeta);
    }
    return context;
  }

  @override
  Set<GeneratedColumn> get $primaryKey => {id};
  @override
  ChangeEvent map(Map<String, dynamic> data, {String? tablePrefix}) {
    final effectivePrefix = tablePrefix != null ? '$tablePrefix.' : '';
    return ChangeEvent(
      id: attachedDatabase.typeMapping.read(DriftSqlType.int, data['${effectivePrefix}id'])!,
      workspaceId: attachedDatabase.typeMapping.read(DriftSqlType.string, data['${effectivePrefix}workspace_id'])!,
      entityType: attachedDatabase.typeMapping.read(DriftSqlType.string, data['${effectivePrefix}entity_type'])!,
      entityId: attachedDatabase.typeMapping.read(DriftSqlType.string, data['${effectivePrefix}entity_id'])!,
      action: attachedDatabase.typeMapping.read(DriftSqlType.string, data['${effectivePrefix}action'])!,
      details: attachedDatabase.typeMapping.read(DriftSqlType.string, data['${effectivePrefix}details']),
      changedAt: attachedDatabase.typeMapping.read(DriftSqlType.dateTime, data['${effectivePrefix}changed_at'])!,
    );
  }

  @override
  $ChangeEventsTable createAlias(String alias) {
    return $ChangeEventsTable(attachedDatabase, alias);
  }
}

class ChangeEvent extends DataClass implements Insertable<ChangeEvent> {
  final int id;
  final String workspaceId;
  final String entityType;
  final String entityId;
  final String action;
  final String? details;
  final DateTime changedAt;
  const ChangeEvent({
    required this.id,
    required this.workspaceId,
    required this.entityType,
    required this.entityId,
    required this.action,
    this.details,
    required this.changedAt,
  });
  @override
  Map<String, Expression> toColumns(bool nullToAbsent) {
    final map = <String, Expression>{};
    map['id'] = Variable<int>(id);
    map['workspace_id'] = Variable<String>(workspaceId);
    map['entity_type'] = Variable<String>(entityType);
    map['entity_id'] = Variable<String>(entityId);
    map['action'] = Variable<String>(action);
    if (!nullToAbsent || details != null) {
      map['details'] = Variable<String>(details);
    }
    map['changed_at'] = Variable<DateTime>(changedAt);
    return map;
  }

  ChangeEventsCompanion toCompanion(bool nullToAbsent) {
    return ChangeEventsCompanion(
      id: Value(id),
      workspaceId: Value(workspaceId),
      entityType: Value(entityType),
      entityId: Value(entityId),
      action: Value(action),
      details: details == null && nullToAbsent ? const Value.absent() : Value(details),
      changedAt: Value(changedAt),
    );
  }

  factory ChangeEvent.fromJson(Map<String, dynamic> json, {ValueSerializer? serializer}) {
    serializer ??= driftRuntimeOptions.defaultSerializer;
    return ChangeEvent(
      id: serializer.fromJson<int>(json['id']),
      workspaceId: serializer.fromJson<String>(json['workspaceId']),
      entityType: serializer.fromJson<String>(json['entityType']),
      entityId: serializer.fromJson<String>(json['entityId']),
      action: serializer.fromJson<String>(json['action']),
      details: serializer.fromJson<String?>(json['details']),
      changedAt: serializer.fromJson<DateTime>(json['changedAt']),
    );
  }
  @override
  Map<String, dynamic> toJson({ValueSerializer? serializer}) {
    serializer ??= driftRuntimeOptions.defaultSerializer;
    return <String, dynamic>{
      'id': serializer.toJson<int>(id),
      'workspaceId': serializer.toJson<String>(workspaceId),
      'entityType': serializer.toJson<String>(entityType),
      'entityId': serializer.toJson<String>(entityId),
      'action': serializer.toJson<String>(action),
      'details': serializer.toJson<String?>(details),
      'changedAt': serializer.toJson<DateTime>(changedAt),
    };
  }

  ChangeEvent copyWith({
    int? id,
    String? workspaceId,
    String? entityType,
    String? entityId,
    String? action,
    Value<String?> details = const Value.absent(),
    DateTime? changedAt,
  }) => ChangeEvent(
    id: id ?? this.id,
    workspaceId: workspaceId ?? this.workspaceId,
    entityType: entityType ?? this.entityType,
    entityId: entityId ?? this.entityId,
    action: action ?? this.action,
    details: details.present ? details.value : this.details,
    changedAt: changedAt ?? this.changedAt,
  );
  ChangeEvent copyWithCompanion(ChangeEventsCompanion data) {
    return ChangeEvent(
      id: data.id.present ? data.id.value : this.id,
      workspaceId: data.workspaceId.present ? data.workspaceId.value : this.workspaceId,
      entityType: data.entityType.present ? data.entityType.value : this.entityType,
      entityId: data.entityId.present ? data.entityId.value : this.entityId,
      action: data.action.present ? data.action.value : this.action,
      details: data.details.present ? data.details.value : this.details,
      changedAt: data.changedAt.present ? data.changedAt.value : this.changedAt,
    );
  }

  @override
  String toString() {
    return (StringBuffer('ChangeEvent(')
          ..write('id: $id, ')
          ..write('workspaceId: $workspaceId, ')
          ..write('entityType: $entityType, ')
          ..write('entityId: $entityId, ')
          ..write('action: $action, ')
          ..write('details: $details, ')
          ..write('changedAt: $changedAt')
          ..write(')'))
        .toString();
  }

  @override
  int get hashCode => Object.hash(id, workspaceId, entityType, entityId, action, details, changedAt);
  @override
  bool operator ==(Object other) =>
      identical(this, other) ||
      (other is ChangeEvent &&
          other.id == this.id &&
          other.workspaceId == this.workspaceId &&
          other.entityType == this.entityType &&
          other.entityId == this.entityId &&
          other.action == this.action &&
          other.details == this.details &&
          other.changedAt == this.changedAt);
}

class ChangeEventsCompanion extends UpdateCompanion<ChangeEvent> {
  final Value<int> id;
  final Value<String> workspaceId;
  final Value<String> entityType;
  final Value<String> entityId;
  final Value<String> action;
  final Value<String?> details;
  final Value<DateTime> changedAt;
  const ChangeEventsCompanion({
    this.id = const Value.absent(),
    this.workspaceId = const Value.absent(),
    this.entityType = const Value.absent(),
    this.entityId = const Value.absent(),
    this.action = const Value.absent(),
    this.details = const Value.absent(),
    this.changedAt = const Value.absent(),
  });
  ChangeEventsCompanion.insert({
    this.id = const Value.absent(),
    required String workspaceId,
    required String entityType,
    required String entityId,
    required String action,
    this.details = const Value.absent(),
    required DateTime changedAt,
  }) : workspaceId = Value(workspaceId),
       entityType = Value(entityType),
       entityId = Value(entityId),
       action = Value(action),
       changedAt = Value(changedAt);
  static Insertable<ChangeEvent> custom({
    Expression<int>? id,
    Expression<String>? workspaceId,
    Expression<String>? entityType,
    Expression<String>? entityId,
    Expression<String>? action,
    Expression<String>? details,
    Expression<DateTime>? changedAt,
  }) {
    return RawValuesInsertable({
      if (id != null) 'id': id,
      if (workspaceId != null) 'workspace_id': workspaceId,
      if (entityType != null) 'entity_type': entityType,
      if (entityId != null) 'entity_id': entityId,
      if (action != null) 'action': action,
      if (details != null) 'details': details,
      if (changedAt != null) 'changed_at': changedAt,
    });
  }

  ChangeEventsCompanion copyWith({
    Value<int>? id,
    Value<String>? workspaceId,
    Value<String>? entityType,
    Value<String>? entityId,
    Value<String>? action,
    Value<String?>? details,
    Value<DateTime>? changedAt,
  }) {
    return ChangeEventsCompanion(
      id: id ?? this.id,
      workspaceId: workspaceId ?? this.workspaceId,
      entityType: entityType ?? this.entityType,
      entityId: entityId ?? this.entityId,
      action: action ?? this.action,
      details: details ?? this.details,
      changedAt: changedAt ?? this.changedAt,
    );
  }

  @override
  Map<String, Expression> toColumns(bool nullToAbsent) {
    final map = <String, Expression>{};
    if (id.present) {
      map['id'] = Variable<int>(id.value);
    }
    if (workspaceId.present) {
      map['workspace_id'] = Variable<String>(workspaceId.value);
    }
    if (entityType.present) {
      map['entity_type'] = Variable<String>(entityType.value);
    }
    if (entityId.present) {
      map['entity_id'] = Variable<String>(entityId.value);
    }
    if (action.present) {
      map['action'] = Variable<String>(action.value);
    }
    if (details.present) {
      map['details'] = Variable<String>(details.value);
    }
    if (changedAt.present) {
      map['changed_at'] = Variable<DateTime>(changedAt.value);
    }
    return map;
  }

  @override
  String toString() {
    return (StringBuffer('ChangeEventsCompanion(')
          ..write('id: $id, ')
          ..write('workspaceId: $workspaceId, ')
          ..write('entityType: $entityType, ')
          ..write('entityId: $entityId, ')
          ..write('action: $action, ')
          ..write('details: $details, ')
          ..write('changedAt: $changedAt')
          ..write(')'))
        .toString();
  }
}

class $AppSettingsTable extends AppSettings with TableInfo<$AppSettingsTable, AppSetting> {
  @override
  final GeneratedDatabase attachedDatabase;
  final String? _alias;
  $AppSettingsTable(this.attachedDatabase, [this._alias]);
  static const VerificationMeta _idMeta = const VerificationMeta('id');
  @override
  late final GeneratedColumn<int> id = GeneratedColumn<int>(
    'id',
    aliasedName,
    false,
    type: DriftSqlType.int,
    requiredDuringInsert: false,
    defaultValue: const Constant(1),
  );
  static const VerificationMeta _languageMeta = const VerificationMeta('language');
  @override
  late final GeneratedColumn<String> language = GeneratedColumn<String>(
    'language',
    aliasedName,
    true,
    type: DriftSqlType.string,
    requiredDuringInsert: false,
  );
  static const VerificationMeta _activeWorkspaceIdMeta = const VerificationMeta('activeWorkspaceId');
  @override
  late final GeneratedColumn<String> activeWorkspaceId = GeneratedColumn<String>(
    'active_workspace_id',
    aliasedName,
    true,
    type: DriftSqlType.string,
    requiredDuringInsert: false,
  );
  static const VerificationMeta _onboardingCompleteMeta = const VerificationMeta('onboardingComplete');
  @override
  late final GeneratedColumn<bool> onboardingComplete = GeneratedColumn<bool>(
    'onboarding_complete',
    aliasedName,
    false,
    type: DriftSqlType.bool,
    requiredDuringInsert: false,
    defaultConstraints: GeneratedColumn.constraintIsAlways('CHECK ("onboarding_complete" IN (0, 1))'),
    defaultValue: const Constant(false),
  );
  static const VerificationMeta _themeModeMeta = const VerificationMeta('themeMode');
  @override
  late final GeneratedColumn<String> themeMode = GeneratedColumn<String>(
    'theme_mode',
    aliasedName,
    false,
    type: DriftSqlType.string,
    requiredDuringInsert: false,
    defaultValue: const Constant('system'),
  );
  static const VerificationMeta _largeTextMeta = const VerificationMeta('largeText');
  @override
  late final GeneratedColumn<bool> largeText = GeneratedColumn<bool>(
    'large_text',
    aliasedName,
    false,
    type: DriftSqlType.bool,
    requiredDuringInsert: false,
    defaultConstraints: GeneratedColumn.constraintIsAlways('CHECK ("large_text" IN (0, 1))'),
    defaultValue: const Constant(false),
  );
  static const VerificationMeta _lastBackupAtMeta = const VerificationMeta('lastBackupAt');
  @override
  late final GeneratedColumn<DateTime> lastBackupAt = GeneratedColumn<DateTime>(
    'last_backup_at',
    aliasedName,
    true,
    type: DriftSqlType.dateTime,
    requiredDuringInsert: false,
  );
  @override
  List<GeneratedColumn> get $columns => [
    id,
    language,
    activeWorkspaceId,
    onboardingComplete,
    themeMode,
    largeText,
    lastBackupAt,
  ];
  @override
  String get aliasedName => _alias ?? actualTableName;
  @override
  String get actualTableName => $name;
  static const String $name = 'app_settings';
  @override
  VerificationContext validateIntegrity(Insertable<AppSetting> instance, {bool isInserting = false}) {
    final context = VerificationContext();
    final data = instance.toColumns(true);
    if (data.containsKey('id')) {
      context.handle(_idMeta, id.isAcceptableOrUnknown(data['id']!, _idMeta));
    }
    if (data.containsKey('language')) {
      context.handle(_languageMeta, language.isAcceptableOrUnknown(data['language']!, _languageMeta));
    }
    if (data.containsKey('active_workspace_id')) {
      context.handle(
        _activeWorkspaceIdMeta,
        activeWorkspaceId.isAcceptableOrUnknown(data['active_workspace_id']!, _activeWorkspaceIdMeta),
      );
    }
    if (data.containsKey('onboarding_complete')) {
      context.handle(
        _onboardingCompleteMeta,
        onboardingComplete.isAcceptableOrUnknown(data['onboarding_complete']!, _onboardingCompleteMeta),
      );
    }
    if (data.containsKey('theme_mode')) {
      context.handle(_themeModeMeta, themeMode.isAcceptableOrUnknown(data['theme_mode']!, _themeModeMeta));
    }
    if (data.containsKey('large_text')) {
      context.handle(_largeTextMeta, largeText.isAcceptableOrUnknown(data['large_text']!, _largeTextMeta));
    }
    if (data.containsKey('last_backup_at')) {
      context.handle(_lastBackupAtMeta, lastBackupAt.isAcceptableOrUnknown(data['last_backup_at']!, _lastBackupAtMeta));
    }
    return context;
  }

  @override
  Set<GeneratedColumn> get $primaryKey => {id};
  @override
  AppSetting map(Map<String, dynamic> data, {String? tablePrefix}) {
    final effectivePrefix = tablePrefix != null ? '$tablePrefix.' : '';
    return AppSetting(
      id: attachedDatabase.typeMapping.read(DriftSqlType.int, data['${effectivePrefix}id'])!,
      language: attachedDatabase.typeMapping.read(DriftSqlType.string, data['${effectivePrefix}language']),
      activeWorkspaceId: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}active_workspace_id'],
      ),
      onboardingComplete: attachedDatabase.typeMapping.read(
        DriftSqlType.bool,
        data['${effectivePrefix}onboarding_complete'],
      )!,
      themeMode: attachedDatabase.typeMapping.read(DriftSqlType.string, data['${effectivePrefix}theme_mode'])!,
      largeText: attachedDatabase.typeMapping.read(DriftSqlType.bool, data['${effectivePrefix}large_text'])!,
      lastBackupAt: attachedDatabase.typeMapping.read(DriftSqlType.dateTime, data['${effectivePrefix}last_backup_at']),
    );
  }

  @override
  $AppSettingsTable createAlias(String alias) {
    return $AppSettingsTable(attachedDatabase, alias);
  }
}

class AppSetting extends DataClass implements Insertable<AppSetting> {
  final int id;
  final String? language;
  final String? activeWorkspaceId;
  final bool onboardingComplete;
  final String themeMode;
  final bool largeText;
  final DateTime? lastBackupAt;
  const AppSetting({
    required this.id,
    this.language,
    this.activeWorkspaceId,
    required this.onboardingComplete,
    required this.themeMode,
    required this.largeText,
    this.lastBackupAt,
  });
  @override
  Map<String, Expression> toColumns(bool nullToAbsent) {
    final map = <String, Expression>{};
    map['id'] = Variable<int>(id);
    if (!nullToAbsent || language != null) {
      map['language'] = Variable<String>(language);
    }
    if (!nullToAbsent || activeWorkspaceId != null) {
      map['active_workspace_id'] = Variable<String>(activeWorkspaceId);
    }
    map['onboarding_complete'] = Variable<bool>(onboardingComplete);
    map['theme_mode'] = Variable<String>(themeMode);
    map['large_text'] = Variable<bool>(largeText);
    if (!nullToAbsent || lastBackupAt != null) {
      map['last_backup_at'] = Variable<DateTime>(lastBackupAt);
    }
    return map;
  }

  AppSettingsCompanion toCompanion(bool nullToAbsent) {
    return AppSettingsCompanion(
      id: Value(id),
      language: language == null && nullToAbsent ? const Value.absent() : Value(language),
      activeWorkspaceId: activeWorkspaceId == null && nullToAbsent ? const Value.absent() : Value(activeWorkspaceId),
      onboardingComplete: Value(onboardingComplete),
      themeMode: Value(themeMode),
      largeText: Value(largeText),
      lastBackupAt: lastBackupAt == null && nullToAbsent ? const Value.absent() : Value(lastBackupAt),
    );
  }

  factory AppSetting.fromJson(Map<String, dynamic> json, {ValueSerializer? serializer}) {
    serializer ??= driftRuntimeOptions.defaultSerializer;
    return AppSetting(
      id: serializer.fromJson<int>(json['id']),
      language: serializer.fromJson<String?>(json['language']),
      activeWorkspaceId: serializer.fromJson<String?>(json['activeWorkspaceId']),
      onboardingComplete: serializer.fromJson<bool>(json['onboardingComplete']),
      themeMode: serializer.fromJson<String>(json['themeMode']),
      largeText: serializer.fromJson<bool>(json['largeText']),
      lastBackupAt: serializer.fromJson<DateTime?>(json['lastBackupAt']),
    );
  }
  @override
  Map<String, dynamic> toJson({ValueSerializer? serializer}) {
    serializer ??= driftRuntimeOptions.defaultSerializer;
    return <String, dynamic>{
      'id': serializer.toJson<int>(id),
      'language': serializer.toJson<String?>(language),
      'activeWorkspaceId': serializer.toJson<String?>(activeWorkspaceId),
      'onboardingComplete': serializer.toJson<bool>(onboardingComplete),
      'themeMode': serializer.toJson<String>(themeMode),
      'largeText': serializer.toJson<bool>(largeText),
      'lastBackupAt': serializer.toJson<DateTime?>(lastBackupAt),
    };
  }

  AppSetting copyWith({
    int? id,
    Value<String?> language = const Value.absent(),
    Value<String?> activeWorkspaceId = const Value.absent(),
    bool? onboardingComplete,
    String? themeMode,
    bool? largeText,
    Value<DateTime?> lastBackupAt = const Value.absent(),
  }) => AppSetting(
    id: id ?? this.id,
    language: language.present ? language.value : this.language,
    activeWorkspaceId: activeWorkspaceId.present ? activeWorkspaceId.value : this.activeWorkspaceId,
    onboardingComplete: onboardingComplete ?? this.onboardingComplete,
    themeMode: themeMode ?? this.themeMode,
    largeText: largeText ?? this.largeText,
    lastBackupAt: lastBackupAt.present ? lastBackupAt.value : this.lastBackupAt,
  );
  AppSetting copyWithCompanion(AppSettingsCompanion data) {
    return AppSetting(
      id: data.id.present ? data.id.value : this.id,
      language: data.language.present ? data.language.value : this.language,
      activeWorkspaceId: data.activeWorkspaceId.present ? data.activeWorkspaceId.value : this.activeWorkspaceId,
      onboardingComplete: data.onboardingComplete.present ? data.onboardingComplete.value : this.onboardingComplete,
      themeMode: data.themeMode.present ? data.themeMode.value : this.themeMode,
      largeText: data.largeText.present ? data.largeText.value : this.largeText,
      lastBackupAt: data.lastBackupAt.present ? data.lastBackupAt.value : this.lastBackupAt,
    );
  }

  @override
  String toString() {
    return (StringBuffer('AppSetting(')
          ..write('id: $id, ')
          ..write('language: $language, ')
          ..write('activeWorkspaceId: $activeWorkspaceId, ')
          ..write('onboardingComplete: $onboardingComplete, ')
          ..write('themeMode: $themeMode, ')
          ..write('largeText: $largeText, ')
          ..write('lastBackupAt: $lastBackupAt')
          ..write(')'))
        .toString();
  }

  @override
  int get hashCode =>
      Object.hash(id, language, activeWorkspaceId, onboardingComplete, themeMode, largeText, lastBackupAt);
  @override
  bool operator ==(Object other) =>
      identical(this, other) ||
      (other is AppSetting &&
          other.id == this.id &&
          other.language == this.language &&
          other.activeWorkspaceId == this.activeWorkspaceId &&
          other.onboardingComplete == this.onboardingComplete &&
          other.themeMode == this.themeMode &&
          other.largeText == this.largeText &&
          other.lastBackupAt == this.lastBackupAt);
}

class AppSettingsCompanion extends UpdateCompanion<AppSetting> {
  final Value<int> id;
  final Value<String?> language;
  final Value<String?> activeWorkspaceId;
  final Value<bool> onboardingComplete;
  final Value<String> themeMode;
  final Value<bool> largeText;
  final Value<DateTime?> lastBackupAt;
  const AppSettingsCompanion({
    this.id = const Value.absent(),
    this.language = const Value.absent(),
    this.activeWorkspaceId = const Value.absent(),
    this.onboardingComplete = const Value.absent(),
    this.themeMode = const Value.absent(),
    this.largeText = const Value.absent(),
    this.lastBackupAt = const Value.absent(),
  });
  AppSettingsCompanion.insert({
    this.id = const Value.absent(),
    this.language = const Value.absent(),
    this.activeWorkspaceId = const Value.absent(),
    this.onboardingComplete = const Value.absent(),
    this.themeMode = const Value.absent(),
    this.largeText = const Value.absent(),
    this.lastBackupAt = const Value.absent(),
  });
  static Insertable<AppSetting> custom({
    Expression<int>? id,
    Expression<String>? language,
    Expression<String>? activeWorkspaceId,
    Expression<bool>? onboardingComplete,
    Expression<String>? themeMode,
    Expression<bool>? largeText,
    Expression<DateTime>? lastBackupAt,
  }) {
    return RawValuesInsertable({
      if (id != null) 'id': id,
      if (language != null) 'language': language,
      if (activeWorkspaceId != null) 'active_workspace_id': activeWorkspaceId,
      if (onboardingComplete != null) 'onboarding_complete': onboardingComplete,
      if (themeMode != null) 'theme_mode': themeMode,
      if (largeText != null) 'large_text': largeText,
      if (lastBackupAt != null) 'last_backup_at': lastBackupAt,
    });
  }

  AppSettingsCompanion copyWith({
    Value<int>? id,
    Value<String?>? language,
    Value<String?>? activeWorkspaceId,
    Value<bool>? onboardingComplete,
    Value<String>? themeMode,
    Value<bool>? largeText,
    Value<DateTime?>? lastBackupAt,
  }) {
    return AppSettingsCompanion(
      id: id ?? this.id,
      language: language ?? this.language,
      activeWorkspaceId: activeWorkspaceId ?? this.activeWorkspaceId,
      onboardingComplete: onboardingComplete ?? this.onboardingComplete,
      themeMode: themeMode ?? this.themeMode,
      largeText: largeText ?? this.largeText,
      lastBackupAt: lastBackupAt ?? this.lastBackupAt,
    );
  }

  @override
  Map<String, Expression> toColumns(bool nullToAbsent) {
    final map = <String, Expression>{};
    if (id.present) {
      map['id'] = Variable<int>(id.value);
    }
    if (language.present) {
      map['language'] = Variable<String>(language.value);
    }
    if (activeWorkspaceId.present) {
      map['active_workspace_id'] = Variable<String>(activeWorkspaceId.value);
    }
    if (onboardingComplete.present) {
      map['onboarding_complete'] = Variable<bool>(onboardingComplete.value);
    }
    if (themeMode.present) {
      map['theme_mode'] = Variable<String>(themeMode.value);
    }
    if (largeText.present) {
      map['large_text'] = Variable<bool>(largeText.value);
    }
    if (lastBackupAt.present) {
      map['last_backup_at'] = Variable<DateTime>(lastBackupAt.value);
    }
    return map;
  }

  @override
  String toString() {
    return (StringBuffer('AppSettingsCompanion(')
          ..write('id: $id, ')
          ..write('language: $language, ')
          ..write('activeWorkspaceId: $activeWorkspaceId, ')
          ..write('onboardingComplete: $onboardingComplete, ')
          ..write('themeMode: $themeMode, ')
          ..write('largeText: $largeText, ')
          ..write('lastBackupAt: $lastBackupAt')
          ..write(')'))
        .toString();
  }
}

class $SyncHashesTable extends SyncHashes with TableInfo<$SyncHashesTable, SyncHashe> {
  @override
  final GeneratedDatabase attachedDatabase;
  final String? _alias;
  $SyncHashesTable(this.attachedDatabase, [this._alias]);
  static const VerificationMeta _linkIdMeta = const VerificationMeta('linkId');
  @override
  late final GeneratedColumn<String> linkId = GeneratedColumn<String>(
    'link_id',
    aliasedName,
    false,
    type: DriftSqlType.string,
    requiredDuringInsert: true,
  );
  static const VerificationMeta _docIdMeta = const VerificationMeta('docId');
  @override
  late final GeneratedColumn<String> docId = GeneratedColumn<String>(
    'doc_id',
    aliasedName,
    false,
    type: DriftSqlType.string,
    requiredDuringInsert: true,
  );
  static const VerificationMeta _hashMeta = const VerificationMeta('hash');
  @override
  late final GeneratedColumn<String> hash = GeneratedColumn<String>(
    'hash',
    aliasedName,
    false,
    type: DriftSqlType.string,
    requiredDuringInsert: true,
  );
  @override
  List<GeneratedColumn> get $columns => [linkId, docId, hash];
  @override
  String get aliasedName => _alias ?? actualTableName;
  @override
  String get actualTableName => $name;
  static const String $name = 'sync_hashes';
  @override
  VerificationContext validateIntegrity(Insertable<SyncHashe> instance, {bool isInserting = false}) {
    final context = VerificationContext();
    final data = instance.toColumns(true);
    if (data.containsKey('link_id')) {
      context.handle(_linkIdMeta, linkId.isAcceptableOrUnknown(data['link_id']!, _linkIdMeta));
    } else if (isInserting) {
      context.missing(_linkIdMeta);
    }
    if (data.containsKey('doc_id')) {
      context.handle(_docIdMeta, docId.isAcceptableOrUnknown(data['doc_id']!, _docIdMeta));
    } else if (isInserting) {
      context.missing(_docIdMeta);
    }
    if (data.containsKey('hash')) {
      context.handle(_hashMeta, hash.isAcceptableOrUnknown(data['hash']!, _hashMeta));
    } else if (isInserting) {
      context.missing(_hashMeta);
    }
    return context;
  }

  @override
  Set<GeneratedColumn> get $primaryKey => {linkId, docId};
  @override
  SyncHashe map(Map<String, dynamic> data, {String? tablePrefix}) {
    final effectivePrefix = tablePrefix != null ? '$tablePrefix.' : '';
    return SyncHashe(
      linkId: attachedDatabase.typeMapping.read(DriftSqlType.string, data['${effectivePrefix}link_id'])!,
      docId: attachedDatabase.typeMapping.read(DriftSqlType.string, data['${effectivePrefix}doc_id'])!,
      hash: attachedDatabase.typeMapping.read(DriftSqlType.string, data['${effectivePrefix}hash'])!,
    );
  }

  @override
  $SyncHashesTable createAlias(String alias) {
    return $SyncHashesTable(attachedDatabase, alias);
  }
}

class SyncHashe extends DataClass implements Insertable<SyncHashe> {
  final String linkId;
  final String docId;
  final String hash;
  const SyncHashe({required this.linkId, required this.docId, required this.hash});
  @override
  Map<String, Expression> toColumns(bool nullToAbsent) {
    final map = <String, Expression>{};
    map['link_id'] = Variable<String>(linkId);
    map['doc_id'] = Variable<String>(docId);
    map['hash'] = Variable<String>(hash);
    return map;
  }

  SyncHashesCompanion toCompanion(bool nullToAbsent) {
    return SyncHashesCompanion(linkId: Value(linkId), docId: Value(docId), hash: Value(hash));
  }

  factory SyncHashe.fromJson(Map<String, dynamic> json, {ValueSerializer? serializer}) {
    serializer ??= driftRuntimeOptions.defaultSerializer;
    return SyncHashe(
      linkId: serializer.fromJson<String>(json['linkId']),
      docId: serializer.fromJson<String>(json['docId']),
      hash: serializer.fromJson<String>(json['hash']),
    );
  }
  @override
  Map<String, dynamic> toJson({ValueSerializer? serializer}) {
    serializer ??= driftRuntimeOptions.defaultSerializer;
    return <String, dynamic>{
      'linkId': serializer.toJson<String>(linkId),
      'docId': serializer.toJson<String>(docId),
      'hash': serializer.toJson<String>(hash),
    };
  }

  SyncHashe copyWith({String? linkId, String? docId, String? hash}) =>
      SyncHashe(linkId: linkId ?? this.linkId, docId: docId ?? this.docId, hash: hash ?? this.hash);
  SyncHashe copyWithCompanion(SyncHashesCompanion data) {
    return SyncHashe(
      linkId: data.linkId.present ? data.linkId.value : this.linkId,
      docId: data.docId.present ? data.docId.value : this.docId,
      hash: data.hash.present ? data.hash.value : this.hash,
    );
  }

  @override
  String toString() {
    return (StringBuffer('SyncHashe(')
          ..write('linkId: $linkId, ')
          ..write('docId: $docId, ')
          ..write('hash: $hash')
          ..write(')'))
        .toString();
  }

  @override
  int get hashCode => Object.hash(linkId, docId, hash);
  @override
  bool operator ==(Object other) =>
      identical(this, other) ||
      (other is SyncHashe && other.linkId == this.linkId && other.docId == this.docId && other.hash == this.hash);
}

class SyncHashesCompanion extends UpdateCompanion<SyncHashe> {
  final Value<String> linkId;
  final Value<String> docId;
  final Value<String> hash;
  final Value<int> rowid;
  const SyncHashesCompanion({
    this.linkId = const Value.absent(),
    this.docId = const Value.absent(),
    this.hash = const Value.absent(),
    this.rowid = const Value.absent(),
  });
  SyncHashesCompanion.insert({
    required String linkId,
    required String docId,
    required String hash,
    this.rowid = const Value.absent(),
  }) : linkId = Value(linkId),
       docId = Value(docId),
       hash = Value(hash);
  static Insertable<SyncHashe> custom({
    Expression<String>? linkId,
    Expression<String>? docId,
    Expression<String>? hash,
    Expression<int>? rowid,
  }) {
    return RawValuesInsertable({
      if (linkId != null) 'link_id': linkId,
      if (docId != null) 'doc_id': docId,
      if (hash != null) 'hash': hash,
      if (rowid != null) 'rowid': rowid,
    });
  }

  SyncHashesCompanion copyWith({Value<String>? linkId, Value<String>? docId, Value<String>? hash, Value<int>? rowid}) {
    return SyncHashesCompanion(
      linkId: linkId ?? this.linkId,
      docId: docId ?? this.docId,
      hash: hash ?? this.hash,
      rowid: rowid ?? this.rowid,
    );
  }

  @override
  Map<String, Expression> toColumns(bool nullToAbsent) {
    final map = <String, Expression>{};
    if (linkId.present) {
      map['link_id'] = Variable<String>(linkId.value);
    }
    if (docId.present) {
      map['doc_id'] = Variable<String>(docId.value);
    }
    if (hash.present) {
      map['hash'] = Variable<String>(hash.value);
    }
    if (rowid.present) {
      map['rowid'] = Variable<int>(rowid.value);
    }
    return map;
  }

  @override
  String toString() {
    return (StringBuffer('SyncHashesCompanion(')
          ..write('linkId: $linkId, ')
          ..write('docId: $docId, ')
          ..write('hash: $hash, ')
          ..write('rowid: $rowid')
          ..write(')'))
        .toString();
  }
}

abstract class _$AppDatabase extends GeneratedDatabase {
  _$AppDatabase(QueryExecutor e) : super(e);
  $AppDatabaseManager get managers => $AppDatabaseManager(this);
  late final $WorkspacesTable workspaces = $WorkspacesTable(this);
  late final $RoutesTable routes = $RoutesTable(this);
  late final $CounterpartiesTable counterparties = $CounterpartiesTable(this);
  late final $MilkItemsTable milkItems = $MilkItemsTable(this);
  late final $RatesTable rates = $RatesTable(this);
  late final $ScheduleVersionsTable scheduleVersions = $ScheduleVersionsTable(this);
  late final $PausesTable pauses = $PausesTable(this);
  late final $DeliveryEntriesTable deliveryEntries = $DeliveryEntriesTable(this);
  late final $PaymentsTable payments = $PaymentsTable(this);
  late final $PaymentReversalsTable paymentReversals = $PaymentReversalsTable(this);
  late final $AdjustmentsTable adjustments = $AdjustmentsTable(this);
  late final $ChangeEventsTable changeEvents = $ChangeEventsTable(this);
  late final $AppSettingsTable appSettings = $AppSettingsTable(this);
  late final $SyncHashesTable syncHashes = $SyncHashesTable(this);
  @override
  Iterable<TableInfo<Table, Object?>> get allTables => allSchemaEntities.whereType<TableInfo<Table, Object?>>();
  @override
  List<DatabaseSchemaEntity> get allSchemaEntities => [
    workspaces,
    routes,
    counterparties,
    milkItems,
    rates,
    scheduleVersions,
    pauses,
    deliveryEntries,
    payments,
    paymentReversals,
    adjustments,
    changeEvents,
    appSettings,
    syncHashes,
  ];
}

typedef $$WorkspacesTableCreateCompanionBuilder =
    WorkspacesCompanion Function({
      required String id,
      required String role,
      Value<String> displayName,
      Value<String> timezone,
      required DateTime createdAt,
      Value<int> rowid,
    });
typedef $$WorkspacesTableUpdateCompanionBuilder =
    WorkspacesCompanion Function({
      Value<String> id,
      Value<String> role,
      Value<String> displayName,
      Value<String> timezone,
      Value<DateTime> createdAt,
      Value<int> rowid,
    });

final class $$WorkspacesTableReferences extends BaseReferences<_$AppDatabase, $WorkspacesTable, Workspace> {
  $$WorkspacesTableReferences(super.$_db, super.$_table, super.$_typedResult);

  static MultiTypedResultKey<$RoutesTable, List<DeliveryRoute>> _routesRefsTable(_$AppDatabase db) =>
      MultiTypedResultKey.fromTable(db.routes, aliasName: 'workspaces__id__routes__workspace_id');

  $$RoutesTableProcessedTableManager get routesRefs {
    final manager = $$RoutesTableTableManager(
      $_db,
      $_db.routes,
    ).filter((f) => f.workspaceId.id.sqlEquals($_itemColumn<String>('id')!));

    final cache = $_typedResult.readTableOrNull(_routesRefsTable($_db));
    return ProcessedTableManager(manager.$state.copyWith(prefetchedData: cache));
  }

  static MultiTypedResultKey<$CounterpartiesTable, List<Counterparty>> _counterpartiesRefsTable(_$AppDatabase db) =>
      MultiTypedResultKey.fromTable(db.counterparties, aliasName: 'workspaces__id__counterparties__workspace_id');

  $$CounterpartiesTableProcessedTableManager get counterpartiesRefs {
    final manager = $$CounterpartiesTableTableManager(
      $_db,
      $_db.counterparties,
    ).filter((f) => f.workspaceId.id.sqlEquals($_itemColumn<String>('id')!));

    final cache = $_typedResult.readTableOrNull(_counterpartiesRefsTable($_db));
    return ProcessedTableManager(manager.$state.copyWith(prefetchedData: cache));
  }
}

class $$WorkspacesTableFilterComposer extends Composer<_$AppDatabase, $WorkspacesTable> {
  $$WorkspacesTableFilterComposer({
    required super.$db,
    required super.$table,
    super.joinBuilder,
    super.$addJoinBuilderToRootComposer,
    super.$removeJoinBuilderFromRootComposer,
  });
  ColumnFilters<String> get id => $composableBuilder(column: $table.id, builder: (column) => ColumnFilters(column));

  ColumnFilters<String> get role => $composableBuilder(column: $table.role, builder: (column) => ColumnFilters(column));

  ColumnFilters<String> get displayName =>
      $composableBuilder(column: $table.displayName, builder: (column) => ColumnFilters(column));

  ColumnFilters<String> get timezone =>
      $composableBuilder(column: $table.timezone, builder: (column) => ColumnFilters(column));

  ColumnFilters<DateTime> get createdAt =>
      $composableBuilder(column: $table.createdAt, builder: (column) => ColumnFilters(column));

  Expression<bool> routesRefs(Expression<bool> Function($$RoutesTableFilterComposer f) f) {
    final $$RoutesTableFilterComposer composer = $composerBuilder(
      composer: this,
      getCurrentColumn: (t) => t.id,
      referencedTable: $db.routes,
      getReferencedColumn: (t) => t.workspaceId,
      builder: (joinBuilder, {$addJoinBuilderToRootComposer, $removeJoinBuilderFromRootComposer}) =>
          $$RoutesTableFilterComposer(
            $db: $db,
            $table: $db.routes,
            $addJoinBuilderToRootComposer: $addJoinBuilderToRootComposer,
            joinBuilder: joinBuilder,
            $removeJoinBuilderFromRootComposer: $removeJoinBuilderFromRootComposer,
          ),
    );
    return f(composer);
  }

  Expression<bool> counterpartiesRefs(Expression<bool> Function($$CounterpartiesTableFilterComposer f) f) {
    final $$CounterpartiesTableFilterComposer composer = $composerBuilder(
      composer: this,
      getCurrentColumn: (t) => t.id,
      referencedTable: $db.counterparties,
      getReferencedColumn: (t) => t.workspaceId,
      builder: (joinBuilder, {$addJoinBuilderToRootComposer, $removeJoinBuilderFromRootComposer}) =>
          $$CounterpartiesTableFilterComposer(
            $db: $db,
            $table: $db.counterparties,
            $addJoinBuilderToRootComposer: $addJoinBuilderToRootComposer,
            joinBuilder: joinBuilder,
            $removeJoinBuilderFromRootComposer: $removeJoinBuilderFromRootComposer,
          ),
    );
    return f(composer);
  }
}

class $$WorkspacesTableOrderingComposer extends Composer<_$AppDatabase, $WorkspacesTable> {
  $$WorkspacesTableOrderingComposer({
    required super.$db,
    required super.$table,
    super.joinBuilder,
    super.$addJoinBuilderToRootComposer,
    super.$removeJoinBuilderFromRootComposer,
  });
  ColumnOrderings<String> get id => $composableBuilder(column: $table.id, builder: (column) => ColumnOrderings(column));

  ColumnOrderings<String> get role =>
      $composableBuilder(column: $table.role, builder: (column) => ColumnOrderings(column));

  ColumnOrderings<String> get displayName =>
      $composableBuilder(column: $table.displayName, builder: (column) => ColumnOrderings(column));

  ColumnOrderings<String> get timezone =>
      $composableBuilder(column: $table.timezone, builder: (column) => ColumnOrderings(column));

  ColumnOrderings<DateTime> get createdAt =>
      $composableBuilder(column: $table.createdAt, builder: (column) => ColumnOrderings(column));
}

class $$WorkspacesTableAnnotationComposer extends Composer<_$AppDatabase, $WorkspacesTable> {
  $$WorkspacesTableAnnotationComposer({
    required super.$db,
    required super.$table,
    super.joinBuilder,
    super.$addJoinBuilderToRootComposer,
    super.$removeJoinBuilderFromRootComposer,
  });
  GeneratedColumn<String> get id => $composableBuilder(column: $table.id, builder: (column) => column);

  GeneratedColumn<String> get role => $composableBuilder(column: $table.role, builder: (column) => column);

  GeneratedColumn<String> get displayName =>
      $composableBuilder(column: $table.displayName, builder: (column) => column);

  GeneratedColumn<String> get timezone => $composableBuilder(column: $table.timezone, builder: (column) => column);

  GeneratedColumn<DateTime> get createdAt => $composableBuilder(column: $table.createdAt, builder: (column) => column);

  Expression<T> routesRefs<T extends Object>(Expression<T> Function($$RoutesTableAnnotationComposer a) f) {
    final $$RoutesTableAnnotationComposer composer = $composerBuilder(
      composer: this,
      getCurrentColumn: (t) => t.id,
      referencedTable: $db.routes,
      getReferencedColumn: (t) => t.workspaceId,
      builder: (joinBuilder, {$addJoinBuilderToRootComposer, $removeJoinBuilderFromRootComposer}) =>
          $$RoutesTableAnnotationComposer(
            $db: $db,
            $table: $db.routes,
            $addJoinBuilderToRootComposer: $addJoinBuilderToRootComposer,
            joinBuilder: joinBuilder,
            $removeJoinBuilderFromRootComposer: $removeJoinBuilderFromRootComposer,
          ),
    );
    return f(composer);
  }

  Expression<T> counterpartiesRefs<T extends Object>(
    Expression<T> Function($$CounterpartiesTableAnnotationComposer a) f,
  ) {
    final $$CounterpartiesTableAnnotationComposer composer = $composerBuilder(
      composer: this,
      getCurrentColumn: (t) => t.id,
      referencedTable: $db.counterparties,
      getReferencedColumn: (t) => t.workspaceId,
      builder: (joinBuilder, {$addJoinBuilderToRootComposer, $removeJoinBuilderFromRootComposer}) =>
          $$CounterpartiesTableAnnotationComposer(
            $db: $db,
            $table: $db.counterparties,
            $addJoinBuilderToRootComposer: $addJoinBuilderToRootComposer,
            joinBuilder: joinBuilder,
            $removeJoinBuilderFromRootComposer: $removeJoinBuilderFromRootComposer,
          ),
    );
    return f(composer);
  }
}

class $$WorkspacesTableTableManager
    extends
        RootTableManager<
          _$AppDatabase,
          $WorkspacesTable,
          Workspace,
          $$WorkspacesTableFilterComposer,
          $$WorkspacesTableOrderingComposer,
          $$WorkspacesTableAnnotationComposer,
          $$WorkspacesTableCreateCompanionBuilder,
          $$WorkspacesTableUpdateCompanionBuilder,
          (Workspace, $$WorkspacesTableReferences),
          Workspace,
          PrefetchHooks Function({bool routesRefs, bool counterpartiesRefs})
        > {
  $$WorkspacesTableTableManager(_$AppDatabase db, $WorkspacesTable table)
    : super(
        TableManagerState(
          db: db,
          table: table,
          createFilteringComposer: () => $$WorkspacesTableFilterComposer($db: db, $table: table),
          createOrderingComposer: () => $$WorkspacesTableOrderingComposer($db: db, $table: table),
          createComputedFieldComposer: () => $$WorkspacesTableAnnotationComposer($db: db, $table: table),
          updateCompanionCallback:
              ({
                Value<String> id = const Value.absent(),
                Value<String> role = const Value.absent(),
                Value<String> displayName = const Value.absent(),
                Value<String> timezone = const Value.absent(),
                Value<DateTime> createdAt = const Value.absent(),
                Value<int> rowid = const Value.absent(),
              }) => WorkspacesCompanion(
                id: id,
                role: role,
                displayName: displayName,
                timezone: timezone,
                createdAt: createdAt,
                rowid: rowid,
              ),
          createCompanionCallback:
              ({
                required String id,
                required String role,
                Value<String> displayName = const Value.absent(),
                Value<String> timezone = const Value.absent(),
                required DateTime createdAt,
                Value<int> rowid = const Value.absent(),
              }) => WorkspacesCompanion.insert(
                id: id,
                role: role,
                displayName: displayName,
                timezone: timezone,
                createdAt: createdAt,
                rowid: rowid,
              ),
          withReferenceMapper: (p0) =>
              p0.map((e) => (e.readTable(table), $$WorkspacesTableReferences(db, table, e))).toList(),
          prefetchHooksCallback: ({routesRefs = false, counterpartiesRefs = false}) {
            return PrefetchHooks(
              db: db,
              explicitlyWatchedTables: [if (routesRefs) db.routes, if (counterpartiesRefs) db.counterparties],
              addJoins: null,
              getPrefetchedDataCallback: (items) async {
                return [
                  if (routesRefs)
                    await $_getPrefetchedData<Workspace, $WorkspacesTable, DeliveryRoute>(
                      currentTable: table,
                      referencedTable: $$WorkspacesTableReferences._routesRefsTable(db),
                      managerFromTypedResult: (p0) => $$WorkspacesTableReferences(db, table, p0).routesRefs,
                      referencedItemsForCurrentItem: (item, referencedItems) =>
                          referencedItems.where((e) => e.workspaceId == item.id),
                      typedResults: items,
                    ),
                  if (counterpartiesRefs)
                    await $_getPrefetchedData<Workspace, $WorkspacesTable, Counterparty>(
                      currentTable: table,
                      referencedTable: $$WorkspacesTableReferences._counterpartiesRefsTable(db),
                      managerFromTypedResult: (p0) => $$WorkspacesTableReferences(db, table, p0).counterpartiesRefs,
                      referencedItemsForCurrentItem: (item, referencedItems) =>
                          referencedItems.where((e) => e.workspaceId == item.id),
                      typedResults: items,
                    ),
                ];
              },
            );
          },
        ),
      );
}

typedef $$WorkspacesTableProcessedTableManager =
    ProcessedTableManager<
      _$AppDatabase,
      $WorkspacesTable,
      Workspace,
      $$WorkspacesTableFilterComposer,
      $$WorkspacesTableOrderingComposer,
      $$WorkspacesTableAnnotationComposer,
      $$WorkspacesTableCreateCompanionBuilder,
      $$WorkspacesTableUpdateCompanionBuilder,
      (Workspace, $$WorkspacesTableReferences),
      Workspace,
      PrefetchHooks Function({bool routesRefs, bool counterpartiesRefs})
    >;
typedef $$RoutesTableCreateCompanionBuilder =
    RoutesCompanion Function({
      required String id,
      required String workspaceId,
      required String name,
      Value<int> sortOrder,
      Value<DateTime?> archivedAt,
      Value<int> rowid,
    });
typedef $$RoutesTableUpdateCompanionBuilder =
    RoutesCompanion Function({
      Value<String> id,
      Value<String> workspaceId,
      Value<String> name,
      Value<int> sortOrder,
      Value<DateTime?> archivedAt,
      Value<int> rowid,
    });

final class $$RoutesTableReferences extends BaseReferences<_$AppDatabase, $RoutesTable, DeliveryRoute> {
  $$RoutesTableReferences(super.$_db, super.$_table, super.$_typedResult);

  static $WorkspacesTable _workspaceIdTable(_$AppDatabase db) =>
      db.workspaces.createAlias('routes__workspace_id__workspaces__id');

  $$WorkspacesTableProcessedTableManager get workspaceId {
    final $_column = $_itemColumn<String>('workspace_id')!;

    final manager = $$WorkspacesTableTableManager($_db, $_db.workspaces).filter((f) => f.id.sqlEquals($_column));
    final item = $_typedResult.readTableOrNull(_workspaceIdTable($_db));
    if (item == null) return manager;
    return ProcessedTableManager(manager.$state.copyWith(prefetchedData: [item]));
  }

  static MultiTypedResultKey<$CounterpartiesTable, List<Counterparty>> _counterpartiesRefsTable(_$AppDatabase db) =>
      MultiTypedResultKey.fromTable(db.counterparties, aliasName: 'routes__id__counterparties__route_id');

  $$CounterpartiesTableProcessedTableManager get counterpartiesRefs {
    final manager = $$CounterpartiesTableTableManager(
      $_db,
      $_db.counterparties,
    ).filter((f) => f.routeId.id.sqlEquals($_itemColumn<String>('id')!));

    final cache = $_typedResult.readTableOrNull(_counterpartiesRefsTable($_db));
    return ProcessedTableManager(manager.$state.copyWith(prefetchedData: cache));
  }
}

class $$RoutesTableFilterComposer extends Composer<_$AppDatabase, $RoutesTable> {
  $$RoutesTableFilterComposer({
    required super.$db,
    required super.$table,
    super.joinBuilder,
    super.$addJoinBuilderToRootComposer,
    super.$removeJoinBuilderFromRootComposer,
  });
  ColumnFilters<String> get id => $composableBuilder(column: $table.id, builder: (column) => ColumnFilters(column));

  ColumnFilters<String> get name => $composableBuilder(column: $table.name, builder: (column) => ColumnFilters(column));

  ColumnFilters<int> get sortOrder =>
      $composableBuilder(column: $table.sortOrder, builder: (column) => ColumnFilters(column));

  ColumnFilters<DateTime> get archivedAt =>
      $composableBuilder(column: $table.archivedAt, builder: (column) => ColumnFilters(column));

  $$WorkspacesTableFilterComposer get workspaceId {
    final $$WorkspacesTableFilterComposer composer = $composerBuilder(
      composer: this,
      getCurrentColumn: (t) => t.workspaceId,
      referencedTable: $db.workspaces,
      getReferencedColumn: (t) => t.id,
      builder: (joinBuilder, {$addJoinBuilderToRootComposer, $removeJoinBuilderFromRootComposer}) =>
          $$WorkspacesTableFilterComposer(
            $db: $db,
            $table: $db.workspaces,
            $addJoinBuilderToRootComposer: $addJoinBuilderToRootComposer,
            joinBuilder: joinBuilder,
            $removeJoinBuilderFromRootComposer: $removeJoinBuilderFromRootComposer,
          ),
    );
    return composer;
  }

  Expression<bool> counterpartiesRefs(Expression<bool> Function($$CounterpartiesTableFilterComposer f) f) {
    final $$CounterpartiesTableFilterComposer composer = $composerBuilder(
      composer: this,
      getCurrentColumn: (t) => t.id,
      referencedTable: $db.counterparties,
      getReferencedColumn: (t) => t.routeId,
      builder: (joinBuilder, {$addJoinBuilderToRootComposer, $removeJoinBuilderFromRootComposer}) =>
          $$CounterpartiesTableFilterComposer(
            $db: $db,
            $table: $db.counterparties,
            $addJoinBuilderToRootComposer: $addJoinBuilderToRootComposer,
            joinBuilder: joinBuilder,
            $removeJoinBuilderFromRootComposer: $removeJoinBuilderFromRootComposer,
          ),
    );
    return f(composer);
  }
}

class $$RoutesTableOrderingComposer extends Composer<_$AppDatabase, $RoutesTable> {
  $$RoutesTableOrderingComposer({
    required super.$db,
    required super.$table,
    super.joinBuilder,
    super.$addJoinBuilderToRootComposer,
    super.$removeJoinBuilderFromRootComposer,
  });
  ColumnOrderings<String> get id => $composableBuilder(column: $table.id, builder: (column) => ColumnOrderings(column));

  ColumnOrderings<String> get name =>
      $composableBuilder(column: $table.name, builder: (column) => ColumnOrderings(column));

  ColumnOrderings<int> get sortOrder =>
      $composableBuilder(column: $table.sortOrder, builder: (column) => ColumnOrderings(column));

  ColumnOrderings<DateTime> get archivedAt =>
      $composableBuilder(column: $table.archivedAt, builder: (column) => ColumnOrderings(column));

  $$WorkspacesTableOrderingComposer get workspaceId {
    final $$WorkspacesTableOrderingComposer composer = $composerBuilder(
      composer: this,
      getCurrentColumn: (t) => t.workspaceId,
      referencedTable: $db.workspaces,
      getReferencedColumn: (t) => t.id,
      builder: (joinBuilder, {$addJoinBuilderToRootComposer, $removeJoinBuilderFromRootComposer}) =>
          $$WorkspacesTableOrderingComposer(
            $db: $db,
            $table: $db.workspaces,
            $addJoinBuilderToRootComposer: $addJoinBuilderToRootComposer,
            joinBuilder: joinBuilder,
            $removeJoinBuilderFromRootComposer: $removeJoinBuilderFromRootComposer,
          ),
    );
    return composer;
  }
}

class $$RoutesTableAnnotationComposer extends Composer<_$AppDatabase, $RoutesTable> {
  $$RoutesTableAnnotationComposer({
    required super.$db,
    required super.$table,
    super.joinBuilder,
    super.$addJoinBuilderToRootComposer,
    super.$removeJoinBuilderFromRootComposer,
  });
  GeneratedColumn<String> get id => $composableBuilder(column: $table.id, builder: (column) => column);

  GeneratedColumn<String> get name => $composableBuilder(column: $table.name, builder: (column) => column);

  GeneratedColumn<int> get sortOrder => $composableBuilder(column: $table.sortOrder, builder: (column) => column);

  GeneratedColumn<DateTime> get archivedAt =>
      $composableBuilder(column: $table.archivedAt, builder: (column) => column);

  $$WorkspacesTableAnnotationComposer get workspaceId {
    final $$WorkspacesTableAnnotationComposer composer = $composerBuilder(
      composer: this,
      getCurrentColumn: (t) => t.workspaceId,
      referencedTable: $db.workspaces,
      getReferencedColumn: (t) => t.id,
      builder: (joinBuilder, {$addJoinBuilderToRootComposer, $removeJoinBuilderFromRootComposer}) =>
          $$WorkspacesTableAnnotationComposer(
            $db: $db,
            $table: $db.workspaces,
            $addJoinBuilderToRootComposer: $addJoinBuilderToRootComposer,
            joinBuilder: joinBuilder,
            $removeJoinBuilderFromRootComposer: $removeJoinBuilderFromRootComposer,
          ),
    );
    return composer;
  }

  Expression<T> counterpartiesRefs<T extends Object>(
    Expression<T> Function($$CounterpartiesTableAnnotationComposer a) f,
  ) {
    final $$CounterpartiesTableAnnotationComposer composer = $composerBuilder(
      composer: this,
      getCurrentColumn: (t) => t.id,
      referencedTable: $db.counterparties,
      getReferencedColumn: (t) => t.routeId,
      builder: (joinBuilder, {$addJoinBuilderToRootComposer, $removeJoinBuilderFromRootComposer}) =>
          $$CounterpartiesTableAnnotationComposer(
            $db: $db,
            $table: $db.counterparties,
            $addJoinBuilderToRootComposer: $addJoinBuilderToRootComposer,
            joinBuilder: joinBuilder,
            $removeJoinBuilderFromRootComposer: $removeJoinBuilderFromRootComposer,
          ),
    );
    return f(composer);
  }
}

class $$RoutesTableTableManager
    extends
        RootTableManager<
          _$AppDatabase,
          $RoutesTable,
          DeliveryRoute,
          $$RoutesTableFilterComposer,
          $$RoutesTableOrderingComposer,
          $$RoutesTableAnnotationComposer,
          $$RoutesTableCreateCompanionBuilder,
          $$RoutesTableUpdateCompanionBuilder,
          (DeliveryRoute, $$RoutesTableReferences),
          DeliveryRoute,
          PrefetchHooks Function({bool workspaceId, bool counterpartiesRefs})
        > {
  $$RoutesTableTableManager(_$AppDatabase db, $RoutesTable table)
    : super(
        TableManagerState(
          db: db,
          table: table,
          createFilteringComposer: () => $$RoutesTableFilterComposer($db: db, $table: table),
          createOrderingComposer: () => $$RoutesTableOrderingComposer($db: db, $table: table),
          createComputedFieldComposer: () => $$RoutesTableAnnotationComposer($db: db, $table: table),
          updateCompanionCallback:
              ({
                Value<String> id = const Value.absent(),
                Value<String> workspaceId = const Value.absent(),
                Value<String> name = const Value.absent(),
                Value<int> sortOrder = const Value.absent(),
                Value<DateTime?> archivedAt = const Value.absent(),
                Value<int> rowid = const Value.absent(),
              }) => RoutesCompanion(
                id: id,
                workspaceId: workspaceId,
                name: name,
                sortOrder: sortOrder,
                archivedAt: archivedAt,
                rowid: rowid,
              ),
          createCompanionCallback:
              ({
                required String id,
                required String workspaceId,
                required String name,
                Value<int> sortOrder = const Value.absent(),
                Value<DateTime?> archivedAt = const Value.absent(),
                Value<int> rowid = const Value.absent(),
              }) => RoutesCompanion.insert(
                id: id,
                workspaceId: workspaceId,
                name: name,
                sortOrder: sortOrder,
                archivedAt: archivedAt,
                rowid: rowid,
              ),
          withReferenceMapper: (p0) =>
              p0.map((e) => (e.readTable(table), $$RoutesTableReferences(db, table, e))).toList(),
          prefetchHooksCallback: ({workspaceId = false, counterpartiesRefs = false}) {
            return PrefetchHooks(
              db: db,
              explicitlyWatchedTables: [if (counterpartiesRefs) db.counterparties],
              addJoins:
                  <
                    T extends TableManagerState<
                      dynamic,
                      dynamic,
                      dynamic,
                      dynamic,
                      dynamic,
                      dynamic,
                      dynamic,
                      dynamic,
                      dynamic,
                      dynamic,
                      dynamic
                    >
                  >(state) {
                    if (workspaceId) {
                      state =
                          state.withJoin(
                                currentTable: table,
                                currentColumn: table.workspaceId,
                                referencedTable: $$RoutesTableReferences._workspaceIdTable(db),
                                referencedColumn: $$RoutesTableReferences._workspaceIdTable(db).id,
                              )
                              as T;
                    }

                    return state;
                  },
              getPrefetchedDataCallback: (items) async {
                return [
                  if (counterpartiesRefs)
                    await $_getPrefetchedData<DeliveryRoute, $RoutesTable, Counterparty>(
                      currentTable: table,
                      referencedTable: $$RoutesTableReferences._counterpartiesRefsTable(db),
                      managerFromTypedResult: (p0) => $$RoutesTableReferences(db, table, p0).counterpartiesRefs,
                      referencedItemsForCurrentItem: (item, referencedItems) =>
                          referencedItems.where((e) => e.routeId == item.id),
                      typedResults: items,
                    ),
                ];
              },
            );
          },
        ),
      );
}

typedef $$RoutesTableProcessedTableManager =
    ProcessedTableManager<
      _$AppDatabase,
      $RoutesTable,
      DeliveryRoute,
      $$RoutesTableFilterComposer,
      $$RoutesTableOrderingComposer,
      $$RoutesTableAnnotationComposer,
      $$RoutesTableCreateCompanionBuilder,
      $$RoutesTableUpdateCompanionBuilder,
      (DeliveryRoute, $$RoutesTableReferences),
      DeliveryRoute,
      PrefetchHooks Function({bool workspaceId, bool counterpartiesRefs})
    >;
typedef $$CounterpartiesTableCreateCompanionBuilder =
    CounterpartiesCompanion Function({
      required String id,
      required String workspaceId,
      required String name,
      Value<String?> phone,
      Value<String?> address,
      Value<String?> note,
      Value<String?> routeId,
      Value<int> stopOrder,
      required int localCode,
      required String startDate,
      Value<String?> archivedFrom,
      required DateTime createdAt,
      Value<String?> linkId,
      Value<int> rowid,
    });
typedef $$CounterpartiesTableUpdateCompanionBuilder =
    CounterpartiesCompanion Function({
      Value<String> id,
      Value<String> workspaceId,
      Value<String> name,
      Value<String?> phone,
      Value<String?> address,
      Value<String?> note,
      Value<String?> routeId,
      Value<int> stopOrder,
      Value<int> localCode,
      Value<String> startDate,
      Value<String?> archivedFrom,
      Value<DateTime> createdAt,
      Value<String?> linkId,
      Value<int> rowid,
    });

final class $$CounterpartiesTableReferences extends BaseReferences<_$AppDatabase, $CounterpartiesTable, Counterparty> {
  $$CounterpartiesTableReferences(super.$_db, super.$_table, super.$_typedResult);

  static $WorkspacesTable _workspaceIdTable(_$AppDatabase db) =>
      db.workspaces.createAlias('counterparties__workspace_id__workspaces__id');

  $$WorkspacesTableProcessedTableManager get workspaceId {
    final $_column = $_itemColumn<String>('workspace_id')!;

    final manager = $$WorkspacesTableTableManager($_db, $_db.workspaces).filter((f) => f.id.sqlEquals($_column));
    final item = $_typedResult.readTableOrNull(_workspaceIdTable($_db));
    if (item == null) return manager;
    return ProcessedTableManager(manager.$state.copyWith(prefetchedData: [item]));
  }

  static $RoutesTable _routeIdTable(_$AppDatabase db) => db.routes.createAlias('counterparties__route_id__routes__id');

  $$RoutesTableProcessedTableManager? get routeId {
    final $_column = $_itemColumn<String>('route_id');
    if ($_column == null) return null;
    final manager = $$RoutesTableTableManager($_db, $_db.routes).filter((f) => f.id.sqlEquals($_column));
    final item = $_typedResult.readTableOrNull(_routeIdTable($_db));
    if (item == null) return manager;
    return ProcessedTableManager(manager.$state.copyWith(prefetchedData: [item]));
  }

  static MultiTypedResultKey<$MilkItemsTable, List<MilkItem>> _milkItemsRefsTable(_$AppDatabase db) =>
      MultiTypedResultKey.fromTable(db.milkItems, aliasName: 'counterparties__id__milk_items__counterparty_id');

  $$MilkItemsTableProcessedTableManager get milkItemsRefs {
    final manager = $$MilkItemsTableTableManager(
      $_db,
      $_db.milkItems,
    ).filter((f) => f.counterpartyId.id.sqlEquals($_itemColumn<String>('id')!));

    final cache = $_typedResult.readTableOrNull(_milkItemsRefsTable($_db));
    return ProcessedTableManager(manager.$state.copyWith(prefetchedData: cache));
  }

  static MultiTypedResultKey<$PaymentsTable, List<Payment>> _paymentsRefsTable(_$AppDatabase db) =>
      MultiTypedResultKey.fromTable(db.payments, aliasName: 'counterparties__id__payments__counterparty_id');

  $$PaymentsTableProcessedTableManager get paymentsRefs {
    final manager = $$PaymentsTableTableManager(
      $_db,
      $_db.payments,
    ).filter((f) => f.counterpartyId.id.sqlEquals($_itemColumn<String>('id')!));

    final cache = $_typedResult.readTableOrNull(_paymentsRefsTable($_db));
    return ProcessedTableManager(manager.$state.copyWith(prefetchedData: cache));
  }

  static MultiTypedResultKey<$AdjustmentsTable, List<Adjustment>> _adjustmentsRefsTable(_$AppDatabase db) =>
      MultiTypedResultKey.fromTable(db.adjustments, aliasName: 'counterparties__id__adjustments__counterparty_id');

  $$AdjustmentsTableProcessedTableManager get adjustmentsRefs {
    final manager = $$AdjustmentsTableTableManager(
      $_db,
      $_db.adjustments,
    ).filter((f) => f.counterpartyId.id.sqlEquals($_itemColumn<String>('id')!));

    final cache = $_typedResult.readTableOrNull(_adjustmentsRefsTable($_db));
    return ProcessedTableManager(manager.$state.copyWith(prefetchedData: cache));
  }
}

class $$CounterpartiesTableFilterComposer extends Composer<_$AppDatabase, $CounterpartiesTable> {
  $$CounterpartiesTableFilterComposer({
    required super.$db,
    required super.$table,
    super.joinBuilder,
    super.$addJoinBuilderToRootComposer,
    super.$removeJoinBuilderFromRootComposer,
  });
  ColumnFilters<String> get id => $composableBuilder(column: $table.id, builder: (column) => ColumnFilters(column));

  ColumnFilters<String> get name => $composableBuilder(column: $table.name, builder: (column) => ColumnFilters(column));

  ColumnFilters<String> get phone =>
      $composableBuilder(column: $table.phone, builder: (column) => ColumnFilters(column));

  ColumnFilters<String> get address =>
      $composableBuilder(column: $table.address, builder: (column) => ColumnFilters(column));

  ColumnFilters<String> get note => $composableBuilder(column: $table.note, builder: (column) => ColumnFilters(column));

  ColumnFilters<int> get stopOrder =>
      $composableBuilder(column: $table.stopOrder, builder: (column) => ColumnFilters(column));

  ColumnFilters<int> get localCode =>
      $composableBuilder(column: $table.localCode, builder: (column) => ColumnFilters(column));

  ColumnFilters<String> get startDate =>
      $composableBuilder(column: $table.startDate, builder: (column) => ColumnFilters(column));

  ColumnFilters<String> get archivedFrom =>
      $composableBuilder(column: $table.archivedFrom, builder: (column) => ColumnFilters(column));

  ColumnFilters<DateTime> get createdAt =>
      $composableBuilder(column: $table.createdAt, builder: (column) => ColumnFilters(column));

  ColumnFilters<String> get linkId =>
      $composableBuilder(column: $table.linkId, builder: (column) => ColumnFilters(column));

  $$WorkspacesTableFilterComposer get workspaceId {
    final $$WorkspacesTableFilterComposer composer = $composerBuilder(
      composer: this,
      getCurrentColumn: (t) => t.workspaceId,
      referencedTable: $db.workspaces,
      getReferencedColumn: (t) => t.id,
      builder: (joinBuilder, {$addJoinBuilderToRootComposer, $removeJoinBuilderFromRootComposer}) =>
          $$WorkspacesTableFilterComposer(
            $db: $db,
            $table: $db.workspaces,
            $addJoinBuilderToRootComposer: $addJoinBuilderToRootComposer,
            joinBuilder: joinBuilder,
            $removeJoinBuilderFromRootComposer: $removeJoinBuilderFromRootComposer,
          ),
    );
    return composer;
  }

  $$RoutesTableFilterComposer get routeId {
    final $$RoutesTableFilterComposer composer = $composerBuilder(
      composer: this,
      getCurrentColumn: (t) => t.routeId,
      referencedTable: $db.routes,
      getReferencedColumn: (t) => t.id,
      builder: (joinBuilder, {$addJoinBuilderToRootComposer, $removeJoinBuilderFromRootComposer}) =>
          $$RoutesTableFilterComposer(
            $db: $db,
            $table: $db.routes,
            $addJoinBuilderToRootComposer: $addJoinBuilderToRootComposer,
            joinBuilder: joinBuilder,
            $removeJoinBuilderFromRootComposer: $removeJoinBuilderFromRootComposer,
          ),
    );
    return composer;
  }

  Expression<bool> milkItemsRefs(Expression<bool> Function($$MilkItemsTableFilterComposer f) f) {
    final $$MilkItemsTableFilterComposer composer = $composerBuilder(
      composer: this,
      getCurrentColumn: (t) => t.id,
      referencedTable: $db.milkItems,
      getReferencedColumn: (t) => t.counterpartyId,
      builder: (joinBuilder, {$addJoinBuilderToRootComposer, $removeJoinBuilderFromRootComposer}) =>
          $$MilkItemsTableFilterComposer(
            $db: $db,
            $table: $db.milkItems,
            $addJoinBuilderToRootComposer: $addJoinBuilderToRootComposer,
            joinBuilder: joinBuilder,
            $removeJoinBuilderFromRootComposer: $removeJoinBuilderFromRootComposer,
          ),
    );
    return f(composer);
  }

  Expression<bool> paymentsRefs(Expression<bool> Function($$PaymentsTableFilterComposer f) f) {
    final $$PaymentsTableFilterComposer composer = $composerBuilder(
      composer: this,
      getCurrentColumn: (t) => t.id,
      referencedTable: $db.payments,
      getReferencedColumn: (t) => t.counterpartyId,
      builder: (joinBuilder, {$addJoinBuilderToRootComposer, $removeJoinBuilderFromRootComposer}) =>
          $$PaymentsTableFilterComposer(
            $db: $db,
            $table: $db.payments,
            $addJoinBuilderToRootComposer: $addJoinBuilderToRootComposer,
            joinBuilder: joinBuilder,
            $removeJoinBuilderFromRootComposer: $removeJoinBuilderFromRootComposer,
          ),
    );
    return f(composer);
  }

  Expression<bool> adjustmentsRefs(Expression<bool> Function($$AdjustmentsTableFilterComposer f) f) {
    final $$AdjustmentsTableFilterComposer composer = $composerBuilder(
      composer: this,
      getCurrentColumn: (t) => t.id,
      referencedTable: $db.adjustments,
      getReferencedColumn: (t) => t.counterpartyId,
      builder: (joinBuilder, {$addJoinBuilderToRootComposer, $removeJoinBuilderFromRootComposer}) =>
          $$AdjustmentsTableFilterComposer(
            $db: $db,
            $table: $db.adjustments,
            $addJoinBuilderToRootComposer: $addJoinBuilderToRootComposer,
            joinBuilder: joinBuilder,
            $removeJoinBuilderFromRootComposer: $removeJoinBuilderFromRootComposer,
          ),
    );
    return f(composer);
  }
}

class $$CounterpartiesTableOrderingComposer extends Composer<_$AppDatabase, $CounterpartiesTable> {
  $$CounterpartiesTableOrderingComposer({
    required super.$db,
    required super.$table,
    super.joinBuilder,
    super.$addJoinBuilderToRootComposer,
    super.$removeJoinBuilderFromRootComposer,
  });
  ColumnOrderings<String> get id => $composableBuilder(column: $table.id, builder: (column) => ColumnOrderings(column));

  ColumnOrderings<String> get name =>
      $composableBuilder(column: $table.name, builder: (column) => ColumnOrderings(column));

  ColumnOrderings<String> get phone =>
      $composableBuilder(column: $table.phone, builder: (column) => ColumnOrderings(column));

  ColumnOrderings<String> get address =>
      $composableBuilder(column: $table.address, builder: (column) => ColumnOrderings(column));

  ColumnOrderings<String> get note =>
      $composableBuilder(column: $table.note, builder: (column) => ColumnOrderings(column));

  ColumnOrderings<int> get stopOrder =>
      $composableBuilder(column: $table.stopOrder, builder: (column) => ColumnOrderings(column));

  ColumnOrderings<int> get localCode =>
      $composableBuilder(column: $table.localCode, builder: (column) => ColumnOrderings(column));

  ColumnOrderings<String> get startDate =>
      $composableBuilder(column: $table.startDate, builder: (column) => ColumnOrderings(column));

  ColumnOrderings<String> get archivedFrom =>
      $composableBuilder(column: $table.archivedFrom, builder: (column) => ColumnOrderings(column));

  ColumnOrderings<DateTime> get createdAt =>
      $composableBuilder(column: $table.createdAt, builder: (column) => ColumnOrderings(column));

  ColumnOrderings<String> get linkId =>
      $composableBuilder(column: $table.linkId, builder: (column) => ColumnOrderings(column));

  $$WorkspacesTableOrderingComposer get workspaceId {
    final $$WorkspacesTableOrderingComposer composer = $composerBuilder(
      composer: this,
      getCurrentColumn: (t) => t.workspaceId,
      referencedTable: $db.workspaces,
      getReferencedColumn: (t) => t.id,
      builder: (joinBuilder, {$addJoinBuilderToRootComposer, $removeJoinBuilderFromRootComposer}) =>
          $$WorkspacesTableOrderingComposer(
            $db: $db,
            $table: $db.workspaces,
            $addJoinBuilderToRootComposer: $addJoinBuilderToRootComposer,
            joinBuilder: joinBuilder,
            $removeJoinBuilderFromRootComposer: $removeJoinBuilderFromRootComposer,
          ),
    );
    return composer;
  }

  $$RoutesTableOrderingComposer get routeId {
    final $$RoutesTableOrderingComposer composer = $composerBuilder(
      composer: this,
      getCurrentColumn: (t) => t.routeId,
      referencedTable: $db.routes,
      getReferencedColumn: (t) => t.id,
      builder: (joinBuilder, {$addJoinBuilderToRootComposer, $removeJoinBuilderFromRootComposer}) =>
          $$RoutesTableOrderingComposer(
            $db: $db,
            $table: $db.routes,
            $addJoinBuilderToRootComposer: $addJoinBuilderToRootComposer,
            joinBuilder: joinBuilder,
            $removeJoinBuilderFromRootComposer: $removeJoinBuilderFromRootComposer,
          ),
    );
    return composer;
  }
}

class $$CounterpartiesTableAnnotationComposer extends Composer<_$AppDatabase, $CounterpartiesTable> {
  $$CounterpartiesTableAnnotationComposer({
    required super.$db,
    required super.$table,
    super.joinBuilder,
    super.$addJoinBuilderToRootComposer,
    super.$removeJoinBuilderFromRootComposer,
  });
  GeneratedColumn<String> get id => $composableBuilder(column: $table.id, builder: (column) => column);

  GeneratedColumn<String> get name => $composableBuilder(column: $table.name, builder: (column) => column);

  GeneratedColumn<String> get phone => $composableBuilder(column: $table.phone, builder: (column) => column);

  GeneratedColumn<String> get address => $composableBuilder(column: $table.address, builder: (column) => column);

  GeneratedColumn<String> get note => $composableBuilder(column: $table.note, builder: (column) => column);

  GeneratedColumn<int> get stopOrder => $composableBuilder(column: $table.stopOrder, builder: (column) => column);

  GeneratedColumn<int> get localCode => $composableBuilder(column: $table.localCode, builder: (column) => column);

  GeneratedColumn<String> get startDate => $composableBuilder(column: $table.startDate, builder: (column) => column);

  GeneratedColumn<String> get archivedFrom =>
      $composableBuilder(column: $table.archivedFrom, builder: (column) => column);

  GeneratedColumn<DateTime> get createdAt => $composableBuilder(column: $table.createdAt, builder: (column) => column);

  GeneratedColumn<String> get linkId => $composableBuilder(column: $table.linkId, builder: (column) => column);

  $$WorkspacesTableAnnotationComposer get workspaceId {
    final $$WorkspacesTableAnnotationComposer composer = $composerBuilder(
      composer: this,
      getCurrentColumn: (t) => t.workspaceId,
      referencedTable: $db.workspaces,
      getReferencedColumn: (t) => t.id,
      builder: (joinBuilder, {$addJoinBuilderToRootComposer, $removeJoinBuilderFromRootComposer}) =>
          $$WorkspacesTableAnnotationComposer(
            $db: $db,
            $table: $db.workspaces,
            $addJoinBuilderToRootComposer: $addJoinBuilderToRootComposer,
            joinBuilder: joinBuilder,
            $removeJoinBuilderFromRootComposer: $removeJoinBuilderFromRootComposer,
          ),
    );
    return composer;
  }

  $$RoutesTableAnnotationComposer get routeId {
    final $$RoutesTableAnnotationComposer composer = $composerBuilder(
      composer: this,
      getCurrentColumn: (t) => t.routeId,
      referencedTable: $db.routes,
      getReferencedColumn: (t) => t.id,
      builder: (joinBuilder, {$addJoinBuilderToRootComposer, $removeJoinBuilderFromRootComposer}) =>
          $$RoutesTableAnnotationComposer(
            $db: $db,
            $table: $db.routes,
            $addJoinBuilderToRootComposer: $addJoinBuilderToRootComposer,
            joinBuilder: joinBuilder,
            $removeJoinBuilderFromRootComposer: $removeJoinBuilderFromRootComposer,
          ),
    );
    return composer;
  }

  Expression<T> milkItemsRefs<T extends Object>(Expression<T> Function($$MilkItemsTableAnnotationComposer a) f) {
    final $$MilkItemsTableAnnotationComposer composer = $composerBuilder(
      composer: this,
      getCurrentColumn: (t) => t.id,
      referencedTable: $db.milkItems,
      getReferencedColumn: (t) => t.counterpartyId,
      builder: (joinBuilder, {$addJoinBuilderToRootComposer, $removeJoinBuilderFromRootComposer}) =>
          $$MilkItemsTableAnnotationComposer(
            $db: $db,
            $table: $db.milkItems,
            $addJoinBuilderToRootComposer: $addJoinBuilderToRootComposer,
            joinBuilder: joinBuilder,
            $removeJoinBuilderFromRootComposer: $removeJoinBuilderFromRootComposer,
          ),
    );
    return f(composer);
  }

  Expression<T> paymentsRefs<T extends Object>(Expression<T> Function($$PaymentsTableAnnotationComposer a) f) {
    final $$PaymentsTableAnnotationComposer composer = $composerBuilder(
      composer: this,
      getCurrentColumn: (t) => t.id,
      referencedTable: $db.payments,
      getReferencedColumn: (t) => t.counterpartyId,
      builder: (joinBuilder, {$addJoinBuilderToRootComposer, $removeJoinBuilderFromRootComposer}) =>
          $$PaymentsTableAnnotationComposer(
            $db: $db,
            $table: $db.payments,
            $addJoinBuilderToRootComposer: $addJoinBuilderToRootComposer,
            joinBuilder: joinBuilder,
            $removeJoinBuilderFromRootComposer: $removeJoinBuilderFromRootComposer,
          ),
    );
    return f(composer);
  }

  Expression<T> adjustmentsRefs<T extends Object>(Expression<T> Function($$AdjustmentsTableAnnotationComposer a) f) {
    final $$AdjustmentsTableAnnotationComposer composer = $composerBuilder(
      composer: this,
      getCurrentColumn: (t) => t.id,
      referencedTable: $db.adjustments,
      getReferencedColumn: (t) => t.counterpartyId,
      builder: (joinBuilder, {$addJoinBuilderToRootComposer, $removeJoinBuilderFromRootComposer}) =>
          $$AdjustmentsTableAnnotationComposer(
            $db: $db,
            $table: $db.adjustments,
            $addJoinBuilderToRootComposer: $addJoinBuilderToRootComposer,
            joinBuilder: joinBuilder,
            $removeJoinBuilderFromRootComposer: $removeJoinBuilderFromRootComposer,
          ),
    );
    return f(composer);
  }
}

class $$CounterpartiesTableTableManager
    extends
        RootTableManager<
          _$AppDatabase,
          $CounterpartiesTable,
          Counterparty,
          $$CounterpartiesTableFilterComposer,
          $$CounterpartiesTableOrderingComposer,
          $$CounterpartiesTableAnnotationComposer,
          $$CounterpartiesTableCreateCompanionBuilder,
          $$CounterpartiesTableUpdateCompanionBuilder,
          (Counterparty, $$CounterpartiesTableReferences),
          Counterparty,
          PrefetchHooks Function({
            bool workspaceId,
            bool routeId,
            bool milkItemsRefs,
            bool paymentsRefs,
            bool adjustmentsRefs,
          })
        > {
  $$CounterpartiesTableTableManager(_$AppDatabase db, $CounterpartiesTable table)
    : super(
        TableManagerState(
          db: db,
          table: table,
          createFilteringComposer: () => $$CounterpartiesTableFilterComposer($db: db, $table: table),
          createOrderingComposer: () => $$CounterpartiesTableOrderingComposer($db: db, $table: table),
          createComputedFieldComposer: () => $$CounterpartiesTableAnnotationComposer($db: db, $table: table),
          updateCompanionCallback:
              ({
                Value<String> id = const Value.absent(),
                Value<String> workspaceId = const Value.absent(),
                Value<String> name = const Value.absent(),
                Value<String?> phone = const Value.absent(),
                Value<String?> address = const Value.absent(),
                Value<String?> note = const Value.absent(),
                Value<String?> routeId = const Value.absent(),
                Value<int> stopOrder = const Value.absent(),
                Value<int> localCode = const Value.absent(),
                Value<String> startDate = const Value.absent(),
                Value<String?> archivedFrom = const Value.absent(),
                Value<DateTime> createdAt = const Value.absent(),
                Value<String?> linkId = const Value.absent(),
                Value<int> rowid = const Value.absent(),
              }) => CounterpartiesCompanion(
                id: id,
                workspaceId: workspaceId,
                name: name,
                phone: phone,
                address: address,
                note: note,
                routeId: routeId,
                stopOrder: stopOrder,
                localCode: localCode,
                startDate: startDate,
                archivedFrom: archivedFrom,
                createdAt: createdAt,
                linkId: linkId,
                rowid: rowid,
              ),
          createCompanionCallback:
              ({
                required String id,
                required String workspaceId,
                required String name,
                Value<String?> phone = const Value.absent(),
                Value<String?> address = const Value.absent(),
                Value<String?> note = const Value.absent(),
                Value<String?> routeId = const Value.absent(),
                Value<int> stopOrder = const Value.absent(),
                required int localCode,
                required String startDate,
                Value<String?> archivedFrom = const Value.absent(),
                required DateTime createdAt,
                Value<String?> linkId = const Value.absent(),
                Value<int> rowid = const Value.absent(),
              }) => CounterpartiesCompanion.insert(
                id: id,
                workspaceId: workspaceId,
                name: name,
                phone: phone,
                address: address,
                note: note,
                routeId: routeId,
                stopOrder: stopOrder,
                localCode: localCode,
                startDate: startDate,
                archivedFrom: archivedFrom,
                createdAt: createdAt,
                linkId: linkId,
                rowid: rowid,
              ),
          withReferenceMapper: (p0) =>
              p0.map((e) => (e.readTable(table), $$CounterpartiesTableReferences(db, table, e))).toList(),
          prefetchHooksCallback:
              ({
                workspaceId = false,
                routeId = false,
                milkItemsRefs = false,
                paymentsRefs = false,
                adjustmentsRefs = false,
              }) {
                return PrefetchHooks(
                  db: db,
                  explicitlyWatchedTables: [
                    if (milkItemsRefs) db.milkItems,
                    if (paymentsRefs) db.payments,
                    if (adjustmentsRefs) db.adjustments,
                  ],
                  addJoins:
                      <
                        T extends TableManagerState<
                          dynamic,
                          dynamic,
                          dynamic,
                          dynamic,
                          dynamic,
                          dynamic,
                          dynamic,
                          dynamic,
                          dynamic,
                          dynamic,
                          dynamic
                        >
                      >(state) {
                        if (workspaceId) {
                          state =
                              state.withJoin(
                                    currentTable: table,
                                    currentColumn: table.workspaceId,
                                    referencedTable: $$CounterpartiesTableReferences._workspaceIdTable(db),
                                    referencedColumn: $$CounterpartiesTableReferences._workspaceIdTable(db).id,
                                  )
                                  as T;
                        }
                        if (routeId) {
                          state =
                              state.withJoin(
                                    currentTable: table,
                                    currentColumn: table.routeId,
                                    referencedTable: $$CounterpartiesTableReferences._routeIdTable(db),
                                    referencedColumn: $$CounterpartiesTableReferences._routeIdTable(db).id,
                                  )
                                  as T;
                        }

                        return state;
                      },
                  getPrefetchedDataCallback: (items) async {
                    return [
                      if (milkItemsRefs)
                        await $_getPrefetchedData<Counterparty, $CounterpartiesTable, MilkItem>(
                          currentTable: table,
                          referencedTable: $$CounterpartiesTableReferences._milkItemsRefsTable(db),
                          managerFromTypedResult: (p0) => $$CounterpartiesTableReferences(db, table, p0).milkItemsRefs,
                          referencedItemsForCurrentItem: (item, referencedItems) =>
                              referencedItems.where((e) => e.counterpartyId == item.id),
                          typedResults: items,
                        ),
                      if (paymentsRefs)
                        await $_getPrefetchedData<Counterparty, $CounterpartiesTable, Payment>(
                          currentTable: table,
                          referencedTable: $$CounterpartiesTableReferences._paymentsRefsTable(db),
                          managerFromTypedResult: (p0) => $$CounterpartiesTableReferences(db, table, p0).paymentsRefs,
                          referencedItemsForCurrentItem: (item, referencedItems) =>
                              referencedItems.where((e) => e.counterpartyId == item.id),
                          typedResults: items,
                        ),
                      if (adjustmentsRefs)
                        await $_getPrefetchedData<Counterparty, $CounterpartiesTable, Adjustment>(
                          currentTable: table,
                          referencedTable: $$CounterpartiesTableReferences._adjustmentsRefsTable(db),
                          managerFromTypedResult: (p0) =>
                              $$CounterpartiesTableReferences(db, table, p0).adjustmentsRefs,
                          referencedItemsForCurrentItem: (item, referencedItems) =>
                              referencedItems.where((e) => e.counterpartyId == item.id),
                          typedResults: items,
                        ),
                    ];
                  },
                );
              },
        ),
      );
}

typedef $$CounterpartiesTableProcessedTableManager =
    ProcessedTableManager<
      _$AppDatabase,
      $CounterpartiesTable,
      Counterparty,
      $$CounterpartiesTableFilterComposer,
      $$CounterpartiesTableOrderingComposer,
      $$CounterpartiesTableAnnotationComposer,
      $$CounterpartiesTableCreateCompanionBuilder,
      $$CounterpartiesTableUpdateCompanionBuilder,
      (Counterparty, $$CounterpartiesTableReferences),
      Counterparty,
      PrefetchHooks Function({
        bool workspaceId,
        bool routeId,
        bool milkItemsRefs,
        bool paymentsRefs,
        bool adjustmentsRefs,
      })
    >;
typedef $$MilkItemsTableCreateCompanionBuilder =
    MilkItemsCompanion Function({
      required String id,
      required String counterpartyId,
      required String type,
      Value<String> label,
      required String startDate,
      Value<String?> archivedFrom,
      Value<int> rowid,
    });
typedef $$MilkItemsTableUpdateCompanionBuilder =
    MilkItemsCompanion Function({
      Value<String> id,
      Value<String> counterpartyId,
      Value<String> type,
      Value<String> label,
      Value<String> startDate,
      Value<String?> archivedFrom,
      Value<int> rowid,
    });

final class $$MilkItemsTableReferences extends BaseReferences<_$AppDatabase, $MilkItemsTable, MilkItem> {
  $$MilkItemsTableReferences(super.$_db, super.$_table, super.$_typedResult);

  static $CounterpartiesTable _counterpartyIdTable(_$AppDatabase db) =>
      db.counterparties.createAlias('milk_items__counterparty_id__counterparties__id');

  $$CounterpartiesTableProcessedTableManager get counterpartyId {
    final $_column = $_itemColumn<String>('counterparty_id')!;

    final manager = $$CounterpartiesTableTableManager(
      $_db,
      $_db.counterparties,
    ).filter((f) => f.id.sqlEquals($_column));
    final item = $_typedResult.readTableOrNull(_counterpartyIdTable($_db));
    if (item == null) return manager;
    return ProcessedTableManager(manager.$state.copyWith(prefetchedData: [item]));
  }

  static MultiTypedResultKey<$RatesTable, List<RateRow>> _ratesRefsTable(_$AppDatabase db) =>
      MultiTypedResultKey.fromTable(db.rates, aliasName: 'milk_items__id__rates__milk_item_id');

  $$RatesTableProcessedTableManager get ratesRefs {
    final manager = $$RatesTableTableManager(
      $_db,
      $_db.rates,
    ).filter((f) => f.milkItemId.id.sqlEquals($_itemColumn<String>('id')!));

    final cache = $_typedResult.readTableOrNull(_ratesRefsTable($_db));
    return ProcessedTableManager(manager.$state.copyWith(prefetchedData: cache));
  }

  static MultiTypedResultKey<$ScheduleVersionsTable, List<ScheduleRow>> _scheduleVersionsRefsTable(_$AppDatabase db) =>
      MultiTypedResultKey.fromTable(db.scheduleVersions, aliasName: 'milk_items__id__schedule_versions__milk_item_id');

  $$ScheduleVersionsTableProcessedTableManager get scheduleVersionsRefs {
    final manager = $$ScheduleVersionsTableTableManager(
      $_db,
      $_db.scheduleVersions,
    ).filter((f) => f.milkItemId.id.sqlEquals($_itemColumn<String>('id')!));

    final cache = $_typedResult.readTableOrNull(_scheduleVersionsRefsTable($_db));
    return ProcessedTableManager(manager.$state.copyWith(prefetchedData: cache));
  }

  static MultiTypedResultKey<$PausesTable, List<PauseRow>> _pausesRefsTable(_$AppDatabase db) =>
      MultiTypedResultKey.fromTable(db.pauses, aliasName: 'milk_items__id__pauses__milk_item_id');

  $$PausesTableProcessedTableManager get pausesRefs {
    final manager = $$PausesTableTableManager(
      $_db,
      $_db.pauses,
    ).filter((f) => f.milkItemId.id.sqlEquals($_itemColumn<String>('id')!));

    final cache = $_typedResult.readTableOrNull(_pausesRefsTable($_db));
    return ProcessedTableManager(manager.$state.copyWith(prefetchedData: cache));
  }

  static MultiTypedResultKey<$DeliveryEntriesTable, List<DeliveryEntry>> _deliveryEntriesRefsTable(_$AppDatabase db) =>
      MultiTypedResultKey.fromTable(db.deliveryEntries, aliasName: 'milk_items__id__delivery_entries__milk_item_id');

  $$DeliveryEntriesTableProcessedTableManager get deliveryEntriesRefs {
    final manager = $$DeliveryEntriesTableTableManager(
      $_db,
      $_db.deliveryEntries,
    ).filter((f) => f.milkItemId.id.sqlEquals($_itemColumn<String>('id')!));

    final cache = $_typedResult.readTableOrNull(_deliveryEntriesRefsTable($_db));
    return ProcessedTableManager(manager.$state.copyWith(prefetchedData: cache));
  }
}

class $$MilkItemsTableFilterComposer extends Composer<_$AppDatabase, $MilkItemsTable> {
  $$MilkItemsTableFilterComposer({
    required super.$db,
    required super.$table,
    super.joinBuilder,
    super.$addJoinBuilderToRootComposer,
    super.$removeJoinBuilderFromRootComposer,
  });
  ColumnFilters<String> get id => $composableBuilder(column: $table.id, builder: (column) => ColumnFilters(column));

  ColumnFilters<String> get type => $composableBuilder(column: $table.type, builder: (column) => ColumnFilters(column));

  ColumnFilters<String> get label =>
      $composableBuilder(column: $table.label, builder: (column) => ColumnFilters(column));

  ColumnFilters<String> get startDate =>
      $composableBuilder(column: $table.startDate, builder: (column) => ColumnFilters(column));

  ColumnFilters<String> get archivedFrom =>
      $composableBuilder(column: $table.archivedFrom, builder: (column) => ColumnFilters(column));

  $$CounterpartiesTableFilterComposer get counterpartyId {
    final $$CounterpartiesTableFilterComposer composer = $composerBuilder(
      composer: this,
      getCurrentColumn: (t) => t.counterpartyId,
      referencedTable: $db.counterparties,
      getReferencedColumn: (t) => t.id,
      builder: (joinBuilder, {$addJoinBuilderToRootComposer, $removeJoinBuilderFromRootComposer}) =>
          $$CounterpartiesTableFilterComposer(
            $db: $db,
            $table: $db.counterparties,
            $addJoinBuilderToRootComposer: $addJoinBuilderToRootComposer,
            joinBuilder: joinBuilder,
            $removeJoinBuilderFromRootComposer: $removeJoinBuilderFromRootComposer,
          ),
    );
    return composer;
  }

  Expression<bool> ratesRefs(Expression<bool> Function($$RatesTableFilterComposer f) f) {
    final $$RatesTableFilterComposer composer = $composerBuilder(
      composer: this,
      getCurrentColumn: (t) => t.id,
      referencedTable: $db.rates,
      getReferencedColumn: (t) => t.milkItemId,
      builder: (joinBuilder, {$addJoinBuilderToRootComposer, $removeJoinBuilderFromRootComposer}) =>
          $$RatesTableFilterComposer(
            $db: $db,
            $table: $db.rates,
            $addJoinBuilderToRootComposer: $addJoinBuilderToRootComposer,
            joinBuilder: joinBuilder,
            $removeJoinBuilderFromRootComposer: $removeJoinBuilderFromRootComposer,
          ),
    );
    return f(composer);
  }

  Expression<bool> scheduleVersionsRefs(Expression<bool> Function($$ScheduleVersionsTableFilterComposer f) f) {
    final $$ScheduleVersionsTableFilterComposer composer = $composerBuilder(
      composer: this,
      getCurrentColumn: (t) => t.id,
      referencedTable: $db.scheduleVersions,
      getReferencedColumn: (t) => t.milkItemId,
      builder: (joinBuilder, {$addJoinBuilderToRootComposer, $removeJoinBuilderFromRootComposer}) =>
          $$ScheduleVersionsTableFilterComposer(
            $db: $db,
            $table: $db.scheduleVersions,
            $addJoinBuilderToRootComposer: $addJoinBuilderToRootComposer,
            joinBuilder: joinBuilder,
            $removeJoinBuilderFromRootComposer: $removeJoinBuilderFromRootComposer,
          ),
    );
    return f(composer);
  }

  Expression<bool> pausesRefs(Expression<bool> Function($$PausesTableFilterComposer f) f) {
    final $$PausesTableFilterComposer composer = $composerBuilder(
      composer: this,
      getCurrentColumn: (t) => t.id,
      referencedTable: $db.pauses,
      getReferencedColumn: (t) => t.milkItemId,
      builder: (joinBuilder, {$addJoinBuilderToRootComposer, $removeJoinBuilderFromRootComposer}) =>
          $$PausesTableFilterComposer(
            $db: $db,
            $table: $db.pauses,
            $addJoinBuilderToRootComposer: $addJoinBuilderToRootComposer,
            joinBuilder: joinBuilder,
            $removeJoinBuilderFromRootComposer: $removeJoinBuilderFromRootComposer,
          ),
    );
    return f(composer);
  }

  Expression<bool> deliveryEntriesRefs(Expression<bool> Function($$DeliveryEntriesTableFilterComposer f) f) {
    final $$DeliveryEntriesTableFilterComposer composer = $composerBuilder(
      composer: this,
      getCurrentColumn: (t) => t.id,
      referencedTable: $db.deliveryEntries,
      getReferencedColumn: (t) => t.milkItemId,
      builder: (joinBuilder, {$addJoinBuilderToRootComposer, $removeJoinBuilderFromRootComposer}) =>
          $$DeliveryEntriesTableFilterComposer(
            $db: $db,
            $table: $db.deliveryEntries,
            $addJoinBuilderToRootComposer: $addJoinBuilderToRootComposer,
            joinBuilder: joinBuilder,
            $removeJoinBuilderFromRootComposer: $removeJoinBuilderFromRootComposer,
          ),
    );
    return f(composer);
  }
}

class $$MilkItemsTableOrderingComposer extends Composer<_$AppDatabase, $MilkItemsTable> {
  $$MilkItemsTableOrderingComposer({
    required super.$db,
    required super.$table,
    super.joinBuilder,
    super.$addJoinBuilderToRootComposer,
    super.$removeJoinBuilderFromRootComposer,
  });
  ColumnOrderings<String> get id => $composableBuilder(column: $table.id, builder: (column) => ColumnOrderings(column));

  ColumnOrderings<String> get type =>
      $composableBuilder(column: $table.type, builder: (column) => ColumnOrderings(column));

  ColumnOrderings<String> get label =>
      $composableBuilder(column: $table.label, builder: (column) => ColumnOrderings(column));

  ColumnOrderings<String> get startDate =>
      $composableBuilder(column: $table.startDate, builder: (column) => ColumnOrderings(column));

  ColumnOrderings<String> get archivedFrom =>
      $composableBuilder(column: $table.archivedFrom, builder: (column) => ColumnOrderings(column));

  $$CounterpartiesTableOrderingComposer get counterpartyId {
    final $$CounterpartiesTableOrderingComposer composer = $composerBuilder(
      composer: this,
      getCurrentColumn: (t) => t.counterpartyId,
      referencedTable: $db.counterparties,
      getReferencedColumn: (t) => t.id,
      builder: (joinBuilder, {$addJoinBuilderToRootComposer, $removeJoinBuilderFromRootComposer}) =>
          $$CounterpartiesTableOrderingComposer(
            $db: $db,
            $table: $db.counterparties,
            $addJoinBuilderToRootComposer: $addJoinBuilderToRootComposer,
            joinBuilder: joinBuilder,
            $removeJoinBuilderFromRootComposer: $removeJoinBuilderFromRootComposer,
          ),
    );
    return composer;
  }
}

class $$MilkItemsTableAnnotationComposer extends Composer<_$AppDatabase, $MilkItemsTable> {
  $$MilkItemsTableAnnotationComposer({
    required super.$db,
    required super.$table,
    super.joinBuilder,
    super.$addJoinBuilderToRootComposer,
    super.$removeJoinBuilderFromRootComposer,
  });
  GeneratedColumn<String> get id => $composableBuilder(column: $table.id, builder: (column) => column);

  GeneratedColumn<String> get type => $composableBuilder(column: $table.type, builder: (column) => column);

  GeneratedColumn<String> get label => $composableBuilder(column: $table.label, builder: (column) => column);

  GeneratedColumn<String> get startDate => $composableBuilder(column: $table.startDate, builder: (column) => column);

  GeneratedColumn<String> get archivedFrom =>
      $composableBuilder(column: $table.archivedFrom, builder: (column) => column);

  $$CounterpartiesTableAnnotationComposer get counterpartyId {
    final $$CounterpartiesTableAnnotationComposer composer = $composerBuilder(
      composer: this,
      getCurrentColumn: (t) => t.counterpartyId,
      referencedTable: $db.counterparties,
      getReferencedColumn: (t) => t.id,
      builder: (joinBuilder, {$addJoinBuilderToRootComposer, $removeJoinBuilderFromRootComposer}) =>
          $$CounterpartiesTableAnnotationComposer(
            $db: $db,
            $table: $db.counterparties,
            $addJoinBuilderToRootComposer: $addJoinBuilderToRootComposer,
            joinBuilder: joinBuilder,
            $removeJoinBuilderFromRootComposer: $removeJoinBuilderFromRootComposer,
          ),
    );
    return composer;
  }

  Expression<T> ratesRefs<T extends Object>(Expression<T> Function($$RatesTableAnnotationComposer a) f) {
    final $$RatesTableAnnotationComposer composer = $composerBuilder(
      composer: this,
      getCurrentColumn: (t) => t.id,
      referencedTable: $db.rates,
      getReferencedColumn: (t) => t.milkItemId,
      builder: (joinBuilder, {$addJoinBuilderToRootComposer, $removeJoinBuilderFromRootComposer}) =>
          $$RatesTableAnnotationComposer(
            $db: $db,
            $table: $db.rates,
            $addJoinBuilderToRootComposer: $addJoinBuilderToRootComposer,
            joinBuilder: joinBuilder,
            $removeJoinBuilderFromRootComposer: $removeJoinBuilderFromRootComposer,
          ),
    );
    return f(composer);
  }

  Expression<T> scheduleVersionsRefs<T extends Object>(
    Expression<T> Function($$ScheduleVersionsTableAnnotationComposer a) f,
  ) {
    final $$ScheduleVersionsTableAnnotationComposer composer = $composerBuilder(
      composer: this,
      getCurrentColumn: (t) => t.id,
      referencedTable: $db.scheduleVersions,
      getReferencedColumn: (t) => t.milkItemId,
      builder: (joinBuilder, {$addJoinBuilderToRootComposer, $removeJoinBuilderFromRootComposer}) =>
          $$ScheduleVersionsTableAnnotationComposer(
            $db: $db,
            $table: $db.scheduleVersions,
            $addJoinBuilderToRootComposer: $addJoinBuilderToRootComposer,
            joinBuilder: joinBuilder,
            $removeJoinBuilderFromRootComposer: $removeJoinBuilderFromRootComposer,
          ),
    );
    return f(composer);
  }

  Expression<T> pausesRefs<T extends Object>(Expression<T> Function($$PausesTableAnnotationComposer a) f) {
    final $$PausesTableAnnotationComposer composer = $composerBuilder(
      composer: this,
      getCurrentColumn: (t) => t.id,
      referencedTable: $db.pauses,
      getReferencedColumn: (t) => t.milkItemId,
      builder: (joinBuilder, {$addJoinBuilderToRootComposer, $removeJoinBuilderFromRootComposer}) =>
          $$PausesTableAnnotationComposer(
            $db: $db,
            $table: $db.pauses,
            $addJoinBuilderToRootComposer: $addJoinBuilderToRootComposer,
            joinBuilder: joinBuilder,
            $removeJoinBuilderFromRootComposer: $removeJoinBuilderFromRootComposer,
          ),
    );
    return f(composer);
  }

  Expression<T> deliveryEntriesRefs<T extends Object>(
    Expression<T> Function($$DeliveryEntriesTableAnnotationComposer a) f,
  ) {
    final $$DeliveryEntriesTableAnnotationComposer composer = $composerBuilder(
      composer: this,
      getCurrentColumn: (t) => t.id,
      referencedTable: $db.deliveryEntries,
      getReferencedColumn: (t) => t.milkItemId,
      builder: (joinBuilder, {$addJoinBuilderToRootComposer, $removeJoinBuilderFromRootComposer}) =>
          $$DeliveryEntriesTableAnnotationComposer(
            $db: $db,
            $table: $db.deliveryEntries,
            $addJoinBuilderToRootComposer: $addJoinBuilderToRootComposer,
            joinBuilder: joinBuilder,
            $removeJoinBuilderFromRootComposer: $removeJoinBuilderFromRootComposer,
          ),
    );
    return f(composer);
  }
}

class $$MilkItemsTableTableManager
    extends
        RootTableManager<
          _$AppDatabase,
          $MilkItemsTable,
          MilkItem,
          $$MilkItemsTableFilterComposer,
          $$MilkItemsTableOrderingComposer,
          $$MilkItemsTableAnnotationComposer,
          $$MilkItemsTableCreateCompanionBuilder,
          $$MilkItemsTableUpdateCompanionBuilder,
          (MilkItem, $$MilkItemsTableReferences),
          MilkItem,
          PrefetchHooks Function({
            bool counterpartyId,
            bool ratesRefs,
            bool scheduleVersionsRefs,
            bool pausesRefs,
            bool deliveryEntriesRefs,
          })
        > {
  $$MilkItemsTableTableManager(_$AppDatabase db, $MilkItemsTable table)
    : super(
        TableManagerState(
          db: db,
          table: table,
          createFilteringComposer: () => $$MilkItemsTableFilterComposer($db: db, $table: table),
          createOrderingComposer: () => $$MilkItemsTableOrderingComposer($db: db, $table: table),
          createComputedFieldComposer: () => $$MilkItemsTableAnnotationComposer($db: db, $table: table),
          updateCompanionCallback:
              ({
                Value<String> id = const Value.absent(),
                Value<String> counterpartyId = const Value.absent(),
                Value<String> type = const Value.absent(),
                Value<String> label = const Value.absent(),
                Value<String> startDate = const Value.absent(),
                Value<String?> archivedFrom = const Value.absent(),
                Value<int> rowid = const Value.absent(),
              }) => MilkItemsCompanion(
                id: id,
                counterpartyId: counterpartyId,
                type: type,
                label: label,
                startDate: startDate,
                archivedFrom: archivedFrom,
                rowid: rowid,
              ),
          createCompanionCallback:
              ({
                required String id,
                required String counterpartyId,
                required String type,
                Value<String> label = const Value.absent(),
                required String startDate,
                Value<String?> archivedFrom = const Value.absent(),
                Value<int> rowid = const Value.absent(),
              }) => MilkItemsCompanion.insert(
                id: id,
                counterpartyId: counterpartyId,
                type: type,
                label: label,
                startDate: startDate,
                archivedFrom: archivedFrom,
                rowid: rowid,
              ),
          withReferenceMapper: (p0) =>
              p0.map((e) => (e.readTable(table), $$MilkItemsTableReferences(db, table, e))).toList(),
          prefetchHooksCallback:
              ({
                counterpartyId = false,
                ratesRefs = false,
                scheduleVersionsRefs = false,
                pausesRefs = false,
                deliveryEntriesRefs = false,
              }) {
                return PrefetchHooks(
                  db: db,
                  explicitlyWatchedTables: [
                    if (ratesRefs) db.rates,
                    if (scheduleVersionsRefs) db.scheduleVersions,
                    if (pausesRefs) db.pauses,
                    if (deliveryEntriesRefs) db.deliveryEntries,
                  ],
                  addJoins:
                      <
                        T extends TableManagerState<
                          dynamic,
                          dynamic,
                          dynamic,
                          dynamic,
                          dynamic,
                          dynamic,
                          dynamic,
                          dynamic,
                          dynamic,
                          dynamic,
                          dynamic
                        >
                      >(state) {
                        if (counterpartyId) {
                          state =
                              state.withJoin(
                                    currentTable: table,
                                    currentColumn: table.counterpartyId,
                                    referencedTable: $$MilkItemsTableReferences._counterpartyIdTable(db),
                                    referencedColumn: $$MilkItemsTableReferences._counterpartyIdTable(db).id,
                                  )
                                  as T;
                        }

                        return state;
                      },
                  getPrefetchedDataCallback: (items) async {
                    return [
                      if (ratesRefs)
                        await $_getPrefetchedData<MilkItem, $MilkItemsTable, RateRow>(
                          currentTable: table,
                          referencedTable: $$MilkItemsTableReferences._ratesRefsTable(db),
                          managerFromTypedResult: (p0) => $$MilkItemsTableReferences(db, table, p0).ratesRefs,
                          referencedItemsForCurrentItem: (item, referencedItems) =>
                              referencedItems.where((e) => e.milkItemId == item.id),
                          typedResults: items,
                        ),
                      if (scheduleVersionsRefs)
                        await $_getPrefetchedData<MilkItem, $MilkItemsTable, ScheduleRow>(
                          currentTable: table,
                          referencedTable: $$MilkItemsTableReferences._scheduleVersionsRefsTable(db),
                          managerFromTypedResult: (p0) =>
                              $$MilkItemsTableReferences(db, table, p0).scheduleVersionsRefs,
                          referencedItemsForCurrentItem: (item, referencedItems) =>
                              referencedItems.where((e) => e.milkItemId == item.id),
                          typedResults: items,
                        ),
                      if (pausesRefs)
                        await $_getPrefetchedData<MilkItem, $MilkItemsTable, PauseRow>(
                          currentTable: table,
                          referencedTable: $$MilkItemsTableReferences._pausesRefsTable(db),
                          managerFromTypedResult: (p0) => $$MilkItemsTableReferences(db, table, p0).pausesRefs,
                          referencedItemsForCurrentItem: (item, referencedItems) =>
                              referencedItems.where((e) => e.milkItemId == item.id),
                          typedResults: items,
                        ),
                      if (deliveryEntriesRefs)
                        await $_getPrefetchedData<MilkItem, $MilkItemsTable, DeliveryEntry>(
                          currentTable: table,
                          referencedTable: $$MilkItemsTableReferences._deliveryEntriesRefsTable(db),
                          managerFromTypedResult: (p0) => $$MilkItemsTableReferences(db, table, p0).deliveryEntriesRefs,
                          referencedItemsForCurrentItem: (item, referencedItems) =>
                              referencedItems.where((e) => e.milkItemId == item.id),
                          typedResults: items,
                        ),
                    ];
                  },
                );
              },
        ),
      );
}

typedef $$MilkItemsTableProcessedTableManager =
    ProcessedTableManager<
      _$AppDatabase,
      $MilkItemsTable,
      MilkItem,
      $$MilkItemsTableFilterComposer,
      $$MilkItemsTableOrderingComposer,
      $$MilkItemsTableAnnotationComposer,
      $$MilkItemsTableCreateCompanionBuilder,
      $$MilkItemsTableUpdateCompanionBuilder,
      (MilkItem, $$MilkItemsTableReferences),
      MilkItem,
      PrefetchHooks Function({
        bool counterpartyId,
        bool ratesRefs,
        bool scheduleVersionsRefs,
        bool pausesRefs,
        bool deliveryEntriesRefs,
      })
    >;
typedef $$RatesTableCreateCompanionBuilder =
    RatesCompanion Function({
      required String id,
      required String milkItemId,
      required String effectiveFrom,
      required int ratePaisePerLitre,
      required DateTime createdAt,
      Value<int> rowid,
    });
typedef $$RatesTableUpdateCompanionBuilder =
    RatesCompanion Function({
      Value<String> id,
      Value<String> milkItemId,
      Value<String> effectiveFrom,
      Value<int> ratePaisePerLitre,
      Value<DateTime> createdAt,
      Value<int> rowid,
    });

final class $$RatesTableReferences extends BaseReferences<_$AppDatabase, $RatesTable, RateRow> {
  $$RatesTableReferences(super.$_db, super.$_table, super.$_typedResult);

  static $MilkItemsTable _milkItemIdTable(_$AppDatabase db) =>
      db.milkItems.createAlias('rates__milk_item_id__milk_items__id');

  $$MilkItemsTableProcessedTableManager get milkItemId {
    final $_column = $_itemColumn<String>('milk_item_id')!;

    final manager = $$MilkItemsTableTableManager($_db, $_db.milkItems).filter((f) => f.id.sqlEquals($_column));
    final item = $_typedResult.readTableOrNull(_milkItemIdTable($_db));
    if (item == null) return manager;
    return ProcessedTableManager(manager.$state.copyWith(prefetchedData: [item]));
  }
}

class $$RatesTableFilterComposer extends Composer<_$AppDatabase, $RatesTable> {
  $$RatesTableFilterComposer({
    required super.$db,
    required super.$table,
    super.joinBuilder,
    super.$addJoinBuilderToRootComposer,
    super.$removeJoinBuilderFromRootComposer,
  });
  ColumnFilters<String> get id => $composableBuilder(column: $table.id, builder: (column) => ColumnFilters(column));

  ColumnFilters<String> get effectiveFrom =>
      $composableBuilder(column: $table.effectiveFrom, builder: (column) => ColumnFilters(column));

  ColumnFilters<int> get ratePaisePerLitre =>
      $composableBuilder(column: $table.ratePaisePerLitre, builder: (column) => ColumnFilters(column));

  ColumnFilters<DateTime> get createdAt =>
      $composableBuilder(column: $table.createdAt, builder: (column) => ColumnFilters(column));

  $$MilkItemsTableFilterComposer get milkItemId {
    final $$MilkItemsTableFilterComposer composer = $composerBuilder(
      composer: this,
      getCurrentColumn: (t) => t.milkItemId,
      referencedTable: $db.milkItems,
      getReferencedColumn: (t) => t.id,
      builder: (joinBuilder, {$addJoinBuilderToRootComposer, $removeJoinBuilderFromRootComposer}) =>
          $$MilkItemsTableFilterComposer(
            $db: $db,
            $table: $db.milkItems,
            $addJoinBuilderToRootComposer: $addJoinBuilderToRootComposer,
            joinBuilder: joinBuilder,
            $removeJoinBuilderFromRootComposer: $removeJoinBuilderFromRootComposer,
          ),
    );
    return composer;
  }
}

class $$RatesTableOrderingComposer extends Composer<_$AppDatabase, $RatesTable> {
  $$RatesTableOrderingComposer({
    required super.$db,
    required super.$table,
    super.joinBuilder,
    super.$addJoinBuilderToRootComposer,
    super.$removeJoinBuilderFromRootComposer,
  });
  ColumnOrderings<String> get id => $composableBuilder(column: $table.id, builder: (column) => ColumnOrderings(column));

  ColumnOrderings<String> get effectiveFrom =>
      $composableBuilder(column: $table.effectiveFrom, builder: (column) => ColumnOrderings(column));

  ColumnOrderings<int> get ratePaisePerLitre =>
      $composableBuilder(column: $table.ratePaisePerLitre, builder: (column) => ColumnOrderings(column));

  ColumnOrderings<DateTime> get createdAt =>
      $composableBuilder(column: $table.createdAt, builder: (column) => ColumnOrderings(column));

  $$MilkItemsTableOrderingComposer get milkItemId {
    final $$MilkItemsTableOrderingComposer composer = $composerBuilder(
      composer: this,
      getCurrentColumn: (t) => t.milkItemId,
      referencedTable: $db.milkItems,
      getReferencedColumn: (t) => t.id,
      builder: (joinBuilder, {$addJoinBuilderToRootComposer, $removeJoinBuilderFromRootComposer}) =>
          $$MilkItemsTableOrderingComposer(
            $db: $db,
            $table: $db.milkItems,
            $addJoinBuilderToRootComposer: $addJoinBuilderToRootComposer,
            joinBuilder: joinBuilder,
            $removeJoinBuilderFromRootComposer: $removeJoinBuilderFromRootComposer,
          ),
    );
    return composer;
  }
}

class $$RatesTableAnnotationComposer extends Composer<_$AppDatabase, $RatesTable> {
  $$RatesTableAnnotationComposer({
    required super.$db,
    required super.$table,
    super.joinBuilder,
    super.$addJoinBuilderToRootComposer,
    super.$removeJoinBuilderFromRootComposer,
  });
  GeneratedColumn<String> get id => $composableBuilder(column: $table.id, builder: (column) => column);

  GeneratedColumn<String> get effectiveFrom =>
      $composableBuilder(column: $table.effectiveFrom, builder: (column) => column);

  GeneratedColumn<int> get ratePaisePerLitre =>
      $composableBuilder(column: $table.ratePaisePerLitre, builder: (column) => column);

  GeneratedColumn<DateTime> get createdAt => $composableBuilder(column: $table.createdAt, builder: (column) => column);

  $$MilkItemsTableAnnotationComposer get milkItemId {
    final $$MilkItemsTableAnnotationComposer composer = $composerBuilder(
      composer: this,
      getCurrentColumn: (t) => t.milkItemId,
      referencedTable: $db.milkItems,
      getReferencedColumn: (t) => t.id,
      builder: (joinBuilder, {$addJoinBuilderToRootComposer, $removeJoinBuilderFromRootComposer}) =>
          $$MilkItemsTableAnnotationComposer(
            $db: $db,
            $table: $db.milkItems,
            $addJoinBuilderToRootComposer: $addJoinBuilderToRootComposer,
            joinBuilder: joinBuilder,
            $removeJoinBuilderFromRootComposer: $removeJoinBuilderFromRootComposer,
          ),
    );
    return composer;
  }
}

class $$RatesTableTableManager
    extends
        RootTableManager<
          _$AppDatabase,
          $RatesTable,
          RateRow,
          $$RatesTableFilterComposer,
          $$RatesTableOrderingComposer,
          $$RatesTableAnnotationComposer,
          $$RatesTableCreateCompanionBuilder,
          $$RatesTableUpdateCompanionBuilder,
          (RateRow, $$RatesTableReferences),
          RateRow,
          PrefetchHooks Function({bool milkItemId})
        > {
  $$RatesTableTableManager(_$AppDatabase db, $RatesTable table)
    : super(
        TableManagerState(
          db: db,
          table: table,
          createFilteringComposer: () => $$RatesTableFilterComposer($db: db, $table: table),
          createOrderingComposer: () => $$RatesTableOrderingComposer($db: db, $table: table),
          createComputedFieldComposer: () => $$RatesTableAnnotationComposer($db: db, $table: table),
          updateCompanionCallback:
              ({
                Value<String> id = const Value.absent(),
                Value<String> milkItemId = const Value.absent(),
                Value<String> effectiveFrom = const Value.absent(),
                Value<int> ratePaisePerLitre = const Value.absent(),
                Value<DateTime> createdAt = const Value.absent(),
                Value<int> rowid = const Value.absent(),
              }) => RatesCompanion(
                id: id,
                milkItemId: milkItemId,
                effectiveFrom: effectiveFrom,
                ratePaisePerLitre: ratePaisePerLitre,
                createdAt: createdAt,
                rowid: rowid,
              ),
          createCompanionCallback:
              ({
                required String id,
                required String milkItemId,
                required String effectiveFrom,
                required int ratePaisePerLitre,
                required DateTime createdAt,
                Value<int> rowid = const Value.absent(),
              }) => RatesCompanion.insert(
                id: id,
                milkItemId: milkItemId,
                effectiveFrom: effectiveFrom,
                ratePaisePerLitre: ratePaisePerLitre,
                createdAt: createdAt,
                rowid: rowid,
              ),
          withReferenceMapper: (p0) =>
              p0.map((e) => (e.readTable(table), $$RatesTableReferences(db, table, e))).toList(),
          prefetchHooksCallback: ({milkItemId = false}) {
            return PrefetchHooks(
              db: db,
              explicitlyWatchedTables: [],
              addJoins:
                  <
                    T extends TableManagerState<
                      dynamic,
                      dynamic,
                      dynamic,
                      dynamic,
                      dynamic,
                      dynamic,
                      dynamic,
                      dynamic,
                      dynamic,
                      dynamic,
                      dynamic
                    >
                  >(state) {
                    if (milkItemId) {
                      state =
                          state.withJoin(
                                currentTable: table,
                                currentColumn: table.milkItemId,
                                referencedTable: $$RatesTableReferences._milkItemIdTable(db),
                                referencedColumn: $$RatesTableReferences._milkItemIdTable(db).id,
                              )
                              as T;
                    }

                    return state;
                  },
              getPrefetchedDataCallback: (items) async {
                return [];
              },
            );
          },
        ),
      );
}

typedef $$RatesTableProcessedTableManager =
    ProcessedTableManager<
      _$AppDatabase,
      $RatesTable,
      RateRow,
      $$RatesTableFilterComposer,
      $$RatesTableOrderingComposer,
      $$RatesTableAnnotationComposer,
      $$RatesTableCreateCompanionBuilder,
      $$RatesTableUpdateCompanionBuilder,
      (RateRow, $$RatesTableReferences),
      RateRow,
      PrefetchHooks Function({bool milkItemId})
    >;
typedef $$ScheduleVersionsTableCreateCompanionBuilder =
    ScheduleVersionsCompanion Function({
      required String id,
      required String milkItemId,
      required String shift,
      required String effectiveFrom,
      required int expectedMl,
      Value<int> weekdayMask,
      Value<bool> active,
      Value<int> rowid,
    });
typedef $$ScheduleVersionsTableUpdateCompanionBuilder =
    ScheduleVersionsCompanion Function({
      Value<String> id,
      Value<String> milkItemId,
      Value<String> shift,
      Value<String> effectiveFrom,
      Value<int> expectedMl,
      Value<int> weekdayMask,
      Value<bool> active,
      Value<int> rowid,
    });

final class $$ScheduleVersionsTableReferences
    extends BaseReferences<_$AppDatabase, $ScheduleVersionsTable, ScheduleRow> {
  $$ScheduleVersionsTableReferences(super.$_db, super.$_table, super.$_typedResult);

  static $MilkItemsTable _milkItemIdTable(_$AppDatabase db) =>
      db.milkItems.createAlias('schedule_versions__milk_item_id__milk_items__id');

  $$MilkItemsTableProcessedTableManager get milkItemId {
    final $_column = $_itemColumn<String>('milk_item_id')!;

    final manager = $$MilkItemsTableTableManager($_db, $_db.milkItems).filter((f) => f.id.sqlEquals($_column));
    final item = $_typedResult.readTableOrNull(_milkItemIdTable($_db));
    if (item == null) return manager;
    return ProcessedTableManager(manager.$state.copyWith(prefetchedData: [item]));
  }
}

class $$ScheduleVersionsTableFilterComposer extends Composer<_$AppDatabase, $ScheduleVersionsTable> {
  $$ScheduleVersionsTableFilterComposer({
    required super.$db,
    required super.$table,
    super.joinBuilder,
    super.$addJoinBuilderToRootComposer,
    super.$removeJoinBuilderFromRootComposer,
  });
  ColumnFilters<String> get id => $composableBuilder(column: $table.id, builder: (column) => ColumnFilters(column));

  ColumnFilters<String> get shift =>
      $composableBuilder(column: $table.shift, builder: (column) => ColumnFilters(column));

  ColumnFilters<String> get effectiveFrom =>
      $composableBuilder(column: $table.effectiveFrom, builder: (column) => ColumnFilters(column));

  ColumnFilters<int> get expectedMl =>
      $composableBuilder(column: $table.expectedMl, builder: (column) => ColumnFilters(column));

  ColumnFilters<int> get weekdayMask =>
      $composableBuilder(column: $table.weekdayMask, builder: (column) => ColumnFilters(column));

  ColumnFilters<bool> get active =>
      $composableBuilder(column: $table.active, builder: (column) => ColumnFilters(column));

  $$MilkItemsTableFilterComposer get milkItemId {
    final $$MilkItemsTableFilterComposer composer = $composerBuilder(
      composer: this,
      getCurrentColumn: (t) => t.milkItemId,
      referencedTable: $db.milkItems,
      getReferencedColumn: (t) => t.id,
      builder: (joinBuilder, {$addJoinBuilderToRootComposer, $removeJoinBuilderFromRootComposer}) =>
          $$MilkItemsTableFilterComposer(
            $db: $db,
            $table: $db.milkItems,
            $addJoinBuilderToRootComposer: $addJoinBuilderToRootComposer,
            joinBuilder: joinBuilder,
            $removeJoinBuilderFromRootComposer: $removeJoinBuilderFromRootComposer,
          ),
    );
    return composer;
  }
}

class $$ScheduleVersionsTableOrderingComposer extends Composer<_$AppDatabase, $ScheduleVersionsTable> {
  $$ScheduleVersionsTableOrderingComposer({
    required super.$db,
    required super.$table,
    super.joinBuilder,
    super.$addJoinBuilderToRootComposer,
    super.$removeJoinBuilderFromRootComposer,
  });
  ColumnOrderings<String> get id => $composableBuilder(column: $table.id, builder: (column) => ColumnOrderings(column));

  ColumnOrderings<String> get shift =>
      $composableBuilder(column: $table.shift, builder: (column) => ColumnOrderings(column));

  ColumnOrderings<String> get effectiveFrom =>
      $composableBuilder(column: $table.effectiveFrom, builder: (column) => ColumnOrderings(column));

  ColumnOrderings<int> get expectedMl =>
      $composableBuilder(column: $table.expectedMl, builder: (column) => ColumnOrderings(column));

  ColumnOrderings<int> get weekdayMask =>
      $composableBuilder(column: $table.weekdayMask, builder: (column) => ColumnOrderings(column));

  ColumnOrderings<bool> get active =>
      $composableBuilder(column: $table.active, builder: (column) => ColumnOrderings(column));

  $$MilkItemsTableOrderingComposer get milkItemId {
    final $$MilkItemsTableOrderingComposer composer = $composerBuilder(
      composer: this,
      getCurrentColumn: (t) => t.milkItemId,
      referencedTable: $db.milkItems,
      getReferencedColumn: (t) => t.id,
      builder: (joinBuilder, {$addJoinBuilderToRootComposer, $removeJoinBuilderFromRootComposer}) =>
          $$MilkItemsTableOrderingComposer(
            $db: $db,
            $table: $db.milkItems,
            $addJoinBuilderToRootComposer: $addJoinBuilderToRootComposer,
            joinBuilder: joinBuilder,
            $removeJoinBuilderFromRootComposer: $removeJoinBuilderFromRootComposer,
          ),
    );
    return composer;
  }
}

class $$ScheduleVersionsTableAnnotationComposer extends Composer<_$AppDatabase, $ScheduleVersionsTable> {
  $$ScheduleVersionsTableAnnotationComposer({
    required super.$db,
    required super.$table,
    super.joinBuilder,
    super.$addJoinBuilderToRootComposer,
    super.$removeJoinBuilderFromRootComposer,
  });
  GeneratedColumn<String> get id => $composableBuilder(column: $table.id, builder: (column) => column);

  GeneratedColumn<String> get shift => $composableBuilder(column: $table.shift, builder: (column) => column);

  GeneratedColumn<String> get effectiveFrom =>
      $composableBuilder(column: $table.effectiveFrom, builder: (column) => column);

  GeneratedColumn<int> get expectedMl => $composableBuilder(column: $table.expectedMl, builder: (column) => column);

  GeneratedColumn<int> get weekdayMask => $composableBuilder(column: $table.weekdayMask, builder: (column) => column);

  GeneratedColumn<bool> get active => $composableBuilder(column: $table.active, builder: (column) => column);

  $$MilkItemsTableAnnotationComposer get milkItemId {
    final $$MilkItemsTableAnnotationComposer composer = $composerBuilder(
      composer: this,
      getCurrentColumn: (t) => t.milkItemId,
      referencedTable: $db.milkItems,
      getReferencedColumn: (t) => t.id,
      builder: (joinBuilder, {$addJoinBuilderToRootComposer, $removeJoinBuilderFromRootComposer}) =>
          $$MilkItemsTableAnnotationComposer(
            $db: $db,
            $table: $db.milkItems,
            $addJoinBuilderToRootComposer: $addJoinBuilderToRootComposer,
            joinBuilder: joinBuilder,
            $removeJoinBuilderFromRootComposer: $removeJoinBuilderFromRootComposer,
          ),
    );
    return composer;
  }
}

class $$ScheduleVersionsTableTableManager
    extends
        RootTableManager<
          _$AppDatabase,
          $ScheduleVersionsTable,
          ScheduleRow,
          $$ScheduleVersionsTableFilterComposer,
          $$ScheduleVersionsTableOrderingComposer,
          $$ScheduleVersionsTableAnnotationComposer,
          $$ScheduleVersionsTableCreateCompanionBuilder,
          $$ScheduleVersionsTableUpdateCompanionBuilder,
          (ScheduleRow, $$ScheduleVersionsTableReferences),
          ScheduleRow,
          PrefetchHooks Function({bool milkItemId})
        > {
  $$ScheduleVersionsTableTableManager(_$AppDatabase db, $ScheduleVersionsTable table)
    : super(
        TableManagerState(
          db: db,
          table: table,
          createFilteringComposer: () => $$ScheduleVersionsTableFilterComposer($db: db, $table: table),
          createOrderingComposer: () => $$ScheduleVersionsTableOrderingComposer($db: db, $table: table),
          createComputedFieldComposer: () => $$ScheduleVersionsTableAnnotationComposer($db: db, $table: table),
          updateCompanionCallback:
              ({
                Value<String> id = const Value.absent(),
                Value<String> milkItemId = const Value.absent(),
                Value<String> shift = const Value.absent(),
                Value<String> effectiveFrom = const Value.absent(),
                Value<int> expectedMl = const Value.absent(),
                Value<int> weekdayMask = const Value.absent(),
                Value<bool> active = const Value.absent(),
                Value<int> rowid = const Value.absent(),
              }) => ScheduleVersionsCompanion(
                id: id,
                milkItemId: milkItemId,
                shift: shift,
                effectiveFrom: effectiveFrom,
                expectedMl: expectedMl,
                weekdayMask: weekdayMask,
                active: active,
                rowid: rowid,
              ),
          createCompanionCallback:
              ({
                required String id,
                required String milkItemId,
                required String shift,
                required String effectiveFrom,
                required int expectedMl,
                Value<int> weekdayMask = const Value.absent(),
                Value<bool> active = const Value.absent(),
                Value<int> rowid = const Value.absent(),
              }) => ScheduleVersionsCompanion.insert(
                id: id,
                milkItemId: milkItemId,
                shift: shift,
                effectiveFrom: effectiveFrom,
                expectedMl: expectedMl,
                weekdayMask: weekdayMask,
                active: active,
                rowid: rowid,
              ),
          withReferenceMapper: (p0) =>
              p0.map((e) => (e.readTable(table), $$ScheduleVersionsTableReferences(db, table, e))).toList(),
          prefetchHooksCallback: ({milkItemId = false}) {
            return PrefetchHooks(
              db: db,
              explicitlyWatchedTables: [],
              addJoins:
                  <
                    T extends TableManagerState<
                      dynamic,
                      dynamic,
                      dynamic,
                      dynamic,
                      dynamic,
                      dynamic,
                      dynamic,
                      dynamic,
                      dynamic,
                      dynamic,
                      dynamic
                    >
                  >(state) {
                    if (milkItemId) {
                      state =
                          state.withJoin(
                                currentTable: table,
                                currentColumn: table.milkItemId,
                                referencedTable: $$ScheduleVersionsTableReferences._milkItemIdTable(db),
                                referencedColumn: $$ScheduleVersionsTableReferences._milkItemIdTable(db).id,
                              )
                              as T;
                    }

                    return state;
                  },
              getPrefetchedDataCallback: (items) async {
                return [];
              },
            );
          },
        ),
      );
}

typedef $$ScheduleVersionsTableProcessedTableManager =
    ProcessedTableManager<
      _$AppDatabase,
      $ScheduleVersionsTable,
      ScheduleRow,
      $$ScheduleVersionsTableFilterComposer,
      $$ScheduleVersionsTableOrderingComposer,
      $$ScheduleVersionsTableAnnotationComposer,
      $$ScheduleVersionsTableCreateCompanionBuilder,
      $$ScheduleVersionsTableUpdateCompanionBuilder,
      (ScheduleRow, $$ScheduleVersionsTableReferences),
      ScheduleRow,
      PrefetchHooks Function({bool milkItemId})
    >;
typedef $$PausesTableCreateCompanionBuilder =
    PausesCompanion Function({
      required String id,
      required String milkItemId,
      required String startDate,
      required String endDate,
      Value<String?> note,
      Value<int> rowid,
    });
typedef $$PausesTableUpdateCompanionBuilder =
    PausesCompanion Function({
      Value<String> id,
      Value<String> milkItemId,
      Value<String> startDate,
      Value<String> endDate,
      Value<String?> note,
      Value<int> rowid,
    });

final class $$PausesTableReferences extends BaseReferences<_$AppDatabase, $PausesTable, PauseRow> {
  $$PausesTableReferences(super.$_db, super.$_table, super.$_typedResult);

  static $MilkItemsTable _milkItemIdTable(_$AppDatabase db) =>
      db.milkItems.createAlias('pauses__milk_item_id__milk_items__id');

  $$MilkItemsTableProcessedTableManager get milkItemId {
    final $_column = $_itemColumn<String>('milk_item_id')!;

    final manager = $$MilkItemsTableTableManager($_db, $_db.milkItems).filter((f) => f.id.sqlEquals($_column));
    final item = $_typedResult.readTableOrNull(_milkItemIdTable($_db));
    if (item == null) return manager;
    return ProcessedTableManager(manager.$state.copyWith(prefetchedData: [item]));
  }
}

class $$PausesTableFilterComposer extends Composer<_$AppDatabase, $PausesTable> {
  $$PausesTableFilterComposer({
    required super.$db,
    required super.$table,
    super.joinBuilder,
    super.$addJoinBuilderToRootComposer,
    super.$removeJoinBuilderFromRootComposer,
  });
  ColumnFilters<String> get id => $composableBuilder(column: $table.id, builder: (column) => ColumnFilters(column));

  ColumnFilters<String> get startDate =>
      $composableBuilder(column: $table.startDate, builder: (column) => ColumnFilters(column));

  ColumnFilters<String> get endDate =>
      $composableBuilder(column: $table.endDate, builder: (column) => ColumnFilters(column));

  ColumnFilters<String> get note => $composableBuilder(column: $table.note, builder: (column) => ColumnFilters(column));

  $$MilkItemsTableFilterComposer get milkItemId {
    final $$MilkItemsTableFilterComposer composer = $composerBuilder(
      composer: this,
      getCurrentColumn: (t) => t.milkItemId,
      referencedTable: $db.milkItems,
      getReferencedColumn: (t) => t.id,
      builder: (joinBuilder, {$addJoinBuilderToRootComposer, $removeJoinBuilderFromRootComposer}) =>
          $$MilkItemsTableFilterComposer(
            $db: $db,
            $table: $db.milkItems,
            $addJoinBuilderToRootComposer: $addJoinBuilderToRootComposer,
            joinBuilder: joinBuilder,
            $removeJoinBuilderFromRootComposer: $removeJoinBuilderFromRootComposer,
          ),
    );
    return composer;
  }
}

class $$PausesTableOrderingComposer extends Composer<_$AppDatabase, $PausesTable> {
  $$PausesTableOrderingComposer({
    required super.$db,
    required super.$table,
    super.joinBuilder,
    super.$addJoinBuilderToRootComposer,
    super.$removeJoinBuilderFromRootComposer,
  });
  ColumnOrderings<String> get id => $composableBuilder(column: $table.id, builder: (column) => ColumnOrderings(column));

  ColumnOrderings<String> get startDate =>
      $composableBuilder(column: $table.startDate, builder: (column) => ColumnOrderings(column));

  ColumnOrderings<String> get endDate =>
      $composableBuilder(column: $table.endDate, builder: (column) => ColumnOrderings(column));

  ColumnOrderings<String> get note =>
      $composableBuilder(column: $table.note, builder: (column) => ColumnOrderings(column));

  $$MilkItemsTableOrderingComposer get milkItemId {
    final $$MilkItemsTableOrderingComposer composer = $composerBuilder(
      composer: this,
      getCurrentColumn: (t) => t.milkItemId,
      referencedTable: $db.milkItems,
      getReferencedColumn: (t) => t.id,
      builder: (joinBuilder, {$addJoinBuilderToRootComposer, $removeJoinBuilderFromRootComposer}) =>
          $$MilkItemsTableOrderingComposer(
            $db: $db,
            $table: $db.milkItems,
            $addJoinBuilderToRootComposer: $addJoinBuilderToRootComposer,
            joinBuilder: joinBuilder,
            $removeJoinBuilderFromRootComposer: $removeJoinBuilderFromRootComposer,
          ),
    );
    return composer;
  }
}

class $$PausesTableAnnotationComposer extends Composer<_$AppDatabase, $PausesTable> {
  $$PausesTableAnnotationComposer({
    required super.$db,
    required super.$table,
    super.joinBuilder,
    super.$addJoinBuilderToRootComposer,
    super.$removeJoinBuilderFromRootComposer,
  });
  GeneratedColumn<String> get id => $composableBuilder(column: $table.id, builder: (column) => column);

  GeneratedColumn<String> get startDate => $composableBuilder(column: $table.startDate, builder: (column) => column);

  GeneratedColumn<String> get endDate => $composableBuilder(column: $table.endDate, builder: (column) => column);

  GeneratedColumn<String> get note => $composableBuilder(column: $table.note, builder: (column) => column);

  $$MilkItemsTableAnnotationComposer get milkItemId {
    final $$MilkItemsTableAnnotationComposer composer = $composerBuilder(
      composer: this,
      getCurrentColumn: (t) => t.milkItemId,
      referencedTable: $db.milkItems,
      getReferencedColumn: (t) => t.id,
      builder: (joinBuilder, {$addJoinBuilderToRootComposer, $removeJoinBuilderFromRootComposer}) =>
          $$MilkItemsTableAnnotationComposer(
            $db: $db,
            $table: $db.milkItems,
            $addJoinBuilderToRootComposer: $addJoinBuilderToRootComposer,
            joinBuilder: joinBuilder,
            $removeJoinBuilderFromRootComposer: $removeJoinBuilderFromRootComposer,
          ),
    );
    return composer;
  }
}

class $$PausesTableTableManager
    extends
        RootTableManager<
          _$AppDatabase,
          $PausesTable,
          PauseRow,
          $$PausesTableFilterComposer,
          $$PausesTableOrderingComposer,
          $$PausesTableAnnotationComposer,
          $$PausesTableCreateCompanionBuilder,
          $$PausesTableUpdateCompanionBuilder,
          (PauseRow, $$PausesTableReferences),
          PauseRow,
          PrefetchHooks Function({bool milkItemId})
        > {
  $$PausesTableTableManager(_$AppDatabase db, $PausesTable table)
    : super(
        TableManagerState(
          db: db,
          table: table,
          createFilteringComposer: () => $$PausesTableFilterComposer($db: db, $table: table),
          createOrderingComposer: () => $$PausesTableOrderingComposer($db: db, $table: table),
          createComputedFieldComposer: () => $$PausesTableAnnotationComposer($db: db, $table: table),
          updateCompanionCallback:
              ({
                Value<String> id = const Value.absent(),
                Value<String> milkItemId = const Value.absent(),
                Value<String> startDate = const Value.absent(),
                Value<String> endDate = const Value.absent(),
                Value<String?> note = const Value.absent(),
                Value<int> rowid = const Value.absent(),
              }) => PausesCompanion(
                id: id,
                milkItemId: milkItemId,
                startDate: startDate,
                endDate: endDate,
                note: note,
                rowid: rowid,
              ),
          createCompanionCallback:
              ({
                required String id,
                required String milkItemId,
                required String startDate,
                required String endDate,
                Value<String?> note = const Value.absent(),
                Value<int> rowid = const Value.absent(),
              }) => PausesCompanion.insert(
                id: id,
                milkItemId: milkItemId,
                startDate: startDate,
                endDate: endDate,
                note: note,
                rowid: rowid,
              ),
          withReferenceMapper: (p0) =>
              p0.map((e) => (e.readTable(table), $$PausesTableReferences(db, table, e))).toList(),
          prefetchHooksCallback: ({milkItemId = false}) {
            return PrefetchHooks(
              db: db,
              explicitlyWatchedTables: [],
              addJoins:
                  <
                    T extends TableManagerState<
                      dynamic,
                      dynamic,
                      dynamic,
                      dynamic,
                      dynamic,
                      dynamic,
                      dynamic,
                      dynamic,
                      dynamic,
                      dynamic,
                      dynamic
                    >
                  >(state) {
                    if (milkItemId) {
                      state =
                          state.withJoin(
                                currentTable: table,
                                currentColumn: table.milkItemId,
                                referencedTable: $$PausesTableReferences._milkItemIdTable(db),
                                referencedColumn: $$PausesTableReferences._milkItemIdTable(db).id,
                              )
                              as T;
                    }

                    return state;
                  },
              getPrefetchedDataCallback: (items) async {
                return [];
              },
            );
          },
        ),
      );
}

typedef $$PausesTableProcessedTableManager =
    ProcessedTableManager<
      _$AppDatabase,
      $PausesTable,
      PauseRow,
      $$PausesTableFilterComposer,
      $$PausesTableOrderingComposer,
      $$PausesTableAnnotationComposer,
      $$PausesTableCreateCompanionBuilder,
      $$PausesTableUpdateCompanionBuilder,
      (PauseRow, $$PausesTableReferences),
      PauseRow,
      PrefetchHooks Function({bool milkItemId})
    >;
typedef $$DeliveryEntriesTableCreateCompanionBuilder =
    DeliveryEntriesCompanion Function({
      required String id,
      required String milkItemId,
      required String businessDate,
      required String shift,
      required String kind,
      required String status,
      required int quantityMl,
      Value<int?> snapshotRatePaisePerLitre,
      required int amountPaise,
      Value<String?> note,
      Value<DateTime?> voidedAt,
      Value<int> revision,
      required DateTime createdAt,
      required DateTime updatedAt,
      Value<int> rowid,
    });
typedef $$DeliveryEntriesTableUpdateCompanionBuilder =
    DeliveryEntriesCompanion Function({
      Value<String> id,
      Value<String> milkItemId,
      Value<String> businessDate,
      Value<String> shift,
      Value<String> kind,
      Value<String> status,
      Value<int> quantityMl,
      Value<int?> snapshotRatePaisePerLitre,
      Value<int> amountPaise,
      Value<String?> note,
      Value<DateTime?> voidedAt,
      Value<int> revision,
      Value<DateTime> createdAt,
      Value<DateTime> updatedAt,
      Value<int> rowid,
    });

final class $$DeliveryEntriesTableReferences
    extends BaseReferences<_$AppDatabase, $DeliveryEntriesTable, DeliveryEntry> {
  $$DeliveryEntriesTableReferences(super.$_db, super.$_table, super.$_typedResult);

  static $MilkItemsTable _milkItemIdTable(_$AppDatabase db) =>
      db.milkItems.createAlias('delivery_entries__milk_item_id__milk_items__id');

  $$MilkItemsTableProcessedTableManager get milkItemId {
    final $_column = $_itemColumn<String>('milk_item_id')!;

    final manager = $$MilkItemsTableTableManager($_db, $_db.milkItems).filter((f) => f.id.sqlEquals($_column));
    final item = $_typedResult.readTableOrNull(_milkItemIdTable($_db));
    if (item == null) return manager;
    return ProcessedTableManager(manager.$state.copyWith(prefetchedData: [item]));
  }
}

class $$DeliveryEntriesTableFilterComposer extends Composer<_$AppDatabase, $DeliveryEntriesTable> {
  $$DeliveryEntriesTableFilterComposer({
    required super.$db,
    required super.$table,
    super.joinBuilder,
    super.$addJoinBuilderToRootComposer,
    super.$removeJoinBuilderFromRootComposer,
  });
  ColumnFilters<String> get id => $composableBuilder(column: $table.id, builder: (column) => ColumnFilters(column));

  ColumnFilters<String> get businessDate =>
      $composableBuilder(column: $table.businessDate, builder: (column) => ColumnFilters(column));

  ColumnFilters<String> get shift =>
      $composableBuilder(column: $table.shift, builder: (column) => ColumnFilters(column));

  ColumnFilters<String> get kind => $composableBuilder(column: $table.kind, builder: (column) => ColumnFilters(column));

  ColumnFilters<String> get status =>
      $composableBuilder(column: $table.status, builder: (column) => ColumnFilters(column));

  ColumnFilters<int> get quantityMl =>
      $composableBuilder(column: $table.quantityMl, builder: (column) => ColumnFilters(column));

  ColumnFilters<int> get snapshotRatePaisePerLitre =>
      $composableBuilder(column: $table.snapshotRatePaisePerLitre, builder: (column) => ColumnFilters(column));

  ColumnFilters<int> get amountPaise =>
      $composableBuilder(column: $table.amountPaise, builder: (column) => ColumnFilters(column));

  ColumnFilters<String> get note => $composableBuilder(column: $table.note, builder: (column) => ColumnFilters(column));

  ColumnFilters<DateTime> get voidedAt =>
      $composableBuilder(column: $table.voidedAt, builder: (column) => ColumnFilters(column));

  ColumnFilters<int> get revision =>
      $composableBuilder(column: $table.revision, builder: (column) => ColumnFilters(column));

  ColumnFilters<DateTime> get createdAt =>
      $composableBuilder(column: $table.createdAt, builder: (column) => ColumnFilters(column));

  ColumnFilters<DateTime> get updatedAt =>
      $composableBuilder(column: $table.updatedAt, builder: (column) => ColumnFilters(column));

  $$MilkItemsTableFilterComposer get milkItemId {
    final $$MilkItemsTableFilterComposer composer = $composerBuilder(
      composer: this,
      getCurrentColumn: (t) => t.milkItemId,
      referencedTable: $db.milkItems,
      getReferencedColumn: (t) => t.id,
      builder: (joinBuilder, {$addJoinBuilderToRootComposer, $removeJoinBuilderFromRootComposer}) =>
          $$MilkItemsTableFilterComposer(
            $db: $db,
            $table: $db.milkItems,
            $addJoinBuilderToRootComposer: $addJoinBuilderToRootComposer,
            joinBuilder: joinBuilder,
            $removeJoinBuilderFromRootComposer: $removeJoinBuilderFromRootComposer,
          ),
    );
    return composer;
  }
}

class $$DeliveryEntriesTableOrderingComposer extends Composer<_$AppDatabase, $DeliveryEntriesTable> {
  $$DeliveryEntriesTableOrderingComposer({
    required super.$db,
    required super.$table,
    super.joinBuilder,
    super.$addJoinBuilderToRootComposer,
    super.$removeJoinBuilderFromRootComposer,
  });
  ColumnOrderings<String> get id => $composableBuilder(column: $table.id, builder: (column) => ColumnOrderings(column));

  ColumnOrderings<String> get businessDate =>
      $composableBuilder(column: $table.businessDate, builder: (column) => ColumnOrderings(column));

  ColumnOrderings<String> get shift =>
      $composableBuilder(column: $table.shift, builder: (column) => ColumnOrderings(column));

  ColumnOrderings<String> get kind =>
      $composableBuilder(column: $table.kind, builder: (column) => ColumnOrderings(column));

  ColumnOrderings<String> get status =>
      $composableBuilder(column: $table.status, builder: (column) => ColumnOrderings(column));

  ColumnOrderings<int> get quantityMl =>
      $composableBuilder(column: $table.quantityMl, builder: (column) => ColumnOrderings(column));

  ColumnOrderings<int> get snapshotRatePaisePerLitre =>
      $composableBuilder(column: $table.snapshotRatePaisePerLitre, builder: (column) => ColumnOrderings(column));

  ColumnOrderings<int> get amountPaise =>
      $composableBuilder(column: $table.amountPaise, builder: (column) => ColumnOrderings(column));

  ColumnOrderings<String> get note =>
      $composableBuilder(column: $table.note, builder: (column) => ColumnOrderings(column));

  ColumnOrderings<DateTime> get voidedAt =>
      $composableBuilder(column: $table.voidedAt, builder: (column) => ColumnOrderings(column));

  ColumnOrderings<int> get revision =>
      $composableBuilder(column: $table.revision, builder: (column) => ColumnOrderings(column));

  ColumnOrderings<DateTime> get createdAt =>
      $composableBuilder(column: $table.createdAt, builder: (column) => ColumnOrderings(column));

  ColumnOrderings<DateTime> get updatedAt =>
      $composableBuilder(column: $table.updatedAt, builder: (column) => ColumnOrderings(column));

  $$MilkItemsTableOrderingComposer get milkItemId {
    final $$MilkItemsTableOrderingComposer composer = $composerBuilder(
      composer: this,
      getCurrentColumn: (t) => t.milkItemId,
      referencedTable: $db.milkItems,
      getReferencedColumn: (t) => t.id,
      builder: (joinBuilder, {$addJoinBuilderToRootComposer, $removeJoinBuilderFromRootComposer}) =>
          $$MilkItemsTableOrderingComposer(
            $db: $db,
            $table: $db.milkItems,
            $addJoinBuilderToRootComposer: $addJoinBuilderToRootComposer,
            joinBuilder: joinBuilder,
            $removeJoinBuilderFromRootComposer: $removeJoinBuilderFromRootComposer,
          ),
    );
    return composer;
  }
}

class $$DeliveryEntriesTableAnnotationComposer extends Composer<_$AppDatabase, $DeliveryEntriesTable> {
  $$DeliveryEntriesTableAnnotationComposer({
    required super.$db,
    required super.$table,
    super.joinBuilder,
    super.$addJoinBuilderToRootComposer,
    super.$removeJoinBuilderFromRootComposer,
  });
  GeneratedColumn<String> get id => $composableBuilder(column: $table.id, builder: (column) => column);

  GeneratedColumn<String> get businessDate =>
      $composableBuilder(column: $table.businessDate, builder: (column) => column);

  GeneratedColumn<String> get shift => $composableBuilder(column: $table.shift, builder: (column) => column);

  GeneratedColumn<String> get kind => $composableBuilder(column: $table.kind, builder: (column) => column);

  GeneratedColumn<String> get status => $composableBuilder(column: $table.status, builder: (column) => column);

  GeneratedColumn<int> get quantityMl => $composableBuilder(column: $table.quantityMl, builder: (column) => column);

  GeneratedColumn<int> get snapshotRatePaisePerLitre =>
      $composableBuilder(column: $table.snapshotRatePaisePerLitre, builder: (column) => column);

  GeneratedColumn<int> get amountPaise => $composableBuilder(column: $table.amountPaise, builder: (column) => column);

  GeneratedColumn<String> get note => $composableBuilder(column: $table.note, builder: (column) => column);

  GeneratedColumn<DateTime> get voidedAt => $composableBuilder(column: $table.voidedAt, builder: (column) => column);

  GeneratedColumn<int> get revision => $composableBuilder(column: $table.revision, builder: (column) => column);

  GeneratedColumn<DateTime> get createdAt => $composableBuilder(column: $table.createdAt, builder: (column) => column);

  GeneratedColumn<DateTime> get updatedAt => $composableBuilder(column: $table.updatedAt, builder: (column) => column);

  $$MilkItemsTableAnnotationComposer get milkItemId {
    final $$MilkItemsTableAnnotationComposer composer = $composerBuilder(
      composer: this,
      getCurrentColumn: (t) => t.milkItemId,
      referencedTable: $db.milkItems,
      getReferencedColumn: (t) => t.id,
      builder: (joinBuilder, {$addJoinBuilderToRootComposer, $removeJoinBuilderFromRootComposer}) =>
          $$MilkItemsTableAnnotationComposer(
            $db: $db,
            $table: $db.milkItems,
            $addJoinBuilderToRootComposer: $addJoinBuilderToRootComposer,
            joinBuilder: joinBuilder,
            $removeJoinBuilderFromRootComposer: $removeJoinBuilderFromRootComposer,
          ),
    );
    return composer;
  }
}

class $$DeliveryEntriesTableTableManager
    extends
        RootTableManager<
          _$AppDatabase,
          $DeliveryEntriesTable,
          DeliveryEntry,
          $$DeliveryEntriesTableFilterComposer,
          $$DeliveryEntriesTableOrderingComposer,
          $$DeliveryEntriesTableAnnotationComposer,
          $$DeliveryEntriesTableCreateCompanionBuilder,
          $$DeliveryEntriesTableUpdateCompanionBuilder,
          (DeliveryEntry, $$DeliveryEntriesTableReferences),
          DeliveryEntry,
          PrefetchHooks Function({bool milkItemId})
        > {
  $$DeliveryEntriesTableTableManager(_$AppDatabase db, $DeliveryEntriesTable table)
    : super(
        TableManagerState(
          db: db,
          table: table,
          createFilteringComposer: () => $$DeliveryEntriesTableFilterComposer($db: db, $table: table),
          createOrderingComposer: () => $$DeliveryEntriesTableOrderingComposer($db: db, $table: table),
          createComputedFieldComposer: () => $$DeliveryEntriesTableAnnotationComposer($db: db, $table: table),
          updateCompanionCallback:
              ({
                Value<String> id = const Value.absent(),
                Value<String> milkItemId = const Value.absent(),
                Value<String> businessDate = const Value.absent(),
                Value<String> shift = const Value.absent(),
                Value<String> kind = const Value.absent(),
                Value<String> status = const Value.absent(),
                Value<int> quantityMl = const Value.absent(),
                Value<int?> snapshotRatePaisePerLitre = const Value.absent(),
                Value<int> amountPaise = const Value.absent(),
                Value<String?> note = const Value.absent(),
                Value<DateTime?> voidedAt = const Value.absent(),
                Value<int> revision = const Value.absent(),
                Value<DateTime> createdAt = const Value.absent(),
                Value<DateTime> updatedAt = const Value.absent(),
                Value<int> rowid = const Value.absent(),
              }) => DeliveryEntriesCompanion(
                id: id,
                milkItemId: milkItemId,
                businessDate: businessDate,
                shift: shift,
                kind: kind,
                status: status,
                quantityMl: quantityMl,
                snapshotRatePaisePerLitre: snapshotRatePaisePerLitre,
                amountPaise: amountPaise,
                note: note,
                voidedAt: voidedAt,
                revision: revision,
                createdAt: createdAt,
                updatedAt: updatedAt,
                rowid: rowid,
              ),
          createCompanionCallback:
              ({
                required String id,
                required String milkItemId,
                required String businessDate,
                required String shift,
                required String kind,
                required String status,
                required int quantityMl,
                Value<int?> snapshotRatePaisePerLitre = const Value.absent(),
                required int amountPaise,
                Value<String?> note = const Value.absent(),
                Value<DateTime?> voidedAt = const Value.absent(),
                Value<int> revision = const Value.absent(),
                required DateTime createdAt,
                required DateTime updatedAt,
                Value<int> rowid = const Value.absent(),
              }) => DeliveryEntriesCompanion.insert(
                id: id,
                milkItemId: milkItemId,
                businessDate: businessDate,
                shift: shift,
                kind: kind,
                status: status,
                quantityMl: quantityMl,
                snapshotRatePaisePerLitre: snapshotRatePaisePerLitre,
                amountPaise: amountPaise,
                note: note,
                voidedAt: voidedAt,
                revision: revision,
                createdAt: createdAt,
                updatedAt: updatedAt,
                rowid: rowid,
              ),
          withReferenceMapper: (p0) =>
              p0.map((e) => (e.readTable(table), $$DeliveryEntriesTableReferences(db, table, e))).toList(),
          prefetchHooksCallback: ({milkItemId = false}) {
            return PrefetchHooks(
              db: db,
              explicitlyWatchedTables: [],
              addJoins:
                  <
                    T extends TableManagerState<
                      dynamic,
                      dynamic,
                      dynamic,
                      dynamic,
                      dynamic,
                      dynamic,
                      dynamic,
                      dynamic,
                      dynamic,
                      dynamic,
                      dynamic
                    >
                  >(state) {
                    if (milkItemId) {
                      state =
                          state.withJoin(
                                currentTable: table,
                                currentColumn: table.milkItemId,
                                referencedTable: $$DeliveryEntriesTableReferences._milkItemIdTable(db),
                                referencedColumn: $$DeliveryEntriesTableReferences._milkItemIdTable(db).id,
                              )
                              as T;
                    }

                    return state;
                  },
              getPrefetchedDataCallback: (items) async {
                return [];
              },
            );
          },
        ),
      );
}

typedef $$DeliveryEntriesTableProcessedTableManager =
    ProcessedTableManager<
      _$AppDatabase,
      $DeliveryEntriesTable,
      DeliveryEntry,
      $$DeliveryEntriesTableFilterComposer,
      $$DeliveryEntriesTableOrderingComposer,
      $$DeliveryEntriesTableAnnotationComposer,
      $$DeliveryEntriesTableCreateCompanionBuilder,
      $$DeliveryEntriesTableUpdateCompanionBuilder,
      (DeliveryEntry, $$DeliveryEntriesTableReferences),
      DeliveryEntry,
      PrefetchHooks Function({bool milkItemId})
    >;
typedef $$PaymentsTableCreateCompanionBuilder =
    PaymentsCompanion Function({
      required String id,
      required String counterpartyId,
      required String businessDate,
      required int amountPaise,
      required String mode,
      Value<String?> note,
      Value<DateTime?> voidedAt,
      Value<int> revision,
      required DateTime createdAt,
      Value<int> rowid,
    });
typedef $$PaymentsTableUpdateCompanionBuilder =
    PaymentsCompanion Function({
      Value<String> id,
      Value<String> counterpartyId,
      Value<String> businessDate,
      Value<int> amountPaise,
      Value<String> mode,
      Value<String?> note,
      Value<DateTime?> voidedAt,
      Value<int> revision,
      Value<DateTime> createdAt,
      Value<int> rowid,
    });

final class $$PaymentsTableReferences extends BaseReferences<_$AppDatabase, $PaymentsTable, Payment> {
  $$PaymentsTableReferences(super.$_db, super.$_table, super.$_typedResult);

  static $CounterpartiesTable _counterpartyIdTable(_$AppDatabase db) =>
      db.counterparties.createAlias('payments__counterparty_id__counterparties__id');

  $$CounterpartiesTableProcessedTableManager get counterpartyId {
    final $_column = $_itemColumn<String>('counterparty_id')!;

    final manager = $$CounterpartiesTableTableManager(
      $_db,
      $_db.counterparties,
    ).filter((f) => f.id.sqlEquals($_column));
    final item = $_typedResult.readTableOrNull(_counterpartyIdTable($_db));
    if (item == null) return manager;
    return ProcessedTableManager(manager.$state.copyWith(prefetchedData: [item]));
  }

  static MultiTypedResultKey<$PaymentReversalsTable, List<PaymentReversal>> _paymentReversalsRefsTable(
    _$AppDatabase db,
  ) => MultiTypedResultKey.fromTable(db.paymentReversals, aliasName: 'payments__id__payment_reversals__payment_id');

  $$PaymentReversalsTableProcessedTableManager get paymentReversalsRefs {
    final manager = $$PaymentReversalsTableTableManager(
      $_db,
      $_db.paymentReversals,
    ).filter((f) => f.paymentId.id.sqlEquals($_itemColumn<String>('id')!));

    final cache = $_typedResult.readTableOrNull(_paymentReversalsRefsTable($_db));
    return ProcessedTableManager(manager.$state.copyWith(prefetchedData: cache));
  }
}

class $$PaymentsTableFilterComposer extends Composer<_$AppDatabase, $PaymentsTable> {
  $$PaymentsTableFilterComposer({
    required super.$db,
    required super.$table,
    super.joinBuilder,
    super.$addJoinBuilderToRootComposer,
    super.$removeJoinBuilderFromRootComposer,
  });
  ColumnFilters<String> get id => $composableBuilder(column: $table.id, builder: (column) => ColumnFilters(column));

  ColumnFilters<String> get businessDate =>
      $composableBuilder(column: $table.businessDate, builder: (column) => ColumnFilters(column));

  ColumnFilters<int> get amountPaise =>
      $composableBuilder(column: $table.amountPaise, builder: (column) => ColumnFilters(column));

  ColumnFilters<String> get mode => $composableBuilder(column: $table.mode, builder: (column) => ColumnFilters(column));

  ColumnFilters<String> get note => $composableBuilder(column: $table.note, builder: (column) => ColumnFilters(column));

  ColumnFilters<DateTime> get voidedAt =>
      $composableBuilder(column: $table.voidedAt, builder: (column) => ColumnFilters(column));

  ColumnFilters<int> get revision =>
      $composableBuilder(column: $table.revision, builder: (column) => ColumnFilters(column));

  ColumnFilters<DateTime> get createdAt =>
      $composableBuilder(column: $table.createdAt, builder: (column) => ColumnFilters(column));

  $$CounterpartiesTableFilterComposer get counterpartyId {
    final $$CounterpartiesTableFilterComposer composer = $composerBuilder(
      composer: this,
      getCurrentColumn: (t) => t.counterpartyId,
      referencedTable: $db.counterparties,
      getReferencedColumn: (t) => t.id,
      builder: (joinBuilder, {$addJoinBuilderToRootComposer, $removeJoinBuilderFromRootComposer}) =>
          $$CounterpartiesTableFilterComposer(
            $db: $db,
            $table: $db.counterparties,
            $addJoinBuilderToRootComposer: $addJoinBuilderToRootComposer,
            joinBuilder: joinBuilder,
            $removeJoinBuilderFromRootComposer: $removeJoinBuilderFromRootComposer,
          ),
    );
    return composer;
  }

  Expression<bool> paymentReversalsRefs(Expression<bool> Function($$PaymentReversalsTableFilterComposer f) f) {
    final $$PaymentReversalsTableFilterComposer composer = $composerBuilder(
      composer: this,
      getCurrentColumn: (t) => t.id,
      referencedTable: $db.paymentReversals,
      getReferencedColumn: (t) => t.paymentId,
      builder: (joinBuilder, {$addJoinBuilderToRootComposer, $removeJoinBuilderFromRootComposer}) =>
          $$PaymentReversalsTableFilterComposer(
            $db: $db,
            $table: $db.paymentReversals,
            $addJoinBuilderToRootComposer: $addJoinBuilderToRootComposer,
            joinBuilder: joinBuilder,
            $removeJoinBuilderFromRootComposer: $removeJoinBuilderFromRootComposer,
          ),
    );
    return f(composer);
  }
}

class $$PaymentsTableOrderingComposer extends Composer<_$AppDatabase, $PaymentsTable> {
  $$PaymentsTableOrderingComposer({
    required super.$db,
    required super.$table,
    super.joinBuilder,
    super.$addJoinBuilderToRootComposer,
    super.$removeJoinBuilderFromRootComposer,
  });
  ColumnOrderings<String> get id => $composableBuilder(column: $table.id, builder: (column) => ColumnOrderings(column));

  ColumnOrderings<String> get businessDate =>
      $composableBuilder(column: $table.businessDate, builder: (column) => ColumnOrderings(column));

  ColumnOrderings<int> get amountPaise =>
      $composableBuilder(column: $table.amountPaise, builder: (column) => ColumnOrderings(column));

  ColumnOrderings<String> get mode =>
      $composableBuilder(column: $table.mode, builder: (column) => ColumnOrderings(column));

  ColumnOrderings<String> get note =>
      $composableBuilder(column: $table.note, builder: (column) => ColumnOrderings(column));

  ColumnOrderings<DateTime> get voidedAt =>
      $composableBuilder(column: $table.voidedAt, builder: (column) => ColumnOrderings(column));

  ColumnOrderings<int> get revision =>
      $composableBuilder(column: $table.revision, builder: (column) => ColumnOrderings(column));

  ColumnOrderings<DateTime> get createdAt =>
      $composableBuilder(column: $table.createdAt, builder: (column) => ColumnOrderings(column));

  $$CounterpartiesTableOrderingComposer get counterpartyId {
    final $$CounterpartiesTableOrderingComposer composer = $composerBuilder(
      composer: this,
      getCurrentColumn: (t) => t.counterpartyId,
      referencedTable: $db.counterparties,
      getReferencedColumn: (t) => t.id,
      builder: (joinBuilder, {$addJoinBuilderToRootComposer, $removeJoinBuilderFromRootComposer}) =>
          $$CounterpartiesTableOrderingComposer(
            $db: $db,
            $table: $db.counterparties,
            $addJoinBuilderToRootComposer: $addJoinBuilderToRootComposer,
            joinBuilder: joinBuilder,
            $removeJoinBuilderFromRootComposer: $removeJoinBuilderFromRootComposer,
          ),
    );
    return composer;
  }
}

class $$PaymentsTableAnnotationComposer extends Composer<_$AppDatabase, $PaymentsTable> {
  $$PaymentsTableAnnotationComposer({
    required super.$db,
    required super.$table,
    super.joinBuilder,
    super.$addJoinBuilderToRootComposer,
    super.$removeJoinBuilderFromRootComposer,
  });
  GeneratedColumn<String> get id => $composableBuilder(column: $table.id, builder: (column) => column);

  GeneratedColumn<String> get businessDate =>
      $composableBuilder(column: $table.businessDate, builder: (column) => column);

  GeneratedColumn<int> get amountPaise => $composableBuilder(column: $table.amountPaise, builder: (column) => column);

  GeneratedColumn<String> get mode => $composableBuilder(column: $table.mode, builder: (column) => column);

  GeneratedColumn<String> get note => $composableBuilder(column: $table.note, builder: (column) => column);

  GeneratedColumn<DateTime> get voidedAt => $composableBuilder(column: $table.voidedAt, builder: (column) => column);

  GeneratedColumn<int> get revision => $composableBuilder(column: $table.revision, builder: (column) => column);

  GeneratedColumn<DateTime> get createdAt => $composableBuilder(column: $table.createdAt, builder: (column) => column);

  $$CounterpartiesTableAnnotationComposer get counterpartyId {
    final $$CounterpartiesTableAnnotationComposer composer = $composerBuilder(
      composer: this,
      getCurrentColumn: (t) => t.counterpartyId,
      referencedTable: $db.counterparties,
      getReferencedColumn: (t) => t.id,
      builder: (joinBuilder, {$addJoinBuilderToRootComposer, $removeJoinBuilderFromRootComposer}) =>
          $$CounterpartiesTableAnnotationComposer(
            $db: $db,
            $table: $db.counterparties,
            $addJoinBuilderToRootComposer: $addJoinBuilderToRootComposer,
            joinBuilder: joinBuilder,
            $removeJoinBuilderFromRootComposer: $removeJoinBuilderFromRootComposer,
          ),
    );
    return composer;
  }

  Expression<T> paymentReversalsRefs<T extends Object>(
    Expression<T> Function($$PaymentReversalsTableAnnotationComposer a) f,
  ) {
    final $$PaymentReversalsTableAnnotationComposer composer = $composerBuilder(
      composer: this,
      getCurrentColumn: (t) => t.id,
      referencedTable: $db.paymentReversals,
      getReferencedColumn: (t) => t.paymentId,
      builder: (joinBuilder, {$addJoinBuilderToRootComposer, $removeJoinBuilderFromRootComposer}) =>
          $$PaymentReversalsTableAnnotationComposer(
            $db: $db,
            $table: $db.paymentReversals,
            $addJoinBuilderToRootComposer: $addJoinBuilderToRootComposer,
            joinBuilder: joinBuilder,
            $removeJoinBuilderFromRootComposer: $removeJoinBuilderFromRootComposer,
          ),
    );
    return f(composer);
  }
}

class $$PaymentsTableTableManager
    extends
        RootTableManager<
          _$AppDatabase,
          $PaymentsTable,
          Payment,
          $$PaymentsTableFilterComposer,
          $$PaymentsTableOrderingComposer,
          $$PaymentsTableAnnotationComposer,
          $$PaymentsTableCreateCompanionBuilder,
          $$PaymentsTableUpdateCompanionBuilder,
          (Payment, $$PaymentsTableReferences),
          Payment,
          PrefetchHooks Function({bool counterpartyId, bool paymentReversalsRefs})
        > {
  $$PaymentsTableTableManager(_$AppDatabase db, $PaymentsTable table)
    : super(
        TableManagerState(
          db: db,
          table: table,
          createFilteringComposer: () => $$PaymentsTableFilterComposer($db: db, $table: table),
          createOrderingComposer: () => $$PaymentsTableOrderingComposer($db: db, $table: table),
          createComputedFieldComposer: () => $$PaymentsTableAnnotationComposer($db: db, $table: table),
          updateCompanionCallback:
              ({
                Value<String> id = const Value.absent(),
                Value<String> counterpartyId = const Value.absent(),
                Value<String> businessDate = const Value.absent(),
                Value<int> amountPaise = const Value.absent(),
                Value<String> mode = const Value.absent(),
                Value<String?> note = const Value.absent(),
                Value<DateTime?> voidedAt = const Value.absent(),
                Value<int> revision = const Value.absent(),
                Value<DateTime> createdAt = const Value.absent(),
                Value<int> rowid = const Value.absent(),
              }) => PaymentsCompanion(
                id: id,
                counterpartyId: counterpartyId,
                businessDate: businessDate,
                amountPaise: amountPaise,
                mode: mode,
                note: note,
                voidedAt: voidedAt,
                revision: revision,
                createdAt: createdAt,
                rowid: rowid,
              ),
          createCompanionCallback:
              ({
                required String id,
                required String counterpartyId,
                required String businessDate,
                required int amountPaise,
                required String mode,
                Value<String?> note = const Value.absent(),
                Value<DateTime?> voidedAt = const Value.absent(),
                Value<int> revision = const Value.absent(),
                required DateTime createdAt,
                Value<int> rowid = const Value.absent(),
              }) => PaymentsCompanion.insert(
                id: id,
                counterpartyId: counterpartyId,
                businessDate: businessDate,
                amountPaise: amountPaise,
                mode: mode,
                note: note,
                voidedAt: voidedAt,
                revision: revision,
                createdAt: createdAt,
                rowid: rowid,
              ),
          withReferenceMapper: (p0) =>
              p0.map((e) => (e.readTable(table), $$PaymentsTableReferences(db, table, e))).toList(),
          prefetchHooksCallback: ({counterpartyId = false, paymentReversalsRefs = false}) {
            return PrefetchHooks(
              db: db,
              explicitlyWatchedTables: [if (paymentReversalsRefs) db.paymentReversals],
              addJoins:
                  <
                    T extends TableManagerState<
                      dynamic,
                      dynamic,
                      dynamic,
                      dynamic,
                      dynamic,
                      dynamic,
                      dynamic,
                      dynamic,
                      dynamic,
                      dynamic,
                      dynamic
                    >
                  >(state) {
                    if (counterpartyId) {
                      state =
                          state.withJoin(
                                currentTable: table,
                                currentColumn: table.counterpartyId,
                                referencedTable: $$PaymentsTableReferences._counterpartyIdTable(db),
                                referencedColumn: $$PaymentsTableReferences._counterpartyIdTable(db).id,
                              )
                              as T;
                    }

                    return state;
                  },
              getPrefetchedDataCallback: (items) async {
                return [
                  if (paymentReversalsRefs)
                    await $_getPrefetchedData<Payment, $PaymentsTable, PaymentReversal>(
                      currentTable: table,
                      referencedTable: $$PaymentsTableReferences._paymentReversalsRefsTable(db),
                      managerFromTypedResult: (p0) => $$PaymentsTableReferences(db, table, p0).paymentReversalsRefs,
                      referencedItemsForCurrentItem: (item, referencedItems) =>
                          referencedItems.where((e) => e.paymentId == item.id),
                      typedResults: items,
                    ),
                ];
              },
            );
          },
        ),
      );
}

typedef $$PaymentsTableProcessedTableManager =
    ProcessedTableManager<
      _$AppDatabase,
      $PaymentsTable,
      Payment,
      $$PaymentsTableFilterComposer,
      $$PaymentsTableOrderingComposer,
      $$PaymentsTableAnnotationComposer,
      $$PaymentsTableCreateCompanionBuilder,
      $$PaymentsTableUpdateCompanionBuilder,
      (Payment, $$PaymentsTableReferences),
      Payment,
      PrefetchHooks Function({bool counterpartyId, bool paymentReversalsRefs})
    >;
typedef $$PaymentReversalsTableCreateCompanionBuilder =
    PaymentReversalsCompanion Function({
      required String id,
      required String paymentId,
      required String businessDate,
      required int amountPaise,
      Value<String?> reason,
      Value<DateTime?> voidedAt,
      required DateTime createdAt,
      Value<int> rowid,
    });
typedef $$PaymentReversalsTableUpdateCompanionBuilder =
    PaymentReversalsCompanion Function({
      Value<String> id,
      Value<String> paymentId,
      Value<String> businessDate,
      Value<int> amountPaise,
      Value<String?> reason,
      Value<DateTime?> voidedAt,
      Value<DateTime> createdAt,
      Value<int> rowid,
    });

final class $$PaymentReversalsTableReferences
    extends BaseReferences<_$AppDatabase, $PaymentReversalsTable, PaymentReversal> {
  $$PaymentReversalsTableReferences(super.$_db, super.$_table, super.$_typedResult);

  static $PaymentsTable _paymentIdTable(_$AppDatabase db) =>
      db.payments.createAlias('payment_reversals__payment_id__payments__id');

  $$PaymentsTableProcessedTableManager get paymentId {
    final $_column = $_itemColumn<String>('payment_id')!;

    final manager = $$PaymentsTableTableManager($_db, $_db.payments).filter((f) => f.id.sqlEquals($_column));
    final item = $_typedResult.readTableOrNull(_paymentIdTable($_db));
    if (item == null) return manager;
    return ProcessedTableManager(manager.$state.copyWith(prefetchedData: [item]));
  }
}

class $$PaymentReversalsTableFilterComposer extends Composer<_$AppDatabase, $PaymentReversalsTable> {
  $$PaymentReversalsTableFilterComposer({
    required super.$db,
    required super.$table,
    super.joinBuilder,
    super.$addJoinBuilderToRootComposer,
    super.$removeJoinBuilderFromRootComposer,
  });
  ColumnFilters<String> get id => $composableBuilder(column: $table.id, builder: (column) => ColumnFilters(column));

  ColumnFilters<String> get businessDate =>
      $composableBuilder(column: $table.businessDate, builder: (column) => ColumnFilters(column));

  ColumnFilters<int> get amountPaise =>
      $composableBuilder(column: $table.amountPaise, builder: (column) => ColumnFilters(column));

  ColumnFilters<String> get reason =>
      $composableBuilder(column: $table.reason, builder: (column) => ColumnFilters(column));

  ColumnFilters<DateTime> get voidedAt =>
      $composableBuilder(column: $table.voidedAt, builder: (column) => ColumnFilters(column));

  ColumnFilters<DateTime> get createdAt =>
      $composableBuilder(column: $table.createdAt, builder: (column) => ColumnFilters(column));

  $$PaymentsTableFilterComposer get paymentId {
    final $$PaymentsTableFilterComposer composer = $composerBuilder(
      composer: this,
      getCurrentColumn: (t) => t.paymentId,
      referencedTable: $db.payments,
      getReferencedColumn: (t) => t.id,
      builder: (joinBuilder, {$addJoinBuilderToRootComposer, $removeJoinBuilderFromRootComposer}) =>
          $$PaymentsTableFilterComposer(
            $db: $db,
            $table: $db.payments,
            $addJoinBuilderToRootComposer: $addJoinBuilderToRootComposer,
            joinBuilder: joinBuilder,
            $removeJoinBuilderFromRootComposer: $removeJoinBuilderFromRootComposer,
          ),
    );
    return composer;
  }
}

class $$PaymentReversalsTableOrderingComposer extends Composer<_$AppDatabase, $PaymentReversalsTable> {
  $$PaymentReversalsTableOrderingComposer({
    required super.$db,
    required super.$table,
    super.joinBuilder,
    super.$addJoinBuilderToRootComposer,
    super.$removeJoinBuilderFromRootComposer,
  });
  ColumnOrderings<String> get id => $composableBuilder(column: $table.id, builder: (column) => ColumnOrderings(column));

  ColumnOrderings<String> get businessDate =>
      $composableBuilder(column: $table.businessDate, builder: (column) => ColumnOrderings(column));

  ColumnOrderings<int> get amountPaise =>
      $composableBuilder(column: $table.amountPaise, builder: (column) => ColumnOrderings(column));

  ColumnOrderings<String> get reason =>
      $composableBuilder(column: $table.reason, builder: (column) => ColumnOrderings(column));

  ColumnOrderings<DateTime> get voidedAt =>
      $composableBuilder(column: $table.voidedAt, builder: (column) => ColumnOrderings(column));

  ColumnOrderings<DateTime> get createdAt =>
      $composableBuilder(column: $table.createdAt, builder: (column) => ColumnOrderings(column));

  $$PaymentsTableOrderingComposer get paymentId {
    final $$PaymentsTableOrderingComposer composer = $composerBuilder(
      composer: this,
      getCurrentColumn: (t) => t.paymentId,
      referencedTable: $db.payments,
      getReferencedColumn: (t) => t.id,
      builder: (joinBuilder, {$addJoinBuilderToRootComposer, $removeJoinBuilderFromRootComposer}) =>
          $$PaymentsTableOrderingComposer(
            $db: $db,
            $table: $db.payments,
            $addJoinBuilderToRootComposer: $addJoinBuilderToRootComposer,
            joinBuilder: joinBuilder,
            $removeJoinBuilderFromRootComposer: $removeJoinBuilderFromRootComposer,
          ),
    );
    return composer;
  }
}

class $$PaymentReversalsTableAnnotationComposer extends Composer<_$AppDatabase, $PaymentReversalsTable> {
  $$PaymentReversalsTableAnnotationComposer({
    required super.$db,
    required super.$table,
    super.joinBuilder,
    super.$addJoinBuilderToRootComposer,
    super.$removeJoinBuilderFromRootComposer,
  });
  GeneratedColumn<String> get id => $composableBuilder(column: $table.id, builder: (column) => column);

  GeneratedColumn<String> get businessDate =>
      $composableBuilder(column: $table.businessDate, builder: (column) => column);

  GeneratedColumn<int> get amountPaise => $composableBuilder(column: $table.amountPaise, builder: (column) => column);

  GeneratedColumn<String> get reason => $composableBuilder(column: $table.reason, builder: (column) => column);

  GeneratedColumn<DateTime> get voidedAt => $composableBuilder(column: $table.voidedAt, builder: (column) => column);

  GeneratedColumn<DateTime> get createdAt => $composableBuilder(column: $table.createdAt, builder: (column) => column);

  $$PaymentsTableAnnotationComposer get paymentId {
    final $$PaymentsTableAnnotationComposer composer = $composerBuilder(
      composer: this,
      getCurrentColumn: (t) => t.paymentId,
      referencedTable: $db.payments,
      getReferencedColumn: (t) => t.id,
      builder: (joinBuilder, {$addJoinBuilderToRootComposer, $removeJoinBuilderFromRootComposer}) =>
          $$PaymentsTableAnnotationComposer(
            $db: $db,
            $table: $db.payments,
            $addJoinBuilderToRootComposer: $addJoinBuilderToRootComposer,
            joinBuilder: joinBuilder,
            $removeJoinBuilderFromRootComposer: $removeJoinBuilderFromRootComposer,
          ),
    );
    return composer;
  }
}

class $$PaymentReversalsTableTableManager
    extends
        RootTableManager<
          _$AppDatabase,
          $PaymentReversalsTable,
          PaymentReversal,
          $$PaymentReversalsTableFilterComposer,
          $$PaymentReversalsTableOrderingComposer,
          $$PaymentReversalsTableAnnotationComposer,
          $$PaymentReversalsTableCreateCompanionBuilder,
          $$PaymentReversalsTableUpdateCompanionBuilder,
          (PaymentReversal, $$PaymentReversalsTableReferences),
          PaymentReversal,
          PrefetchHooks Function({bool paymentId})
        > {
  $$PaymentReversalsTableTableManager(_$AppDatabase db, $PaymentReversalsTable table)
    : super(
        TableManagerState(
          db: db,
          table: table,
          createFilteringComposer: () => $$PaymentReversalsTableFilterComposer($db: db, $table: table),
          createOrderingComposer: () => $$PaymentReversalsTableOrderingComposer($db: db, $table: table),
          createComputedFieldComposer: () => $$PaymentReversalsTableAnnotationComposer($db: db, $table: table),
          updateCompanionCallback:
              ({
                Value<String> id = const Value.absent(),
                Value<String> paymentId = const Value.absent(),
                Value<String> businessDate = const Value.absent(),
                Value<int> amountPaise = const Value.absent(),
                Value<String?> reason = const Value.absent(),
                Value<DateTime?> voidedAt = const Value.absent(),
                Value<DateTime> createdAt = const Value.absent(),
                Value<int> rowid = const Value.absent(),
              }) => PaymentReversalsCompanion(
                id: id,
                paymentId: paymentId,
                businessDate: businessDate,
                amountPaise: amountPaise,
                reason: reason,
                voidedAt: voidedAt,
                createdAt: createdAt,
                rowid: rowid,
              ),
          createCompanionCallback:
              ({
                required String id,
                required String paymentId,
                required String businessDate,
                required int amountPaise,
                Value<String?> reason = const Value.absent(),
                Value<DateTime?> voidedAt = const Value.absent(),
                required DateTime createdAt,
                Value<int> rowid = const Value.absent(),
              }) => PaymentReversalsCompanion.insert(
                id: id,
                paymentId: paymentId,
                businessDate: businessDate,
                amountPaise: amountPaise,
                reason: reason,
                voidedAt: voidedAt,
                createdAt: createdAt,
                rowid: rowid,
              ),
          withReferenceMapper: (p0) =>
              p0.map((e) => (e.readTable(table), $$PaymentReversalsTableReferences(db, table, e))).toList(),
          prefetchHooksCallback: ({paymentId = false}) {
            return PrefetchHooks(
              db: db,
              explicitlyWatchedTables: [],
              addJoins:
                  <
                    T extends TableManagerState<
                      dynamic,
                      dynamic,
                      dynamic,
                      dynamic,
                      dynamic,
                      dynamic,
                      dynamic,
                      dynamic,
                      dynamic,
                      dynamic,
                      dynamic
                    >
                  >(state) {
                    if (paymentId) {
                      state =
                          state.withJoin(
                                currentTable: table,
                                currentColumn: table.paymentId,
                                referencedTable: $$PaymentReversalsTableReferences._paymentIdTable(db),
                                referencedColumn: $$PaymentReversalsTableReferences._paymentIdTable(db).id,
                              )
                              as T;
                    }

                    return state;
                  },
              getPrefetchedDataCallback: (items) async {
                return [];
              },
            );
          },
        ),
      );
}

typedef $$PaymentReversalsTableProcessedTableManager =
    ProcessedTableManager<
      _$AppDatabase,
      $PaymentReversalsTable,
      PaymentReversal,
      $$PaymentReversalsTableFilterComposer,
      $$PaymentReversalsTableOrderingComposer,
      $$PaymentReversalsTableAnnotationComposer,
      $$PaymentReversalsTableCreateCompanionBuilder,
      $$PaymentReversalsTableUpdateCompanionBuilder,
      (PaymentReversal, $$PaymentReversalsTableReferences),
      PaymentReversal,
      PrefetchHooks Function({bool paymentId})
    >;
typedef $$AdjustmentsTableCreateCompanionBuilder =
    AdjustmentsCompanion Function({
      required String id,
      required String counterpartyId,
      required String businessDate,
      required int signedAmountPaise,
      required String type,
      Value<String?> reason,
      Value<DateTime?> voidedAt,
      required DateTime createdAt,
      Value<int> rowid,
    });
typedef $$AdjustmentsTableUpdateCompanionBuilder =
    AdjustmentsCompanion Function({
      Value<String> id,
      Value<String> counterpartyId,
      Value<String> businessDate,
      Value<int> signedAmountPaise,
      Value<String> type,
      Value<String?> reason,
      Value<DateTime?> voidedAt,
      Value<DateTime> createdAt,
      Value<int> rowid,
    });

final class $$AdjustmentsTableReferences extends BaseReferences<_$AppDatabase, $AdjustmentsTable, Adjustment> {
  $$AdjustmentsTableReferences(super.$_db, super.$_table, super.$_typedResult);

  static $CounterpartiesTable _counterpartyIdTable(_$AppDatabase db) =>
      db.counterparties.createAlias('adjustments__counterparty_id__counterparties__id');

  $$CounterpartiesTableProcessedTableManager get counterpartyId {
    final $_column = $_itemColumn<String>('counterparty_id')!;

    final manager = $$CounterpartiesTableTableManager(
      $_db,
      $_db.counterparties,
    ).filter((f) => f.id.sqlEquals($_column));
    final item = $_typedResult.readTableOrNull(_counterpartyIdTable($_db));
    if (item == null) return manager;
    return ProcessedTableManager(manager.$state.copyWith(prefetchedData: [item]));
  }
}

class $$AdjustmentsTableFilterComposer extends Composer<_$AppDatabase, $AdjustmentsTable> {
  $$AdjustmentsTableFilterComposer({
    required super.$db,
    required super.$table,
    super.joinBuilder,
    super.$addJoinBuilderToRootComposer,
    super.$removeJoinBuilderFromRootComposer,
  });
  ColumnFilters<String> get id => $composableBuilder(column: $table.id, builder: (column) => ColumnFilters(column));

  ColumnFilters<String> get businessDate =>
      $composableBuilder(column: $table.businessDate, builder: (column) => ColumnFilters(column));

  ColumnFilters<int> get signedAmountPaise =>
      $composableBuilder(column: $table.signedAmountPaise, builder: (column) => ColumnFilters(column));

  ColumnFilters<String> get type => $composableBuilder(column: $table.type, builder: (column) => ColumnFilters(column));

  ColumnFilters<String> get reason =>
      $composableBuilder(column: $table.reason, builder: (column) => ColumnFilters(column));

  ColumnFilters<DateTime> get voidedAt =>
      $composableBuilder(column: $table.voidedAt, builder: (column) => ColumnFilters(column));

  ColumnFilters<DateTime> get createdAt =>
      $composableBuilder(column: $table.createdAt, builder: (column) => ColumnFilters(column));

  $$CounterpartiesTableFilterComposer get counterpartyId {
    final $$CounterpartiesTableFilterComposer composer = $composerBuilder(
      composer: this,
      getCurrentColumn: (t) => t.counterpartyId,
      referencedTable: $db.counterparties,
      getReferencedColumn: (t) => t.id,
      builder: (joinBuilder, {$addJoinBuilderToRootComposer, $removeJoinBuilderFromRootComposer}) =>
          $$CounterpartiesTableFilterComposer(
            $db: $db,
            $table: $db.counterparties,
            $addJoinBuilderToRootComposer: $addJoinBuilderToRootComposer,
            joinBuilder: joinBuilder,
            $removeJoinBuilderFromRootComposer: $removeJoinBuilderFromRootComposer,
          ),
    );
    return composer;
  }
}

class $$AdjustmentsTableOrderingComposer extends Composer<_$AppDatabase, $AdjustmentsTable> {
  $$AdjustmentsTableOrderingComposer({
    required super.$db,
    required super.$table,
    super.joinBuilder,
    super.$addJoinBuilderToRootComposer,
    super.$removeJoinBuilderFromRootComposer,
  });
  ColumnOrderings<String> get id => $composableBuilder(column: $table.id, builder: (column) => ColumnOrderings(column));

  ColumnOrderings<String> get businessDate =>
      $composableBuilder(column: $table.businessDate, builder: (column) => ColumnOrderings(column));

  ColumnOrderings<int> get signedAmountPaise =>
      $composableBuilder(column: $table.signedAmountPaise, builder: (column) => ColumnOrderings(column));

  ColumnOrderings<String> get type =>
      $composableBuilder(column: $table.type, builder: (column) => ColumnOrderings(column));

  ColumnOrderings<String> get reason =>
      $composableBuilder(column: $table.reason, builder: (column) => ColumnOrderings(column));

  ColumnOrderings<DateTime> get voidedAt =>
      $composableBuilder(column: $table.voidedAt, builder: (column) => ColumnOrderings(column));

  ColumnOrderings<DateTime> get createdAt =>
      $composableBuilder(column: $table.createdAt, builder: (column) => ColumnOrderings(column));

  $$CounterpartiesTableOrderingComposer get counterpartyId {
    final $$CounterpartiesTableOrderingComposer composer = $composerBuilder(
      composer: this,
      getCurrentColumn: (t) => t.counterpartyId,
      referencedTable: $db.counterparties,
      getReferencedColumn: (t) => t.id,
      builder: (joinBuilder, {$addJoinBuilderToRootComposer, $removeJoinBuilderFromRootComposer}) =>
          $$CounterpartiesTableOrderingComposer(
            $db: $db,
            $table: $db.counterparties,
            $addJoinBuilderToRootComposer: $addJoinBuilderToRootComposer,
            joinBuilder: joinBuilder,
            $removeJoinBuilderFromRootComposer: $removeJoinBuilderFromRootComposer,
          ),
    );
    return composer;
  }
}

class $$AdjustmentsTableAnnotationComposer extends Composer<_$AppDatabase, $AdjustmentsTable> {
  $$AdjustmentsTableAnnotationComposer({
    required super.$db,
    required super.$table,
    super.joinBuilder,
    super.$addJoinBuilderToRootComposer,
    super.$removeJoinBuilderFromRootComposer,
  });
  GeneratedColumn<String> get id => $composableBuilder(column: $table.id, builder: (column) => column);

  GeneratedColumn<String> get businessDate =>
      $composableBuilder(column: $table.businessDate, builder: (column) => column);

  GeneratedColumn<int> get signedAmountPaise =>
      $composableBuilder(column: $table.signedAmountPaise, builder: (column) => column);

  GeneratedColumn<String> get type => $composableBuilder(column: $table.type, builder: (column) => column);

  GeneratedColumn<String> get reason => $composableBuilder(column: $table.reason, builder: (column) => column);

  GeneratedColumn<DateTime> get voidedAt => $composableBuilder(column: $table.voidedAt, builder: (column) => column);

  GeneratedColumn<DateTime> get createdAt => $composableBuilder(column: $table.createdAt, builder: (column) => column);

  $$CounterpartiesTableAnnotationComposer get counterpartyId {
    final $$CounterpartiesTableAnnotationComposer composer = $composerBuilder(
      composer: this,
      getCurrentColumn: (t) => t.counterpartyId,
      referencedTable: $db.counterparties,
      getReferencedColumn: (t) => t.id,
      builder: (joinBuilder, {$addJoinBuilderToRootComposer, $removeJoinBuilderFromRootComposer}) =>
          $$CounterpartiesTableAnnotationComposer(
            $db: $db,
            $table: $db.counterparties,
            $addJoinBuilderToRootComposer: $addJoinBuilderToRootComposer,
            joinBuilder: joinBuilder,
            $removeJoinBuilderFromRootComposer: $removeJoinBuilderFromRootComposer,
          ),
    );
    return composer;
  }
}

class $$AdjustmentsTableTableManager
    extends
        RootTableManager<
          _$AppDatabase,
          $AdjustmentsTable,
          Adjustment,
          $$AdjustmentsTableFilterComposer,
          $$AdjustmentsTableOrderingComposer,
          $$AdjustmentsTableAnnotationComposer,
          $$AdjustmentsTableCreateCompanionBuilder,
          $$AdjustmentsTableUpdateCompanionBuilder,
          (Adjustment, $$AdjustmentsTableReferences),
          Adjustment,
          PrefetchHooks Function({bool counterpartyId})
        > {
  $$AdjustmentsTableTableManager(_$AppDatabase db, $AdjustmentsTable table)
    : super(
        TableManagerState(
          db: db,
          table: table,
          createFilteringComposer: () => $$AdjustmentsTableFilterComposer($db: db, $table: table),
          createOrderingComposer: () => $$AdjustmentsTableOrderingComposer($db: db, $table: table),
          createComputedFieldComposer: () => $$AdjustmentsTableAnnotationComposer($db: db, $table: table),
          updateCompanionCallback:
              ({
                Value<String> id = const Value.absent(),
                Value<String> counterpartyId = const Value.absent(),
                Value<String> businessDate = const Value.absent(),
                Value<int> signedAmountPaise = const Value.absent(),
                Value<String> type = const Value.absent(),
                Value<String?> reason = const Value.absent(),
                Value<DateTime?> voidedAt = const Value.absent(),
                Value<DateTime> createdAt = const Value.absent(),
                Value<int> rowid = const Value.absent(),
              }) => AdjustmentsCompanion(
                id: id,
                counterpartyId: counterpartyId,
                businessDate: businessDate,
                signedAmountPaise: signedAmountPaise,
                type: type,
                reason: reason,
                voidedAt: voidedAt,
                createdAt: createdAt,
                rowid: rowid,
              ),
          createCompanionCallback:
              ({
                required String id,
                required String counterpartyId,
                required String businessDate,
                required int signedAmountPaise,
                required String type,
                Value<String?> reason = const Value.absent(),
                Value<DateTime?> voidedAt = const Value.absent(),
                required DateTime createdAt,
                Value<int> rowid = const Value.absent(),
              }) => AdjustmentsCompanion.insert(
                id: id,
                counterpartyId: counterpartyId,
                businessDate: businessDate,
                signedAmountPaise: signedAmountPaise,
                type: type,
                reason: reason,
                voidedAt: voidedAt,
                createdAt: createdAt,
                rowid: rowid,
              ),
          withReferenceMapper: (p0) =>
              p0.map((e) => (e.readTable(table), $$AdjustmentsTableReferences(db, table, e))).toList(),
          prefetchHooksCallback: ({counterpartyId = false}) {
            return PrefetchHooks(
              db: db,
              explicitlyWatchedTables: [],
              addJoins:
                  <
                    T extends TableManagerState<
                      dynamic,
                      dynamic,
                      dynamic,
                      dynamic,
                      dynamic,
                      dynamic,
                      dynamic,
                      dynamic,
                      dynamic,
                      dynamic,
                      dynamic
                    >
                  >(state) {
                    if (counterpartyId) {
                      state =
                          state.withJoin(
                                currentTable: table,
                                currentColumn: table.counterpartyId,
                                referencedTable: $$AdjustmentsTableReferences._counterpartyIdTable(db),
                                referencedColumn: $$AdjustmentsTableReferences._counterpartyIdTable(db).id,
                              )
                              as T;
                    }

                    return state;
                  },
              getPrefetchedDataCallback: (items) async {
                return [];
              },
            );
          },
        ),
      );
}

typedef $$AdjustmentsTableProcessedTableManager =
    ProcessedTableManager<
      _$AppDatabase,
      $AdjustmentsTable,
      Adjustment,
      $$AdjustmentsTableFilterComposer,
      $$AdjustmentsTableOrderingComposer,
      $$AdjustmentsTableAnnotationComposer,
      $$AdjustmentsTableCreateCompanionBuilder,
      $$AdjustmentsTableUpdateCompanionBuilder,
      (Adjustment, $$AdjustmentsTableReferences),
      Adjustment,
      PrefetchHooks Function({bool counterpartyId})
    >;
typedef $$ChangeEventsTableCreateCompanionBuilder =
    ChangeEventsCompanion Function({
      Value<int> id,
      required String workspaceId,
      required String entityType,
      required String entityId,
      required String action,
      Value<String?> details,
      required DateTime changedAt,
    });
typedef $$ChangeEventsTableUpdateCompanionBuilder =
    ChangeEventsCompanion Function({
      Value<int> id,
      Value<String> workspaceId,
      Value<String> entityType,
      Value<String> entityId,
      Value<String> action,
      Value<String?> details,
      Value<DateTime> changedAt,
    });

class $$ChangeEventsTableFilterComposer extends Composer<_$AppDatabase, $ChangeEventsTable> {
  $$ChangeEventsTableFilterComposer({
    required super.$db,
    required super.$table,
    super.joinBuilder,
    super.$addJoinBuilderToRootComposer,
    super.$removeJoinBuilderFromRootComposer,
  });
  ColumnFilters<int> get id => $composableBuilder(column: $table.id, builder: (column) => ColumnFilters(column));

  ColumnFilters<String> get workspaceId =>
      $composableBuilder(column: $table.workspaceId, builder: (column) => ColumnFilters(column));

  ColumnFilters<String> get entityType =>
      $composableBuilder(column: $table.entityType, builder: (column) => ColumnFilters(column));

  ColumnFilters<String> get entityId =>
      $composableBuilder(column: $table.entityId, builder: (column) => ColumnFilters(column));

  ColumnFilters<String> get action =>
      $composableBuilder(column: $table.action, builder: (column) => ColumnFilters(column));

  ColumnFilters<String> get details =>
      $composableBuilder(column: $table.details, builder: (column) => ColumnFilters(column));

  ColumnFilters<DateTime> get changedAt =>
      $composableBuilder(column: $table.changedAt, builder: (column) => ColumnFilters(column));
}

class $$ChangeEventsTableOrderingComposer extends Composer<_$AppDatabase, $ChangeEventsTable> {
  $$ChangeEventsTableOrderingComposer({
    required super.$db,
    required super.$table,
    super.joinBuilder,
    super.$addJoinBuilderToRootComposer,
    super.$removeJoinBuilderFromRootComposer,
  });
  ColumnOrderings<int> get id => $composableBuilder(column: $table.id, builder: (column) => ColumnOrderings(column));

  ColumnOrderings<String> get workspaceId =>
      $composableBuilder(column: $table.workspaceId, builder: (column) => ColumnOrderings(column));

  ColumnOrderings<String> get entityType =>
      $composableBuilder(column: $table.entityType, builder: (column) => ColumnOrderings(column));

  ColumnOrderings<String> get entityId =>
      $composableBuilder(column: $table.entityId, builder: (column) => ColumnOrderings(column));

  ColumnOrderings<String> get action =>
      $composableBuilder(column: $table.action, builder: (column) => ColumnOrderings(column));

  ColumnOrderings<String> get details =>
      $composableBuilder(column: $table.details, builder: (column) => ColumnOrderings(column));

  ColumnOrderings<DateTime> get changedAt =>
      $composableBuilder(column: $table.changedAt, builder: (column) => ColumnOrderings(column));
}

class $$ChangeEventsTableAnnotationComposer extends Composer<_$AppDatabase, $ChangeEventsTable> {
  $$ChangeEventsTableAnnotationComposer({
    required super.$db,
    required super.$table,
    super.joinBuilder,
    super.$addJoinBuilderToRootComposer,
    super.$removeJoinBuilderFromRootComposer,
  });
  GeneratedColumn<int> get id => $composableBuilder(column: $table.id, builder: (column) => column);

  GeneratedColumn<String> get workspaceId =>
      $composableBuilder(column: $table.workspaceId, builder: (column) => column);

  GeneratedColumn<String> get entityType => $composableBuilder(column: $table.entityType, builder: (column) => column);

  GeneratedColumn<String> get entityId => $composableBuilder(column: $table.entityId, builder: (column) => column);

  GeneratedColumn<String> get action => $composableBuilder(column: $table.action, builder: (column) => column);

  GeneratedColumn<String> get details => $composableBuilder(column: $table.details, builder: (column) => column);

  GeneratedColumn<DateTime> get changedAt => $composableBuilder(column: $table.changedAt, builder: (column) => column);
}

class $$ChangeEventsTableTableManager
    extends
        RootTableManager<
          _$AppDatabase,
          $ChangeEventsTable,
          ChangeEvent,
          $$ChangeEventsTableFilterComposer,
          $$ChangeEventsTableOrderingComposer,
          $$ChangeEventsTableAnnotationComposer,
          $$ChangeEventsTableCreateCompanionBuilder,
          $$ChangeEventsTableUpdateCompanionBuilder,
          (ChangeEvent, BaseReferences<_$AppDatabase, $ChangeEventsTable, ChangeEvent>),
          ChangeEvent,
          PrefetchHooks Function()
        > {
  $$ChangeEventsTableTableManager(_$AppDatabase db, $ChangeEventsTable table)
    : super(
        TableManagerState(
          db: db,
          table: table,
          createFilteringComposer: () => $$ChangeEventsTableFilterComposer($db: db, $table: table),
          createOrderingComposer: () => $$ChangeEventsTableOrderingComposer($db: db, $table: table),
          createComputedFieldComposer: () => $$ChangeEventsTableAnnotationComposer($db: db, $table: table),
          updateCompanionCallback:
              ({
                Value<int> id = const Value.absent(),
                Value<String> workspaceId = const Value.absent(),
                Value<String> entityType = const Value.absent(),
                Value<String> entityId = const Value.absent(),
                Value<String> action = const Value.absent(),
                Value<String?> details = const Value.absent(),
                Value<DateTime> changedAt = const Value.absent(),
              }) => ChangeEventsCompanion(
                id: id,
                workspaceId: workspaceId,
                entityType: entityType,
                entityId: entityId,
                action: action,
                details: details,
                changedAt: changedAt,
              ),
          createCompanionCallback:
              ({
                Value<int> id = const Value.absent(),
                required String workspaceId,
                required String entityType,
                required String entityId,
                required String action,
                Value<String?> details = const Value.absent(),
                required DateTime changedAt,
              }) => ChangeEventsCompanion.insert(
                id: id,
                workspaceId: workspaceId,
                entityType: entityType,
                entityId: entityId,
                action: action,
                details: details,
                changedAt: changedAt,
              ),
          withReferenceMapper: (p0) => p0.map((e) => (e.readTable(table), BaseReferences(db, table, e))).toList(),
          prefetchHooksCallback: null,
        ),
      );
}

typedef $$ChangeEventsTableProcessedTableManager =
    ProcessedTableManager<
      _$AppDatabase,
      $ChangeEventsTable,
      ChangeEvent,
      $$ChangeEventsTableFilterComposer,
      $$ChangeEventsTableOrderingComposer,
      $$ChangeEventsTableAnnotationComposer,
      $$ChangeEventsTableCreateCompanionBuilder,
      $$ChangeEventsTableUpdateCompanionBuilder,
      (ChangeEvent, BaseReferences<_$AppDatabase, $ChangeEventsTable, ChangeEvent>),
      ChangeEvent,
      PrefetchHooks Function()
    >;
typedef $$AppSettingsTableCreateCompanionBuilder =
    AppSettingsCompanion Function({
      Value<int> id,
      Value<String?> language,
      Value<String?> activeWorkspaceId,
      Value<bool> onboardingComplete,
      Value<String> themeMode,
      Value<bool> largeText,
      Value<DateTime?> lastBackupAt,
    });
typedef $$AppSettingsTableUpdateCompanionBuilder =
    AppSettingsCompanion Function({
      Value<int> id,
      Value<String?> language,
      Value<String?> activeWorkspaceId,
      Value<bool> onboardingComplete,
      Value<String> themeMode,
      Value<bool> largeText,
      Value<DateTime?> lastBackupAt,
    });

class $$AppSettingsTableFilterComposer extends Composer<_$AppDatabase, $AppSettingsTable> {
  $$AppSettingsTableFilterComposer({
    required super.$db,
    required super.$table,
    super.joinBuilder,
    super.$addJoinBuilderToRootComposer,
    super.$removeJoinBuilderFromRootComposer,
  });
  ColumnFilters<int> get id => $composableBuilder(column: $table.id, builder: (column) => ColumnFilters(column));

  ColumnFilters<String> get language =>
      $composableBuilder(column: $table.language, builder: (column) => ColumnFilters(column));

  ColumnFilters<String> get activeWorkspaceId =>
      $composableBuilder(column: $table.activeWorkspaceId, builder: (column) => ColumnFilters(column));

  ColumnFilters<bool> get onboardingComplete =>
      $composableBuilder(column: $table.onboardingComplete, builder: (column) => ColumnFilters(column));

  ColumnFilters<String> get themeMode =>
      $composableBuilder(column: $table.themeMode, builder: (column) => ColumnFilters(column));

  ColumnFilters<bool> get largeText =>
      $composableBuilder(column: $table.largeText, builder: (column) => ColumnFilters(column));

  ColumnFilters<DateTime> get lastBackupAt =>
      $composableBuilder(column: $table.lastBackupAt, builder: (column) => ColumnFilters(column));
}

class $$AppSettingsTableOrderingComposer extends Composer<_$AppDatabase, $AppSettingsTable> {
  $$AppSettingsTableOrderingComposer({
    required super.$db,
    required super.$table,
    super.joinBuilder,
    super.$addJoinBuilderToRootComposer,
    super.$removeJoinBuilderFromRootComposer,
  });
  ColumnOrderings<int> get id => $composableBuilder(column: $table.id, builder: (column) => ColumnOrderings(column));

  ColumnOrderings<String> get language =>
      $composableBuilder(column: $table.language, builder: (column) => ColumnOrderings(column));

  ColumnOrderings<String> get activeWorkspaceId =>
      $composableBuilder(column: $table.activeWorkspaceId, builder: (column) => ColumnOrderings(column));

  ColumnOrderings<bool> get onboardingComplete =>
      $composableBuilder(column: $table.onboardingComplete, builder: (column) => ColumnOrderings(column));

  ColumnOrderings<String> get themeMode =>
      $composableBuilder(column: $table.themeMode, builder: (column) => ColumnOrderings(column));

  ColumnOrderings<bool> get largeText =>
      $composableBuilder(column: $table.largeText, builder: (column) => ColumnOrderings(column));

  ColumnOrderings<DateTime> get lastBackupAt =>
      $composableBuilder(column: $table.lastBackupAt, builder: (column) => ColumnOrderings(column));
}

class $$AppSettingsTableAnnotationComposer extends Composer<_$AppDatabase, $AppSettingsTable> {
  $$AppSettingsTableAnnotationComposer({
    required super.$db,
    required super.$table,
    super.joinBuilder,
    super.$addJoinBuilderToRootComposer,
    super.$removeJoinBuilderFromRootComposer,
  });
  GeneratedColumn<int> get id => $composableBuilder(column: $table.id, builder: (column) => column);

  GeneratedColumn<String> get language => $composableBuilder(column: $table.language, builder: (column) => column);

  GeneratedColumn<String> get activeWorkspaceId =>
      $composableBuilder(column: $table.activeWorkspaceId, builder: (column) => column);

  GeneratedColumn<bool> get onboardingComplete =>
      $composableBuilder(column: $table.onboardingComplete, builder: (column) => column);

  GeneratedColumn<String> get themeMode => $composableBuilder(column: $table.themeMode, builder: (column) => column);

  GeneratedColumn<bool> get largeText => $composableBuilder(column: $table.largeText, builder: (column) => column);

  GeneratedColumn<DateTime> get lastBackupAt =>
      $composableBuilder(column: $table.lastBackupAt, builder: (column) => column);
}

class $$AppSettingsTableTableManager
    extends
        RootTableManager<
          _$AppDatabase,
          $AppSettingsTable,
          AppSetting,
          $$AppSettingsTableFilterComposer,
          $$AppSettingsTableOrderingComposer,
          $$AppSettingsTableAnnotationComposer,
          $$AppSettingsTableCreateCompanionBuilder,
          $$AppSettingsTableUpdateCompanionBuilder,
          (AppSetting, BaseReferences<_$AppDatabase, $AppSettingsTable, AppSetting>),
          AppSetting,
          PrefetchHooks Function()
        > {
  $$AppSettingsTableTableManager(_$AppDatabase db, $AppSettingsTable table)
    : super(
        TableManagerState(
          db: db,
          table: table,
          createFilteringComposer: () => $$AppSettingsTableFilterComposer($db: db, $table: table),
          createOrderingComposer: () => $$AppSettingsTableOrderingComposer($db: db, $table: table),
          createComputedFieldComposer: () => $$AppSettingsTableAnnotationComposer($db: db, $table: table),
          updateCompanionCallback:
              ({
                Value<int> id = const Value.absent(),
                Value<String?> language = const Value.absent(),
                Value<String?> activeWorkspaceId = const Value.absent(),
                Value<bool> onboardingComplete = const Value.absent(),
                Value<String> themeMode = const Value.absent(),
                Value<bool> largeText = const Value.absent(),
                Value<DateTime?> lastBackupAt = const Value.absent(),
              }) => AppSettingsCompanion(
                id: id,
                language: language,
                activeWorkspaceId: activeWorkspaceId,
                onboardingComplete: onboardingComplete,
                themeMode: themeMode,
                largeText: largeText,
                lastBackupAt: lastBackupAt,
              ),
          createCompanionCallback:
              ({
                Value<int> id = const Value.absent(),
                Value<String?> language = const Value.absent(),
                Value<String?> activeWorkspaceId = const Value.absent(),
                Value<bool> onboardingComplete = const Value.absent(),
                Value<String> themeMode = const Value.absent(),
                Value<bool> largeText = const Value.absent(),
                Value<DateTime?> lastBackupAt = const Value.absent(),
              }) => AppSettingsCompanion.insert(
                id: id,
                language: language,
                activeWorkspaceId: activeWorkspaceId,
                onboardingComplete: onboardingComplete,
                themeMode: themeMode,
                largeText: largeText,
                lastBackupAt: lastBackupAt,
              ),
          withReferenceMapper: (p0) => p0.map((e) => (e.readTable(table), BaseReferences(db, table, e))).toList(),
          prefetchHooksCallback: null,
        ),
      );
}

typedef $$AppSettingsTableProcessedTableManager =
    ProcessedTableManager<
      _$AppDatabase,
      $AppSettingsTable,
      AppSetting,
      $$AppSettingsTableFilterComposer,
      $$AppSettingsTableOrderingComposer,
      $$AppSettingsTableAnnotationComposer,
      $$AppSettingsTableCreateCompanionBuilder,
      $$AppSettingsTableUpdateCompanionBuilder,
      (AppSetting, BaseReferences<_$AppDatabase, $AppSettingsTable, AppSetting>),
      AppSetting,
      PrefetchHooks Function()
    >;
typedef $$SyncHashesTableCreateCompanionBuilder =
    SyncHashesCompanion Function({
      required String linkId,
      required String docId,
      required String hash,
      Value<int> rowid,
    });
typedef $$SyncHashesTableUpdateCompanionBuilder =
    SyncHashesCompanion Function({Value<String> linkId, Value<String> docId, Value<String> hash, Value<int> rowid});

class $$SyncHashesTableFilterComposer extends Composer<_$AppDatabase, $SyncHashesTable> {
  $$SyncHashesTableFilterComposer({
    required super.$db,
    required super.$table,
    super.joinBuilder,
    super.$addJoinBuilderToRootComposer,
    super.$removeJoinBuilderFromRootComposer,
  });
  ColumnFilters<String> get linkId =>
      $composableBuilder(column: $table.linkId, builder: (column) => ColumnFilters(column));

  ColumnFilters<String> get docId =>
      $composableBuilder(column: $table.docId, builder: (column) => ColumnFilters(column));

  ColumnFilters<String> get hash => $composableBuilder(column: $table.hash, builder: (column) => ColumnFilters(column));
}

class $$SyncHashesTableOrderingComposer extends Composer<_$AppDatabase, $SyncHashesTable> {
  $$SyncHashesTableOrderingComposer({
    required super.$db,
    required super.$table,
    super.joinBuilder,
    super.$addJoinBuilderToRootComposer,
    super.$removeJoinBuilderFromRootComposer,
  });
  ColumnOrderings<String> get linkId =>
      $composableBuilder(column: $table.linkId, builder: (column) => ColumnOrderings(column));

  ColumnOrderings<String> get docId =>
      $composableBuilder(column: $table.docId, builder: (column) => ColumnOrderings(column));

  ColumnOrderings<String> get hash =>
      $composableBuilder(column: $table.hash, builder: (column) => ColumnOrderings(column));
}

class $$SyncHashesTableAnnotationComposer extends Composer<_$AppDatabase, $SyncHashesTable> {
  $$SyncHashesTableAnnotationComposer({
    required super.$db,
    required super.$table,
    super.joinBuilder,
    super.$addJoinBuilderToRootComposer,
    super.$removeJoinBuilderFromRootComposer,
  });
  GeneratedColumn<String> get linkId => $composableBuilder(column: $table.linkId, builder: (column) => column);

  GeneratedColumn<String> get docId => $composableBuilder(column: $table.docId, builder: (column) => column);

  GeneratedColumn<String> get hash => $composableBuilder(column: $table.hash, builder: (column) => column);
}

class $$SyncHashesTableTableManager
    extends
        RootTableManager<
          _$AppDatabase,
          $SyncHashesTable,
          SyncHashe,
          $$SyncHashesTableFilterComposer,
          $$SyncHashesTableOrderingComposer,
          $$SyncHashesTableAnnotationComposer,
          $$SyncHashesTableCreateCompanionBuilder,
          $$SyncHashesTableUpdateCompanionBuilder,
          (SyncHashe, BaseReferences<_$AppDatabase, $SyncHashesTable, SyncHashe>),
          SyncHashe,
          PrefetchHooks Function()
        > {
  $$SyncHashesTableTableManager(_$AppDatabase db, $SyncHashesTable table)
    : super(
        TableManagerState(
          db: db,
          table: table,
          createFilteringComposer: () => $$SyncHashesTableFilterComposer($db: db, $table: table),
          createOrderingComposer: () => $$SyncHashesTableOrderingComposer($db: db, $table: table),
          createComputedFieldComposer: () => $$SyncHashesTableAnnotationComposer($db: db, $table: table),
          updateCompanionCallback:
              ({
                Value<String> linkId = const Value.absent(),
                Value<String> docId = const Value.absent(),
                Value<String> hash = const Value.absent(),
                Value<int> rowid = const Value.absent(),
              }) => SyncHashesCompanion(linkId: linkId, docId: docId, hash: hash, rowid: rowid),
          createCompanionCallback:
              ({
                required String linkId,
                required String docId,
                required String hash,
                Value<int> rowid = const Value.absent(),
              }) => SyncHashesCompanion.insert(linkId: linkId, docId: docId, hash: hash, rowid: rowid),
          withReferenceMapper: (p0) => p0.map((e) => (e.readTable(table), BaseReferences(db, table, e))).toList(),
          prefetchHooksCallback: null,
        ),
      );
}

typedef $$SyncHashesTableProcessedTableManager =
    ProcessedTableManager<
      _$AppDatabase,
      $SyncHashesTable,
      SyncHashe,
      $$SyncHashesTableFilterComposer,
      $$SyncHashesTableOrderingComposer,
      $$SyncHashesTableAnnotationComposer,
      $$SyncHashesTableCreateCompanionBuilder,
      $$SyncHashesTableUpdateCompanionBuilder,
      (SyncHashe, BaseReferences<_$AppDatabase, $SyncHashesTable, SyncHashe>),
      SyncHashe,
      PrefetchHooks Function()
    >;

class $AppDatabaseManager {
  final _$AppDatabase _db;
  $AppDatabaseManager(this._db);
  $$WorkspacesTableTableManager get workspaces => $$WorkspacesTableTableManager(_db, _db.workspaces);
  $$RoutesTableTableManager get routes => $$RoutesTableTableManager(_db, _db.routes);
  $$CounterpartiesTableTableManager get counterparties => $$CounterpartiesTableTableManager(_db, _db.counterparties);
  $$MilkItemsTableTableManager get milkItems => $$MilkItemsTableTableManager(_db, _db.milkItems);
  $$RatesTableTableManager get rates => $$RatesTableTableManager(_db, _db.rates);
  $$ScheduleVersionsTableTableManager get scheduleVersions =>
      $$ScheduleVersionsTableTableManager(_db, _db.scheduleVersions);
  $$PausesTableTableManager get pauses => $$PausesTableTableManager(_db, _db.pauses);
  $$DeliveryEntriesTableTableManager get deliveryEntries =>
      $$DeliveryEntriesTableTableManager(_db, _db.deliveryEntries);
  $$PaymentsTableTableManager get payments => $$PaymentsTableTableManager(_db, _db.payments);
  $$PaymentReversalsTableTableManager get paymentReversals =>
      $$PaymentReversalsTableTableManager(_db, _db.paymentReversals);
  $$AdjustmentsTableTableManager get adjustments => $$AdjustmentsTableTableManager(_db, _db.adjustments);
  $$ChangeEventsTableTableManager get changeEvents => $$ChangeEventsTableTableManager(_db, _db.changeEvents);
  $$AppSettingsTableTableManager get appSettings => $$AppSettingsTableTableManager(_db, _db.appSettings);
  $$SyncHashesTableTableManager get syncHashes => $$SyncHashesTableTableManager(_db, _db.syncHashes);
}
