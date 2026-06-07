// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'app_database.dart';

// ignore_for_file: type=lint
class $DriftTasksTable extends DriftTasks
    with TableInfo<$DriftTasksTable, DriftTask> {
  @override
  final GeneratedDatabase attachedDatabase;
  final String? _alias;
  $DriftTasksTable(this.attachedDatabase, [this._alias]);
  static const VerificationMeta _clientUuidMeta = const VerificationMeta(
    'clientUuid',
  );
  @override
  late final GeneratedColumn<String> clientUuid = GeneratedColumn<String>(
    'client_uuid',
    aliasedName,
    false,
    type: DriftSqlType.string,
    requiredDuringInsert: true,
  );
  static const VerificationMeta _idMeta = const VerificationMeta('id');
  @override
  late final GeneratedColumn<int> id = GeneratedColumn<int>(
    'id',
    aliasedName,
    true,
    type: DriftSqlType.int,
    requiredDuringInsert: false,
  );
  static const VerificationMeta _titleMeta = const VerificationMeta('title');
  @override
  late final GeneratedColumn<String> title = GeneratedColumn<String>(
    'title',
    aliasedName,
    false,
    type: DriftSqlType.string,
    requiredDuringInsert: true,
  );
  static const VerificationMeta _descMeta = const VerificationMeta('desc');
  @override
  late final GeneratedColumn<String> desc = GeneratedColumn<String>(
    'desc',
    aliasedName,
    false,
    type: DriftSqlType.string,
    requiredDuringInsert: true,
  );
  static const VerificationMeta _dayMeta = const VerificationMeta('day');
  @override
  late final GeneratedColumn<DateTime> day = GeneratedColumn<DateTime>(
    'day',
    aliasedName,
    false,
    type: DriftSqlType.dateTime,
    requiredDuringInsert: true,
  );
  @override
  List<GeneratedColumn> get $columns => [clientUuid, id, title, desc, day];
  @override
  String get aliasedName => _alias ?? actualTableName;
  @override
  String get actualTableName => $name;
  static const String $name = 'drift_tasks';
  @override
  VerificationContext validateIntegrity(
    Insertable<DriftTask> instance, {
    bool isInserting = false,
  }) {
    final context = VerificationContext();
    final data = instance.toColumns(true);
    if (data.containsKey('client_uuid')) {
      context.handle(
        _clientUuidMeta,
        clientUuid.isAcceptableOrUnknown(data['client_uuid']!, _clientUuidMeta),
      );
    } else if (isInserting) {
      context.missing(_clientUuidMeta);
    }
    if (data.containsKey('id')) {
      context.handle(_idMeta, id.isAcceptableOrUnknown(data['id']!, _idMeta));
    }
    if (data.containsKey('title')) {
      context.handle(
        _titleMeta,
        title.isAcceptableOrUnknown(data['title']!, _titleMeta),
      );
    } else if (isInserting) {
      context.missing(_titleMeta);
    }
    if (data.containsKey('desc')) {
      context.handle(
        _descMeta,
        desc.isAcceptableOrUnknown(data['desc']!, _descMeta),
      );
    } else if (isInserting) {
      context.missing(_descMeta);
    }
    if (data.containsKey('day')) {
      context.handle(
        _dayMeta,
        day.isAcceptableOrUnknown(data['day']!, _dayMeta),
      );
    } else if (isInserting) {
      context.missing(_dayMeta);
    }
    return context;
  }

  @override
  Set<GeneratedColumn> get $primaryKey => {clientUuid};
  @override
  DriftTask map(Map<String, dynamic> data, {String? tablePrefix}) {
    final effectivePrefix = tablePrefix != null ? '$tablePrefix.' : '';
    return DriftTask(
      clientUuid: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}client_uuid'],
      )!,
      id: attachedDatabase.typeMapping.read(
        DriftSqlType.int,
        data['${effectivePrefix}id'],
      ),
      title: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}title'],
      )!,
      desc: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}desc'],
      )!,
      day: attachedDatabase.typeMapping.read(
        DriftSqlType.dateTime,
        data['${effectivePrefix}day'],
      )!,
    );
  }

  @override
  $DriftTasksTable createAlias(String alias) {
    return $DriftTasksTable(attachedDatabase, alias);
  }
}

class DriftTask extends DataClass implements Insertable<DriftTask> {
  final String clientUuid;
  final int? id;
  final String title;
  final String desc;
  final DateTime day;
  const DriftTask({
    required this.clientUuid,
    this.id,
    required this.title,
    required this.desc,
    required this.day,
  });
  @override
  Map<String, Expression> toColumns(bool nullToAbsent) {
    final map = <String, Expression>{};
    map['client_uuid'] = Variable<String>(clientUuid);
    if (!nullToAbsent || id != null) {
      map['id'] = Variable<int>(id);
    }
    map['title'] = Variable<String>(title);
    map['desc'] = Variable<String>(desc);
    map['day'] = Variable<DateTime>(day);
    return map;
  }

  DriftTasksCompanion toCompanion(bool nullToAbsent) {
    return DriftTasksCompanion(
      clientUuid: Value(clientUuid),
      id: id == null && nullToAbsent ? const Value.absent() : Value(id),
      title: Value(title),
      desc: Value(desc),
      day: Value(day),
    );
  }

  factory DriftTask.fromJson(
    Map<String, dynamic> json, {
    ValueSerializer? serializer,
  }) {
    serializer ??= driftRuntimeOptions.defaultSerializer;
    return DriftTask(
      clientUuid: serializer.fromJson<String>(json['clientUuid']),
      id: serializer.fromJson<int?>(json['id']),
      title: serializer.fromJson<String>(json['title']),
      desc: serializer.fromJson<String>(json['desc']),
      day: serializer.fromJson<DateTime>(json['day']),
    );
  }
  @override
  Map<String, dynamic> toJson({ValueSerializer? serializer}) {
    serializer ??= driftRuntimeOptions.defaultSerializer;
    return <String, dynamic>{
      'clientUuid': serializer.toJson<String>(clientUuid),
      'id': serializer.toJson<int?>(id),
      'title': serializer.toJson<String>(title),
      'desc': serializer.toJson<String>(desc),
      'day': serializer.toJson<DateTime>(day),
    };
  }

  DriftTask copyWith({
    String? clientUuid,
    Value<int?> id = const Value.absent(),
    String? title,
    String? desc,
    DateTime? day,
  }) => DriftTask(
    clientUuid: clientUuid ?? this.clientUuid,
    id: id.present ? id.value : this.id,
    title: title ?? this.title,
    desc: desc ?? this.desc,
    day: day ?? this.day,
  );
  DriftTask copyWithCompanion(DriftTasksCompanion data) {
    return DriftTask(
      clientUuid: data.clientUuid.present
          ? data.clientUuid.value
          : this.clientUuid,
      id: data.id.present ? data.id.value : this.id,
      title: data.title.present ? data.title.value : this.title,
      desc: data.desc.present ? data.desc.value : this.desc,
      day: data.day.present ? data.day.value : this.day,
    );
  }

  @override
  String toString() {
    return (StringBuffer('DriftTask(')
          ..write('clientUuid: $clientUuid, ')
          ..write('id: $id, ')
          ..write('title: $title, ')
          ..write('desc: $desc, ')
          ..write('day: $day')
          ..write(')'))
        .toString();
  }

  @override
  int get hashCode => Object.hash(clientUuid, id, title, desc, day);
  @override
  bool operator ==(Object other) =>
      identical(this, other) ||
      (other is DriftTask &&
          other.clientUuid == this.clientUuid &&
          other.id == this.id &&
          other.title == this.title &&
          other.desc == this.desc &&
          other.day == this.day);
}

class DriftTasksCompanion extends UpdateCompanion<DriftTask> {
  final Value<String> clientUuid;
  final Value<int?> id;
  final Value<String> title;
  final Value<String> desc;
  final Value<DateTime> day;
  final Value<int> rowid;
  const DriftTasksCompanion({
    this.clientUuid = const Value.absent(),
    this.id = const Value.absent(),
    this.title = const Value.absent(),
    this.desc = const Value.absent(),
    this.day = const Value.absent(),
    this.rowid = const Value.absent(),
  });
  DriftTasksCompanion.insert({
    required String clientUuid,
    this.id = const Value.absent(),
    required String title,
    required String desc,
    required DateTime day,
    this.rowid = const Value.absent(),
  }) : clientUuid = Value(clientUuid),
       title = Value(title),
       desc = Value(desc),
       day = Value(day);
  static Insertable<DriftTask> custom({
    Expression<String>? clientUuid,
    Expression<int>? id,
    Expression<String>? title,
    Expression<String>? desc,
    Expression<DateTime>? day,
    Expression<int>? rowid,
  }) {
    return RawValuesInsertable({
      if (clientUuid != null) 'client_uuid': clientUuid,
      if (id != null) 'id': id,
      if (title != null) 'title': title,
      if (desc != null) 'desc': desc,
      if (day != null) 'day': day,
      if (rowid != null) 'rowid': rowid,
    });
  }

  DriftTasksCompanion copyWith({
    Value<String>? clientUuid,
    Value<int?>? id,
    Value<String>? title,
    Value<String>? desc,
    Value<DateTime>? day,
    Value<int>? rowid,
  }) {
    return DriftTasksCompanion(
      clientUuid: clientUuid ?? this.clientUuid,
      id: id ?? this.id,
      title: title ?? this.title,
      desc: desc ?? this.desc,
      day: day ?? this.day,
      rowid: rowid ?? this.rowid,
    );
  }

  @override
  Map<String, Expression> toColumns(bool nullToAbsent) {
    final map = <String, Expression>{};
    if (clientUuid.present) {
      map['client_uuid'] = Variable<String>(clientUuid.value);
    }
    if (id.present) {
      map['id'] = Variable<int>(id.value);
    }
    if (title.present) {
      map['title'] = Variable<String>(title.value);
    }
    if (desc.present) {
      map['desc'] = Variable<String>(desc.value);
    }
    if (day.present) {
      map['day'] = Variable<DateTime>(day.value);
    }
    if (rowid.present) {
      map['rowid'] = Variable<int>(rowid.value);
    }
    return map;
  }

  @override
  String toString() {
    return (StringBuffer('DriftTasksCompanion(')
          ..write('clientUuid: $clientUuid, ')
          ..write('id: $id, ')
          ..write('title: $title, ')
          ..write('desc: $desc, ')
          ..write('day: $day, ')
          ..write('rowid: $rowid')
          ..write(')'))
        .toString();
  }
}

class $DriftEventsTable extends DriftEvents
    with TableInfo<$DriftEventsTable, DriftEvent> {
  @override
  final GeneratedDatabase attachedDatabase;
  final String? _alias;
  $DriftEventsTable(this.attachedDatabase, [this._alias]);
  static const VerificationMeta _clientUuidMeta = const VerificationMeta(
    'clientUuid',
  );
  @override
  late final GeneratedColumn<String> clientUuid = GeneratedColumn<String>(
    'client_uuid',
    aliasedName,
    false,
    type: DriftSqlType.string,
    requiredDuringInsert: true,
  );
  static const VerificationMeta _idMeta = const VerificationMeta('id');
  @override
  late final GeneratedColumn<int> id = GeneratedColumn<int>(
    'id',
    aliasedName,
    true,
    type: DriftSqlType.int,
    requiredDuringInsert: false,
  );
  static const VerificationMeta _startMeta = const VerificationMeta('start');
  @override
  late final GeneratedColumn<DateTime> start = GeneratedColumn<DateTime>(
    'start',
    aliasedName,
    false,
    type: DriftSqlType.dateTime,
    requiredDuringInsert: true,
  );
  static const VerificationMeta _durationMeta = const VerificationMeta(
    'duration',
  );
  @override
  late final GeneratedColumn<int> duration = GeneratedColumn<int>(
    'duration',
    aliasedName,
    false,
    type: DriftSqlType.int,
    requiredDuringInsert: true,
  );
  static const VerificationMeta _titleMeta = const VerificationMeta('title');
  @override
  late final GeneratedColumn<String> title = GeneratedColumn<String>(
    'title',
    aliasedName,
    false,
    type: DriftSqlType.string,
    requiredDuringInsert: true,
  );
  static const VerificationMeta _descMeta = const VerificationMeta('desc');
  @override
  late final GeneratedColumn<String> desc = GeneratedColumn<String>(
    'desc',
    aliasedName,
    false,
    type: DriftSqlType.string,
    requiredDuringInsert: true,
  );
  static const VerificationMeta _userIdMeta = const VerificationMeta('userId');
  @override
  late final GeneratedColumn<int> userId = GeneratedColumn<int>(
    'user_id',
    aliasedName,
    false,
    type: DriftSqlType.int,
    requiredDuringInsert: true,
  );
  @override
  List<GeneratedColumn> get $columns => [
    clientUuid,
    id,
    start,
    duration,
    title,
    desc,
    userId,
  ];
  @override
  String get aliasedName => _alias ?? actualTableName;
  @override
  String get actualTableName => $name;
  static const String $name = 'drift_events';
  @override
  VerificationContext validateIntegrity(
    Insertable<DriftEvent> instance, {
    bool isInserting = false,
  }) {
    final context = VerificationContext();
    final data = instance.toColumns(true);
    if (data.containsKey('client_uuid')) {
      context.handle(
        _clientUuidMeta,
        clientUuid.isAcceptableOrUnknown(data['client_uuid']!, _clientUuidMeta),
      );
    } else if (isInserting) {
      context.missing(_clientUuidMeta);
    }
    if (data.containsKey('id')) {
      context.handle(_idMeta, id.isAcceptableOrUnknown(data['id']!, _idMeta));
    }
    if (data.containsKey('start')) {
      context.handle(
        _startMeta,
        start.isAcceptableOrUnknown(data['start']!, _startMeta),
      );
    } else if (isInserting) {
      context.missing(_startMeta);
    }
    if (data.containsKey('duration')) {
      context.handle(
        _durationMeta,
        duration.isAcceptableOrUnknown(data['duration']!, _durationMeta),
      );
    } else if (isInserting) {
      context.missing(_durationMeta);
    }
    if (data.containsKey('title')) {
      context.handle(
        _titleMeta,
        title.isAcceptableOrUnknown(data['title']!, _titleMeta),
      );
    } else if (isInserting) {
      context.missing(_titleMeta);
    }
    if (data.containsKey('desc')) {
      context.handle(
        _descMeta,
        desc.isAcceptableOrUnknown(data['desc']!, _descMeta),
      );
    } else if (isInserting) {
      context.missing(_descMeta);
    }
    if (data.containsKey('user_id')) {
      context.handle(
        _userIdMeta,
        userId.isAcceptableOrUnknown(data['user_id']!, _userIdMeta),
      );
    } else if (isInserting) {
      context.missing(_userIdMeta);
    }
    return context;
  }

  @override
  Set<GeneratedColumn> get $primaryKey => {clientUuid};
  @override
  DriftEvent map(Map<String, dynamic> data, {String? tablePrefix}) {
    final effectivePrefix = tablePrefix != null ? '$tablePrefix.' : '';
    return DriftEvent(
      clientUuid: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}client_uuid'],
      )!,
      id: attachedDatabase.typeMapping.read(
        DriftSqlType.int,
        data['${effectivePrefix}id'],
      ),
      start: attachedDatabase.typeMapping.read(
        DriftSqlType.dateTime,
        data['${effectivePrefix}start'],
      )!,
      duration: attachedDatabase.typeMapping.read(
        DriftSqlType.int,
        data['${effectivePrefix}duration'],
      )!,
      title: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}title'],
      )!,
      desc: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}desc'],
      )!,
      userId: attachedDatabase.typeMapping.read(
        DriftSqlType.int,
        data['${effectivePrefix}user_id'],
      )!,
    );
  }

  @override
  $DriftEventsTable createAlias(String alias) {
    return $DriftEventsTable(attachedDatabase, alias);
  }
}

class DriftEvent extends DataClass implements Insertable<DriftEvent> {
  final String clientUuid;
  final int? id;
  final DateTime start;
  final int duration;
  final String title;
  final String desc;
  final int userId;
  const DriftEvent({
    required this.clientUuid,
    this.id,
    required this.start,
    required this.duration,
    required this.title,
    required this.desc,
    required this.userId,
  });
  @override
  Map<String, Expression> toColumns(bool nullToAbsent) {
    final map = <String, Expression>{};
    map['client_uuid'] = Variable<String>(clientUuid);
    if (!nullToAbsent || id != null) {
      map['id'] = Variable<int>(id);
    }
    map['start'] = Variable<DateTime>(start);
    map['duration'] = Variable<int>(duration);
    map['title'] = Variable<String>(title);
    map['desc'] = Variable<String>(desc);
    map['user_id'] = Variable<int>(userId);
    return map;
  }

  DriftEventsCompanion toCompanion(bool nullToAbsent) {
    return DriftEventsCompanion(
      clientUuid: Value(clientUuid),
      id: id == null && nullToAbsent ? const Value.absent() : Value(id),
      start: Value(start),
      duration: Value(duration),
      title: Value(title),
      desc: Value(desc),
      userId: Value(userId),
    );
  }

  factory DriftEvent.fromJson(
    Map<String, dynamic> json, {
    ValueSerializer? serializer,
  }) {
    serializer ??= driftRuntimeOptions.defaultSerializer;
    return DriftEvent(
      clientUuid: serializer.fromJson<String>(json['clientUuid']),
      id: serializer.fromJson<int?>(json['id']),
      start: serializer.fromJson<DateTime>(json['start']),
      duration: serializer.fromJson<int>(json['duration']),
      title: serializer.fromJson<String>(json['title']),
      desc: serializer.fromJson<String>(json['desc']),
      userId: serializer.fromJson<int>(json['userId']),
    );
  }
  @override
  Map<String, dynamic> toJson({ValueSerializer? serializer}) {
    serializer ??= driftRuntimeOptions.defaultSerializer;
    return <String, dynamic>{
      'clientUuid': serializer.toJson<String>(clientUuid),
      'id': serializer.toJson<int?>(id),
      'start': serializer.toJson<DateTime>(start),
      'duration': serializer.toJson<int>(duration),
      'title': serializer.toJson<String>(title),
      'desc': serializer.toJson<String>(desc),
      'userId': serializer.toJson<int>(userId),
    };
  }

  DriftEvent copyWith({
    String? clientUuid,
    Value<int?> id = const Value.absent(),
    DateTime? start,
    int? duration,
    String? title,
    String? desc,
    int? userId,
  }) => DriftEvent(
    clientUuid: clientUuid ?? this.clientUuid,
    id: id.present ? id.value : this.id,
    start: start ?? this.start,
    duration: duration ?? this.duration,
    title: title ?? this.title,
    desc: desc ?? this.desc,
    userId: userId ?? this.userId,
  );
  DriftEvent copyWithCompanion(DriftEventsCompanion data) {
    return DriftEvent(
      clientUuid: data.clientUuid.present
          ? data.clientUuid.value
          : this.clientUuid,
      id: data.id.present ? data.id.value : this.id,
      start: data.start.present ? data.start.value : this.start,
      duration: data.duration.present ? data.duration.value : this.duration,
      title: data.title.present ? data.title.value : this.title,
      desc: data.desc.present ? data.desc.value : this.desc,
      userId: data.userId.present ? data.userId.value : this.userId,
    );
  }

  @override
  String toString() {
    return (StringBuffer('DriftEvent(')
          ..write('clientUuid: $clientUuid, ')
          ..write('id: $id, ')
          ..write('start: $start, ')
          ..write('duration: $duration, ')
          ..write('title: $title, ')
          ..write('desc: $desc, ')
          ..write('userId: $userId')
          ..write(')'))
        .toString();
  }

  @override
  int get hashCode =>
      Object.hash(clientUuid, id, start, duration, title, desc, userId);
  @override
  bool operator ==(Object other) =>
      identical(this, other) ||
      (other is DriftEvent &&
          other.clientUuid == this.clientUuid &&
          other.id == this.id &&
          other.start == this.start &&
          other.duration == this.duration &&
          other.title == this.title &&
          other.desc == this.desc &&
          other.userId == this.userId);
}

class DriftEventsCompanion extends UpdateCompanion<DriftEvent> {
  final Value<String> clientUuid;
  final Value<int?> id;
  final Value<DateTime> start;
  final Value<int> duration;
  final Value<String> title;
  final Value<String> desc;
  final Value<int> userId;
  final Value<int> rowid;
  const DriftEventsCompanion({
    this.clientUuid = const Value.absent(),
    this.id = const Value.absent(),
    this.start = const Value.absent(),
    this.duration = const Value.absent(),
    this.title = const Value.absent(),
    this.desc = const Value.absent(),
    this.userId = const Value.absent(),
    this.rowid = const Value.absent(),
  });
  DriftEventsCompanion.insert({
    required String clientUuid,
    this.id = const Value.absent(),
    required DateTime start,
    required int duration,
    required String title,
    required String desc,
    required int userId,
    this.rowid = const Value.absent(),
  }) : clientUuid = Value(clientUuid),
       start = Value(start),
       duration = Value(duration),
       title = Value(title),
       desc = Value(desc),
       userId = Value(userId);
  static Insertable<DriftEvent> custom({
    Expression<String>? clientUuid,
    Expression<int>? id,
    Expression<DateTime>? start,
    Expression<int>? duration,
    Expression<String>? title,
    Expression<String>? desc,
    Expression<int>? userId,
    Expression<int>? rowid,
  }) {
    return RawValuesInsertable({
      if (clientUuid != null) 'client_uuid': clientUuid,
      if (id != null) 'id': id,
      if (start != null) 'start': start,
      if (duration != null) 'duration': duration,
      if (title != null) 'title': title,
      if (desc != null) 'desc': desc,
      if (userId != null) 'user_id': userId,
      if (rowid != null) 'rowid': rowid,
    });
  }

  DriftEventsCompanion copyWith({
    Value<String>? clientUuid,
    Value<int?>? id,
    Value<DateTime>? start,
    Value<int>? duration,
    Value<String>? title,
    Value<String>? desc,
    Value<int>? userId,
    Value<int>? rowid,
  }) {
    return DriftEventsCompanion(
      clientUuid: clientUuid ?? this.clientUuid,
      id: id ?? this.id,
      start: start ?? this.start,
      duration: duration ?? this.duration,
      title: title ?? this.title,
      desc: desc ?? this.desc,
      userId: userId ?? this.userId,
      rowid: rowid ?? this.rowid,
    );
  }

  @override
  Map<String, Expression> toColumns(bool nullToAbsent) {
    final map = <String, Expression>{};
    if (clientUuid.present) {
      map['client_uuid'] = Variable<String>(clientUuid.value);
    }
    if (id.present) {
      map['id'] = Variable<int>(id.value);
    }
    if (start.present) {
      map['start'] = Variable<DateTime>(start.value);
    }
    if (duration.present) {
      map['duration'] = Variable<int>(duration.value);
    }
    if (title.present) {
      map['title'] = Variable<String>(title.value);
    }
    if (desc.present) {
      map['desc'] = Variable<String>(desc.value);
    }
    if (userId.present) {
      map['user_id'] = Variable<int>(userId.value);
    }
    if (rowid.present) {
      map['rowid'] = Variable<int>(rowid.value);
    }
    return map;
  }

  @override
  String toString() {
    return (StringBuffer('DriftEventsCompanion(')
          ..write('clientUuid: $clientUuid, ')
          ..write('id: $id, ')
          ..write('start: $start, ')
          ..write('duration: $duration, ')
          ..write('title: $title, ')
          ..write('desc: $desc, ')
          ..write('userId: $userId, ')
          ..write('rowid: $rowid')
          ..write(')'))
        .toString();
  }
}

class $DriftOrganizationsTable extends DriftOrganizations
    with TableInfo<$DriftOrganizationsTable, DriftOrganization> {
  @override
  final GeneratedDatabase attachedDatabase;
  final String? _alias;
  $DriftOrganizationsTable(this.attachedDatabase, [this._alias]);
  static const VerificationMeta _idMeta = const VerificationMeta('id');
  @override
  late final GeneratedColumn<int> id = GeneratedColumn<int>(
    'id',
    aliasedName,
    false,
    type: DriftSqlType.int,
    requiredDuringInsert: false,
  );
  static const VerificationMeta _userIdMeta = const VerificationMeta('userId');
  @override
  late final GeneratedColumn<int> userId = GeneratedColumn<int>(
    'user_id',
    aliasedName,
    false,
    type: DriftSqlType.int,
    requiredDuringInsert: true,
  );
  static const VerificationMeta _ifJoinedMeta = const VerificationMeta(
    'ifJoined',
  );
  @override
  late final GeneratedColumn<bool> ifJoined = GeneratedColumn<bool>(
    'if_joined',
    aliasedName,
    false,
    type: DriftSqlType.bool,
    requiredDuringInsert: true,
    defaultConstraints: GeneratedColumn.constraintIsAlways(
      'CHECK ("if_joined" IN (0, 1))',
    ),
  );
  static const VerificationMeta _roleMeta = const VerificationMeta('role');
  @override
  late final GeneratedColumn<String> role = GeneratedColumn<String>(
    'role',
    aliasedName,
    false,
    type: DriftSqlType.string,
    requiredDuringInsert: true,
  );
  static const VerificationMeta _descMeta = const VerificationMeta('desc');
  @override
  late final GeneratedColumn<String> desc = GeneratedColumn<String>(
    'desc',
    aliasedName,
    false,
    type: DriftSqlType.string,
    requiredDuringInsert: true,
  );
  static const VerificationMeta _titleMeta = const VerificationMeta('title');
  @override
  late final GeneratedColumn<String> title = GeneratedColumn<String>(
    'title',
    aliasedName,
    false,
    type: DriftSqlType.string,
    requiredDuringInsert: true,
  );
  @override
  late final GeneratedColumnWithTypeConverter<List<dynamic>, String> rooms =
      GeneratedColumn<String>(
        'rooms',
        aliasedName,
        false,
        type: DriftSqlType.string,
        requiredDuringInsert: true,
      ).withConverter<List<dynamic>>($DriftOrganizationsTable.$converterrooms);
  @override
  late final GeneratedColumnWithTypeConverter<List<dynamic>, String> events =
      GeneratedColumn<String>(
        'events',
        aliasedName,
        false,
        type: DriftSqlType.string,
        requiredDuringInsert: true,
      ).withConverter<List<dynamic>>($DriftOrganizationsTable.$converterevents);
  @override
  late final GeneratedColumnWithTypeConverter<List<dynamic>, String> tasks =
      GeneratedColumn<String>(
        'tasks',
        aliasedName,
        false,
        type: DriftSqlType.string,
        requiredDuringInsert: true,
      ).withConverter<List<dynamic>>($DriftOrganizationsTable.$convertertasks);
  @override
  List<GeneratedColumn> get $columns => [
    id,
    userId,
    ifJoined,
    role,
    desc,
    title,
    rooms,
    events,
    tasks,
  ];
  @override
  String get aliasedName => _alias ?? actualTableName;
  @override
  String get actualTableName => $name;
  static const String $name = 'drift_organizations';
  @override
  VerificationContext validateIntegrity(
    Insertable<DriftOrganization> instance, {
    bool isInserting = false,
  }) {
    final context = VerificationContext();
    final data = instance.toColumns(true);
    if (data.containsKey('id')) {
      context.handle(_idMeta, id.isAcceptableOrUnknown(data['id']!, _idMeta));
    }
    if (data.containsKey('user_id')) {
      context.handle(
        _userIdMeta,
        userId.isAcceptableOrUnknown(data['user_id']!, _userIdMeta),
      );
    } else if (isInserting) {
      context.missing(_userIdMeta);
    }
    if (data.containsKey('if_joined')) {
      context.handle(
        _ifJoinedMeta,
        ifJoined.isAcceptableOrUnknown(data['if_joined']!, _ifJoinedMeta),
      );
    } else if (isInserting) {
      context.missing(_ifJoinedMeta);
    }
    if (data.containsKey('role')) {
      context.handle(
        _roleMeta,
        role.isAcceptableOrUnknown(data['role']!, _roleMeta),
      );
    } else if (isInserting) {
      context.missing(_roleMeta);
    }
    if (data.containsKey('desc')) {
      context.handle(
        _descMeta,
        desc.isAcceptableOrUnknown(data['desc']!, _descMeta),
      );
    } else if (isInserting) {
      context.missing(_descMeta);
    }
    if (data.containsKey('title')) {
      context.handle(
        _titleMeta,
        title.isAcceptableOrUnknown(data['title']!, _titleMeta),
      );
    } else if (isInserting) {
      context.missing(_titleMeta);
    }
    return context;
  }

  @override
  Set<GeneratedColumn> get $primaryKey => {id};
  @override
  DriftOrganization map(Map<String, dynamic> data, {String? tablePrefix}) {
    final effectivePrefix = tablePrefix != null ? '$tablePrefix.' : '';
    return DriftOrganization(
      id: attachedDatabase.typeMapping.read(
        DriftSqlType.int,
        data['${effectivePrefix}id'],
      )!,
      userId: attachedDatabase.typeMapping.read(
        DriftSqlType.int,
        data['${effectivePrefix}user_id'],
      )!,
      ifJoined: attachedDatabase.typeMapping.read(
        DriftSqlType.bool,
        data['${effectivePrefix}if_joined'],
      )!,
      role: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}role'],
      )!,
      desc: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}desc'],
      )!,
      title: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}title'],
      )!,
      rooms: $DriftOrganizationsTable.$converterrooms.fromSql(
        attachedDatabase.typeMapping.read(
          DriftSqlType.string,
          data['${effectivePrefix}rooms'],
        )!,
      ),
      events: $DriftOrganizationsTable.$converterevents.fromSql(
        attachedDatabase.typeMapping.read(
          DriftSqlType.string,
          data['${effectivePrefix}events'],
        )!,
      ),
      tasks: $DriftOrganizationsTable.$convertertasks.fromSql(
        attachedDatabase.typeMapping.read(
          DriftSqlType.string,
          data['${effectivePrefix}tasks'],
        )!,
      ),
    );
  }

  @override
  $DriftOrganizationsTable createAlias(String alias) {
    return $DriftOrganizationsTable(attachedDatabase, alias);
  }

  static TypeConverter<List<dynamic>, String> $converterrooms =
      const ListConverter();
  static TypeConverter<List<dynamic>, String> $converterevents =
      const ListConverter();
  static TypeConverter<List<dynamic>, String> $convertertasks =
      const ListConverter();
}

class DriftOrganization extends DataClass
    implements Insertable<DriftOrganization> {
  final int id;
  final int userId;
  final bool ifJoined;
  final String role;
  final String desc;
  final String title;
  final List<dynamic> rooms;
  final List<dynamic> events;
  final List<dynamic> tasks;
  const DriftOrganization({
    required this.id,
    required this.userId,
    required this.ifJoined,
    required this.role,
    required this.desc,
    required this.title,
    required this.rooms,
    required this.events,
    required this.tasks,
  });
  @override
  Map<String, Expression> toColumns(bool nullToAbsent) {
    final map = <String, Expression>{};
    map['id'] = Variable<int>(id);
    map['user_id'] = Variable<int>(userId);
    map['if_joined'] = Variable<bool>(ifJoined);
    map['role'] = Variable<String>(role);
    map['desc'] = Variable<String>(desc);
    map['title'] = Variable<String>(title);
    {
      map['rooms'] = Variable<String>(
        $DriftOrganizationsTable.$converterrooms.toSql(rooms),
      );
    }
    {
      map['events'] = Variable<String>(
        $DriftOrganizationsTable.$converterevents.toSql(events),
      );
    }
    {
      map['tasks'] = Variable<String>(
        $DriftOrganizationsTable.$convertertasks.toSql(tasks),
      );
    }
    return map;
  }

  DriftOrganizationsCompanion toCompanion(bool nullToAbsent) {
    return DriftOrganizationsCompanion(
      id: Value(id),
      userId: Value(userId),
      ifJoined: Value(ifJoined),
      role: Value(role),
      desc: Value(desc),
      title: Value(title),
      rooms: Value(rooms),
      events: Value(events),
      tasks: Value(tasks),
    );
  }

  factory DriftOrganization.fromJson(
    Map<String, dynamic> json, {
    ValueSerializer? serializer,
  }) {
    serializer ??= driftRuntimeOptions.defaultSerializer;
    return DriftOrganization(
      id: serializer.fromJson<int>(json['id']),
      userId: serializer.fromJson<int>(json['userId']),
      ifJoined: serializer.fromJson<bool>(json['ifJoined']),
      role: serializer.fromJson<String>(json['role']),
      desc: serializer.fromJson<String>(json['desc']),
      title: serializer.fromJson<String>(json['title']),
      rooms: serializer.fromJson<List<dynamic>>(json['rooms']),
      events: serializer.fromJson<List<dynamic>>(json['events']),
      tasks: serializer.fromJson<List<dynamic>>(json['tasks']),
    );
  }
  @override
  Map<String, dynamic> toJson({ValueSerializer? serializer}) {
    serializer ??= driftRuntimeOptions.defaultSerializer;
    return <String, dynamic>{
      'id': serializer.toJson<int>(id),
      'userId': serializer.toJson<int>(userId),
      'ifJoined': serializer.toJson<bool>(ifJoined),
      'role': serializer.toJson<String>(role),
      'desc': serializer.toJson<String>(desc),
      'title': serializer.toJson<String>(title),
      'rooms': serializer.toJson<List<dynamic>>(rooms),
      'events': serializer.toJson<List<dynamic>>(events),
      'tasks': serializer.toJson<List<dynamic>>(tasks),
    };
  }

  DriftOrganization copyWith({
    int? id,
    int? userId,
    bool? ifJoined,
    String? role,
    String? desc,
    String? title,
    List<dynamic>? rooms,
    List<dynamic>? events,
    List<dynamic>? tasks,
  }) => DriftOrganization(
    id: id ?? this.id,
    userId: userId ?? this.userId,
    ifJoined: ifJoined ?? this.ifJoined,
    role: role ?? this.role,
    desc: desc ?? this.desc,
    title: title ?? this.title,
    rooms: rooms ?? this.rooms,
    events: events ?? this.events,
    tasks: tasks ?? this.tasks,
  );
  DriftOrganization copyWithCompanion(DriftOrganizationsCompanion data) {
    return DriftOrganization(
      id: data.id.present ? data.id.value : this.id,
      userId: data.userId.present ? data.userId.value : this.userId,
      ifJoined: data.ifJoined.present ? data.ifJoined.value : this.ifJoined,
      role: data.role.present ? data.role.value : this.role,
      desc: data.desc.present ? data.desc.value : this.desc,
      title: data.title.present ? data.title.value : this.title,
      rooms: data.rooms.present ? data.rooms.value : this.rooms,
      events: data.events.present ? data.events.value : this.events,
      tasks: data.tasks.present ? data.tasks.value : this.tasks,
    );
  }

  @override
  String toString() {
    return (StringBuffer('DriftOrganization(')
          ..write('id: $id, ')
          ..write('userId: $userId, ')
          ..write('ifJoined: $ifJoined, ')
          ..write('role: $role, ')
          ..write('desc: $desc, ')
          ..write('title: $title, ')
          ..write('rooms: $rooms, ')
          ..write('events: $events, ')
          ..write('tasks: $tasks')
          ..write(')'))
        .toString();
  }

  @override
  int get hashCode => Object.hash(
    id,
    userId,
    ifJoined,
    role,
    desc,
    title,
    rooms,
    events,
    tasks,
  );
  @override
  bool operator ==(Object other) =>
      identical(this, other) ||
      (other is DriftOrganization &&
          other.id == this.id &&
          other.userId == this.userId &&
          other.ifJoined == this.ifJoined &&
          other.role == this.role &&
          other.desc == this.desc &&
          other.title == this.title &&
          other.rooms == this.rooms &&
          other.events == this.events &&
          other.tasks == this.tasks);
}

class DriftOrganizationsCompanion extends UpdateCompanion<DriftOrganization> {
  final Value<int> id;
  final Value<int> userId;
  final Value<bool> ifJoined;
  final Value<String> role;
  final Value<String> desc;
  final Value<String> title;
  final Value<List<dynamic>> rooms;
  final Value<List<dynamic>> events;
  final Value<List<dynamic>> tasks;
  const DriftOrganizationsCompanion({
    this.id = const Value.absent(),
    this.userId = const Value.absent(),
    this.ifJoined = const Value.absent(),
    this.role = const Value.absent(),
    this.desc = const Value.absent(),
    this.title = const Value.absent(),
    this.rooms = const Value.absent(),
    this.events = const Value.absent(),
    this.tasks = const Value.absent(),
  });
  DriftOrganizationsCompanion.insert({
    this.id = const Value.absent(),
    required int userId,
    required bool ifJoined,
    required String role,
    required String desc,
    required String title,
    required List<dynamic> rooms,
    required List<dynamic> events,
    required List<dynamic> tasks,
  }) : userId = Value(userId),
       ifJoined = Value(ifJoined),
       role = Value(role),
       desc = Value(desc),
       title = Value(title),
       rooms = Value(rooms),
       events = Value(events),
       tasks = Value(tasks);
  static Insertable<DriftOrganization> custom({
    Expression<int>? id,
    Expression<int>? userId,
    Expression<bool>? ifJoined,
    Expression<String>? role,
    Expression<String>? desc,
    Expression<String>? title,
    Expression<String>? rooms,
    Expression<String>? events,
    Expression<String>? tasks,
  }) {
    return RawValuesInsertable({
      if (id != null) 'id': id,
      if (userId != null) 'user_id': userId,
      if (ifJoined != null) 'if_joined': ifJoined,
      if (role != null) 'role': role,
      if (desc != null) 'desc': desc,
      if (title != null) 'title': title,
      if (rooms != null) 'rooms': rooms,
      if (events != null) 'events': events,
      if (tasks != null) 'tasks': tasks,
    });
  }

  DriftOrganizationsCompanion copyWith({
    Value<int>? id,
    Value<int>? userId,
    Value<bool>? ifJoined,
    Value<String>? role,
    Value<String>? desc,
    Value<String>? title,
    Value<List<dynamic>>? rooms,
    Value<List<dynamic>>? events,
    Value<List<dynamic>>? tasks,
  }) {
    return DriftOrganizationsCompanion(
      id: id ?? this.id,
      userId: userId ?? this.userId,
      ifJoined: ifJoined ?? this.ifJoined,
      role: role ?? this.role,
      desc: desc ?? this.desc,
      title: title ?? this.title,
      rooms: rooms ?? this.rooms,
      events: events ?? this.events,
      tasks: tasks ?? this.tasks,
    );
  }

  @override
  Map<String, Expression> toColumns(bool nullToAbsent) {
    final map = <String, Expression>{};
    if (id.present) {
      map['id'] = Variable<int>(id.value);
    }
    if (userId.present) {
      map['user_id'] = Variable<int>(userId.value);
    }
    if (ifJoined.present) {
      map['if_joined'] = Variable<bool>(ifJoined.value);
    }
    if (role.present) {
      map['role'] = Variable<String>(role.value);
    }
    if (desc.present) {
      map['desc'] = Variable<String>(desc.value);
    }
    if (title.present) {
      map['title'] = Variable<String>(title.value);
    }
    if (rooms.present) {
      map['rooms'] = Variable<String>(
        $DriftOrganizationsTable.$converterrooms.toSql(rooms.value),
      );
    }
    if (events.present) {
      map['events'] = Variable<String>(
        $DriftOrganizationsTable.$converterevents.toSql(events.value),
      );
    }
    if (tasks.present) {
      map['tasks'] = Variable<String>(
        $DriftOrganizationsTable.$convertertasks.toSql(tasks.value),
      );
    }
    return map;
  }

  @override
  String toString() {
    return (StringBuffer('DriftOrganizationsCompanion(')
          ..write('id: $id, ')
          ..write('userId: $userId, ')
          ..write('ifJoined: $ifJoined, ')
          ..write('role: $role, ')
          ..write('desc: $desc, ')
          ..write('title: $title, ')
          ..write('rooms: $rooms, ')
          ..write('events: $events, ')
          ..write('tasks: $tasks')
          ..write(')'))
        .toString();
  }
}

class $DriftFriendsTable extends DriftFriends
    with TableInfo<$DriftFriendsTable, DriftFriend> {
  @override
  final GeneratedDatabase attachedDatabase;
  final String? _alias;
  $DriftFriendsTable(this.attachedDatabase, [this._alias]);
  static const VerificationMeta _friendUsernameMeta = const VerificationMeta(
    'friendUsername',
  );
  @override
  late final GeneratedColumn<String> friendUsername = GeneratedColumn<String>(
    'friend_username',
    aliasedName,
    false,
    type: DriftSqlType.string,
    requiredDuringInsert: true,
  );
  @override
  late final GeneratedColumnWithTypeConverter<List<dynamic>, String> msgs =
      GeneratedColumn<String>(
        'msgs',
        aliasedName,
        false,
        type: DriftSqlType.string,
        requiredDuringInsert: true,
      ).withConverter<List<dynamic>>($DriftFriendsTable.$convertermsgs);
  @override
  List<GeneratedColumn> get $columns => [friendUsername, msgs];
  @override
  String get aliasedName => _alias ?? actualTableName;
  @override
  String get actualTableName => $name;
  static const String $name = 'drift_friends';
  @override
  VerificationContext validateIntegrity(
    Insertable<DriftFriend> instance, {
    bool isInserting = false,
  }) {
    final context = VerificationContext();
    final data = instance.toColumns(true);
    if (data.containsKey('friend_username')) {
      context.handle(
        _friendUsernameMeta,
        friendUsername.isAcceptableOrUnknown(
          data['friend_username']!,
          _friendUsernameMeta,
        ),
      );
    } else if (isInserting) {
      context.missing(_friendUsernameMeta);
    }
    return context;
  }

  @override
  Set<GeneratedColumn> get $primaryKey => {friendUsername};
  @override
  DriftFriend map(Map<String, dynamic> data, {String? tablePrefix}) {
    final effectivePrefix = tablePrefix != null ? '$tablePrefix.' : '';
    return DriftFriend(
      friendUsername: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}friend_username'],
      )!,
      msgs: $DriftFriendsTable.$convertermsgs.fromSql(
        attachedDatabase.typeMapping.read(
          DriftSqlType.string,
          data['${effectivePrefix}msgs'],
        )!,
      ),
    );
  }

  @override
  $DriftFriendsTable createAlias(String alias) {
    return $DriftFriendsTable(attachedDatabase, alias);
  }

  static TypeConverter<List<dynamic>, String> $convertermsgs =
      const ListConverter();
}

class DriftFriend extends DataClass implements Insertable<DriftFriend> {
  final String friendUsername;
  final List<dynamic> msgs;
  const DriftFriend({required this.friendUsername, required this.msgs});
  @override
  Map<String, Expression> toColumns(bool nullToAbsent) {
    final map = <String, Expression>{};
    map['friend_username'] = Variable<String>(friendUsername);
    {
      map['msgs'] = Variable<String>(
        $DriftFriendsTable.$convertermsgs.toSql(msgs),
      );
    }
    return map;
  }

  DriftFriendsCompanion toCompanion(bool nullToAbsent) {
    return DriftFriendsCompanion(
      friendUsername: Value(friendUsername),
      msgs: Value(msgs),
    );
  }

  factory DriftFriend.fromJson(
    Map<String, dynamic> json, {
    ValueSerializer? serializer,
  }) {
    serializer ??= driftRuntimeOptions.defaultSerializer;
    return DriftFriend(
      friendUsername: serializer.fromJson<String>(json['friendUsername']),
      msgs: serializer.fromJson<List<dynamic>>(json['msgs']),
    );
  }
  @override
  Map<String, dynamic> toJson({ValueSerializer? serializer}) {
    serializer ??= driftRuntimeOptions.defaultSerializer;
    return <String, dynamic>{
      'friendUsername': serializer.toJson<String>(friendUsername),
      'msgs': serializer.toJson<List<dynamic>>(msgs),
    };
  }

  DriftFriend copyWith({String? friendUsername, List<dynamic>? msgs}) =>
      DriftFriend(
        friendUsername: friendUsername ?? this.friendUsername,
        msgs: msgs ?? this.msgs,
      );
  DriftFriend copyWithCompanion(DriftFriendsCompanion data) {
    return DriftFriend(
      friendUsername: data.friendUsername.present
          ? data.friendUsername.value
          : this.friendUsername,
      msgs: data.msgs.present ? data.msgs.value : this.msgs,
    );
  }

  @override
  String toString() {
    return (StringBuffer('DriftFriend(')
          ..write('friendUsername: $friendUsername, ')
          ..write('msgs: $msgs')
          ..write(')'))
        .toString();
  }

  @override
  int get hashCode => Object.hash(friendUsername, msgs);
  @override
  bool operator ==(Object other) =>
      identical(this, other) ||
      (other is DriftFriend &&
          other.friendUsername == this.friendUsername &&
          other.msgs == this.msgs);
}

class DriftFriendsCompanion extends UpdateCompanion<DriftFriend> {
  final Value<String> friendUsername;
  final Value<List<dynamic>> msgs;
  final Value<int> rowid;
  const DriftFriendsCompanion({
    this.friendUsername = const Value.absent(),
    this.msgs = const Value.absent(),
    this.rowid = const Value.absent(),
  });
  DriftFriendsCompanion.insert({
    required String friendUsername,
    required List<dynamic> msgs,
    this.rowid = const Value.absent(),
  }) : friendUsername = Value(friendUsername),
       msgs = Value(msgs);
  static Insertable<DriftFriend> custom({
    Expression<String>? friendUsername,
    Expression<String>? msgs,
    Expression<int>? rowid,
  }) {
    return RawValuesInsertable({
      if (friendUsername != null) 'friend_username': friendUsername,
      if (msgs != null) 'msgs': msgs,
      if (rowid != null) 'rowid': rowid,
    });
  }

  DriftFriendsCompanion copyWith({
    Value<String>? friendUsername,
    Value<List<dynamic>>? msgs,
    Value<int>? rowid,
  }) {
    return DriftFriendsCompanion(
      friendUsername: friendUsername ?? this.friendUsername,
      msgs: msgs ?? this.msgs,
      rowid: rowid ?? this.rowid,
    );
  }

  @override
  Map<String, Expression> toColumns(bool nullToAbsent) {
    final map = <String, Expression>{};
    if (friendUsername.present) {
      map['friend_username'] = Variable<String>(friendUsername.value);
    }
    if (msgs.present) {
      map['msgs'] = Variable<String>(
        $DriftFriendsTable.$convertermsgs.toSql(msgs.value),
      );
    }
    if (rowid.present) {
      map['rowid'] = Variable<int>(rowid.value);
    }
    return map;
  }

  @override
  String toString() {
    return (StringBuffer('DriftFriendsCompanion(')
          ..write('friendUsername: $friendUsername, ')
          ..write('msgs: $msgs, ')
          ..write('rowid: $rowid')
          ..write(')'))
        .toString();
  }
}

class $SyncQueueTable extends SyncQueue
    with TableInfo<$SyncQueueTable, SyncQueueData> {
  @override
  final GeneratedDatabase attachedDatabase;
  final String? _alias;
  $SyncQueueTable(this.attachedDatabase, [this._alias]);
  static const VerificationMeta _idMeta = const VerificationMeta('id');
  @override
  late final GeneratedColumn<int> id = GeneratedColumn<int>(
    'id',
    aliasedName,
    false,
    hasAutoIncrement: true,
    type: DriftSqlType.int,
    requiredDuringInsert: false,
    defaultConstraints: GeneratedColumn.constraintIsAlways(
      'PRIMARY KEY AUTOINCREMENT',
    ),
  );
  static const VerificationMeta _endpointMeta = const VerificationMeta(
    'endpoint',
  );
  @override
  late final GeneratedColumn<String> endpoint = GeneratedColumn<String>(
    'endpoint',
    aliasedName,
    false,
    type: DriftSqlType.string,
    requiredDuringInsert: true,
  );
  static const VerificationMeta _methodMeta = const VerificationMeta('method');
  @override
  late final GeneratedColumn<String> method = GeneratedColumn<String>(
    'method',
    aliasedName,
    false,
    type: DriftSqlType.string,
    requiredDuringInsert: true,
  );
  static const VerificationMeta _bodyMeta = const VerificationMeta('body');
  @override
  late final GeneratedColumn<String> body = GeneratedColumn<String>(
    'body',
    aliasedName,
    false,
    type: DriftSqlType.string,
    requiredDuringInsert: true,
  );
  static const VerificationMeta _createdAtMeta = const VerificationMeta(
    'createdAt',
  );
  @override
  late final GeneratedColumn<DateTime> createdAt = GeneratedColumn<DateTime>(
    'created_at',
    aliasedName,
    false,
    type: DriftSqlType.dateTime,
    requiredDuringInsert: true,
  );
  @override
  List<GeneratedColumn> get $columns => [id, endpoint, method, body, createdAt];
  @override
  String get aliasedName => _alias ?? actualTableName;
  @override
  String get actualTableName => $name;
  static const String $name = 'sync_queue';
  @override
  VerificationContext validateIntegrity(
    Insertable<SyncQueueData> instance, {
    bool isInserting = false,
  }) {
    final context = VerificationContext();
    final data = instance.toColumns(true);
    if (data.containsKey('id')) {
      context.handle(_idMeta, id.isAcceptableOrUnknown(data['id']!, _idMeta));
    }
    if (data.containsKey('endpoint')) {
      context.handle(
        _endpointMeta,
        endpoint.isAcceptableOrUnknown(data['endpoint']!, _endpointMeta),
      );
    } else if (isInserting) {
      context.missing(_endpointMeta);
    }
    if (data.containsKey('method')) {
      context.handle(
        _methodMeta,
        method.isAcceptableOrUnknown(data['method']!, _methodMeta),
      );
    } else if (isInserting) {
      context.missing(_methodMeta);
    }
    if (data.containsKey('body')) {
      context.handle(
        _bodyMeta,
        body.isAcceptableOrUnknown(data['body']!, _bodyMeta),
      );
    } else if (isInserting) {
      context.missing(_bodyMeta);
    }
    if (data.containsKey('created_at')) {
      context.handle(
        _createdAtMeta,
        createdAt.isAcceptableOrUnknown(data['created_at']!, _createdAtMeta),
      );
    } else if (isInserting) {
      context.missing(_createdAtMeta);
    }
    return context;
  }

  @override
  Set<GeneratedColumn> get $primaryKey => {id};
  @override
  SyncQueueData map(Map<String, dynamic> data, {String? tablePrefix}) {
    final effectivePrefix = tablePrefix != null ? '$tablePrefix.' : '';
    return SyncQueueData(
      id: attachedDatabase.typeMapping.read(
        DriftSqlType.int,
        data['${effectivePrefix}id'],
      )!,
      endpoint: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}endpoint'],
      )!,
      method: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}method'],
      )!,
      body: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}body'],
      )!,
      createdAt: attachedDatabase.typeMapping.read(
        DriftSqlType.dateTime,
        data['${effectivePrefix}created_at'],
      )!,
    );
  }

  @override
  $SyncQueueTable createAlias(String alias) {
    return $SyncQueueTable(attachedDatabase, alias);
  }
}

class SyncQueueData extends DataClass implements Insertable<SyncQueueData> {
  final int id;
  final String endpoint;
  final String method;
  final String body;
  final DateTime createdAt;
  const SyncQueueData({
    required this.id,
    required this.endpoint,
    required this.method,
    required this.body,
    required this.createdAt,
  });
  @override
  Map<String, Expression> toColumns(bool nullToAbsent) {
    final map = <String, Expression>{};
    map['id'] = Variable<int>(id);
    map['endpoint'] = Variable<String>(endpoint);
    map['method'] = Variable<String>(method);
    map['body'] = Variable<String>(body);
    map['created_at'] = Variable<DateTime>(createdAt);
    return map;
  }

  SyncQueueCompanion toCompanion(bool nullToAbsent) {
    return SyncQueueCompanion(
      id: Value(id),
      endpoint: Value(endpoint),
      method: Value(method),
      body: Value(body),
      createdAt: Value(createdAt),
    );
  }

  factory SyncQueueData.fromJson(
    Map<String, dynamic> json, {
    ValueSerializer? serializer,
  }) {
    serializer ??= driftRuntimeOptions.defaultSerializer;
    return SyncQueueData(
      id: serializer.fromJson<int>(json['id']),
      endpoint: serializer.fromJson<String>(json['endpoint']),
      method: serializer.fromJson<String>(json['method']),
      body: serializer.fromJson<String>(json['body']),
      createdAt: serializer.fromJson<DateTime>(json['createdAt']),
    );
  }
  @override
  Map<String, dynamic> toJson({ValueSerializer? serializer}) {
    serializer ??= driftRuntimeOptions.defaultSerializer;
    return <String, dynamic>{
      'id': serializer.toJson<int>(id),
      'endpoint': serializer.toJson<String>(endpoint),
      'method': serializer.toJson<String>(method),
      'body': serializer.toJson<String>(body),
      'createdAt': serializer.toJson<DateTime>(createdAt),
    };
  }

  SyncQueueData copyWith({
    int? id,
    String? endpoint,
    String? method,
    String? body,
    DateTime? createdAt,
  }) => SyncQueueData(
    id: id ?? this.id,
    endpoint: endpoint ?? this.endpoint,
    method: method ?? this.method,
    body: body ?? this.body,
    createdAt: createdAt ?? this.createdAt,
  );
  SyncQueueData copyWithCompanion(SyncQueueCompanion data) {
    return SyncQueueData(
      id: data.id.present ? data.id.value : this.id,
      endpoint: data.endpoint.present ? data.endpoint.value : this.endpoint,
      method: data.method.present ? data.method.value : this.method,
      body: data.body.present ? data.body.value : this.body,
      createdAt: data.createdAt.present ? data.createdAt.value : this.createdAt,
    );
  }

  @override
  String toString() {
    return (StringBuffer('SyncQueueData(')
          ..write('id: $id, ')
          ..write('endpoint: $endpoint, ')
          ..write('method: $method, ')
          ..write('body: $body, ')
          ..write('createdAt: $createdAt')
          ..write(')'))
        .toString();
  }

  @override
  int get hashCode => Object.hash(id, endpoint, method, body, createdAt);
  @override
  bool operator ==(Object other) =>
      identical(this, other) ||
      (other is SyncQueueData &&
          other.id == this.id &&
          other.endpoint == this.endpoint &&
          other.method == this.method &&
          other.body == this.body &&
          other.createdAt == this.createdAt);
}

class SyncQueueCompanion extends UpdateCompanion<SyncQueueData> {
  final Value<int> id;
  final Value<String> endpoint;
  final Value<String> method;
  final Value<String> body;
  final Value<DateTime> createdAt;
  const SyncQueueCompanion({
    this.id = const Value.absent(),
    this.endpoint = const Value.absent(),
    this.method = const Value.absent(),
    this.body = const Value.absent(),
    this.createdAt = const Value.absent(),
  });
  SyncQueueCompanion.insert({
    this.id = const Value.absent(),
    required String endpoint,
    required String method,
    required String body,
    required DateTime createdAt,
  }) : endpoint = Value(endpoint),
       method = Value(method),
       body = Value(body),
       createdAt = Value(createdAt);
  static Insertable<SyncQueueData> custom({
    Expression<int>? id,
    Expression<String>? endpoint,
    Expression<String>? method,
    Expression<String>? body,
    Expression<DateTime>? createdAt,
  }) {
    return RawValuesInsertable({
      if (id != null) 'id': id,
      if (endpoint != null) 'endpoint': endpoint,
      if (method != null) 'method': method,
      if (body != null) 'body': body,
      if (createdAt != null) 'created_at': createdAt,
    });
  }

  SyncQueueCompanion copyWith({
    Value<int>? id,
    Value<String>? endpoint,
    Value<String>? method,
    Value<String>? body,
    Value<DateTime>? createdAt,
  }) {
    return SyncQueueCompanion(
      id: id ?? this.id,
      endpoint: endpoint ?? this.endpoint,
      method: method ?? this.method,
      body: body ?? this.body,
      createdAt: createdAt ?? this.createdAt,
    );
  }

  @override
  Map<String, Expression> toColumns(bool nullToAbsent) {
    final map = <String, Expression>{};
    if (id.present) {
      map['id'] = Variable<int>(id.value);
    }
    if (endpoint.present) {
      map['endpoint'] = Variable<String>(endpoint.value);
    }
    if (method.present) {
      map['method'] = Variable<String>(method.value);
    }
    if (body.present) {
      map['body'] = Variable<String>(body.value);
    }
    if (createdAt.present) {
      map['created_at'] = Variable<DateTime>(createdAt.value);
    }
    return map;
  }

  @override
  String toString() {
    return (StringBuffer('SyncQueueCompanion(')
          ..write('id: $id, ')
          ..write('endpoint: $endpoint, ')
          ..write('method: $method, ')
          ..write('body: $body, ')
          ..write('createdAt: $createdAt')
          ..write(')'))
        .toString();
  }
}

abstract class _$AppDatabase extends GeneratedDatabase {
  _$AppDatabase(QueryExecutor e) : super(e);
  $AppDatabaseManager get managers => $AppDatabaseManager(this);
  late final $DriftTasksTable driftTasks = $DriftTasksTable(this);
  late final $DriftEventsTable driftEvents = $DriftEventsTable(this);
  late final $DriftOrganizationsTable driftOrganizations =
      $DriftOrganizationsTable(this);
  late final $DriftFriendsTable driftFriends = $DriftFriendsTable(this);
  late final $SyncQueueTable syncQueue = $SyncQueueTable(this);
  @override
  Iterable<TableInfo<Table, Object?>> get allTables =>
      allSchemaEntities.whereType<TableInfo<Table, Object?>>();
  @override
  List<DatabaseSchemaEntity> get allSchemaEntities => [
    driftTasks,
    driftEvents,
    driftOrganizations,
    driftFriends,
    syncQueue,
  ];
}

typedef $$DriftTasksTableCreateCompanionBuilder =
    DriftTasksCompanion Function({
      required String clientUuid,
      Value<int?> id,
      required String title,
      required String desc,
      required DateTime day,
      Value<int> rowid,
    });
typedef $$DriftTasksTableUpdateCompanionBuilder =
    DriftTasksCompanion Function({
      Value<String> clientUuid,
      Value<int?> id,
      Value<String> title,
      Value<String> desc,
      Value<DateTime> day,
      Value<int> rowid,
    });

class $$DriftTasksTableFilterComposer
    extends Composer<_$AppDatabase, $DriftTasksTable> {
  $$DriftTasksTableFilterComposer({
    required super.$db,
    required super.$table,
    super.joinBuilder,
    super.$addJoinBuilderToRootComposer,
    super.$removeJoinBuilderFromRootComposer,
  });
  ColumnFilters<String> get clientUuid => $composableBuilder(
    column: $table.clientUuid,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<int> get id => $composableBuilder(
    column: $table.id,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<String> get title => $composableBuilder(
    column: $table.title,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<String> get desc => $composableBuilder(
    column: $table.desc,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<DateTime> get day => $composableBuilder(
    column: $table.day,
    builder: (column) => ColumnFilters(column),
  );
}

class $$DriftTasksTableOrderingComposer
    extends Composer<_$AppDatabase, $DriftTasksTable> {
  $$DriftTasksTableOrderingComposer({
    required super.$db,
    required super.$table,
    super.joinBuilder,
    super.$addJoinBuilderToRootComposer,
    super.$removeJoinBuilderFromRootComposer,
  });
  ColumnOrderings<String> get clientUuid => $composableBuilder(
    column: $table.clientUuid,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<int> get id => $composableBuilder(
    column: $table.id,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get title => $composableBuilder(
    column: $table.title,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get desc => $composableBuilder(
    column: $table.desc,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<DateTime> get day => $composableBuilder(
    column: $table.day,
    builder: (column) => ColumnOrderings(column),
  );
}

class $$DriftTasksTableAnnotationComposer
    extends Composer<_$AppDatabase, $DriftTasksTable> {
  $$DriftTasksTableAnnotationComposer({
    required super.$db,
    required super.$table,
    super.joinBuilder,
    super.$addJoinBuilderToRootComposer,
    super.$removeJoinBuilderFromRootComposer,
  });
  GeneratedColumn<String> get clientUuid => $composableBuilder(
    column: $table.clientUuid,
    builder: (column) => column,
  );

  GeneratedColumn<int> get id =>
      $composableBuilder(column: $table.id, builder: (column) => column);

  GeneratedColumn<String> get title =>
      $composableBuilder(column: $table.title, builder: (column) => column);

  GeneratedColumn<String> get desc =>
      $composableBuilder(column: $table.desc, builder: (column) => column);

  GeneratedColumn<DateTime> get day =>
      $composableBuilder(column: $table.day, builder: (column) => column);
}

class $$DriftTasksTableTableManager
    extends
        RootTableManager<
          _$AppDatabase,
          $DriftTasksTable,
          DriftTask,
          $$DriftTasksTableFilterComposer,
          $$DriftTasksTableOrderingComposer,
          $$DriftTasksTableAnnotationComposer,
          $$DriftTasksTableCreateCompanionBuilder,
          $$DriftTasksTableUpdateCompanionBuilder,
          (
            DriftTask,
            BaseReferences<_$AppDatabase, $DriftTasksTable, DriftTask>,
          ),
          DriftTask,
          PrefetchHooks Function()
        > {
  $$DriftTasksTableTableManager(_$AppDatabase db, $DriftTasksTable table)
    : super(
        TableManagerState(
          db: db,
          table: table,
          createFilteringComposer: () =>
              $$DriftTasksTableFilterComposer($db: db, $table: table),
          createOrderingComposer: () =>
              $$DriftTasksTableOrderingComposer($db: db, $table: table),
          createComputedFieldComposer: () =>
              $$DriftTasksTableAnnotationComposer($db: db, $table: table),
          updateCompanionCallback:
              ({
                Value<String> clientUuid = const Value.absent(),
                Value<int?> id = const Value.absent(),
                Value<String> title = const Value.absent(),
                Value<String> desc = const Value.absent(),
                Value<DateTime> day = const Value.absent(),
                Value<int> rowid = const Value.absent(),
              }) => DriftTasksCompanion(
                clientUuid: clientUuid,
                id: id,
                title: title,
                desc: desc,
                day: day,
                rowid: rowid,
              ),
          createCompanionCallback:
              ({
                required String clientUuid,
                Value<int?> id = const Value.absent(),
                required String title,
                required String desc,
                required DateTime day,
                Value<int> rowid = const Value.absent(),
              }) => DriftTasksCompanion.insert(
                clientUuid: clientUuid,
                id: id,
                title: title,
                desc: desc,
                day: day,
                rowid: rowid,
              ),
          withReferenceMapper: (p0) => p0
              .map((e) => (e.readTable(table), BaseReferences(db, table, e)))
              .toList(),
          prefetchHooksCallback: null,
        ),
      );
}

typedef $$DriftTasksTableProcessedTableManager =
    ProcessedTableManager<
      _$AppDatabase,
      $DriftTasksTable,
      DriftTask,
      $$DriftTasksTableFilterComposer,
      $$DriftTasksTableOrderingComposer,
      $$DriftTasksTableAnnotationComposer,
      $$DriftTasksTableCreateCompanionBuilder,
      $$DriftTasksTableUpdateCompanionBuilder,
      (DriftTask, BaseReferences<_$AppDatabase, $DriftTasksTable, DriftTask>),
      DriftTask,
      PrefetchHooks Function()
    >;
typedef $$DriftEventsTableCreateCompanionBuilder =
    DriftEventsCompanion Function({
      required String clientUuid,
      Value<int?> id,
      required DateTime start,
      required int duration,
      required String title,
      required String desc,
      required int userId,
      Value<int> rowid,
    });
typedef $$DriftEventsTableUpdateCompanionBuilder =
    DriftEventsCompanion Function({
      Value<String> clientUuid,
      Value<int?> id,
      Value<DateTime> start,
      Value<int> duration,
      Value<String> title,
      Value<String> desc,
      Value<int> userId,
      Value<int> rowid,
    });

class $$DriftEventsTableFilterComposer
    extends Composer<_$AppDatabase, $DriftEventsTable> {
  $$DriftEventsTableFilterComposer({
    required super.$db,
    required super.$table,
    super.joinBuilder,
    super.$addJoinBuilderToRootComposer,
    super.$removeJoinBuilderFromRootComposer,
  });
  ColumnFilters<String> get clientUuid => $composableBuilder(
    column: $table.clientUuid,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<int> get id => $composableBuilder(
    column: $table.id,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<DateTime> get start => $composableBuilder(
    column: $table.start,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<int> get duration => $composableBuilder(
    column: $table.duration,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<String> get title => $composableBuilder(
    column: $table.title,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<String> get desc => $composableBuilder(
    column: $table.desc,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<int> get userId => $composableBuilder(
    column: $table.userId,
    builder: (column) => ColumnFilters(column),
  );
}

class $$DriftEventsTableOrderingComposer
    extends Composer<_$AppDatabase, $DriftEventsTable> {
  $$DriftEventsTableOrderingComposer({
    required super.$db,
    required super.$table,
    super.joinBuilder,
    super.$addJoinBuilderToRootComposer,
    super.$removeJoinBuilderFromRootComposer,
  });
  ColumnOrderings<String> get clientUuid => $composableBuilder(
    column: $table.clientUuid,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<int> get id => $composableBuilder(
    column: $table.id,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<DateTime> get start => $composableBuilder(
    column: $table.start,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<int> get duration => $composableBuilder(
    column: $table.duration,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get title => $composableBuilder(
    column: $table.title,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get desc => $composableBuilder(
    column: $table.desc,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<int> get userId => $composableBuilder(
    column: $table.userId,
    builder: (column) => ColumnOrderings(column),
  );
}

class $$DriftEventsTableAnnotationComposer
    extends Composer<_$AppDatabase, $DriftEventsTable> {
  $$DriftEventsTableAnnotationComposer({
    required super.$db,
    required super.$table,
    super.joinBuilder,
    super.$addJoinBuilderToRootComposer,
    super.$removeJoinBuilderFromRootComposer,
  });
  GeneratedColumn<String> get clientUuid => $composableBuilder(
    column: $table.clientUuid,
    builder: (column) => column,
  );

  GeneratedColumn<int> get id =>
      $composableBuilder(column: $table.id, builder: (column) => column);

  GeneratedColumn<DateTime> get start =>
      $composableBuilder(column: $table.start, builder: (column) => column);

  GeneratedColumn<int> get duration =>
      $composableBuilder(column: $table.duration, builder: (column) => column);

  GeneratedColumn<String> get title =>
      $composableBuilder(column: $table.title, builder: (column) => column);

  GeneratedColumn<String> get desc =>
      $composableBuilder(column: $table.desc, builder: (column) => column);

  GeneratedColumn<int> get userId =>
      $composableBuilder(column: $table.userId, builder: (column) => column);
}

class $$DriftEventsTableTableManager
    extends
        RootTableManager<
          _$AppDatabase,
          $DriftEventsTable,
          DriftEvent,
          $$DriftEventsTableFilterComposer,
          $$DriftEventsTableOrderingComposer,
          $$DriftEventsTableAnnotationComposer,
          $$DriftEventsTableCreateCompanionBuilder,
          $$DriftEventsTableUpdateCompanionBuilder,
          (
            DriftEvent,
            BaseReferences<_$AppDatabase, $DriftEventsTable, DriftEvent>,
          ),
          DriftEvent,
          PrefetchHooks Function()
        > {
  $$DriftEventsTableTableManager(_$AppDatabase db, $DriftEventsTable table)
    : super(
        TableManagerState(
          db: db,
          table: table,
          createFilteringComposer: () =>
              $$DriftEventsTableFilterComposer($db: db, $table: table),
          createOrderingComposer: () =>
              $$DriftEventsTableOrderingComposer($db: db, $table: table),
          createComputedFieldComposer: () =>
              $$DriftEventsTableAnnotationComposer($db: db, $table: table),
          updateCompanionCallback:
              ({
                Value<String> clientUuid = const Value.absent(),
                Value<int?> id = const Value.absent(),
                Value<DateTime> start = const Value.absent(),
                Value<int> duration = const Value.absent(),
                Value<String> title = const Value.absent(),
                Value<String> desc = const Value.absent(),
                Value<int> userId = const Value.absent(),
                Value<int> rowid = const Value.absent(),
              }) => DriftEventsCompanion(
                clientUuid: clientUuid,
                id: id,
                start: start,
                duration: duration,
                title: title,
                desc: desc,
                userId: userId,
                rowid: rowid,
              ),
          createCompanionCallback:
              ({
                required String clientUuid,
                Value<int?> id = const Value.absent(),
                required DateTime start,
                required int duration,
                required String title,
                required String desc,
                required int userId,
                Value<int> rowid = const Value.absent(),
              }) => DriftEventsCompanion.insert(
                clientUuid: clientUuid,
                id: id,
                start: start,
                duration: duration,
                title: title,
                desc: desc,
                userId: userId,
                rowid: rowid,
              ),
          withReferenceMapper: (p0) => p0
              .map((e) => (e.readTable(table), BaseReferences(db, table, e)))
              .toList(),
          prefetchHooksCallback: null,
        ),
      );
}

typedef $$DriftEventsTableProcessedTableManager =
    ProcessedTableManager<
      _$AppDatabase,
      $DriftEventsTable,
      DriftEvent,
      $$DriftEventsTableFilterComposer,
      $$DriftEventsTableOrderingComposer,
      $$DriftEventsTableAnnotationComposer,
      $$DriftEventsTableCreateCompanionBuilder,
      $$DriftEventsTableUpdateCompanionBuilder,
      (
        DriftEvent,
        BaseReferences<_$AppDatabase, $DriftEventsTable, DriftEvent>,
      ),
      DriftEvent,
      PrefetchHooks Function()
    >;
typedef $$DriftOrganizationsTableCreateCompanionBuilder =
    DriftOrganizationsCompanion Function({
      Value<int> id,
      required int userId,
      required bool ifJoined,
      required String role,
      required String desc,
      required String title,
      required List<dynamic> rooms,
      required List<dynamic> events,
      required List<dynamic> tasks,
    });
typedef $$DriftOrganizationsTableUpdateCompanionBuilder =
    DriftOrganizationsCompanion Function({
      Value<int> id,
      Value<int> userId,
      Value<bool> ifJoined,
      Value<String> role,
      Value<String> desc,
      Value<String> title,
      Value<List<dynamic>> rooms,
      Value<List<dynamic>> events,
      Value<List<dynamic>> tasks,
    });

class $$DriftOrganizationsTableFilterComposer
    extends Composer<_$AppDatabase, $DriftOrganizationsTable> {
  $$DriftOrganizationsTableFilterComposer({
    required super.$db,
    required super.$table,
    super.joinBuilder,
    super.$addJoinBuilderToRootComposer,
    super.$removeJoinBuilderFromRootComposer,
  });
  ColumnFilters<int> get id => $composableBuilder(
    column: $table.id,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<int> get userId => $composableBuilder(
    column: $table.userId,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<bool> get ifJoined => $composableBuilder(
    column: $table.ifJoined,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<String> get role => $composableBuilder(
    column: $table.role,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<String> get desc => $composableBuilder(
    column: $table.desc,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<String> get title => $composableBuilder(
    column: $table.title,
    builder: (column) => ColumnFilters(column),
  );

  ColumnWithTypeConverterFilters<List<dynamic>, List<dynamic>, String>
  get rooms => $composableBuilder(
    column: $table.rooms,
    builder: (column) => ColumnWithTypeConverterFilters(column),
  );

  ColumnWithTypeConverterFilters<List<dynamic>, List<dynamic>, String>
  get events => $composableBuilder(
    column: $table.events,
    builder: (column) => ColumnWithTypeConverterFilters(column),
  );

  ColumnWithTypeConverterFilters<List<dynamic>, List<dynamic>, String>
  get tasks => $composableBuilder(
    column: $table.tasks,
    builder: (column) => ColumnWithTypeConverterFilters(column),
  );
}

class $$DriftOrganizationsTableOrderingComposer
    extends Composer<_$AppDatabase, $DriftOrganizationsTable> {
  $$DriftOrganizationsTableOrderingComposer({
    required super.$db,
    required super.$table,
    super.joinBuilder,
    super.$addJoinBuilderToRootComposer,
    super.$removeJoinBuilderFromRootComposer,
  });
  ColumnOrderings<int> get id => $composableBuilder(
    column: $table.id,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<int> get userId => $composableBuilder(
    column: $table.userId,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<bool> get ifJoined => $composableBuilder(
    column: $table.ifJoined,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get role => $composableBuilder(
    column: $table.role,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get desc => $composableBuilder(
    column: $table.desc,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get title => $composableBuilder(
    column: $table.title,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get rooms => $composableBuilder(
    column: $table.rooms,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get events => $composableBuilder(
    column: $table.events,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get tasks => $composableBuilder(
    column: $table.tasks,
    builder: (column) => ColumnOrderings(column),
  );
}

class $$DriftOrganizationsTableAnnotationComposer
    extends Composer<_$AppDatabase, $DriftOrganizationsTable> {
  $$DriftOrganizationsTableAnnotationComposer({
    required super.$db,
    required super.$table,
    super.joinBuilder,
    super.$addJoinBuilderToRootComposer,
    super.$removeJoinBuilderFromRootComposer,
  });
  GeneratedColumn<int> get id =>
      $composableBuilder(column: $table.id, builder: (column) => column);

  GeneratedColumn<int> get userId =>
      $composableBuilder(column: $table.userId, builder: (column) => column);

  GeneratedColumn<bool> get ifJoined =>
      $composableBuilder(column: $table.ifJoined, builder: (column) => column);

  GeneratedColumn<String> get role =>
      $composableBuilder(column: $table.role, builder: (column) => column);

  GeneratedColumn<String> get desc =>
      $composableBuilder(column: $table.desc, builder: (column) => column);

  GeneratedColumn<String> get title =>
      $composableBuilder(column: $table.title, builder: (column) => column);

  GeneratedColumnWithTypeConverter<List<dynamic>, String> get rooms =>
      $composableBuilder(column: $table.rooms, builder: (column) => column);

  GeneratedColumnWithTypeConverter<List<dynamic>, String> get events =>
      $composableBuilder(column: $table.events, builder: (column) => column);

  GeneratedColumnWithTypeConverter<List<dynamic>, String> get tasks =>
      $composableBuilder(column: $table.tasks, builder: (column) => column);
}

class $$DriftOrganizationsTableTableManager
    extends
        RootTableManager<
          _$AppDatabase,
          $DriftOrganizationsTable,
          DriftOrganization,
          $$DriftOrganizationsTableFilterComposer,
          $$DriftOrganizationsTableOrderingComposer,
          $$DriftOrganizationsTableAnnotationComposer,
          $$DriftOrganizationsTableCreateCompanionBuilder,
          $$DriftOrganizationsTableUpdateCompanionBuilder,
          (
            DriftOrganization,
            BaseReferences<
              _$AppDatabase,
              $DriftOrganizationsTable,
              DriftOrganization
            >,
          ),
          DriftOrganization,
          PrefetchHooks Function()
        > {
  $$DriftOrganizationsTableTableManager(
    _$AppDatabase db,
    $DriftOrganizationsTable table,
  ) : super(
        TableManagerState(
          db: db,
          table: table,
          createFilteringComposer: () =>
              $$DriftOrganizationsTableFilterComposer($db: db, $table: table),
          createOrderingComposer: () =>
              $$DriftOrganizationsTableOrderingComposer($db: db, $table: table),
          createComputedFieldComposer: () =>
              $$DriftOrganizationsTableAnnotationComposer(
                $db: db,
                $table: table,
              ),
          updateCompanionCallback:
              ({
                Value<int> id = const Value.absent(),
                Value<int> userId = const Value.absent(),
                Value<bool> ifJoined = const Value.absent(),
                Value<String> role = const Value.absent(),
                Value<String> desc = const Value.absent(),
                Value<String> title = const Value.absent(),
                Value<List<dynamic>> rooms = const Value.absent(),
                Value<List<dynamic>> events = const Value.absent(),
                Value<List<dynamic>> tasks = const Value.absent(),
              }) => DriftOrganizationsCompanion(
                id: id,
                userId: userId,
                ifJoined: ifJoined,
                role: role,
                desc: desc,
                title: title,
                rooms: rooms,
                events: events,
                tasks: tasks,
              ),
          createCompanionCallback:
              ({
                Value<int> id = const Value.absent(),
                required int userId,
                required bool ifJoined,
                required String role,
                required String desc,
                required String title,
                required List<dynamic> rooms,
                required List<dynamic> events,
                required List<dynamic> tasks,
              }) => DriftOrganizationsCompanion.insert(
                id: id,
                userId: userId,
                ifJoined: ifJoined,
                role: role,
                desc: desc,
                title: title,
                rooms: rooms,
                events: events,
                tasks: tasks,
              ),
          withReferenceMapper: (p0) => p0
              .map((e) => (e.readTable(table), BaseReferences(db, table, e)))
              .toList(),
          prefetchHooksCallback: null,
        ),
      );
}

typedef $$DriftOrganizationsTableProcessedTableManager =
    ProcessedTableManager<
      _$AppDatabase,
      $DriftOrganizationsTable,
      DriftOrganization,
      $$DriftOrganizationsTableFilterComposer,
      $$DriftOrganizationsTableOrderingComposer,
      $$DriftOrganizationsTableAnnotationComposer,
      $$DriftOrganizationsTableCreateCompanionBuilder,
      $$DriftOrganizationsTableUpdateCompanionBuilder,
      (
        DriftOrganization,
        BaseReferences<
          _$AppDatabase,
          $DriftOrganizationsTable,
          DriftOrganization
        >,
      ),
      DriftOrganization,
      PrefetchHooks Function()
    >;
typedef $$DriftFriendsTableCreateCompanionBuilder =
    DriftFriendsCompanion Function({
      required String friendUsername,
      required List<dynamic> msgs,
      Value<int> rowid,
    });
typedef $$DriftFriendsTableUpdateCompanionBuilder =
    DriftFriendsCompanion Function({
      Value<String> friendUsername,
      Value<List<dynamic>> msgs,
      Value<int> rowid,
    });

class $$DriftFriendsTableFilterComposer
    extends Composer<_$AppDatabase, $DriftFriendsTable> {
  $$DriftFriendsTableFilterComposer({
    required super.$db,
    required super.$table,
    super.joinBuilder,
    super.$addJoinBuilderToRootComposer,
    super.$removeJoinBuilderFromRootComposer,
  });
  ColumnFilters<String> get friendUsername => $composableBuilder(
    column: $table.friendUsername,
    builder: (column) => ColumnFilters(column),
  );

  ColumnWithTypeConverterFilters<List<dynamic>, List<dynamic>, String>
  get msgs => $composableBuilder(
    column: $table.msgs,
    builder: (column) => ColumnWithTypeConverterFilters(column),
  );
}

class $$DriftFriendsTableOrderingComposer
    extends Composer<_$AppDatabase, $DriftFriendsTable> {
  $$DriftFriendsTableOrderingComposer({
    required super.$db,
    required super.$table,
    super.joinBuilder,
    super.$addJoinBuilderToRootComposer,
    super.$removeJoinBuilderFromRootComposer,
  });
  ColumnOrderings<String> get friendUsername => $composableBuilder(
    column: $table.friendUsername,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get msgs => $composableBuilder(
    column: $table.msgs,
    builder: (column) => ColumnOrderings(column),
  );
}

class $$DriftFriendsTableAnnotationComposer
    extends Composer<_$AppDatabase, $DriftFriendsTable> {
  $$DriftFriendsTableAnnotationComposer({
    required super.$db,
    required super.$table,
    super.joinBuilder,
    super.$addJoinBuilderToRootComposer,
    super.$removeJoinBuilderFromRootComposer,
  });
  GeneratedColumn<String> get friendUsername => $composableBuilder(
    column: $table.friendUsername,
    builder: (column) => column,
  );

  GeneratedColumnWithTypeConverter<List<dynamic>, String> get msgs =>
      $composableBuilder(column: $table.msgs, builder: (column) => column);
}

class $$DriftFriendsTableTableManager
    extends
        RootTableManager<
          _$AppDatabase,
          $DriftFriendsTable,
          DriftFriend,
          $$DriftFriendsTableFilterComposer,
          $$DriftFriendsTableOrderingComposer,
          $$DriftFriendsTableAnnotationComposer,
          $$DriftFriendsTableCreateCompanionBuilder,
          $$DriftFriendsTableUpdateCompanionBuilder,
          (
            DriftFriend,
            BaseReferences<_$AppDatabase, $DriftFriendsTable, DriftFriend>,
          ),
          DriftFriend,
          PrefetchHooks Function()
        > {
  $$DriftFriendsTableTableManager(_$AppDatabase db, $DriftFriendsTable table)
    : super(
        TableManagerState(
          db: db,
          table: table,
          createFilteringComposer: () =>
              $$DriftFriendsTableFilterComposer($db: db, $table: table),
          createOrderingComposer: () =>
              $$DriftFriendsTableOrderingComposer($db: db, $table: table),
          createComputedFieldComposer: () =>
              $$DriftFriendsTableAnnotationComposer($db: db, $table: table),
          updateCompanionCallback:
              ({
                Value<String> friendUsername = const Value.absent(),
                Value<List<dynamic>> msgs = const Value.absent(),
                Value<int> rowid = const Value.absent(),
              }) => DriftFriendsCompanion(
                friendUsername: friendUsername,
                msgs: msgs,
                rowid: rowid,
              ),
          createCompanionCallback:
              ({
                required String friendUsername,
                required List<dynamic> msgs,
                Value<int> rowid = const Value.absent(),
              }) => DriftFriendsCompanion.insert(
                friendUsername: friendUsername,
                msgs: msgs,
                rowid: rowid,
              ),
          withReferenceMapper: (p0) => p0
              .map((e) => (e.readTable(table), BaseReferences(db, table, e)))
              .toList(),
          prefetchHooksCallback: null,
        ),
      );
}

typedef $$DriftFriendsTableProcessedTableManager =
    ProcessedTableManager<
      _$AppDatabase,
      $DriftFriendsTable,
      DriftFriend,
      $$DriftFriendsTableFilterComposer,
      $$DriftFriendsTableOrderingComposer,
      $$DriftFriendsTableAnnotationComposer,
      $$DriftFriendsTableCreateCompanionBuilder,
      $$DriftFriendsTableUpdateCompanionBuilder,
      (
        DriftFriend,
        BaseReferences<_$AppDatabase, $DriftFriendsTable, DriftFriend>,
      ),
      DriftFriend,
      PrefetchHooks Function()
    >;
typedef $$SyncQueueTableCreateCompanionBuilder =
    SyncQueueCompanion Function({
      Value<int> id,
      required String endpoint,
      required String method,
      required String body,
      required DateTime createdAt,
    });
typedef $$SyncQueueTableUpdateCompanionBuilder =
    SyncQueueCompanion Function({
      Value<int> id,
      Value<String> endpoint,
      Value<String> method,
      Value<String> body,
      Value<DateTime> createdAt,
    });

class $$SyncQueueTableFilterComposer
    extends Composer<_$AppDatabase, $SyncQueueTable> {
  $$SyncQueueTableFilterComposer({
    required super.$db,
    required super.$table,
    super.joinBuilder,
    super.$addJoinBuilderToRootComposer,
    super.$removeJoinBuilderFromRootComposer,
  });
  ColumnFilters<int> get id => $composableBuilder(
    column: $table.id,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<String> get endpoint => $composableBuilder(
    column: $table.endpoint,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<String> get method => $composableBuilder(
    column: $table.method,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<String> get body => $composableBuilder(
    column: $table.body,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<DateTime> get createdAt => $composableBuilder(
    column: $table.createdAt,
    builder: (column) => ColumnFilters(column),
  );
}

class $$SyncQueueTableOrderingComposer
    extends Composer<_$AppDatabase, $SyncQueueTable> {
  $$SyncQueueTableOrderingComposer({
    required super.$db,
    required super.$table,
    super.joinBuilder,
    super.$addJoinBuilderToRootComposer,
    super.$removeJoinBuilderFromRootComposer,
  });
  ColumnOrderings<int> get id => $composableBuilder(
    column: $table.id,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get endpoint => $composableBuilder(
    column: $table.endpoint,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get method => $composableBuilder(
    column: $table.method,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get body => $composableBuilder(
    column: $table.body,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<DateTime> get createdAt => $composableBuilder(
    column: $table.createdAt,
    builder: (column) => ColumnOrderings(column),
  );
}

class $$SyncQueueTableAnnotationComposer
    extends Composer<_$AppDatabase, $SyncQueueTable> {
  $$SyncQueueTableAnnotationComposer({
    required super.$db,
    required super.$table,
    super.joinBuilder,
    super.$addJoinBuilderToRootComposer,
    super.$removeJoinBuilderFromRootComposer,
  });
  GeneratedColumn<int> get id =>
      $composableBuilder(column: $table.id, builder: (column) => column);

  GeneratedColumn<String> get endpoint =>
      $composableBuilder(column: $table.endpoint, builder: (column) => column);

  GeneratedColumn<String> get method =>
      $composableBuilder(column: $table.method, builder: (column) => column);

  GeneratedColumn<String> get body =>
      $composableBuilder(column: $table.body, builder: (column) => column);

  GeneratedColumn<DateTime> get createdAt =>
      $composableBuilder(column: $table.createdAt, builder: (column) => column);
}

class $$SyncQueueTableTableManager
    extends
        RootTableManager<
          _$AppDatabase,
          $SyncQueueTable,
          SyncQueueData,
          $$SyncQueueTableFilterComposer,
          $$SyncQueueTableOrderingComposer,
          $$SyncQueueTableAnnotationComposer,
          $$SyncQueueTableCreateCompanionBuilder,
          $$SyncQueueTableUpdateCompanionBuilder,
          (
            SyncQueueData,
            BaseReferences<_$AppDatabase, $SyncQueueTable, SyncQueueData>,
          ),
          SyncQueueData,
          PrefetchHooks Function()
        > {
  $$SyncQueueTableTableManager(_$AppDatabase db, $SyncQueueTable table)
    : super(
        TableManagerState(
          db: db,
          table: table,
          createFilteringComposer: () =>
              $$SyncQueueTableFilterComposer($db: db, $table: table),
          createOrderingComposer: () =>
              $$SyncQueueTableOrderingComposer($db: db, $table: table),
          createComputedFieldComposer: () =>
              $$SyncQueueTableAnnotationComposer($db: db, $table: table),
          updateCompanionCallback:
              ({
                Value<int> id = const Value.absent(),
                Value<String> endpoint = const Value.absent(),
                Value<String> method = const Value.absent(),
                Value<String> body = const Value.absent(),
                Value<DateTime> createdAt = const Value.absent(),
              }) => SyncQueueCompanion(
                id: id,
                endpoint: endpoint,
                method: method,
                body: body,
                createdAt: createdAt,
              ),
          createCompanionCallback:
              ({
                Value<int> id = const Value.absent(),
                required String endpoint,
                required String method,
                required String body,
                required DateTime createdAt,
              }) => SyncQueueCompanion.insert(
                id: id,
                endpoint: endpoint,
                method: method,
                body: body,
                createdAt: createdAt,
              ),
          withReferenceMapper: (p0) => p0
              .map((e) => (e.readTable(table), BaseReferences(db, table, e)))
              .toList(),
          prefetchHooksCallback: null,
        ),
      );
}

typedef $$SyncQueueTableProcessedTableManager =
    ProcessedTableManager<
      _$AppDatabase,
      $SyncQueueTable,
      SyncQueueData,
      $$SyncQueueTableFilterComposer,
      $$SyncQueueTableOrderingComposer,
      $$SyncQueueTableAnnotationComposer,
      $$SyncQueueTableCreateCompanionBuilder,
      $$SyncQueueTableUpdateCompanionBuilder,
      (
        SyncQueueData,
        BaseReferences<_$AppDatabase, $SyncQueueTable, SyncQueueData>,
      ),
      SyncQueueData,
      PrefetchHooks Function()
    >;

class $AppDatabaseManager {
  final _$AppDatabase _db;
  $AppDatabaseManager(this._db);
  $$DriftTasksTableTableManager get driftTasks =>
      $$DriftTasksTableTableManager(_db, _db.driftTasks);
  $$DriftEventsTableTableManager get driftEvents =>
      $$DriftEventsTableTableManager(_db, _db.driftEvents);
  $$DriftOrganizationsTableTableManager get driftOrganizations =>
      $$DriftOrganizationsTableTableManager(_db, _db.driftOrganizations);
  $$DriftFriendsTableTableManager get driftFriends =>
      $$DriftFriendsTableTableManager(_db, _db.driftFriends);
  $$SyncQueueTableTableManager get syncQueue =>
      $$SyncQueueTableTableManager(_db, _db.syncQueue);
}
