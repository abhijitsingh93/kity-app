// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'app_database.dart';

// ignore_for_file: type=lint
class $KittiesTable extends Kitties with TableInfo<$KittiesTable, Kitty> {
  @override
  final GeneratedDatabase attachedDatabase;
  final String? _alias;
  $KittiesTable(this.attachedDatabase, [this._alias]);
  static const VerificationMeta _idMeta = const VerificationMeta('id');
  @override
  late final GeneratedColumn<String> id = GeneratedColumn<String>(
    'id',
    aliasedName,
    false,
    type: DriftSqlType.string,
    requiredDuringInsert: true,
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
  static const VerificationMeta _modeMeta = const VerificationMeta('mode');
  @override
  late final GeneratedColumn<String> mode = GeneratedColumn<String>(
    'mode',
    aliasedName,
    false,
    type: DriftSqlType.string,
    requiredDuringInsert: true,
  );
  static const VerificationMeta _installmentPaiseMeta = const VerificationMeta(
    'installmentPaise',
  );
  @override
  late final GeneratedColumn<int> installmentPaise = GeneratedColumn<int>(
    'installment_paise',
    aliasedName,
    false,
    type: DriftSqlType.int,
    requiredDuringInsert: true,
  );
  static const VerificationMeta _cycleCountMeta = const VerificationMeta(
    'cycleCount',
  );
  @override
  late final GeneratedColumn<int> cycleCount = GeneratedColumn<int>(
    'cycle_count',
    aliasedName,
    false,
    type: DriftSqlType.int,
    requiredDuringInsert: true,
  );
  static const VerificationMeta _frequencyMeta = const VerificationMeta(
    'frequency',
  );
  @override
  late final GeneratedColumn<String> frequency = GeneratedColumn<String>(
    'frequency',
    aliasedName,
    false,
    type: DriftSqlType.string,
    requiredDuringInsert: true,
  );
  static const VerificationMeta _firstDueAtMeta = const VerificationMeta(
    'firstDueAt',
  );
  @override
  late final GeneratedColumn<int> firstDueAt = GeneratedColumn<int>(
    'first_due_at',
    aliasedName,
    false,
    type: DriftSqlType.int,
    requiredDuringInsert: true,
  );
  static const VerificationMeta _commissionBasisPointsMeta =
      const VerificationMeta('commissionBasisPoints');
  @override
  late final GeneratedColumn<int> commissionBasisPoints = GeneratedColumn<int>(
    'commission_basis_points',
    aliasedName,
    true,
    type: DriftSqlType.int,
    requiredDuringInsert: false,
  );
  static const VerificationMeta _dividendBasisMeta = const VerificationMeta(
    'dividendBasis',
  );
  @override
  late final GeneratedColumn<String> dividendBasis = GeneratedColumn<String>(
    'dividend_basis',
    aliasedName,
    true,
    type: DriftSqlType.string,
    requiredDuringInsert: false,
  );
  static const VerificationMeta _dividendDispositionMeta =
      const VerificationMeta('dividendDisposition');
  @override
  late final GeneratedColumn<String> dividendDisposition =
      GeneratedColumn<String>(
        'dividend_disposition',
        aliasedName,
        true,
        type: DriftSqlType.string,
        requiredDuringInsert: false,
      );
  static const VerificationMeta _retailBonusKindMeta = const VerificationMeta(
    'retailBonusKind',
  );
  @override
  late final GeneratedColumn<String> retailBonusKind = GeneratedColumn<String>(
    'retail_bonus_kind',
    aliasedName,
    true,
    type: DriftSqlType.string,
    requiredDuringInsert: false,
  );
  static const VerificationMeta _retailBonusValueMeta = const VerificationMeta(
    'retailBonusValue',
  );
  @override
  late final GeneratedColumn<int> retailBonusValue = GeneratedColumn<int>(
    'retail_bonus_value',
    aliasedName,
    true,
    type: DriftSqlType.int,
    requiredDuringInsert: false,
  );
  static const VerificationMeta _redemptionModeMeta = const VerificationMeta(
    'redemptionMode',
  );
  @override
  late final GeneratedColumn<String> redemptionMode = GeneratedColumn<String>(
    'redemption_mode',
    aliasedName,
    true,
    type: DriftSqlType.string,
    requiredDuringInsert: false,
  );
  static const VerificationMeta _graceDaysMeta = const VerificationMeta(
    'graceDays',
  );
  @override
  late final GeneratedColumn<int> graceDays = GeneratedColumn<int>(
    'grace_days',
    aliasedName,
    false,
    type: DriftSqlType.int,
    requiredDuringInsert: false,
    defaultValue: const Constant(0),
  );
  static const VerificationMeta _lateFeeKindMeta = const VerificationMeta(
    'lateFeeKind',
  );
  @override
  late final GeneratedColumn<String> lateFeeKind = GeneratedColumn<String>(
    'late_fee_kind',
    aliasedName,
    true,
    type: DriftSqlType.string,
    requiredDuringInsert: false,
  );
  static const VerificationMeta _lateFeePaiseMeta = const VerificationMeta(
    'lateFeePaise',
  );
  @override
  late final GeneratedColumn<int> lateFeePaise = GeneratedColumn<int>(
    'late_fee_paise',
    aliasedName,
    true,
    type: DriftSqlType.int,
    requiredDuringInsert: false,
  );
  static const VerificationMeta _lateFeeBasisPointsMeta =
      const VerificationMeta('lateFeeBasisPoints');
  @override
  late final GeneratedColumn<int> lateFeeBasisPoints = GeneratedColumn<int>(
    'late_fee_basis_points',
    aliasedName,
    true,
    type: DriftSqlType.int,
    requiredDuringInsert: false,
  );
  static const VerificationMeta _statusMeta = const VerificationMeta('status');
  @override
  late final GeneratedColumn<String> status = GeneratedColumn<String>(
    'status',
    aliasedName,
    false,
    type: DriftSqlType.string,
    requiredDuringInsert: false,
    defaultValue: const Constant('active'),
  );
  static const VerificationMeta _redeemedAtMeta = const VerificationMeta(
    'redeemedAt',
  );
  @override
  late final GeneratedColumn<int> redeemedAt = GeneratedColumn<int>(
    'redeemed_at',
    aliasedName,
    true,
    type: DriftSqlType.int,
    requiredDuringInsert: false,
  );
  static const VerificationMeta _createdAtMeta = const VerificationMeta(
    'createdAt',
  );
  @override
  late final GeneratedColumn<int> createdAt = GeneratedColumn<int>(
    'created_at',
    aliasedName,
    false,
    type: DriftSqlType.int,
    requiredDuringInsert: true,
  );
  @override
  List<GeneratedColumn> get $columns => [
    id,
    name,
    mode,
    installmentPaise,
    cycleCount,
    frequency,
    firstDueAt,
    commissionBasisPoints,
    dividendBasis,
    dividendDisposition,
    retailBonusKind,
    retailBonusValue,
    redemptionMode,
    graceDays,
    lateFeeKind,
    lateFeePaise,
    lateFeeBasisPoints,
    status,
    redeemedAt,
    createdAt,
  ];
  @override
  String get aliasedName => _alias ?? actualTableName;
  @override
  String get actualTableName => $name;
  static const String $name = 'kitties';
  @override
  VerificationContext validateIntegrity(
    Insertable<Kitty> instance, {
    bool isInserting = false,
  }) {
    final context = VerificationContext();
    final data = instance.toColumns(true);
    if (data.containsKey('id')) {
      context.handle(_idMeta, id.isAcceptableOrUnknown(data['id']!, _idMeta));
    } else if (isInserting) {
      context.missing(_idMeta);
    }
    if (data.containsKey('name')) {
      context.handle(
        _nameMeta,
        name.isAcceptableOrUnknown(data['name']!, _nameMeta),
      );
    } else if (isInserting) {
      context.missing(_nameMeta);
    }
    if (data.containsKey('mode')) {
      context.handle(
        _modeMeta,
        mode.isAcceptableOrUnknown(data['mode']!, _modeMeta),
      );
    } else if (isInserting) {
      context.missing(_modeMeta);
    }
    if (data.containsKey('installment_paise')) {
      context.handle(
        _installmentPaiseMeta,
        installmentPaise.isAcceptableOrUnknown(
          data['installment_paise']!,
          _installmentPaiseMeta,
        ),
      );
    } else if (isInserting) {
      context.missing(_installmentPaiseMeta);
    }
    if (data.containsKey('cycle_count')) {
      context.handle(
        _cycleCountMeta,
        cycleCount.isAcceptableOrUnknown(data['cycle_count']!, _cycleCountMeta),
      );
    } else if (isInserting) {
      context.missing(_cycleCountMeta);
    }
    if (data.containsKey('frequency')) {
      context.handle(
        _frequencyMeta,
        frequency.isAcceptableOrUnknown(data['frequency']!, _frequencyMeta),
      );
    } else if (isInserting) {
      context.missing(_frequencyMeta);
    }
    if (data.containsKey('first_due_at')) {
      context.handle(
        _firstDueAtMeta,
        firstDueAt.isAcceptableOrUnknown(
          data['first_due_at']!,
          _firstDueAtMeta,
        ),
      );
    } else if (isInserting) {
      context.missing(_firstDueAtMeta);
    }
    if (data.containsKey('commission_basis_points')) {
      context.handle(
        _commissionBasisPointsMeta,
        commissionBasisPoints.isAcceptableOrUnknown(
          data['commission_basis_points']!,
          _commissionBasisPointsMeta,
        ),
      );
    }
    if (data.containsKey('dividend_basis')) {
      context.handle(
        _dividendBasisMeta,
        dividendBasis.isAcceptableOrUnknown(
          data['dividend_basis']!,
          _dividendBasisMeta,
        ),
      );
    }
    if (data.containsKey('dividend_disposition')) {
      context.handle(
        _dividendDispositionMeta,
        dividendDisposition.isAcceptableOrUnknown(
          data['dividend_disposition']!,
          _dividendDispositionMeta,
        ),
      );
    }
    if (data.containsKey('retail_bonus_kind')) {
      context.handle(
        _retailBonusKindMeta,
        retailBonusKind.isAcceptableOrUnknown(
          data['retail_bonus_kind']!,
          _retailBonusKindMeta,
        ),
      );
    }
    if (data.containsKey('retail_bonus_value')) {
      context.handle(
        _retailBonusValueMeta,
        retailBonusValue.isAcceptableOrUnknown(
          data['retail_bonus_value']!,
          _retailBonusValueMeta,
        ),
      );
    }
    if (data.containsKey('redemption_mode')) {
      context.handle(
        _redemptionModeMeta,
        redemptionMode.isAcceptableOrUnknown(
          data['redemption_mode']!,
          _redemptionModeMeta,
        ),
      );
    }
    if (data.containsKey('grace_days')) {
      context.handle(
        _graceDaysMeta,
        graceDays.isAcceptableOrUnknown(data['grace_days']!, _graceDaysMeta),
      );
    }
    if (data.containsKey('late_fee_kind')) {
      context.handle(
        _lateFeeKindMeta,
        lateFeeKind.isAcceptableOrUnknown(
          data['late_fee_kind']!,
          _lateFeeKindMeta,
        ),
      );
    }
    if (data.containsKey('late_fee_paise')) {
      context.handle(
        _lateFeePaiseMeta,
        lateFeePaise.isAcceptableOrUnknown(
          data['late_fee_paise']!,
          _lateFeePaiseMeta,
        ),
      );
    }
    if (data.containsKey('late_fee_basis_points')) {
      context.handle(
        _lateFeeBasisPointsMeta,
        lateFeeBasisPoints.isAcceptableOrUnknown(
          data['late_fee_basis_points']!,
          _lateFeeBasisPointsMeta,
        ),
      );
    }
    if (data.containsKey('status')) {
      context.handle(
        _statusMeta,
        status.isAcceptableOrUnknown(data['status']!, _statusMeta),
      );
    }
    if (data.containsKey('redeemed_at')) {
      context.handle(
        _redeemedAtMeta,
        redeemedAt.isAcceptableOrUnknown(data['redeemed_at']!, _redeemedAtMeta),
      );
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
  Kitty map(Map<String, dynamic> data, {String? tablePrefix}) {
    final effectivePrefix = tablePrefix != null ? '$tablePrefix.' : '';
    return Kitty(
      id: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}id'],
      )!,
      name: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}name'],
      )!,
      mode: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}mode'],
      )!,
      installmentPaise: attachedDatabase.typeMapping.read(
        DriftSqlType.int,
        data['${effectivePrefix}installment_paise'],
      )!,
      cycleCount: attachedDatabase.typeMapping.read(
        DriftSqlType.int,
        data['${effectivePrefix}cycle_count'],
      )!,
      frequency: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}frequency'],
      )!,
      firstDueAt: attachedDatabase.typeMapping.read(
        DriftSqlType.int,
        data['${effectivePrefix}first_due_at'],
      )!,
      commissionBasisPoints: attachedDatabase.typeMapping.read(
        DriftSqlType.int,
        data['${effectivePrefix}commission_basis_points'],
      ),
      dividendBasis: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}dividend_basis'],
      ),
      dividendDisposition: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}dividend_disposition'],
      ),
      retailBonusKind: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}retail_bonus_kind'],
      ),
      retailBonusValue: attachedDatabase.typeMapping.read(
        DriftSqlType.int,
        data['${effectivePrefix}retail_bonus_value'],
      ),
      redemptionMode: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}redemption_mode'],
      ),
      graceDays: attachedDatabase.typeMapping.read(
        DriftSqlType.int,
        data['${effectivePrefix}grace_days'],
      )!,
      lateFeeKind: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}late_fee_kind'],
      ),
      lateFeePaise: attachedDatabase.typeMapping.read(
        DriftSqlType.int,
        data['${effectivePrefix}late_fee_paise'],
      ),
      lateFeeBasisPoints: attachedDatabase.typeMapping.read(
        DriftSqlType.int,
        data['${effectivePrefix}late_fee_basis_points'],
      ),
      status: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}status'],
      )!,
      redeemedAt: attachedDatabase.typeMapping.read(
        DriftSqlType.int,
        data['${effectivePrefix}redeemed_at'],
      ),
      createdAt: attachedDatabase.typeMapping.read(
        DriftSqlType.int,
        data['${effectivePrefix}created_at'],
      )!,
    );
  }

  @override
  $KittiesTable createAlias(String alias) {
    return $KittiesTable(attachedDatabase, alias);
  }
}

class Kitty extends DataClass implements Insertable<Kitty> {
  final String id;
  final String name;
  final String mode;
  final int installmentPaise;
  final int cycleCount;
  final String frequency;
  final int firstDueAt;
  final int? commissionBasisPoints;
  final String? dividendBasis;
  final String? dividendDisposition;
  final String? retailBonusKind;
  final int? retailBonusValue;
  final String? redemptionMode;
  final int graceDays;
  final String? lateFeeKind;
  final int? lateFeePaise;
  final int? lateFeeBasisPoints;
  final String status;
  final int? redeemedAt;
  final int createdAt;
  const Kitty({
    required this.id,
    required this.name,
    required this.mode,
    required this.installmentPaise,
    required this.cycleCount,
    required this.frequency,
    required this.firstDueAt,
    this.commissionBasisPoints,
    this.dividendBasis,
    this.dividendDisposition,
    this.retailBonusKind,
    this.retailBonusValue,
    this.redemptionMode,
    required this.graceDays,
    this.lateFeeKind,
    this.lateFeePaise,
    this.lateFeeBasisPoints,
    required this.status,
    this.redeemedAt,
    required this.createdAt,
  });
  @override
  Map<String, Expression> toColumns(bool nullToAbsent) {
    final map = <String, Expression>{};
    map['id'] = Variable<String>(id);
    map['name'] = Variable<String>(name);
    map['mode'] = Variable<String>(mode);
    map['installment_paise'] = Variable<int>(installmentPaise);
    map['cycle_count'] = Variable<int>(cycleCount);
    map['frequency'] = Variable<String>(frequency);
    map['first_due_at'] = Variable<int>(firstDueAt);
    if (!nullToAbsent || commissionBasisPoints != null) {
      map['commission_basis_points'] = Variable<int>(commissionBasisPoints);
    }
    if (!nullToAbsent || dividendBasis != null) {
      map['dividend_basis'] = Variable<String>(dividendBasis);
    }
    if (!nullToAbsent || dividendDisposition != null) {
      map['dividend_disposition'] = Variable<String>(dividendDisposition);
    }
    if (!nullToAbsent || retailBonusKind != null) {
      map['retail_bonus_kind'] = Variable<String>(retailBonusKind);
    }
    if (!nullToAbsent || retailBonusValue != null) {
      map['retail_bonus_value'] = Variable<int>(retailBonusValue);
    }
    if (!nullToAbsent || redemptionMode != null) {
      map['redemption_mode'] = Variable<String>(redemptionMode);
    }
    map['grace_days'] = Variable<int>(graceDays);
    if (!nullToAbsent || lateFeeKind != null) {
      map['late_fee_kind'] = Variable<String>(lateFeeKind);
    }
    if (!nullToAbsent || lateFeePaise != null) {
      map['late_fee_paise'] = Variable<int>(lateFeePaise);
    }
    if (!nullToAbsent || lateFeeBasisPoints != null) {
      map['late_fee_basis_points'] = Variable<int>(lateFeeBasisPoints);
    }
    map['status'] = Variable<String>(status);
    if (!nullToAbsent || redeemedAt != null) {
      map['redeemed_at'] = Variable<int>(redeemedAt);
    }
    map['created_at'] = Variable<int>(createdAt);
    return map;
  }

  KittiesCompanion toCompanion(bool nullToAbsent) {
    return KittiesCompanion(
      id: Value(id),
      name: Value(name),
      mode: Value(mode),
      installmentPaise: Value(installmentPaise),
      cycleCount: Value(cycleCount),
      frequency: Value(frequency),
      firstDueAt: Value(firstDueAt),
      commissionBasisPoints: commissionBasisPoints == null && nullToAbsent
          ? const Value.absent()
          : Value(commissionBasisPoints),
      dividendBasis: dividendBasis == null && nullToAbsent
          ? const Value.absent()
          : Value(dividendBasis),
      dividendDisposition: dividendDisposition == null && nullToAbsent
          ? const Value.absent()
          : Value(dividendDisposition),
      retailBonusKind: retailBonusKind == null && nullToAbsent
          ? const Value.absent()
          : Value(retailBonusKind),
      retailBonusValue: retailBonusValue == null && nullToAbsent
          ? const Value.absent()
          : Value(retailBonusValue),
      redemptionMode: redemptionMode == null && nullToAbsent
          ? const Value.absent()
          : Value(redemptionMode),
      graceDays: Value(graceDays),
      lateFeeKind: lateFeeKind == null && nullToAbsent
          ? const Value.absent()
          : Value(lateFeeKind),
      lateFeePaise: lateFeePaise == null && nullToAbsent
          ? const Value.absent()
          : Value(lateFeePaise),
      lateFeeBasisPoints: lateFeeBasisPoints == null && nullToAbsent
          ? const Value.absent()
          : Value(lateFeeBasisPoints),
      status: Value(status),
      redeemedAt: redeemedAt == null && nullToAbsent
          ? const Value.absent()
          : Value(redeemedAt),
      createdAt: Value(createdAt),
    );
  }

  factory Kitty.fromJson(
    Map<String, dynamic> json, {
    ValueSerializer? serializer,
  }) {
    serializer ??= driftRuntimeOptions.defaultSerializer;
    return Kitty(
      id: serializer.fromJson<String>(json['id']),
      name: serializer.fromJson<String>(json['name']),
      mode: serializer.fromJson<String>(json['mode']),
      installmentPaise: serializer.fromJson<int>(json['installmentPaise']),
      cycleCount: serializer.fromJson<int>(json['cycleCount']),
      frequency: serializer.fromJson<String>(json['frequency']),
      firstDueAt: serializer.fromJson<int>(json['firstDueAt']),
      commissionBasisPoints: serializer.fromJson<int?>(
        json['commissionBasisPoints'],
      ),
      dividendBasis: serializer.fromJson<String?>(json['dividendBasis']),
      dividendDisposition: serializer.fromJson<String?>(
        json['dividendDisposition'],
      ),
      retailBonusKind: serializer.fromJson<String?>(json['retailBonusKind']),
      retailBonusValue: serializer.fromJson<int?>(json['retailBonusValue']),
      redemptionMode: serializer.fromJson<String?>(json['redemptionMode']),
      graceDays: serializer.fromJson<int>(json['graceDays']),
      lateFeeKind: serializer.fromJson<String?>(json['lateFeeKind']),
      lateFeePaise: serializer.fromJson<int?>(json['lateFeePaise']),
      lateFeeBasisPoints: serializer.fromJson<int?>(json['lateFeeBasisPoints']),
      status: serializer.fromJson<String>(json['status']),
      redeemedAt: serializer.fromJson<int?>(json['redeemedAt']),
      createdAt: serializer.fromJson<int>(json['createdAt']),
    );
  }
  @override
  Map<String, dynamic> toJson({ValueSerializer? serializer}) {
    serializer ??= driftRuntimeOptions.defaultSerializer;
    return <String, dynamic>{
      'id': serializer.toJson<String>(id),
      'name': serializer.toJson<String>(name),
      'mode': serializer.toJson<String>(mode),
      'installmentPaise': serializer.toJson<int>(installmentPaise),
      'cycleCount': serializer.toJson<int>(cycleCount),
      'frequency': serializer.toJson<String>(frequency),
      'firstDueAt': serializer.toJson<int>(firstDueAt),
      'commissionBasisPoints': serializer.toJson<int?>(commissionBasisPoints),
      'dividendBasis': serializer.toJson<String?>(dividendBasis),
      'dividendDisposition': serializer.toJson<String?>(dividendDisposition),
      'retailBonusKind': serializer.toJson<String?>(retailBonusKind),
      'retailBonusValue': serializer.toJson<int?>(retailBonusValue),
      'redemptionMode': serializer.toJson<String?>(redemptionMode),
      'graceDays': serializer.toJson<int>(graceDays),
      'lateFeeKind': serializer.toJson<String?>(lateFeeKind),
      'lateFeePaise': serializer.toJson<int?>(lateFeePaise),
      'lateFeeBasisPoints': serializer.toJson<int?>(lateFeeBasisPoints),
      'status': serializer.toJson<String>(status),
      'redeemedAt': serializer.toJson<int?>(redeemedAt),
      'createdAt': serializer.toJson<int>(createdAt),
    };
  }

  Kitty copyWith({
    String? id,
    String? name,
    String? mode,
    int? installmentPaise,
    int? cycleCount,
    String? frequency,
    int? firstDueAt,
    Value<int?> commissionBasisPoints = const Value.absent(),
    Value<String?> dividendBasis = const Value.absent(),
    Value<String?> dividendDisposition = const Value.absent(),
    Value<String?> retailBonusKind = const Value.absent(),
    Value<int?> retailBonusValue = const Value.absent(),
    Value<String?> redemptionMode = const Value.absent(),
    int? graceDays,
    Value<String?> lateFeeKind = const Value.absent(),
    Value<int?> lateFeePaise = const Value.absent(),
    Value<int?> lateFeeBasisPoints = const Value.absent(),
    String? status,
    Value<int?> redeemedAt = const Value.absent(),
    int? createdAt,
  }) => Kitty(
    id: id ?? this.id,
    name: name ?? this.name,
    mode: mode ?? this.mode,
    installmentPaise: installmentPaise ?? this.installmentPaise,
    cycleCount: cycleCount ?? this.cycleCount,
    frequency: frequency ?? this.frequency,
    firstDueAt: firstDueAt ?? this.firstDueAt,
    commissionBasisPoints: commissionBasisPoints.present
        ? commissionBasisPoints.value
        : this.commissionBasisPoints,
    dividendBasis: dividendBasis.present
        ? dividendBasis.value
        : this.dividendBasis,
    dividendDisposition: dividendDisposition.present
        ? dividendDisposition.value
        : this.dividendDisposition,
    retailBonusKind: retailBonusKind.present
        ? retailBonusKind.value
        : this.retailBonusKind,
    retailBonusValue: retailBonusValue.present
        ? retailBonusValue.value
        : this.retailBonusValue,
    redemptionMode: redemptionMode.present
        ? redemptionMode.value
        : this.redemptionMode,
    graceDays: graceDays ?? this.graceDays,
    lateFeeKind: lateFeeKind.present ? lateFeeKind.value : this.lateFeeKind,
    lateFeePaise: lateFeePaise.present ? lateFeePaise.value : this.lateFeePaise,
    lateFeeBasisPoints: lateFeeBasisPoints.present
        ? lateFeeBasisPoints.value
        : this.lateFeeBasisPoints,
    status: status ?? this.status,
    redeemedAt: redeemedAt.present ? redeemedAt.value : this.redeemedAt,
    createdAt: createdAt ?? this.createdAt,
  );
  Kitty copyWithCompanion(KittiesCompanion data) {
    return Kitty(
      id: data.id.present ? data.id.value : this.id,
      name: data.name.present ? data.name.value : this.name,
      mode: data.mode.present ? data.mode.value : this.mode,
      installmentPaise: data.installmentPaise.present
          ? data.installmentPaise.value
          : this.installmentPaise,
      cycleCount: data.cycleCount.present
          ? data.cycleCount.value
          : this.cycleCount,
      frequency: data.frequency.present ? data.frequency.value : this.frequency,
      firstDueAt: data.firstDueAt.present
          ? data.firstDueAt.value
          : this.firstDueAt,
      commissionBasisPoints: data.commissionBasisPoints.present
          ? data.commissionBasisPoints.value
          : this.commissionBasisPoints,
      dividendBasis: data.dividendBasis.present
          ? data.dividendBasis.value
          : this.dividendBasis,
      dividendDisposition: data.dividendDisposition.present
          ? data.dividendDisposition.value
          : this.dividendDisposition,
      retailBonusKind: data.retailBonusKind.present
          ? data.retailBonusKind.value
          : this.retailBonusKind,
      retailBonusValue: data.retailBonusValue.present
          ? data.retailBonusValue.value
          : this.retailBonusValue,
      redemptionMode: data.redemptionMode.present
          ? data.redemptionMode.value
          : this.redemptionMode,
      graceDays: data.graceDays.present ? data.graceDays.value : this.graceDays,
      lateFeeKind: data.lateFeeKind.present
          ? data.lateFeeKind.value
          : this.lateFeeKind,
      lateFeePaise: data.lateFeePaise.present
          ? data.lateFeePaise.value
          : this.lateFeePaise,
      lateFeeBasisPoints: data.lateFeeBasisPoints.present
          ? data.lateFeeBasisPoints.value
          : this.lateFeeBasisPoints,
      status: data.status.present ? data.status.value : this.status,
      redeemedAt: data.redeemedAt.present
          ? data.redeemedAt.value
          : this.redeemedAt,
      createdAt: data.createdAt.present ? data.createdAt.value : this.createdAt,
    );
  }

  @override
  String toString() {
    return (StringBuffer('Kitty(')
          ..write('id: $id, ')
          ..write('name: $name, ')
          ..write('mode: $mode, ')
          ..write('installmentPaise: $installmentPaise, ')
          ..write('cycleCount: $cycleCount, ')
          ..write('frequency: $frequency, ')
          ..write('firstDueAt: $firstDueAt, ')
          ..write('commissionBasisPoints: $commissionBasisPoints, ')
          ..write('dividendBasis: $dividendBasis, ')
          ..write('dividendDisposition: $dividendDisposition, ')
          ..write('retailBonusKind: $retailBonusKind, ')
          ..write('retailBonusValue: $retailBonusValue, ')
          ..write('redemptionMode: $redemptionMode, ')
          ..write('graceDays: $graceDays, ')
          ..write('lateFeeKind: $lateFeeKind, ')
          ..write('lateFeePaise: $lateFeePaise, ')
          ..write('lateFeeBasisPoints: $lateFeeBasisPoints, ')
          ..write('status: $status, ')
          ..write('redeemedAt: $redeemedAt, ')
          ..write('createdAt: $createdAt')
          ..write(')'))
        .toString();
  }

  @override
  int get hashCode => Object.hash(
    id,
    name,
    mode,
    installmentPaise,
    cycleCount,
    frequency,
    firstDueAt,
    commissionBasisPoints,
    dividendBasis,
    dividendDisposition,
    retailBonusKind,
    retailBonusValue,
    redemptionMode,
    graceDays,
    lateFeeKind,
    lateFeePaise,
    lateFeeBasisPoints,
    status,
    redeemedAt,
    createdAt,
  );
  @override
  bool operator ==(Object other) =>
      identical(this, other) ||
      (other is Kitty &&
          other.id == this.id &&
          other.name == this.name &&
          other.mode == this.mode &&
          other.installmentPaise == this.installmentPaise &&
          other.cycleCount == this.cycleCount &&
          other.frequency == this.frequency &&
          other.firstDueAt == this.firstDueAt &&
          other.commissionBasisPoints == this.commissionBasisPoints &&
          other.dividendBasis == this.dividendBasis &&
          other.dividendDisposition == this.dividendDisposition &&
          other.retailBonusKind == this.retailBonusKind &&
          other.retailBonusValue == this.retailBonusValue &&
          other.redemptionMode == this.redemptionMode &&
          other.graceDays == this.graceDays &&
          other.lateFeeKind == this.lateFeeKind &&
          other.lateFeePaise == this.lateFeePaise &&
          other.lateFeeBasisPoints == this.lateFeeBasisPoints &&
          other.status == this.status &&
          other.redeemedAt == this.redeemedAt &&
          other.createdAt == this.createdAt);
}

class KittiesCompanion extends UpdateCompanion<Kitty> {
  final Value<String> id;
  final Value<String> name;
  final Value<String> mode;
  final Value<int> installmentPaise;
  final Value<int> cycleCount;
  final Value<String> frequency;
  final Value<int> firstDueAt;
  final Value<int?> commissionBasisPoints;
  final Value<String?> dividendBasis;
  final Value<String?> dividendDisposition;
  final Value<String?> retailBonusKind;
  final Value<int?> retailBonusValue;
  final Value<String?> redemptionMode;
  final Value<int> graceDays;
  final Value<String?> lateFeeKind;
  final Value<int?> lateFeePaise;
  final Value<int?> lateFeeBasisPoints;
  final Value<String> status;
  final Value<int?> redeemedAt;
  final Value<int> createdAt;
  final Value<int> rowid;
  const KittiesCompanion({
    this.id = const Value.absent(),
    this.name = const Value.absent(),
    this.mode = const Value.absent(),
    this.installmentPaise = const Value.absent(),
    this.cycleCount = const Value.absent(),
    this.frequency = const Value.absent(),
    this.firstDueAt = const Value.absent(),
    this.commissionBasisPoints = const Value.absent(),
    this.dividendBasis = const Value.absent(),
    this.dividendDisposition = const Value.absent(),
    this.retailBonusKind = const Value.absent(),
    this.retailBonusValue = const Value.absent(),
    this.redemptionMode = const Value.absent(),
    this.graceDays = const Value.absent(),
    this.lateFeeKind = const Value.absent(),
    this.lateFeePaise = const Value.absent(),
    this.lateFeeBasisPoints = const Value.absent(),
    this.status = const Value.absent(),
    this.redeemedAt = const Value.absent(),
    this.createdAt = const Value.absent(),
    this.rowid = const Value.absent(),
  });
  KittiesCompanion.insert({
    required String id,
    required String name,
    required String mode,
    required int installmentPaise,
    required int cycleCount,
    required String frequency,
    required int firstDueAt,
    this.commissionBasisPoints = const Value.absent(),
    this.dividendBasis = const Value.absent(),
    this.dividendDisposition = const Value.absent(),
    this.retailBonusKind = const Value.absent(),
    this.retailBonusValue = const Value.absent(),
    this.redemptionMode = const Value.absent(),
    this.graceDays = const Value.absent(),
    this.lateFeeKind = const Value.absent(),
    this.lateFeePaise = const Value.absent(),
    this.lateFeeBasisPoints = const Value.absent(),
    this.status = const Value.absent(),
    this.redeemedAt = const Value.absent(),
    required int createdAt,
    this.rowid = const Value.absent(),
  }) : id = Value(id),
       name = Value(name),
       mode = Value(mode),
       installmentPaise = Value(installmentPaise),
       cycleCount = Value(cycleCount),
       frequency = Value(frequency),
       firstDueAt = Value(firstDueAt),
       createdAt = Value(createdAt);
  static Insertable<Kitty> custom({
    Expression<String>? id,
    Expression<String>? name,
    Expression<String>? mode,
    Expression<int>? installmentPaise,
    Expression<int>? cycleCount,
    Expression<String>? frequency,
    Expression<int>? firstDueAt,
    Expression<int>? commissionBasisPoints,
    Expression<String>? dividendBasis,
    Expression<String>? dividendDisposition,
    Expression<String>? retailBonusKind,
    Expression<int>? retailBonusValue,
    Expression<String>? redemptionMode,
    Expression<int>? graceDays,
    Expression<String>? lateFeeKind,
    Expression<int>? lateFeePaise,
    Expression<int>? lateFeeBasisPoints,
    Expression<String>? status,
    Expression<int>? redeemedAt,
    Expression<int>? createdAt,
    Expression<int>? rowid,
  }) {
    return RawValuesInsertable({
      if (id != null) 'id': id,
      if (name != null) 'name': name,
      if (mode != null) 'mode': mode,
      if (installmentPaise != null) 'installment_paise': installmentPaise,
      if (cycleCount != null) 'cycle_count': cycleCount,
      if (frequency != null) 'frequency': frequency,
      if (firstDueAt != null) 'first_due_at': firstDueAt,
      if (commissionBasisPoints != null)
        'commission_basis_points': commissionBasisPoints,
      if (dividendBasis != null) 'dividend_basis': dividendBasis,
      if (dividendDisposition != null)
        'dividend_disposition': dividendDisposition,
      if (retailBonusKind != null) 'retail_bonus_kind': retailBonusKind,
      if (retailBonusValue != null) 'retail_bonus_value': retailBonusValue,
      if (redemptionMode != null) 'redemption_mode': redemptionMode,
      if (graceDays != null) 'grace_days': graceDays,
      if (lateFeeKind != null) 'late_fee_kind': lateFeeKind,
      if (lateFeePaise != null) 'late_fee_paise': lateFeePaise,
      if (lateFeeBasisPoints != null)
        'late_fee_basis_points': lateFeeBasisPoints,
      if (status != null) 'status': status,
      if (redeemedAt != null) 'redeemed_at': redeemedAt,
      if (createdAt != null) 'created_at': createdAt,
      if (rowid != null) 'rowid': rowid,
    });
  }

  KittiesCompanion copyWith({
    Value<String>? id,
    Value<String>? name,
    Value<String>? mode,
    Value<int>? installmentPaise,
    Value<int>? cycleCount,
    Value<String>? frequency,
    Value<int>? firstDueAt,
    Value<int?>? commissionBasisPoints,
    Value<String?>? dividendBasis,
    Value<String?>? dividendDisposition,
    Value<String?>? retailBonusKind,
    Value<int?>? retailBonusValue,
    Value<String?>? redemptionMode,
    Value<int>? graceDays,
    Value<String?>? lateFeeKind,
    Value<int?>? lateFeePaise,
    Value<int?>? lateFeeBasisPoints,
    Value<String>? status,
    Value<int?>? redeemedAt,
    Value<int>? createdAt,
    Value<int>? rowid,
  }) {
    return KittiesCompanion(
      id: id ?? this.id,
      name: name ?? this.name,
      mode: mode ?? this.mode,
      installmentPaise: installmentPaise ?? this.installmentPaise,
      cycleCount: cycleCount ?? this.cycleCount,
      frequency: frequency ?? this.frequency,
      firstDueAt: firstDueAt ?? this.firstDueAt,
      commissionBasisPoints:
          commissionBasisPoints ?? this.commissionBasisPoints,
      dividendBasis: dividendBasis ?? this.dividendBasis,
      dividendDisposition: dividendDisposition ?? this.dividendDisposition,
      retailBonusKind: retailBonusKind ?? this.retailBonusKind,
      retailBonusValue: retailBonusValue ?? this.retailBonusValue,
      redemptionMode: redemptionMode ?? this.redemptionMode,
      graceDays: graceDays ?? this.graceDays,
      lateFeeKind: lateFeeKind ?? this.lateFeeKind,
      lateFeePaise: lateFeePaise ?? this.lateFeePaise,
      lateFeeBasisPoints: lateFeeBasisPoints ?? this.lateFeeBasisPoints,
      status: status ?? this.status,
      redeemedAt: redeemedAt ?? this.redeemedAt,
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
    if (name.present) {
      map['name'] = Variable<String>(name.value);
    }
    if (mode.present) {
      map['mode'] = Variable<String>(mode.value);
    }
    if (installmentPaise.present) {
      map['installment_paise'] = Variable<int>(installmentPaise.value);
    }
    if (cycleCount.present) {
      map['cycle_count'] = Variable<int>(cycleCount.value);
    }
    if (frequency.present) {
      map['frequency'] = Variable<String>(frequency.value);
    }
    if (firstDueAt.present) {
      map['first_due_at'] = Variable<int>(firstDueAt.value);
    }
    if (commissionBasisPoints.present) {
      map['commission_basis_points'] = Variable<int>(
        commissionBasisPoints.value,
      );
    }
    if (dividendBasis.present) {
      map['dividend_basis'] = Variable<String>(dividendBasis.value);
    }
    if (dividendDisposition.present) {
      map['dividend_disposition'] = Variable<String>(dividendDisposition.value);
    }
    if (retailBonusKind.present) {
      map['retail_bonus_kind'] = Variable<String>(retailBonusKind.value);
    }
    if (retailBonusValue.present) {
      map['retail_bonus_value'] = Variable<int>(retailBonusValue.value);
    }
    if (redemptionMode.present) {
      map['redemption_mode'] = Variable<String>(redemptionMode.value);
    }
    if (graceDays.present) {
      map['grace_days'] = Variable<int>(graceDays.value);
    }
    if (lateFeeKind.present) {
      map['late_fee_kind'] = Variable<String>(lateFeeKind.value);
    }
    if (lateFeePaise.present) {
      map['late_fee_paise'] = Variable<int>(lateFeePaise.value);
    }
    if (lateFeeBasisPoints.present) {
      map['late_fee_basis_points'] = Variable<int>(lateFeeBasisPoints.value);
    }
    if (status.present) {
      map['status'] = Variable<String>(status.value);
    }
    if (redeemedAt.present) {
      map['redeemed_at'] = Variable<int>(redeemedAt.value);
    }
    if (createdAt.present) {
      map['created_at'] = Variable<int>(createdAt.value);
    }
    if (rowid.present) {
      map['rowid'] = Variable<int>(rowid.value);
    }
    return map;
  }

  @override
  String toString() {
    return (StringBuffer('KittiesCompanion(')
          ..write('id: $id, ')
          ..write('name: $name, ')
          ..write('mode: $mode, ')
          ..write('installmentPaise: $installmentPaise, ')
          ..write('cycleCount: $cycleCount, ')
          ..write('frequency: $frequency, ')
          ..write('firstDueAt: $firstDueAt, ')
          ..write('commissionBasisPoints: $commissionBasisPoints, ')
          ..write('dividendBasis: $dividendBasis, ')
          ..write('dividendDisposition: $dividendDisposition, ')
          ..write('retailBonusKind: $retailBonusKind, ')
          ..write('retailBonusValue: $retailBonusValue, ')
          ..write('redemptionMode: $redemptionMode, ')
          ..write('graceDays: $graceDays, ')
          ..write('lateFeeKind: $lateFeeKind, ')
          ..write('lateFeePaise: $lateFeePaise, ')
          ..write('lateFeeBasisPoints: $lateFeeBasisPoints, ')
          ..write('status: $status, ')
          ..write('redeemedAt: $redeemedAt, ')
          ..write('createdAt: $createdAt, ')
          ..write('rowid: $rowid')
          ..write(')'))
        .toString();
  }
}

class $MembersTable extends Members with TableInfo<$MembersTable, Member> {
  @override
  final GeneratedDatabase attachedDatabase;
  final String? _alias;
  $MembersTable(this.attachedDatabase, [this._alias]);
  static const VerificationMeta _idMeta = const VerificationMeta('id');
  @override
  late final GeneratedColumn<String> id = GeneratedColumn<String>(
    'id',
    aliasedName,
    false,
    type: DriftSqlType.string,
    requiredDuringInsert: true,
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
  static const VerificationMeta _upiIdMeta = const VerificationMeta('upiId');
  @override
  late final GeneratedColumn<String> upiId = GeneratedColumn<String>(
    'upi_id',
    aliasedName,
    true,
    type: DriftSqlType.string,
    requiredDuringInsert: false,
  );
  static const VerificationMeta _notesMeta = const VerificationMeta('notes');
  @override
  late final GeneratedColumn<String> notes = GeneratedColumn<String>(
    'notes',
    aliasedName,
    true,
    type: DriftSqlType.string,
    requiredDuringInsert: false,
  );
  static const VerificationMeta _nomineeMeta = const VerificationMeta(
    'nominee',
  );
  @override
  late final GeneratedColumn<String> nominee = GeneratedColumn<String>(
    'nominee',
    aliasedName,
    true,
    type: DriftSqlType.string,
    requiredDuringInsert: false,
  );
  static const VerificationMeta _referenceMeta = const VerificationMeta(
    'reference',
  );
  @override
  late final GeneratedColumn<String> reference = GeneratedColumn<String>(
    'reference',
    aliasedName,
    true,
    type: DriftSqlType.string,
    requiredDuringInsert: false,
  );
  static const VerificationMeta _createdAtMeta = const VerificationMeta(
    'createdAt',
  );
  @override
  late final GeneratedColumn<int> createdAt = GeneratedColumn<int>(
    'created_at',
    aliasedName,
    false,
    type: DriftSqlType.int,
    requiredDuringInsert: true,
  );
  @override
  List<GeneratedColumn> get $columns => [
    id,
    name,
    phone,
    upiId,
    notes,
    nominee,
    reference,
    createdAt,
  ];
  @override
  String get aliasedName => _alias ?? actualTableName;
  @override
  String get actualTableName => $name;
  static const String $name = 'members';
  @override
  VerificationContext validateIntegrity(
    Insertable<Member> instance, {
    bool isInserting = false,
  }) {
    final context = VerificationContext();
    final data = instance.toColumns(true);
    if (data.containsKey('id')) {
      context.handle(_idMeta, id.isAcceptableOrUnknown(data['id']!, _idMeta));
    } else if (isInserting) {
      context.missing(_idMeta);
    }
    if (data.containsKey('name')) {
      context.handle(
        _nameMeta,
        name.isAcceptableOrUnknown(data['name']!, _nameMeta),
      );
    } else if (isInserting) {
      context.missing(_nameMeta);
    }
    if (data.containsKey('phone')) {
      context.handle(
        _phoneMeta,
        phone.isAcceptableOrUnknown(data['phone']!, _phoneMeta),
      );
    }
    if (data.containsKey('upi_id')) {
      context.handle(
        _upiIdMeta,
        upiId.isAcceptableOrUnknown(data['upi_id']!, _upiIdMeta),
      );
    }
    if (data.containsKey('notes')) {
      context.handle(
        _notesMeta,
        notes.isAcceptableOrUnknown(data['notes']!, _notesMeta),
      );
    }
    if (data.containsKey('nominee')) {
      context.handle(
        _nomineeMeta,
        nominee.isAcceptableOrUnknown(data['nominee']!, _nomineeMeta),
      );
    }
    if (data.containsKey('reference')) {
      context.handle(
        _referenceMeta,
        reference.isAcceptableOrUnknown(data['reference']!, _referenceMeta),
      );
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
  Member map(Map<String, dynamic> data, {String? tablePrefix}) {
    final effectivePrefix = tablePrefix != null ? '$tablePrefix.' : '';
    return Member(
      id: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}id'],
      )!,
      name: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}name'],
      )!,
      phone: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}phone'],
      ),
      upiId: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}upi_id'],
      ),
      notes: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}notes'],
      ),
      nominee: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}nominee'],
      ),
      reference: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}reference'],
      ),
      createdAt: attachedDatabase.typeMapping.read(
        DriftSqlType.int,
        data['${effectivePrefix}created_at'],
      )!,
    );
  }

  @override
  $MembersTable createAlias(String alias) {
    return $MembersTable(attachedDatabase, alias);
  }
}

class Member extends DataClass implements Insertable<Member> {
  final String id;
  final String name;
  final String? phone;
  final String? upiId;
  final String? notes;
  final String? nominee;
  final String? reference;
  final int createdAt;
  const Member({
    required this.id,
    required this.name,
    this.phone,
    this.upiId,
    this.notes,
    this.nominee,
    this.reference,
    required this.createdAt,
  });
  @override
  Map<String, Expression> toColumns(bool nullToAbsent) {
    final map = <String, Expression>{};
    map['id'] = Variable<String>(id);
    map['name'] = Variable<String>(name);
    if (!nullToAbsent || phone != null) {
      map['phone'] = Variable<String>(phone);
    }
    if (!nullToAbsent || upiId != null) {
      map['upi_id'] = Variable<String>(upiId);
    }
    if (!nullToAbsent || notes != null) {
      map['notes'] = Variable<String>(notes);
    }
    if (!nullToAbsent || nominee != null) {
      map['nominee'] = Variable<String>(nominee);
    }
    if (!nullToAbsent || reference != null) {
      map['reference'] = Variable<String>(reference);
    }
    map['created_at'] = Variable<int>(createdAt);
    return map;
  }

  MembersCompanion toCompanion(bool nullToAbsent) {
    return MembersCompanion(
      id: Value(id),
      name: Value(name),
      phone: phone == null && nullToAbsent
          ? const Value.absent()
          : Value(phone),
      upiId: upiId == null && nullToAbsent
          ? const Value.absent()
          : Value(upiId),
      notes: notes == null && nullToAbsent
          ? const Value.absent()
          : Value(notes),
      nominee: nominee == null && nullToAbsent
          ? const Value.absent()
          : Value(nominee),
      reference: reference == null && nullToAbsent
          ? const Value.absent()
          : Value(reference),
      createdAt: Value(createdAt),
    );
  }

  factory Member.fromJson(
    Map<String, dynamic> json, {
    ValueSerializer? serializer,
  }) {
    serializer ??= driftRuntimeOptions.defaultSerializer;
    return Member(
      id: serializer.fromJson<String>(json['id']),
      name: serializer.fromJson<String>(json['name']),
      phone: serializer.fromJson<String?>(json['phone']),
      upiId: serializer.fromJson<String?>(json['upiId']),
      notes: serializer.fromJson<String?>(json['notes']),
      nominee: serializer.fromJson<String?>(json['nominee']),
      reference: serializer.fromJson<String?>(json['reference']),
      createdAt: serializer.fromJson<int>(json['createdAt']),
    );
  }
  @override
  Map<String, dynamic> toJson({ValueSerializer? serializer}) {
    serializer ??= driftRuntimeOptions.defaultSerializer;
    return <String, dynamic>{
      'id': serializer.toJson<String>(id),
      'name': serializer.toJson<String>(name),
      'phone': serializer.toJson<String?>(phone),
      'upiId': serializer.toJson<String?>(upiId),
      'notes': serializer.toJson<String?>(notes),
      'nominee': serializer.toJson<String?>(nominee),
      'reference': serializer.toJson<String?>(reference),
      'createdAt': serializer.toJson<int>(createdAt),
    };
  }

  Member copyWith({
    String? id,
    String? name,
    Value<String?> phone = const Value.absent(),
    Value<String?> upiId = const Value.absent(),
    Value<String?> notes = const Value.absent(),
    Value<String?> nominee = const Value.absent(),
    Value<String?> reference = const Value.absent(),
    int? createdAt,
  }) => Member(
    id: id ?? this.id,
    name: name ?? this.name,
    phone: phone.present ? phone.value : this.phone,
    upiId: upiId.present ? upiId.value : this.upiId,
    notes: notes.present ? notes.value : this.notes,
    nominee: nominee.present ? nominee.value : this.nominee,
    reference: reference.present ? reference.value : this.reference,
    createdAt: createdAt ?? this.createdAt,
  );
  Member copyWithCompanion(MembersCompanion data) {
    return Member(
      id: data.id.present ? data.id.value : this.id,
      name: data.name.present ? data.name.value : this.name,
      phone: data.phone.present ? data.phone.value : this.phone,
      upiId: data.upiId.present ? data.upiId.value : this.upiId,
      notes: data.notes.present ? data.notes.value : this.notes,
      nominee: data.nominee.present ? data.nominee.value : this.nominee,
      reference: data.reference.present ? data.reference.value : this.reference,
      createdAt: data.createdAt.present ? data.createdAt.value : this.createdAt,
    );
  }

  @override
  String toString() {
    return (StringBuffer('Member(')
          ..write('id: $id, ')
          ..write('name: $name, ')
          ..write('phone: $phone, ')
          ..write('upiId: $upiId, ')
          ..write('notes: $notes, ')
          ..write('nominee: $nominee, ')
          ..write('reference: $reference, ')
          ..write('createdAt: $createdAt')
          ..write(')'))
        .toString();
  }

  @override
  int get hashCode =>
      Object.hash(id, name, phone, upiId, notes, nominee, reference, createdAt);
  @override
  bool operator ==(Object other) =>
      identical(this, other) ||
      (other is Member &&
          other.id == this.id &&
          other.name == this.name &&
          other.phone == this.phone &&
          other.upiId == this.upiId &&
          other.notes == this.notes &&
          other.nominee == this.nominee &&
          other.reference == this.reference &&
          other.createdAt == this.createdAt);
}

class MembersCompanion extends UpdateCompanion<Member> {
  final Value<String> id;
  final Value<String> name;
  final Value<String?> phone;
  final Value<String?> upiId;
  final Value<String?> notes;
  final Value<String?> nominee;
  final Value<String?> reference;
  final Value<int> createdAt;
  final Value<int> rowid;
  const MembersCompanion({
    this.id = const Value.absent(),
    this.name = const Value.absent(),
    this.phone = const Value.absent(),
    this.upiId = const Value.absent(),
    this.notes = const Value.absent(),
    this.nominee = const Value.absent(),
    this.reference = const Value.absent(),
    this.createdAt = const Value.absent(),
    this.rowid = const Value.absent(),
  });
  MembersCompanion.insert({
    required String id,
    required String name,
    this.phone = const Value.absent(),
    this.upiId = const Value.absent(),
    this.notes = const Value.absent(),
    this.nominee = const Value.absent(),
    this.reference = const Value.absent(),
    required int createdAt,
    this.rowid = const Value.absent(),
  }) : id = Value(id),
       name = Value(name),
       createdAt = Value(createdAt);
  static Insertable<Member> custom({
    Expression<String>? id,
    Expression<String>? name,
    Expression<String>? phone,
    Expression<String>? upiId,
    Expression<String>? notes,
    Expression<String>? nominee,
    Expression<String>? reference,
    Expression<int>? createdAt,
    Expression<int>? rowid,
  }) {
    return RawValuesInsertable({
      if (id != null) 'id': id,
      if (name != null) 'name': name,
      if (phone != null) 'phone': phone,
      if (upiId != null) 'upi_id': upiId,
      if (notes != null) 'notes': notes,
      if (nominee != null) 'nominee': nominee,
      if (reference != null) 'reference': reference,
      if (createdAt != null) 'created_at': createdAt,
      if (rowid != null) 'rowid': rowid,
    });
  }

  MembersCompanion copyWith({
    Value<String>? id,
    Value<String>? name,
    Value<String?>? phone,
    Value<String?>? upiId,
    Value<String?>? notes,
    Value<String?>? nominee,
    Value<String?>? reference,
    Value<int>? createdAt,
    Value<int>? rowid,
  }) {
    return MembersCompanion(
      id: id ?? this.id,
      name: name ?? this.name,
      phone: phone ?? this.phone,
      upiId: upiId ?? this.upiId,
      notes: notes ?? this.notes,
      nominee: nominee ?? this.nominee,
      reference: reference ?? this.reference,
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
    if (name.present) {
      map['name'] = Variable<String>(name.value);
    }
    if (phone.present) {
      map['phone'] = Variable<String>(phone.value);
    }
    if (upiId.present) {
      map['upi_id'] = Variable<String>(upiId.value);
    }
    if (notes.present) {
      map['notes'] = Variable<String>(notes.value);
    }
    if (nominee.present) {
      map['nominee'] = Variable<String>(nominee.value);
    }
    if (reference.present) {
      map['reference'] = Variable<String>(reference.value);
    }
    if (createdAt.present) {
      map['created_at'] = Variable<int>(createdAt.value);
    }
    if (rowid.present) {
      map['rowid'] = Variable<int>(rowid.value);
    }
    return map;
  }

  @override
  String toString() {
    return (StringBuffer('MembersCompanion(')
          ..write('id: $id, ')
          ..write('name: $name, ')
          ..write('phone: $phone, ')
          ..write('upiId: $upiId, ')
          ..write('notes: $notes, ')
          ..write('nominee: $nominee, ')
          ..write('reference: $reference, ')
          ..write('createdAt: $createdAt, ')
          ..write('rowid: $rowid')
          ..write(')'))
        .toString();
  }
}

class $KittySlotsTable extends KittySlots
    with TableInfo<$KittySlotsTable, KittySlot> {
  @override
  final GeneratedDatabase attachedDatabase;
  final String? _alias;
  $KittySlotsTable(this.attachedDatabase, [this._alias]);
  static const VerificationMeta _idMeta = const VerificationMeta('id');
  @override
  late final GeneratedColumn<String> id = GeneratedColumn<String>(
    'id',
    aliasedName,
    false,
    type: DriftSqlType.string,
    requiredDuringInsert: true,
  );
  static const VerificationMeta _kittyIdMeta = const VerificationMeta(
    'kittyId',
  );
  @override
  late final GeneratedColumn<String> kittyId = GeneratedColumn<String>(
    'kitty_id',
    aliasedName,
    false,
    type: DriftSqlType.string,
    requiredDuringInsert: true,
    defaultConstraints: GeneratedColumn.constraintIsAlways(
      'REFERENCES kitties (id) ON DELETE CASCADE',
    ),
  );
  static const VerificationMeta _slotNumberMeta = const VerificationMeta(
    'slotNumber',
  );
  @override
  late final GeneratedColumn<int> slotNumber = GeneratedColumn<int>(
    'slot_number',
    aliasedName,
    false,
    type: DriftSqlType.int,
    requiredDuringInsert: true,
  );
  static const VerificationMeta _isActiveMeta = const VerificationMeta(
    'isActive',
  );
  @override
  late final GeneratedColumn<bool> isActive = GeneratedColumn<bool>(
    'is_active',
    aliasedName,
    false,
    type: DriftSqlType.bool,
    requiredDuringInsert: false,
    defaultConstraints: GeneratedColumn.constraintIsAlways(
      'CHECK ("is_active" IN (0, 1))',
    ),
    defaultValue: const Constant(true),
  );
  @override
  List<GeneratedColumn> get $columns => [id, kittyId, slotNumber, isActive];
  @override
  String get aliasedName => _alias ?? actualTableName;
  @override
  String get actualTableName => $name;
  static const String $name = 'kitty_slots';
  @override
  VerificationContext validateIntegrity(
    Insertable<KittySlot> instance, {
    bool isInserting = false,
  }) {
    final context = VerificationContext();
    final data = instance.toColumns(true);
    if (data.containsKey('id')) {
      context.handle(_idMeta, id.isAcceptableOrUnknown(data['id']!, _idMeta));
    } else if (isInserting) {
      context.missing(_idMeta);
    }
    if (data.containsKey('kitty_id')) {
      context.handle(
        _kittyIdMeta,
        kittyId.isAcceptableOrUnknown(data['kitty_id']!, _kittyIdMeta),
      );
    } else if (isInserting) {
      context.missing(_kittyIdMeta);
    }
    if (data.containsKey('slot_number')) {
      context.handle(
        _slotNumberMeta,
        slotNumber.isAcceptableOrUnknown(data['slot_number']!, _slotNumberMeta),
      );
    } else if (isInserting) {
      context.missing(_slotNumberMeta);
    }
    if (data.containsKey('is_active')) {
      context.handle(
        _isActiveMeta,
        isActive.isAcceptableOrUnknown(data['is_active']!, _isActiveMeta),
      );
    }
    return context;
  }

  @override
  Set<GeneratedColumn> get $primaryKey => {id};
  @override
  List<Set<GeneratedColumn>> get uniqueKeys => [
    {kittyId, slotNumber},
  ];
  @override
  KittySlot map(Map<String, dynamic> data, {String? tablePrefix}) {
    final effectivePrefix = tablePrefix != null ? '$tablePrefix.' : '';
    return KittySlot(
      id: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}id'],
      )!,
      kittyId: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}kitty_id'],
      )!,
      slotNumber: attachedDatabase.typeMapping.read(
        DriftSqlType.int,
        data['${effectivePrefix}slot_number'],
      )!,
      isActive: attachedDatabase.typeMapping.read(
        DriftSqlType.bool,
        data['${effectivePrefix}is_active'],
      )!,
    );
  }

  @override
  $KittySlotsTable createAlias(String alias) {
    return $KittySlotsTable(attachedDatabase, alias);
  }
}

class KittySlot extends DataClass implements Insertable<KittySlot> {
  final String id;
  final String kittyId;
  final int slotNumber;
  final bool isActive;
  const KittySlot({
    required this.id,
    required this.kittyId,
    required this.slotNumber,
    required this.isActive,
  });
  @override
  Map<String, Expression> toColumns(bool nullToAbsent) {
    final map = <String, Expression>{};
    map['id'] = Variable<String>(id);
    map['kitty_id'] = Variable<String>(kittyId);
    map['slot_number'] = Variable<int>(slotNumber);
    map['is_active'] = Variable<bool>(isActive);
    return map;
  }

  KittySlotsCompanion toCompanion(bool nullToAbsent) {
    return KittySlotsCompanion(
      id: Value(id),
      kittyId: Value(kittyId),
      slotNumber: Value(slotNumber),
      isActive: Value(isActive),
    );
  }

  factory KittySlot.fromJson(
    Map<String, dynamic> json, {
    ValueSerializer? serializer,
  }) {
    serializer ??= driftRuntimeOptions.defaultSerializer;
    return KittySlot(
      id: serializer.fromJson<String>(json['id']),
      kittyId: serializer.fromJson<String>(json['kittyId']),
      slotNumber: serializer.fromJson<int>(json['slotNumber']),
      isActive: serializer.fromJson<bool>(json['isActive']),
    );
  }
  @override
  Map<String, dynamic> toJson({ValueSerializer? serializer}) {
    serializer ??= driftRuntimeOptions.defaultSerializer;
    return <String, dynamic>{
      'id': serializer.toJson<String>(id),
      'kittyId': serializer.toJson<String>(kittyId),
      'slotNumber': serializer.toJson<int>(slotNumber),
      'isActive': serializer.toJson<bool>(isActive),
    };
  }

  KittySlot copyWith({
    String? id,
    String? kittyId,
    int? slotNumber,
    bool? isActive,
  }) => KittySlot(
    id: id ?? this.id,
    kittyId: kittyId ?? this.kittyId,
    slotNumber: slotNumber ?? this.slotNumber,
    isActive: isActive ?? this.isActive,
  );
  KittySlot copyWithCompanion(KittySlotsCompanion data) {
    return KittySlot(
      id: data.id.present ? data.id.value : this.id,
      kittyId: data.kittyId.present ? data.kittyId.value : this.kittyId,
      slotNumber: data.slotNumber.present
          ? data.slotNumber.value
          : this.slotNumber,
      isActive: data.isActive.present ? data.isActive.value : this.isActive,
    );
  }

  @override
  String toString() {
    return (StringBuffer('KittySlot(')
          ..write('id: $id, ')
          ..write('kittyId: $kittyId, ')
          ..write('slotNumber: $slotNumber, ')
          ..write('isActive: $isActive')
          ..write(')'))
        .toString();
  }

  @override
  int get hashCode => Object.hash(id, kittyId, slotNumber, isActive);
  @override
  bool operator ==(Object other) =>
      identical(this, other) ||
      (other is KittySlot &&
          other.id == this.id &&
          other.kittyId == this.kittyId &&
          other.slotNumber == this.slotNumber &&
          other.isActive == this.isActive);
}

class KittySlotsCompanion extends UpdateCompanion<KittySlot> {
  final Value<String> id;
  final Value<String> kittyId;
  final Value<int> slotNumber;
  final Value<bool> isActive;
  final Value<int> rowid;
  const KittySlotsCompanion({
    this.id = const Value.absent(),
    this.kittyId = const Value.absent(),
    this.slotNumber = const Value.absent(),
    this.isActive = const Value.absent(),
    this.rowid = const Value.absent(),
  });
  KittySlotsCompanion.insert({
    required String id,
    required String kittyId,
    required int slotNumber,
    this.isActive = const Value.absent(),
    this.rowid = const Value.absent(),
  }) : id = Value(id),
       kittyId = Value(kittyId),
       slotNumber = Value(slotNumber);
  static Insertable<KittySlot> custom({
    Expression<String>? id,
    Expression<String>? kittyId,
    Expression<int>? slotNumber,
    Expression<bool>? isActive,
    Expression<int>? rowid,
  }) {
    return RawValuesInsertable({
      if (id != null) 'id': id,
      if (kittyId != null) 'kitty_id': kittyId,
      if (slotNumber != null) 'slot_number': slotNumber,
      if (isActive != null) 'is_active': isActive,
      if (rowid != null) 'rowid': rowid,
    });
  }

  KittySlotsCompanion copyWith({
    Value<String>? id,
    Value<String>? kittyId,
    Value<int>? slotNumber,
    Value<bool>? isActive,
    Value<int>? rowid,
  }) {
    return KittySlotsCompanion(
      id: id ?? this.id,
      kittyId: kittyId ?? this.kittyId,
      slotNumber: slotNumber ?? this.slotNumber,
      isActive: isActive ?? this.isActive,
      rowid: rowid ?? this.rowid,
    );
  }

  @override
  Map<String, Expression> toColumns(bool nullToAbsent) {
    final map = <String, Expression>{};
    if (id.present) {
      map['id'] = Variable<String>(id.value);
    }
    if (kittyId.present) {
      map['kitty_id'] = Variable<String>(kittyId.value);
    }
    if (slotNumber.present) {
      map['slot_number'] = Variable<int>(slotNumber.value);
    }
    if (isActive.present) {
      map['is_active'] = Variable<bool>(isActive.value);
    }
    if (rowid.present) {
      map['rowid'] = Variable<int>(rowid.value);
    }
    return map;
  }

  @override
  String toString() {
    return (StringBuffer('KittySlotsCompanion(')
          ..write('id: $id, ')
          ..write('kittyId: $kittyId, ')
          ..write('slotNumber: $slotNumber, ')
          ..write('isActive: $isActive, ')
          ..write('rowid: $rowid')
          ..write(')'))
        .toString();
  }
}

class $SlotHoldersTable extends SlotHolders
    with TableInfo<$SlotHoldersTable, SlotHolder> {
  @override
  final GeneratedDatabase attachedDatabase;
  final String? _alias;
  $SlotHoldersTable(this.attachedDatabase, [this._alias]);
  static const VerificationMeta _idMeta = const VerificationMeta('id');
  @override
  late final GeneratedColumn<String> id = GeneratedColumn<String>(
    'id',
    aliasedName,
    false,
    type: DriftSqlType.string,
    requiredDuringInsert: true,
  );
  static const VerificationMeta _slotIdMeta = const VerificationMeta('slotId');
  @override
  late final GeneratedColumn<String> slotId = GeneratedColumn<String>(
    'slot_id',
    aliasedName,
    false,
    type: DriftSqlType.string,
    requiredDuringInsert: true,
    defaultConstraints: GeneratedColumn.constraintIsAlways(
      'REFERENCES kitty_slots (id) ON DELETE CASCADE',
    ),
  );
  static const VerificationMeta _memberIdMeta = const VerificationMeta(
    'memberId',
  );
  @override
  late final GeneratedColumn<String> memberId = GeneratedColumn<String>(
    'member_id',
    aliasedName,
    false,
    type: DriftSqlType.string,
    requiredDuringInsert: true,
    defaultConstraints: GeneratedColumn.constraintIsAlways(
      'REFERENCES members (id) ON DELETE RESTRICT',
    ),
  );
  static const VerificationMeta _shareBasisPointsMeta = const VerificationMeta(
    'shareBasisPoints',
  );
  @override
  late final GeneratedColumn<int> shareBasisPoints = GeneratedColumn<int>(
    'share_basis_points',
    aliasedName,
    false,
    type: DriftSqlType.int,
    requiredDuringInsert: true,
  );
  @override
  List<GeneratedColumn> get $columns => [
    id,
    slotId,
    memberId,
    shareBasisPoints,
  ];
  @override
  String get aliasedName => _alias ?? actualTableName;
  @override
  String get actualTableName => $name;
  static const String $name = 'slot_holders';
  @override
  VerificationContext validateIntegrity(
    Insertable<SlotHolder> instance, {
    bool isInserting = false,
  }) {
    final context = VerificationContext();
    final data = instance.toColumns(true);
    if (data.containsKey('id')) {
      context.handle(_idMeta, id.isAcceptableOrUnknown(data['id']!, _idMeta));
    } else if (isInserting) {
      context.missing(_idMeta);
    }
    if (data.containsKey('slot_id')) {
      context.handle(
        _slotIdMeta,
        slotId.isAcceptableOrUnknown(data['slot_id']!, _slotIdMeta),
      );
    } else if (isInserting) {
      context.missing(_slotIdMeta);
    }
    if (data.containsKey('member_id')) {
      context.handle(
        _memberIdMeta,
        memberId.isAcceptableOrUnknown(data['member_id']!, _memberIdMeta),
      );
    } else if (isInserting) {
      context.missing(_memberIdMeta);
    }
    if (data.containsKey('share_basis_points')) {
      context.handle(
        _shareBasisPointsMeta,
        shareBasisPoints.isAcceptableOrUnknown(
          data['share_basis_points']!,
          _shareBasisPointsMeta,
        ),
      );
    } else if (isInserting) {
      context.missing(_shareBasisPointsMeta);
    }
    return context;
  }

  @override
  Set<GeneratedColumn> get $primaryKey => {id};
  @override
  List<Set<GeneratedColumn>> get uniqueKeys => [
    {slotId, memberId},
  ];
  @override
  SlotHolder map(Map<String, dynamic> data, {String? tablePrefix}) {
    final effectivePrefix = tablePrefix != null ? '$tablePrefix.' : '';
    return SlotHolder(
      id: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}id'],
      )!,
      slotId: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}slot_id'],
      )!,
      memberId: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}member_id'],
      )!,
      shareBasisPoints: attachedDatabase.typeMapping.read(
        DriftSqlType.int,
        data['${effectivePrefix}share_basis_points'],
      )!,
    );
  }

  @override
  $SlotHoldersTable createAlias(String alias) {
    return $SlotHoldersTable(attachedDatabase, alias);
  }
}

class SlotHolder extends DataClass implements Insertable<SlotHolder> {
  final String id;
  final String slotId;
  final String memberId;
  final int shareBasisPoints;
  const SlotHolder({
    required this.id,
    required this.slotId,
    required this.memberId,
    required this.shareBasisPoints,
  });
  @override
  Map<String, Expression> toColumns(bool nullToAbsent) {
    final map = <String, Expression>{};
    map['id'] = Variable<String>(id);
    map['slot_id'] = Variable<String>(slotId);
    map['member_id'] = Variable<String>(memberId);
    map['share_basis_points'] = Variable<int>(shareBasisPoints);
    return map;
  }

  SlotHoldersCompanion toCompanion(bool nullToAbsent) {
    return SlotHoldersCompanion(
      id: Value(id),
      slotId: Value(slotId),
      memberId: Value(memberId),
      shareBasisPoints: Value(shareBasisPoints),
    );
  }

  factory SlotHolder.fromJson(
    Map<String, dynamic> json, {
    ValueSerializer? serializer,
  }) {
    serializer ??= driftRuntimeOptions.defaultSerializer;
    return SlotHolder(
      id: serializer.fromJson<String>(json['id']),
      slotId: serializer.fromJson<String>(json['slotId']),
      memberId: serializer.fromJson<String>(json['memberId']),
      shareBasisPoints: serializer.fromJson<int>(json['shareBasisPoints']),
    );
  }
  @override
  Map<String, dynamic> toJson({ValueSerializer? serializer}) {
    serializer ??= driftRuntimeOptions.defaultSerializer;
    return <String, dynamic>{
      'id': serializer.toJson<String>(id),
      'slotId': serializer.toJson<String>(slotId),
      'memberId': serializer.toJson<String>(memberId),
      'shareBasisPoints': serializer.toJson<int>(shareBasisPoints),
    };
  }

  SlotHolder copyWith({
    String? id,
    String? slotId,
    String? memberId,
    int? shareBasisPoints,
  }) => SlotHolder(
    id: id ?? this.id,
    slotId: slotId ?? this.slotId,
    memberId: memberId ?? this.memberId,
    shareBasisPoints: shareBasisPoints ?? this.shareBasisPoints,
  );
  SlotHolder copyWithCompanion(SlotHoldersCompanion data) {
    return SlotHolder(
      id: data.id.present ? data.id.value : this.id,
      slotId: data.slotId.present ? data.slotId.value : this.slotId,
      memberId: data.memberId.present ? data.memberId.value : this.memberId,
      shareBasisPoints: data.shareBasisPoints.present
          ? data.shareBasisPoints.value
          : this.shareBasisPoints,
    );
  }

  @override
  String toString() {
    return (StringBuffer('SlotHolder(')
          ..write('id: $id, ')
          ..write('slotId: $slotId, ')
          ..write('memberId: $memberId, ')
          ..write('shareBasisPoints: $shareBasisPoints')
          ..write(')'))
        .toString();
  }

  @override
  int get hashCode => Object.hash(id, slotId, memberId, shareBasisPoints);
  @override
  bool operator ==(Object other) =>
      identical(this, other) ||
      (other is SlotHolder &&
          other.id == this.id &&
          other.slotId == this.slotId &&
          other.memberId == this.memberId &&
          other.shareBasisPoints == this.shareBasisPoints);
}

class SlotHoldersCompanion extends UpdateCompanion<SlotHolder> {
  final Value<String> id;
  final Value<String> slotId;
  final Value<String> memberId;
  final Value<int> shareBasisPoints;
  final Value<int> rowid;
  const SlotHoldersCompanion({
    this.id = const Value.absent(),
    this.slotId = const Value.absent(),
    this.memberId = const Value.absent(),
    this.shareBasisPoints = const Value.absent(),
    this.rowid = const Value.absent(),
  });
  SlotHoldersCompanion.insert({
    required String id,
    required String slotId,
    required String memberId,
    required int shareBasisPoints,
    this.rowid = const Value.absent(),
  }) : id = Value(id),
       slotId = Value(slotId),
       memberId = Value(memberId),
       shareBasisPoints = Value(shareBasisPoints);
  static Insertable<SlotHolder> custom({
    Expression<String>? id,
    Expression<String>? slotId,
    Expression<String>? memberId,
    Expression<int>? shareBasisPoints,
    Expression<int>? rowid,
  }) {
    return RawValuesInsertable({
      if (id != null) 'id': id,
      if (slotId != null) 'slot_id': slotId,
      if (memberId != null) 'member_id': memberId,
      if (shareBasisPoints != null) 'share_basis_points': shareBasisPoints,
      if (rowid != null) 'rowid': rowid,
    });
  }

  SlotHoldersCompanion copyWith({
    Value<String>? id,
    Value<String>? slotId,
    Value<String>? memberId,
    Value<int>? shareBasisPoints,
    Value<int>? rowid,
  }) {
    return SlotHoldersCompanion(
      id: id ?? this.id,
      slotId: slotId ?? this.slotId,
      memberId: memberId ?? this.memberId,
      shareBasisPoints: shareBasisPoints ?? this.shareBasisPoints,
      rowid: rowid ?? this.rowid,
    );
  }

  @override
  Map<String, Expression> toColumns(bool nullToAbsent) {
    final map = <String, Expression>{};
    if (id.present) {
      map['id'] = Variable<String>(id.value);
    }
    if (slotId.present) {
      map['slot_id'] = Variable<String>(slotId.value);
    }
    if (memberId.present) {
      map['member_id'] = Variable<String>(memberId.value);
    }
    if (shareBasisPoints.present) {
      map['share_basis_points'] = Variable<int>(shareBasisPoints.value);
    }
    if (rowid.present) {
      map['rowid'] = Variable<int>(rowid.value);
    }
    return map;
  }

  @override
  String toString() {
    return (StringBuffer('SlotHoldersCompanion(')
          ..write('id: $id, ')
          ..write('slotId: $slotId, ')
          ..write('memberId: $memberId, ')
          ..write('shareBasisPoints: $shareBasisPoints, ')
          ..write('rowid: $rowid')
          ..write(')'))
        .toString();
  }
}

class $KittyCyclesTable extends KittyCycles
    with TableInfo<$KittyCyclesTable, KittyCycle> {
  @override
  final GeneratedDatabase attachedDatabase;
  final String? _alias;
  $KittyCyclesTable(this.attachedDatabase, [this._alias]);
  static const VerificationMeta _idMeta = const VerificationMeta('id');
  @override
  late final GeneratedColumn<String> id = GeneratedColumn<String>(
    'id',
    aliasedName,
    false,
    type: DriftSqlType.string,
    requiredDuringInsert: true,
  );
  static const VerificationMeta _kittyIdMeta = const VerificationMeta(
    'kittyId',
  );
  @override
  late final GeneratedColumn<String> kittyId = GeneratedColumn<String>(
    'kitty_id',
    aliasedName,
    false,
    type: DriftSqlType.string,
    requiredDuringInsert: true,
    defaultConstraints: GeneratedColumn.constraintIsAlways(
      'REFERENCES kitties (id) ON DELETE CASCADE',
    ),
  );
  static const VerificationMeta _cycleNumberMeta = const VerificationMeta(
    'cycleNumber',
  );
  @override
  late final GeneratedColumn<int> cycleNumber = GeneratedColumn<int>(
    'cycle_number',
    aliasedName,
    false,
    type: DriftSqlType.int,
    requiredDuringInsert: true,
  );
  static const VerificationMeta _dueAtMeta = const VerificationMeta('dueAt');
  @override
  late final GeneratedColumn<int> dueAt = GeneratedColumn<int>(
    'due_at',
    aliasedName,
    false,
    type: DriftSqlType.int,
    requiredDuringInsert: true,
  );
  static const VerificationMeta _isFreeInstallmentMeta = const VerificationMeta(
    'isFreeInstallment',
  );
  @override
  late final GeneratedColumn<bool> isFreeInstallment = GeneratedColumn<bool>(
    'is_free_installment',
    aliasedName,
    false,
    type: DriftSqlType.bool,
    requiredDuringInsert: false,
    defaultConstraints: GeneratedColumn.constraintIsAlways(
      'CHECK ("is_free_installment" IN (0, 1))',
    ),
    defaultValue: const Constant(false),
  );
  static const VerificationMeta _retailBonusPaiseMeta = const VerificationMeta(
    'retailBonusPaise',
  );
  @override
  late final GeneratedColumn<int> retailBonusPaise = GeneratedColumn<int>(
    'retail_bonus_paise',
    aliasedName,
    false,
    type: DriftSqlType.int,
    requiredDuringInsert: false,
    defaultValue: const Constant(0),
  );
  static const VerificationMeta _winnerMemberIdMeta = const VerificationMeta(
    'winnerMemberId',
  );
  @override
  late final GeneratedColumn<String> winnerMemberId = GeneratedColumn<String>(
    'winner_member_id',
    aliasedName,
    true,
    type: DriftSqlType.string,
    requiredDuringInsert: false,
    defaultConstraints: GeneratedColumn.constraintIsAlways(
      'REFERENCES members (id) ON DELETE RESTRICT',
    ),
  );
  static const VerificationMeta _winnerSlotIdMeta = const VerificationMeta(
    'winnerSlotId',
  );
  @override
  late final GeneratedColumn<String> winnerSlotId = GeneratedColumn<String>(
    'winner_slot_id',
    aliasedName,
    true,
    type: DriftSqlType.string,
    requiredDuringInsert: false,
    defaultConstraints: GeneratedColumn.constraintIsAlways(
      'REFERENCES kitty_slots (id) ON DELETE RESTRICT',
    ),
  );
  static const VerificationMeta _bidDiscountPaiseMeta = const VerificationMeta(
    'bidDiscountPaise',
  );
  @override
  late final GeneratedColumn<int> bidDiscountPaise = GeneratedColumn<int>(
    'bid_discount_paise',
    aliasedName,
    true,
    type: DriftSqlType.int,
    requiredDuringInsert: false,
  );
  static const VerificationMeta _commissionPaiseMeta = const VerificationMeta(
    'commissionPaise',
  );
  @override
  late final GeneratedColumn<int> commissionPaise = GeneratedColumn<int>(
    'commission_paise',
    aliasedName,
    true,
    type: DriftSqlType.int,
    requiredDuringInsert: false,
  );
  static const VerificationMeta _payoutPaiseMeta = const VerificationMeta(
    'payoutPaise',
  );
  @override
  late final GeneratedColumn<int> payoutPaise = GeneratedColumn<int>(
    'payout_paise',
    aliasedName,
    true,
    type: DriftSqlType.int,
    requiredDuringInsert: false,
  );
  static const VerificationMeta _payoutStatusMeta = const VerificationMeta(
    'payoutStatus',
  );
  @override
  late final GeneratedColumn<String> payoutStatus = GeneratedColumn<String>(
    'payout_status',
    aliasedName,
    false,
    type: DriftSqlType.string,
    requiredDuringInsert: false,
    defaultValue: const Constant('pending'),
  );
  static const VerificationMeta _payoutAtMeta = const VerificationMeta(
    'payoutAt',
  );
  @override
  late final GeneratedColumn<int> payoutAt = GeneratedColumn<int>(
    'payout_at',
    aliasedName,
    true,
    type: DriftSqlType.int,
    requiredDuringInsert: false,
  );
  @override
  List<GeneratedColumn> get $columns => [
    id,
    kittyId,
    cycleNumber,
    dueAt,
    isFreeInstallment,
    retailBonusPaise,
    winnerMemberId,
    winnerSlotId,
    bidDiscountPaise,
    commissionPaise,
    payoutPaise,
    payoutStatus,
    payoutAt,
  ];
  @override
  String get aliasedName => _alias ?? actualTableName;
  @override
  String get actualTableName => $name;
  static const String $name = 'kitty_cycles';
  @override
  VerificationContext validateIntegrity(
    Insertable<KittyCycle> instance, {
    bool isInserting = false,
  }) {
    final context = VerificationContext();
    final data = instance.toColumns(true);
    if (data.containsKey('id')) {
      context.handle(_idMeta, id.isAcceptableOrUnknown(data['id']!, _idMeta));
    } else if (isInserting) {
      context.missing(_idMeta);
    }
    if (data.containsKey('kitty_id')) {
      context.handle(
        _kittyIdMeta,
        kittyId.isAcceptableOrUnknown(data['kitty_id']!, _kittyIdMeta),
      );
    } else if (isInserting) {
      context.missing(_kittyIdMeta);
    }
    if (data.containsKey('cycle_number')) {
      context.handle(
        _cycleNumberMeta,
        cycleNumber.isAcceptableOrUnknown(
          data['cycle_number']!,
          _cycleNumberMeta,
        ),
      );
    } else if (isInserting) {
      context.missing(_cycleNumberMeta);
    }
    if (data.containsKey('due_at')) {
      context.handle(
        _dueAtMeta,
        dueAt.isAcceptableOrUnknown(data['due_at']!, _dueAtMeta),
      );
    } else if (isInserting) {
      context.missing(_dueAtMeta);
    }
    if (data.containsKey('is_free_installment')) {
      context.handle(
        _isFreeInstallmentMeta,
        isFreeInstallment.isAcceptableOrUnknown(
          data['is_free_installment']!,
          _isFreeInstallmentMeta,
        ),
      );
    }
    if (data.containsKey('retail_bonus_paise')) {
      context.handle(
        _retailBonusPaiseMeta,
        retailBonusPaise.isAcceptableOrUnknown(
          data['retail_bonus_paise']!,
          _retailBonusPaiseMeta,
        ),
      );
    }
    if (data.containsKey('winner_member_id')) {
      context.handle(
        _winnerMemberIdMeta,
        winnerMemberId.isAcceptableOrUnknown(
          data['winner_member_id']!,
          _winnerMemberIdMeta,
        ),
      );
    }
    if (data.containsKey('winner_slot_id')) {
      context.handle(
        _winnerSlotIdMeta,
        winnerSlotId.isAcceptableOrUnknown(
          data['winner_slot_id']!,
          _winnerSlotIdMeta,
        ),
      );
    }
    if (data.containsKey('bid_discount_paise')) {
      context.handle(
        _bidDiscountPaiseMeta,
        bidDiscountPaise.isAcceptableOrUnknown(
          data['bid_discount_paise']!,
          _bidDiscountPaiseMeta,
        ),
      );
    }
    if (data.containsKey('commission_paise')) {
      context.handle(
        _commissionPaiseMeta,
        commissionPaise.isAcceptableOrUnknown(
          data['commission_paise']!,
          _commissionPaiseMeta,
        ),
      );
    }
    if (data.containsKey('payout_paise')) {
      context.handle(
        _payoutPaiseMeta,
        payoutPaise.isAcceptableOrUnknown(
          data['payout_paise']!,
          _payoutPaiseMeta,
        ),
      );
    }
    if (data.containsKey('payout_status')) {
      context.handle(
        _payoutStatusMeta,
        payoutStatus.isAcceptableOrUnknown(
          data['payout_status']!,
          _payoutStatusMeta,
        ),
      );
    }
    if (data.containsKey('payout_at')) {
      context.handle(
        _payoutAtMeta,
        payoutAt.isAcceptableOrUnknown(data['payout_at']!, _payoutAtMeta),
      );
    }
    return context;
  }

  @override
  Set<GeneratedColumn> get $primaryKey => {id};
  @override
  List<Set<GeneratedColumn>> get uniqueKeys => [
    {kittyId, cycleNumber},
  ];
  @override
  KittyCycle map(Map<String, dynamic> data, {String? tablePrefix}) {
    final effectivePrefix = tablePrefix != null ? '$tablePrefix.' : '';
    return KittyCycle(
      id: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}id'],
      )!,
      kittyId: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}kitty_id'],
      )!,
      cycleNumber: attachedDatabase.typeMapping.read(
        DriftSqlType.int,
        data['${effectivePrefix}cycle_number'],
      )!,
      dueAt: attachedDatabase.typeMapping.read(
        DriftSqlType.int,
        data['${effectivePrefix}due_at'],
      )!,
      isFreeInstallment: attachedDatabase.typeMapping.read(
        DriftSqlType.bool,
        data['${effectivePrefix}is_free_installment'],
      )!,
      retailBonusPaise: attachedDatabase.typeMapping.read(
        DriftSqlType.int,
        data['${effectivePrefix}retail_bonus_paise'],
      )!,
      winnerMemberId: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}winner_member_id'],
      ),
      winnerSlotId: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}winner_slot_id'],
      ),
      bidDiscountPaise: attachedDatabase.typeMapping.read(
        DriftSqlType.int,
        data['${effectivePrefix}bid_discount_paise'],
      ),
      commissionPaise: attachedDatabase.typeMapping.read(
        DriftSqlType.int,
        data['${effectivePrefix}commission_paise'],
      ),
      payoutPaise: attachedDatabase.typeMapping.read(
        DriftSqlType.int,
        data['${effectivePrefix}payout_paise'],
      ),
      payoutStatus: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}payout_status'],
      )!,
      payoutAt: attachedDatabase.typeMapping.read(
        DriftSqlType.int,
        data['${effectivePrefix}payout_at'],
      ),
    );
  }

  @override
  $KittyCyclesTable createAlias(String alias) {
    return $KittyCyclesTable(attachedDatabase, alias);
  }
}

class KittyCycle extends DataClass implements Insertable<KittyCycle> {
  final String id;
  final String kittyId;
  final int cycleNumber;
  final int dueAt;
  final bool isFreeInstallment;
  final int retailBonusPaise;
  final String? winnerMemberId;
  final String? winnerSlotId;
  final int? bidDiscountPaise;
  final int? commissionPaise;
  final int? payoutPaise;
  final String payoutStatus;
  final int? payoutAt;
  const KittyCycle({
    required this.id,
    required this.kittyId,
    required this.cycleNumber,
    required this.dueAt,
    required this.isFreeInstallment,
    required this.retailBonusPaise,
    this.winnerMemberId,
    this.winnerSlotId,
    this.bidDiscountPaise,
    this.commissionPaise,
    this.payoutPaise,
    required this.payoutStatus,
    this.payoutAt,
  });
  @override
  Map<String, Expression> toColumns(bool nullToAbsent) {
    final map = <String, Expression>{};
    map['id'] = Variable<String>(id);
    map['kitty_id'] = Variable<String>(kittyId);
    map['cycle_number'] = Variable<int>(cycleNumber);
    map['due_at'] = Variable<int>(dueAt);
    map['is_free_installment'] = Variable<bool>(isFreeInstallment);
    map['retail_bonus_paise'] = Variable<int>(retailBonusPaise);
    if (!nullToAbsent || winnerMemberId != null) {
      map['winner_member_id'] = Variable<String>(winnerMemberId);
    }
    if (!nullToAbsent || winnerSlotId != null) {
      map['winner_slot_id'] = Variable<String>(winnerSlotId);
    }
    if (!nullToAbsent || bidDiscountPaise != null) {
      map['bid_discount_paise'] = Variable<int>(bidDiscountPaise);
    }
    if (!nullToAbsent || commissionPaise != null) {
      map['commission_paise'] = Variable<int>(commissionPaise);
    }
    if (!nullToAbsent || payoutPaise != null) {
      map['payout_paise'] = Variable<int>(payoutPaise);
    }
    map['payout_status'] = Variable<String>(payoutStatus);
    if (!nullToAbsent || payoutAt != null) {
      map['payout_at'] = Variable<int>(payoutAt);
    }
    return map;
  }

  KittyCyclesCompanion toCompanion(bool nullToAbsent) {
    return KittyCyclesCompanion(
      id: Value(id),
      kittyId: Value(kittyId),
      cycleNumber: Value(cycleNumber),
      dueAt: Value(dueAt),
      isFreeInstallment: Value(isFreeInstallment),
      retailBonusPaise: Value(retailBonusPaise),
      winnerMemberId: winnerMemberId == null && nullToAbsent
          ? const Value.absent()
          : Value(winnerMemberId),
      winnerSlotId: winnerSlotId == null && nullToAbsent
          ? const Value.absent()
          : Value(winnerSlotId),
      bidDiscountPaise: bidDiscountPaise == null && nullToAbsent
          ? const Value.absent()
          : Value(bidDiscountPaise),
      commissionPaise: commissionPaise == null && nullToAbsent
          ? const Value.absent()
          : Value(commissionPaise),
      payoutPaise: payoutPaise == null && nullToAbsent
          ? const Value.absent()
          : Value(payoutPaise),
      payoutStatus: Value(payoutStatus),
      payoutAt: payoutAt == null && nullToAbsent
          ? const Value.absent()
          : Value(payoutAt),
    );
  }

  factory KittyCycle.fromJson(
    Map<String, dynamic> json, {
    ValueSerializer? serializer,
  }) {
    serializer ??= driftRuntimeOptions.defaultSerializer;
    return KittyCycle(
      id: serializer.fromJson<String>(json['id']),
      kittyId: serializer.fromJson<String>(json['kittyId']),
      cycleNumber: serializer.fromJson<int>(json['cycleNumber']),
      dueAt: serializer.fromJson<int>(json['dueAt']),
      isFreeInstallment: serializer.fromJson<bool>(json['isFreeInstallment']),
      retailBonusPaise: serializer.fromJson<int>(json['retailBonusPaise']),
      winnerMemberId: serializer.fromJson<String?>(json['winnerMemberId']),
      winnerSlotId: serializer.fromJson<String?>(json['winnerSlotId']),
      bidDiscountPaise: serializer.fromJson<int?>(json['bidDiscountPaise']),
      commissionPaise: serializer.fromJson<int?>(json['commissionPaise']),
      payoutPaise: serializer.fromJson<int?>(json['payoutPaise']),
      payoutStatus: serializer.fromJson<String>(json['payoutStatus']),
      payoutAt: serializer.fromJson<int?>(json['payoutAt']),
    );
  }
  @override
  Map<String, dynamic> toJson({ValueSerializer? serializer}) {
    serializer ??= driftRuntimeOptions.defaultSerializer;
    return <String, dynamic>{
      'id': serializer.toJson<String>(id),
      'kittyId': serializer.toJson<String>(kittyId),
      'cycleNumber': serializer.toJson<int>(cycleNumber),
      'dueAt': serializer.toJson<int>(dueAt),
      'isFreeInstallment': serializer.toJson<bool>(isFreeInstallment),
      'retailBonusPaise': serializer.toJson<int>(retailBonusPaise),
      'winnerMemberId': serializer.toJson<String?>(winnerMemberId),
      'winnerSlotId': serializer.toJson<String?>(winnerSlotId),
      'bidDiscountPaise': serializer.toJson<int?>(bidDiscountPaise),
      'commissionPaise': serializer.toJson<int?>(commissionPaise),
      'payoutPaise': serializer.toJson<int?>(payoutPaise),
      'payoutStatus': serializer.toJson<String>(payoutStatus),
      'payoutAt': serializer.toJson<int?>(payoutAt),
    };
  }

  KittyCycle copyWith({
    String? id,
    String? kittyId,
    int? cycleNumber,
    int? dueAt,
    bool? isFreeInstallment,
    int? retailBonusPaise,
    Value<String?> winnerMemberId = const Value.absent(),
    Value<String?> winnerSlotId = const Value.absent(),
    Value<int?> bidDiscountPaise = const Value.absent(),
    Value<int?> commissionPaise = const Value.absent(),
    Value<int?> payoutPaise = const Value.absent(),
    String? payoutStatus,
    Value<int?> payoutAt = const Value.absent(),
  }) => KittyCycle(
    id: id ?? this.id,
    kittyId: kittyId ?? this.kittyId,
    cycleNumber: cycleNumber ?? this.cycleNumber,
    dueAt: dueAt ?? this.dueAt,
    isFreeInstallment: isFreeInstallment ?? this.isFreeInstallment,
    retailBonusPaise: retailBonusPaise ?? this.retailBonusPaise,
    winnerMemberId: winnerMemberId.present
        ? winnerMemberId.value
        : this.winnerMemberId,
    winnerSlotId: winnerSlotId.present ? winnerSlotId.value : this.winnerSlotId,
    bidDiscountPaise: bidDiscountPaise.present
        ? bidDiscountPaise.value
        : this.bidDiscountPaise,
    commissionPaise: commissionPaise.present
        ? commissionPaise.value
        : this.commissionPaise,
    payoutPaise: payoutPaise.present ? payoutPaise.value : this.payoutPaise,
    payoutStatus: payoutStatus ?? this.payoutStatus,
    payoutAt: payoutAt.present ? payoutAt.value : this.payoutAt,
  );
  KittyCycle copyWithCompanion(KittyCyclesCompanion data) {
    return KittyCycle(
      id: data.id.present ? data.id.value : this.id,
      kittyId: data.kittyId.present ? data.kittyId.value : this.kittyId,
      cycleNumber: data.cycleNumber.present
          ? data.cycleNumber.value
          : this.cycleNumber,
      dueAt: data.dueAt.present ? data.dueAt.value : this.dueAt,
      isFreeInstallment: data.isFreeInstallment.present
          ? data.isFreeInstallment.value
          : this.isFreeInstallment,
      retailBonusPaise: data.retailBonusPaise.present
          ? data.retailBonusPaise.value
          : this.retailBonusPaise,
      winnerMemberId: data.winnerMemberId.present
          ? data.winnerMemberId.value
          : this.winnerMemberId,
      winnerSlotId: data.winnerSlotId.present
          ? data.winnerSlotId.value
          : this.winnerSlotId,
      bidDiscountPaise: data.bidDiscountPaise.present
          ? data.bidDiscountPaise.value
          : this.bidDiscountPaise,
      commissionPaise: data.commissionPaise.present
          ? data.commissionPaise.value
          : this.commissionPaise,
      payoutPaise: data.payoutPaise.present
          ? data.payoutPaise.value
          : this.payoutPaise,
      payoutStatus: data.payoutStatus.present
          ? data.payoutStatus.value
          : this.payoutStatus,
      payoutAt: data.payoutAt.present ? data.payoutAt.value : this.payoutAt,
    );
  }

  @override
  String toString() {
    return (StringBuffer('KittyCycle(')
          ..write('id: $id, ')
          ..write('kittyId: $kittyId, ')
          ..write('cycleNumber: $cycleNumber, ')
          ..write('dueAt: $dueAt, ')
          ..write('isFreeInstallment: $isFreeInstallment, ')
          ..write('retailBonusPaise: $retailBonusPaise, ')
          ..write('winnerMemberId: $winnerMemberId, ')
          ..write('winnerSlotId: $winnerSlotId, ')
          ..write('bidDiscountPaise: $bidDiscountPaise, ')
          ..write('commissionPaise: $commissionPaise, ')
          ..write('payoutPaise: $payoutPaise, ')
          ..write('payoutStatus: $payoutStatus, ')
          ..write('payoutAt: $payoutAt')
          ..write(')'))
        .toString();
  }

  @override
  int get hashCode => Object.hash(
    id,
    kittyId,
    cycleNumber,
    dueAt,
    isFreeInstallment,
    retailBonusPaise,
    winnerMemberId,
    winnerSlotId,
    bidDiscountPaise,
    commissionPaise,
    payoutPaise,
    payoutStatus,
    payoutAt,
  );
  @override
  bool operator ==(Object other) =>
      identical(this, other) ||
      (other is KittyCycle &&
          other.id == this.id &&
          other.kittyId == this.kittyId &&
          other.cycleNumber == this.cycleNumber &&
          other.dueAt == this.dueAt &&
          other.isFreeInstallment == this.isFreeInstallment &&
          other.retailBonusPaise == this.retailBonusPaise &&
          other.winnerMemberId == this.winnerMemberId &&
          other.winnerSlotId == this.winnerSlotId &&
          other.bidDiscountPaise == this.bidDiscountPaise &&
          other.commissionPaise == this.commissionPaise &&
          other.payoutPaise == this.payoutPaise &&
          other.payoutStatus == this.payoutStatus &&
          other.payoutAt == this.payoutAt);
}

class KittyCyclesCompanion extends UpdateCompanion<KittyCycle> {
  final Value<String> id;
  final Value<String> kittyId;
  final Value<int> cycleNumber;
  final Value<int> dueAt;
  final Value<bool> isFreeInstallment;
  final Value<int> retailBonusPaise;
  final Value<String?> winnerMemberId;
  final Value<String?> winnerSlotId;
  final Value<int?> bidDiscountPaise;
  final Value<int?> commissionPaise;
  final Value<int?> payoutPaise;
  final Value<String> payoutStatus;
  final Value<int?> payoutAt;
  final Value<int> rowid;
  const KittyCyclesCompanion({
    this.id = const Value.absent(),
    this.kittyId = const Value.absent(),
    this.cycleNumber = const Value.absent(),
    this.dueAt = const Value.absent(),
    this.isFreeInstallment = const Value.absent(),
    this.retailBonusPaise = const Value.absent(),
    this.winnerMemberId = const Value.absent(),
    this.winnerSlotId = const Value.absent(),
    this.bidDiscountPaise = const Value.absent(),
    this.commissionPaise = const Value.absent(),
    this.payoutPaise = const Value.absent(),
    this.payoutStatus = const Value.absent(),
    this.payoutAt = const Value.absent(),
    this.rowid = const Value.absent(),
  });
  KittyCyclesCompanion.insert({
    required String id,
    required String kittyId,
    required int cycleNumber,
    required int dueAt,
    this.isFreeInstallment = const Value.absent(),
    this.retailBonusPaise = const Value.absent(),
    this.winnerMemberId = const Value.absent(),
    this.winnerSlotId = const Value.absent(),
    this.bidDiscountPaise = const Value.absent(),
    this.commissionPaise = const Value.absent(),
    this.payoutPaise = const Value.absent(),
    this.payoutStatus = const Value.absent(),
    this.payoutAt = const Value.absent(),
    this.rowid = const Value.absent(),
  }) : id = Value(id),
       kittyId = Value(kittyId),
       cycleNumber = Value(cycleNumber),
       dueAt = Value(dueAt);
  static Insertable<KittyCycle> custom({
    Expression<String>? id,
    Expression<String>? kittyId,
    Expression<int>? cycleNumber,
    Expression<int>? dueAt,
    Expression<bool>? isFreeInstallment,
    Expression<int>? retailBonusPaise,
    Expression<String>? winnerMemberId,
    Expression<String>? winnerSlotId,
    Expression<int>? bidDiscountPaise,
    Expression<int>? commissionPaise,
    Expression<int>? payoutPaise,
    Expression<String>? payoutStatus,
    Expression<int>? payoutAt,
    Expression<int>? rowid,
  }) {
    return RawValuesInsertable({
      if (id != null) 'id': id,
      if (kittyId != null) 'kitty_id': kittyId,
      if (cycleNumber != null) 'cycle_number': cycleNumber,
      if (dueAt != null) 'due_at': dueAt,
      if (isFreeInstallment != null) 'is_free_installment': isFreeInstallment,
      if (retailBonusPaise != null) 'retail_bonus_paise': retailBonusPaise,
      if (winnerMemberId != null) 'winner_member_id': winnerMemberId,
      if (winnerSlotId != null) 'winner_slot_id': winnerSlotId,
      if (bidDiscountPaise != null) 'bid_discount_paise': bidDiscountPaise,
      if (commissionPaise != null) 'commission_paise': commissionPaise,
      if (payoutPaise != null) 'payout_paise': payoutPaise,
      if (payoutStatus != null) 'payout_status': payoutStatus,
      if (payoutAt != null) 'payout_at': payoutAt,
      if (rowid != null) 'rowid': rowid,
    });
  }

  KittyCyclesCompanion copyWith({
    Value<String>? id,
    Value<String>? kittyId,
    Value<int>? cycleNumber,
    Value<int>? dueAt,
    Value<bool>? isFreeInstallment,
    Value<int>? retailBonusPaise,
    Value<String?>? winnerMemberId,
    Value<String?>? winnerSlotId,
    Value<int?>? bidDiscountPaise,
    Value<int?>? commissionPaise,
    Value<int?>? payoutPaise,
    Value<String>? payoutStatus,
    Value<int?>? payoutAt,
    Value<int>? rowid,
  }) {
    return KittyCyclesCompanion(
      id: id ?? this.id,
      kittyId: kittyId ?? this.kittyId,
      cycleNumber: cycleNumber ?? this.cycleNumber,
      dueAt: dueAt ?? this.dueAt,
      isFreeInstallment: isFreeInstallment ?? this.isFreeInstallment,
      retailBonusPaise: retailBonusPaise ?? this.retailBonusPaise,
      winnerMemberId: winnerMemberId ?? this.winnerMemberId,
      winnerSlotId: winnerSlotId ?? this.winnerSlotId,
      bidDiscountPaise: bidDiscountPaise ?? this.bidDiscountPaise,
      commissionPaise: commissionPaise ?? this.commissionPaise,
      payoutPaise: payoutPaise ?? this.payoutPaise,
      payoutStatus: payoutStatus ?? this.payoutStatus,
      payoutAt: payoutAt ?? this.payoutAt,
      rowid: rowid ?? this.rowid,
    );
  }

  @override
  Map<String, Expression> toColumns(bool nullToAbsent) {
    final map = <String, Expression>{};
    if (id.present) {
      map['id'] = Variable<String>(id.value);
    }
    if (kittyId.present) {
      map['kitty_id'] = Variable<String>(kittyId.value);
    }
    if (cycleNumber.present) {
      map['cycle_number'] = Variable<int>(cycleNumber.value);
    }
    if (dueAt.present) {
      map['due_at'] = Variable<int>(dueAt.value);
    }
    if (isFreeInstallment.present) {
      map['is_free_installment'] = Variable<bool>(isFreeInstallment.value);
    }
    if (retailBonusPaise.present) {
      map['retail_bonus_paise'] = Variable<int>(retailBonusPaise.value);
    }
    if (winnerMemberId.present) {
      map['winner_member_id'] = Variable<String>(winnerMemberId.value);
    }
    if (winnerSlotId.present) {
      map['winner_slot_id'] = Variable<String>(winnerSlotId.value);
    }
    if (bidDiscountPaise.present) {
      map['bid_discount_paise'] = Variable<int>(bidDiscountPaise.value);
    }
    if (commissionPaise.present) {
      map['commission_paise'] = Variable<int>(commissionPaise.value);
    }
    if (payoutPaise.present) {
      map['payout_paise'] = Variable<int>(payoutPaise.value);
    }
    if (payoutStatus.present) {
      map['payout_status'] = Variable<String>(payoutStatus.value);
    }
    if (payoutAt.present) {
      map['payout_at'] = Variable<int>(payoutAt.value);
    }
    if (rowid.present) {
      map['rowid'] = Variable<int>(rowid.value);
    }
    return map;
  }

  @override
  String toString() {
    return (StringBuffer('KittyCyclesCompanion(')
          ..write('id: $id, ')
          ..write('kittyId: $kittyId, ')
          ..write('cycleNumber: $cycleNumber, ')
          ..write('dueAt: $dueAt, ')
          ..write('isFreeInstallment: $isFreeInstallment, ')
          ..write('retailBonusPaise: $retailBonusPaise, ')
          ..write('winnerMemberId: $winnerMemberId, ')
          ..write('winnerSlotId: $winnerSlotId, ')
          ..write('bidDiscountPaise: $bidDiscountPaise, ')
          ..write('commissionPaise: $commissionPaise, ')
          ..write('payoutPaise: $payoutPaise, ')
          ..write('payoutStatus: $payoutStatus, ')
          ..write('payoutAt: $payoutAt, ')
          ..write('rowid: $rowid')
          ..write(')'))
        .toString();
  }
}

class $InstallmentDuesTable extends InstallmentDues
    with TableInfo<$InstallmentDuesTable, InstallmentDue> {
  @override
  final GeneratedDatabase attachedDatabase;
  final String? _alias;
  $InstallmentDuesTable(this.attachedDatabase, [this._alias]);
  static const VerificationMeta _idMeta = const VerificationMeta('id');
  @override
  late final GeneratedColumn<String> id = GeneratedColumn<String>(
    'id',
    aliasedName,
    false,
    type: DriftSqlType.string,
    requiredDuringInsert: true,
  );
  static const VerificationMeta _cycleIdMeta = const VerificationMeta(
    'cycleId',
  );
  @override
  late final GeneratedColumn<String> cycleId = GeneratedColumn<String>(
    'cycle_id',
    aliasedName,
    false,
    type: DriftSqlType.string,
    requiredDuringInsert: true,
    defaultConstraints: GeneratedColumn.constraintIsAlways(
      'REFERENCES kitty_cycles (id) ON DELETE CASCADE',
    ),
  );
  static const VerificationMeta _slotHolderIdMeta = const VerificationMeta(
    'slotHolderId',
  );
  @override
  late final GeneratedColumn<String> slotHolderId = GeneratedColumn<String>(
    'slot_holder_id',
    aliasedName,
    false,
    type: DriftSqlType.string,
    requiredDuringInsert: true,
    defaultConstraints: GeneratedColumn.constraintIsAlways(
      'REFERENCES slot_holders (id) ON DELETE RESTRICT',
    ),
  );
  static const VerificationMeta _amountPaiseMeta = const VerificationMeta(
    'amountPaise',
  );
  @override
  late final GeneratedColumn<int> amountPaise = GeneratedColumn<int>(
    'amount_paise',
    aliasedName,
    false,
    type: DriftSqlType.int,
    requiredDuringInsert: true,
  );
  static const VerificationMeta _penaltyPaiseMeta = const VerificationMeta(
    'penaltyPaise',
  );
  @override
  late final GeneratedColumn<int> penaltyPaise = GeneratedColumn<int>(
    'penalty_paise',
    aliasedName,
    false,
    type: DriftSqlType.int,
    requiredDuringInsert: false,
    defaultValue: const Constant(0),
  );
  static const VerificationMeta _dividendCreditPaiseMeta =
      const VerificationMeta('dividendCreditPaise');
  @override
  late final GeneratedColumn<int> dividendCreditPaise = GeneratedColumn<int>(
    'dividend_credit_paise',
    aliasedName,
    false,
    type: DriftSqlType.int,
    requiredDuringInsert: false,
    defaultValue: const Constant(0),
  );
  @override
  List<GeneratedColumn> get $columns => [
    id,
    cycleId,
    slotHolderId,
    amountPaise,
    penaltyPaise,
    dividendCreditPaise,
  ];
  @override
  String get aliasedName => _alias ?? actualTableName;
  @override
  String get actualTableName => $name;
  static const String $name = 'installment_dues';
  @override
  VerificationContext validateIntegrity(
    Insertable<InstallmentDue> instance, {
    bool isInserting = false,
  }) {
    final context = VerificationContext();
    final data = instance.toColumns(true);
    if (data.containsKey('id')) {
      context.handle(_idMeta, id.isAcceptableOrUnknown(data['id']!, _idMeta));
    } else if (isInserting) {
      context.missing(_idMeta);
    }
    if (data.containsKey('cycle_id')) {
      context.handle(
        _cycleIdMeta,
        cycleId.isAcceptableOrUnknown(data['cycle_id']!, _cycleIdMeta),
      );
    } else if (isInserting) {
      context.missing(_cycleIdMeta);
    }
    if (data.containsKey('slot_holder_id')) {
      context.handle(
        _slotHolderIdMeta,
        slotHolderId.isAcceptableOrUnknown(
          data['slot_holder_id']!,
          _slotHolderIdMeta,
        ),
      );
    } else if (isInserting) {
      context.missing(_slotHolderIdMeta);
    }
    if (data.containsKey('amount_paise')) {
      context.handle(
        _amountPaiseMeta,
        amountPaise.isAcceptableOrUnknown(
          data['amount_paise']!,
          _amountPaiseMeta,
        ),
      );
    } else if (isInserting) {
      context.missing(_amountPaiseMeta);
    }
    if (data.containsKey('penalty_paise')) {
      context.handle(
        _penaltyPaiseMeta,
        penaltyPaise.isAcceptableOrUnknown(
          data['penalty_paise']!,
          _penaltyPaiseMeta,
        ),
      );
    }
    if (data.containsKey('dividend_credit_paise')) {
      context.handle(
        _dividendCreditPaiseMeta,
        dividendCreditPaise.isAcceptableOrUnknown(
          data['dividend_credit_paise']!,
          _dividendCreditPaiseMeta,
        ),
      );
    }
    return context;
  }

  @override
  Set<GeneratedColumn> get $primaryKey => {id};
  @override
  List<Set<GeneratedColumn>> get uniqueKeys => [
    {cycleId, slotHolderId},
  ];
  @override
  InstallmentDue map(Map<String, dynamic> data, {String? tablePrefix}) {
    final effectivePrefix = tablePrefix != null ? '$tablePrefix.' : '';
    return InstallmentDue(
      id: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}id'],
      )!,
      cycleId: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}cycle_id'],
      )!,
      slotHolderId: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}slot_holder_id'],
      )!,
      amountPaise: attachedDatabase.typeMapping.read(
        DriftSqlType.int,
        data['${effectivePrefix}amount_paise'],
      )!,
      penaltyPaise: attachedDatabase.typeMapping.read(
        DriftSqlType.int,
        data['${effectivePrefix}penalty_paise'],
      )!,
      dividendCreditPaise: attachedDatabase.typeMapping.read(
        DriftSqlType.int,
        data['${effectivePrefix}dividend_credit_paise'],
      )!,
    );
  }

  @override
  $InstallmentDuesTable createAlias(String alias) {
    return $InstallmentDuesTable(attachedDatabase, alias);
  }
}

class InstallmentDue extends DataClass implements Insertable<InstallmentDue> {
  final String id;
  final String cycleId;
  final String slotHolderId;
  final int amountPaise;
  final int penaltyPaise;
  final int dividendCreditPaise;
  const InstallmentDue({
    required this.id,
    required this.cycleId,
    required this.slotHolderId,
    required this.amountPaise,
    required this.penaltyPaise,
    required this.dividendCreditPaise,
  });
  @override
  Map<String, Expression> toColumns(bool nullToAbsent) {
    final map = <String, Expression>{};
    map['id'] = Variable<String>(id);
    map['cycle_id'] = Variable<String>(cycleId);
    map['slot_holder_id'] = Variable<String>(slotHolderId);
    map['amount_paise'] = Variable<int>(amountPaise);
    map['penalty_paise'] = Variable<int>(penaltyPaise);
    map['dividend_credit_paise'] = Variable<int>(dividendCreditPaise);
    return map;
  }

  InstallmentDuesCompanion toCompanion(bool nullToAbsent) {
    return InstallmentDuesCompanion(
      id: Value(id),
      cycleId: Value(cycleId),
      slotHolderId: Value(slotHolderId),
      amountPaise: Value(amountPaise),
      penaltyPaise: Value(penaltyPaise),
      dividendCreditPaise: Value(dividendCreditPaise),
    );
  }

  factory InstallmentDue.fromJson(
    Map<String, dynamic> json, {
    ValueSerializer? serializer,
  }) {
    serializer ??= driftRuntimeOptions.defaultSerializer;
    return InstallmentDue(
      id: serializer.fromJson<String>(json['id']),
      cycleId: serializer.fromJson<String>(json['cycleId']),
      slotHolderId: serializer.fromJson<String>(json['slotHolderId']),
      amountPaise: serializer.fromJson<int>(json['amountPaise']),
      penaltyPaise: serializer.fromJson<int>(json['penaltyPaise']),
      dividendCreditPaise: serializer.fromJson<int>(
        json['dividendCreditPaise'],
      ),
    );
  }
  @override
  Map<String, dynamic> toJson({ValueSerializer? serializer}) {
    serializer ??= driftRuntimeOptions.defaultSerializer;
    return <String, dynamic>{
      'id': serializer.toJson<String>(id),
      'cycleId': serializer.toJson<String>(cycleId),
      'slotHolderId': serializer.toJson<String>(slotHolderId),
      'amountPaise': serializer.toJson<int>(amountPaise),
      'penaltyPaise': serializer.toJson<int>(penaltyPaise),
      'dividendCreditPaise': serializer.toJson<int>(dividendCreditPaise),
    };
  }

  InstallmentDue copyWith({
    String? id,
    String? cycleId,
    String? slotHolderId,
    int? amountPaise,
    int? penaltyPaise,
    int? dividendCreditPaise,
  }) => InstallmentDue(
    id: id ?? this.id,
    cycleId: cycleId ?? this.cycleId,
    slotHolderId: slotHolderId ?? this.slotHolderId,
    amountPaise: amountPaise ?? this.amountPaise,
    penaltyPaise: penaltyPaise ?? this.penaltyPaise,
    dividendCreditPaise: dividendCreditPaise ?? this.dividendCreditPaise,
  );
  InstallmentDue copyWithCompanion(InstallmentDuesCompanion data) {
    return InstallmentDue(
      id: data.id.present ? data.id.value : this.id,
      cycleId: data.cycleId.present ? data.cycleId.value : this.cycleId,
      slotHolderId: data.slotHolderId.present
          ? data.slotHolderId.value
          : this.slotHolderId,
      amountPaise: data.amountPaise.present
          ? data.amountPaise.value
          : this.amountPaise,
      penaltyPaise: data.penaltyPaise.present
          ? data.penaltyPaise.value
          : this.penaltyPaise,
      dividendCreditPaise: data.dividendCreditPaise.present
          ? data.dividendCreditPaise.value
          : this.dividendCreditPaise,
    );
  }

  @override
  String toString() {
    return (StringBuffer('InstallmentDue(')
          ..write('id: $id, ')
          ..write('cycleId: $cycleId, ')
          ..write('slotHolderId: $slotHolderId, ')
          ..write('amountPaise: $amountPaise, ')
          ..write('penaltyPaise: $penaltyPaise, ')
          ..write('dividendCreditPaise: $dividendCreditPaise')
          ..write(')'))
        .toString();
  }

  @override
  int get hashCode => Object.hash(
    id,
    cycleId,
    slotHolderId,
    amountPaise,
    penaltyPaise,
    dividendCreditPaise,
  );
  @override
  bool operator ==(Object other) =>
      identical(this, other) ||
      (other is InstallmentDue &&
          other.id == this.id &&
          other.cycleId == this.cycleId &&
          other.slotHolderId == this.slotHolderId &&
          other.amountPaise == this.amountPaise &&
          other.penaltyPaise == this.penaltyPaise &&
          other.dividendCreditPaise == this.dividendCreditPaise);
}

class InstallmentDuesCompanion extends UpdateCompanion<InstallmentDue> {
  final Value<String> id;
  final Value<String> cycleId;
  final Value<String> slotHolderId;
  final Value<int> amountPaise;
  final Value<int> penaltyPaise;
  final Value<int> dividendCreditPaise;
  final Value<int> rowid;
  const InstallmentDuesCompanion({
    this.id = const Value.absent(),
    this.cycleId = const Value.absent(),
    this.slotHolderId = const Value.absent(),
    this.amountPaise = const Value.absent(),
    this.penaltyPaise = const Value.absent(),
    this.dividendCreditPaise = const Value.absent(),
    this.rowid = const Value.absent(),
  });
  InstallmentDuesCompanion.insert({
    required String id,
    required String cycleId,
    required String slotHolderId,
    required int amountPaise,
    this.penaltyPaise = const Value.absent(),
    this.dividendCreditPaise = const Value.absent(),
    this.rowid = const Value.absent(),
  }) : id = Value(id),
       cycleId = Value(cycleId),
       slotHolderId = Value(slotHolderId),
       amountPaise = Value(amountPaise);
  static Insertable<InstallmentDue> custom({
    Expression<String>? id,
    Expression<String>? cycleId,
    Expression<String>? slotHolderId,
    Expression<int>? amountPaise,
    Expression<int>? penaltyPaise,
    Expression<int>? dividendCreditPaise,
    Expression<int>? rowid,
  }) {
    return RawValuesInsertable({
      if (id != null) 'id': id,
      if (cycleId != null) 'cycle_id': cycleId,
      if (slotHolderId != null) 'slot_holder_id': slotHolderId,
      if (amountPaise != null) 'amount_paise': amountPaise,
      if (penaltyPaise != null) 'penalty_paise': penaltyPaise,
      if (dividendCreditPaise != null)
        'dividend_credit_paise': dividendCreditPaise,
      if (rowid != null) 'rowid': rowid,
    });
  }

  InstallmentDuesCompanion copyWith({
    Value<String>? id,
    Value<String>? cycleId,
    Value<String>? slotHolderId,
    Value<int>? amountPaise,
    Value<int>? penaltyPaise,
    Value<int>? dividendCreditPaise,
    Value<int>? rowid,
  }) {
    return InstallmentDuesCompanion(
      id: id ?? this.id,
      cycleId: cycleId ?? this.cycleId,
      slotHolderId: slotHolderId ?? this.slotHolderId,
      amountPaise: amountPaise ?? this.amountPaise,
      penaltyPaise: penaltyPaise ?? this.penaltyPaise,
      dividendCreditPaise: dividendCreditPaise ?? this.dividendCreditPaise,
      rowid: rowid ?? this.rowid,
    );
  }

  @override
  Map<String, Expression> toColumns(bool nullToAbsent) {
    final map = <String, Expression>{};
    if (id.present) {
      map['id'] = Variable<String>(id.value);
    }
    if (cycleId.present) {
      map['cycle_id'] = Variable<String>(cycleId.value);
    }
    if (slotHolderId.present) {
      map['slot_holder_id'] = Variable<String>(slotHolderId.value);
    }
    if (amountPaise.present) {
      map['amount_paise'] = Variable<int>(amountPaise.value);
    }
    if (penaltyPaise.present) {
      map['penalty_paise'] = Variable<int>(penaltyPaise.value);
    }
    if (dividendCreditPaise.present) {
      map['dividend_credit_paise'] = Variable<int>(dividendCreditPaise.value);
    }
    if (rowid.present) {
      map['rowid'] = Variable<int>(rowid.value);
    }
    return map;
  }

  @override
  String toString() {
    return (StringBuffer('InstallmentDuesCompanion(')
          ..write('id: $id, ')
          ..write('cycleId: $cycleId, ')
          ..write('slotHolderId: $slotHolderId, ')
          ..write('amountPaise: $amountPaise, ')
          ..write('penaltyPaise: $penaltyPaise, ')
          ..write('dividendCreditPaise: $dividendCreditPaise, ')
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
  static const VerificationMeta _dueIdMeta = const VerificationMeta('dueId');
  @override
  late final GeneratedColumn<String> dueId = GeneratedColumn<String>(
    'due_id',
    aliasedName,
    false,
    type: DriftSqlType.string,
    requiredDuringInsert: true,
    defaultConstraints: GeneratedColumn.constraintIsAlways(
      'REFERENCES installment_dues (id) ON DELETE CASCADE',
    ),
  );
  static const VerificationMeta _amountPaiseMeta = const VerificationMeta(
    'amountPaise',
  );
  @override
  late final GeneratedColumn<int> amountPaise = GeneratedColumn<int>(
    'amount_paise',
    aliasedName,
    false,
    type: DriftSqlType.int,
    requiredDuringInsert: true,
  );
  static const VerificationMeta _paidAtMeta = const VerificationMeta('paidAt');
  @override
  late final GeneratedColumn<int> paidAt = GeneratedColumn<int>(
    'paid_at',
    aliasedName,
    false,
    type: DriftSqlType.int,
    requiredDuringInsert: true,
  );
  static const VerificationMeta _paymentModeMeta = const VerificationMeta(
    'paymentMode',
  );
  @override
  late final GeneratedColumn<String> paymentMode = GeneratedColumn<String>(
    'payment_mode',
    aliasedName,
    false,
    type: DriftSqlType.string,
    requiredDuringInsert: true,
  );
  static const VerificationMeta _referenceMeta = const VerificationMeta(
    'reference',
  );
  @override
  late final GeneratedColumn<String> reference = GeneratedColumn<String>(
    'reference',
    aliasedName,
    true,
    type: DriftSqlType.string,
    requiredDuringInsert: false,
  );
  static const VerificationMeta _notesMeta = const VerificationMeta('notes');
  @override
  late final GeneratedColumn<String> notes = GeneratedColumn<String>(
    'notes',
    aliasedName,
    true,
    type: DriftSqlType.string,
    requiredDuringInsert: false,
  );
  static const VerificationMeta _receiptUriMeta = const VerificationMeta(
    'receiptUri',
  );
  @override
  late final GeneratedColumn<String> receiptUri = GeneratedColumn<String>(
    'receipt_uri',
    aliasedName,
    true,
    type: DriftSqlType.string,
    requiredDuringInsert: false,
  );
  @override
  List<GeneratedColumn> get $columns => [
    id,
    dueId,
    amountPaise,
    paidAt,
    paymentMode,
    reference,
    notes,
    receiptUri,
  ];
  @override
  String get aliasedName => _alias ?? actualTableName;
  @override
  String get actualTableName => $name;
  static const String $name = 'payments';
  @override
  VerificationContext validateIntegrity(
    Insertable<Payment> instance, {
    bool isInserting = false,
  }) {
    final context = VerificationContext();
    final data = instance.toColumns(true);
    if (data.containsKey('id')) {
      context.handle(_idMeta, id.isAcceptableOrUnknown(data['id']!, _idMeta));
    } else if (isInserting) {
      context.missing(_idMeta);
    }
    if (data.containsKey('due_id')) {
      context.handle(
        _dueIdMeta,
        dueId.isAcceptableOrUnknown(data['due_id']!, _dueIdMeta),
      );
    } else if (isInserting) {
      context.missing(_dueIdMeta);
    }
    if (data.containsKey('amount_paise')) {
      context.handle(
        _amountPaiseMeta,
        amountPaise.isAcceptableOrUnknown(
          data['amount_paise']!,
          _amountPaiseMeta,
        ),
      );
    } else if (isInserting) {
      context.missing(_amountPaiseMeta);
    }
    if (data.containsKey('paid_at')) {
      context.handle(
        _paidAtMeta,
        paidAt.isAcceptableOrUnknown(data['paid_at']!, _paidAtMeta),
      );
    } else if (isInserting) {
      context.missing(_paidAtMeta);
    }
    if (data.containsKey('payment_mode')) {
      context.handle(
        _paymentModeMeta,
        paymentMode.isAcceptableOrUnknown(
          data['payment_mode']!,
          _paymentModeMeta,
        ),
      );
    } else if (isInserting) {
      context.missing(_paymentModeMeta);
    }
    if (data.containsKey('reference')) {
      context.handle(
        _referenceMeta,
        reference.isAcceptableOrUnknown(data['reference']!, _referenceMeta),
      );
    }
    if (data.containsKey('notes')) {
      context.handle(
        _notesMeta,
        notes.isAcceptableOrUnknown(data['notes']!, _notesMeta),
      );
    }
    if (data.containsKey('receipt_uri')) {
      context.handle(
        _receiptUriMeta,
        receiptUri.isAcceptableOrUnknown(data['receipt_uri']!, _receiptUriMeta),
      );
    }
    return context;
  }

  @override
  Set<GeneratedColumn> get $primaryKey => {id};
  @override
  Payment map(Map<String, dynamic> data, {String? tablePrefix}) {
    final effectivePrefix = tablePrefix != null ? '$tablePrefix.' : '';
    return Payment(
      id: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}id'],
      )!,
      dueId: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}due_id'],
      )!,
      amountPaise: attachedDatabase.typeMapping.read(
        DriftSqlType.int,
        data['${effectivePrefix}amount_paise'],
      )!,
      paidAt: attachedDatabase.typeMapping.read(
        DriftSqlType.int,
        data['${effectivePrefix}paid_at'],
      )!,
      paymentMode: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}payment_mode'],
      )!,
      reference: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}reference'],
      ),
      notes: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}notes'],
      ),
      receiptUri: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}receipt_uri'],
      ),
    );
  }

  @override
  $PaymentsTable createAlias(String alias) {
    return $PaymentsTable(attachedDatabase, alias);
  }
}

class Payment extends DataClass implements Insertable<Payment> {
  final String id;
  final String dueId;
  final int amountPaise;
  final int paidAt;
  final String paymentMode;
  final String? reference;
  final String? notes;
  final String? receiptUri;
  const Payment({
    required this.id,
    required this.dueId,
    required this.amountPaise,
    required this.paidAt,
    required this.paymentMode,
    this.reference,
    this.notes,
    this.receiptUri,
  });
  @override
  Map<String, Expression> toColumns(bool nullToAbsent) {
    final map = <String, Expression>{};
    map['id'] = Variable<String>(id);
    map['due_id'] = Variable<String>(dueId);
    map['amount_paise'] = Variable<int>(amountPaise);
    map['paid_at'] = Variable<int>(paidAt);
    map['payment_mode'] = Variable<String>(paymentMode);
    if (!nullToAbsent || reference != null) {
      map['reference'] = Variable<String>(reference);
    }
    if (!nullToAbsent || notes != null) {
      map['notes'] = Variable<String>(notes);
    }
    if (!nullToAbsent || receiptUri != null) {
      map['receipt_uri'] = Variable<String>(receiptUri);
    }
    return map;
  }

  PaymentsCompanion toCompanion(bool nullToAbsent) {
    return PaymentsCompanion(
      id: Value(id),
      dueId: Value(dueId),
      amountPaise: Value(amountPaise),
      paidAt: Value(paidAt),
      paymentMode: Value(paymentMode),
      reference: reference == null && nullToAbsent
          ? const Value.absent()
          : Value(reference),
      notes: notes == null && nullToAbsent
          ? const Value.absent()
          : Value(notes),
      receiptUri: receiptUri == null && nullToAbsent
          ? const Value.absent()
          : Value(receiptUri),
    );
  }

  factory Payment.fromJson(
    Map<String, dynamic> json, {
    ValueSerializer? serializer,
  }) {
    serializer ??= driftRuntimeOptions.defaultSerializer;
    return Payment(
      id: serializer.fromJson<String>(json['id']),
      dueId: serializer.fromJson<String>(json['dueId']),
      amountPaise: serializer.fromJson<int>(json['amountPaise']),
      paidAt: serializer.fromJson<int>(json['paidAt']),
      paymentMode: serializer.fromJson<String>(json['paymentMode']),
      reference: serializer.fromJson<String?>(json['reference']),
      notes: serializer.fromJson<String?>(json['notes']),
      receiptUri: serializer.fromJson<String?>(json['receiptUri']),
    );
  }
  @override
  Map<String, dynamic> toJson({ValueSerializer? serializer}) {
    serializer ??= driftRuntimeOptions.defaultSerializer;
    return <String, dynamic>{
      'id': serializer.toJson<String>(id),
      'dueId': serializer.toJson<String>(dueId),
      'amountPaise': serializer.toJson<int>(amountPaise),
      'paidAt': serializer.toJson<int>(paidAt),
      'paymentMode': serializer.toJson<String>(paymentMode),
      'reference': serializer.toJson<String?>(reference),
      'notes': serializer.toJson<String?>(notes),
      'receiptUri': serializer.toJson<String?>(receiptUri),
    };
  }

  Payment copyWith({
    String? id,
    String? dueId,
    int? amountPaise,
    int? paidAt,
    String? paymentMode,
    Value<String?> reference = const Value.absent(),
    Value<String?> notes = const Value.absent(),
    Value<String?> receiptUri = const Value.absent(),
  }) => Payment(
    id: id ?? this.id,
    dueId: dueId ?? this.dueId,
    amountPaise: amountPaise ?? this.amountPaise,
    paidAt: paidAt ?? this.paidAt,
    paymentMode: paymentMode ?? this.paymentMode,
    reference: reference.present ? reference.value : this.reference,
    notes: notes.present ? notes.value : this.notes,
    receiptUri: receiptUri.present ? receiptUri.value : this.receiptUri,
  );
  Payment copyWithCompanion(PaymentsCompanion data) {
    return Payment(
      id: data.id.present ? data.id.value : this.id,
      dueId: data.dueId.present ? data.dueId.value : this.dueId,
      amountPaise: data.amountPaise.present
          ? data.amountPaise.value
          : this.amountPaise,
      paidAt: data.paidAt.present ? data.paidAt.value : this.paidAt,
      paymentMode: data.paymentMode.present
          ? data.paymentMode.value
          : this.paymentMode,
      reference: data.reference.present ? data.reference.value : this.reference,
      notes: data.notes.present ? data.notes.value : this.notes,
      receiptUri: data.receiptUri.present
          ? data.receiptUri.value
          : this.receiptUri,
    );
  }

  @override
  String toString() {
    return (StringBuffer('Payment(')
          ..write('id: $id, ')
          ..write('dueId: $dueId, ')
          ..write('amountPaise: $amountPaise, ')
          ..write('paidAt: $paidAt, ')
          ..write('paymentMode: $paymentMode, ')
          ..write('reference: $reference, ')
          ..write('notes: $notes, ')
          ..write('receiptUri: $receiptUri')
          ..write(')'))
        .toString();
  }

  @override
  int get hashCode => Object.hash(
    id,
    dueId,
    amountPaise,
    paidAt,
    paymentMode,
    reference,
    notes,
    receiptUri,
  );
  @override
  bool operator ==(Object other) =>
      identical(this, other) ||
      (other is Payment &&
          other.id == this.id &&
          other.dueId == this.dueId &&
          other.amountPaise == this.amountPaise &&
          other.paidAt == this.paidAt &&
          other.paymentMode == this.paymentMode &&
          other.reference == this.reference &&
          other.notes == this.notes &&
          other.receiptUri == this.receiptUri);
}

class PaymentsCompanion extends UpdateCompanion<Payment> {
  final Value<String> id;
  final Value<String> dueId;
  final Value<int> amountPaise;
  final Value<int> paidAt;
  final Value<String> paymentMode;
  final Value<String?> reference;
  final Value<String?> notes;
  final Value<String?> receiptUri;
  final Value<int> rowid;
  const PaymentsCompanion({
    this.id = const Value.absent(),
    this.dueId = const Value.absent(),
    this.amountPaise = const Value.absent(),
    this.paidAt = const Value.absent(),
    this.paymentMode = const Value.absent(),
    this.reference = const Value.absent(),
    this.notes = const Value.absent(),
    this.receiptUri = const Value.absent(),
    this.rowid = const Value.absent(),
  });
  PaymentsCompanion.insert({
    required String id,
    required String dueId,
    required int amountPaise,
    required int paidAt,
    required String paymentMode,
    this.reference = const Value.absent(),
    this.notes = const Value.absent(),
    this.receiptUri = const Value.absent(),
    this.rowid = const Value.absent(),
  }) : id = Value(id),
       dueId = Value(dueId),
       amountPaise = Value(amountPaise),
       paidAt = Value(paidAt),
       paymentMode = Value(paymentMode);
  static Insertable<Payment> custom({
    Expression<String>? id,
    Expression<String>? dueId,
    Expression<int>? amountPaise,
    Expression<int>? paidAt,
    Expression<String>? paymentMode,
    Expression<String>? reference,
    Expression<String>? notes,
    Expression<String>? receiptUri,
    Expression<int>? rowid,
  }) {
    return RawValuesInsertable({
      if (id != null) 'id': id,
      if (dueId != null) 'due_id': dueId,
      if (amountPaise != null) 'amount_paise': amountPaise,
      if (paidAt != null) 'paid_at': paidAt,
      if (paymentMode != null) 'payment_mode': paymentMode,
      if (reference != null) 'reference': reference,
      if (notes != null) 'notes': notes,
      if (receiptUri != null) 'receipt_uri': receiptUri,
      if (rowid != null) 'rowid': rowid,
    });
  }

  PaymentsCompanion copyWith({
    Value<String>? id,
    Value<String>? dueId,
    Value<int>? amountPaise,
    Value<int>? paidAt,
    Value<String>? paymentMode,
    Value<String?>? reference,
    Value<String?>? notes,
    Value<String?>? receiptUri,
    Value<int>? rowid,
  }) {
    return PaymentsCompanion(
      id: id ?? this.id,
      dueId: dueId ?? this.dueId,
      amountPaise: amountPaise ?? this.amountPaise,
      paidAt: paidAt ?? this.paidAt,
      paymentMode: paymentMode ?? this.paymentMode,
      reference: reference ?? this.reference,
      notes: notes ?? this.notes,
      receiptUri: receiptUri ?? this.receiptUri,
      rowid: rowid ?? this.rowid,
    );
  }

  @override
  Map<String, Expression> toColumns(bool nullToAbsent) {
    final map = <String, Expression>{};
    if (id.present) {
      map['id'] = Variable<String>(id.value);
    }
    if (dueId.present) {
      map['due_id'] = Variable<String>(dueId.value);
    }
    if (amountPaise.present) {
      map['amount_paise'] = Variable<int>(amountPaise.value);
    }
    if (paidAt.present) {
      map['paid_at'] = Variable<int>(paidAt.value);
    }
    if (paymentMode.present) {
      map['payment_mode'] = Variable<String>(paymentMode.value);
    }
    if (reference.present) {
      map['reference'] = Variable<String>(reference.value);
    }
    if (notes.present) {
      map['notes'] = Variable<String>(notes.value);
    }
    if (receiptUri.present) {
      map['receipt_uri'] = Variable<String>(receiptUri.value);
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
          ..write('dueId: $dueId, ')
          ..write('amountPaise: $amountPaise, ')
          ..write('paidAt: $paidAt, ')
          ..write('paymentMode: $paymentMode, ')
          ..write('reference: $reference, ')
          ..write('notes: $notes, ')
          ..write('receiptUri: $receiptUri, ')
          ..write('rowid: $rowid')
          ..write(')'))
        .toString();
  }
}

class $PayoutsTable extends Payouts with TableInfo<$PayoutsTable, Payout> {
  @override
  final GeneratedDatabase attachedDatabase;
  final String? _alias;
  $PayoutsTable(this.attachedDatabase, [this._alias]);
  static const VerificationMeta _idMeta = const VerificationMeta('id');
  @override
  late final GeneratedColumn<String> id = GeneratedColumn<String>(
    'id',
    aliasedName,
    false,
    type: DriftSqlType.string,
    requiredDuringInsert: true,
  );
  static const VerificationMeta _cycleIdMeta = const VerificationMeta(
    'cycleId',
  );
  @override
  late final GeneratedColumn<String> cycleId = GeneratedColumn<String>(
    'cycle_id',
    aliasedName,
    false,
    type: DriftSqlType.string,
    requiredDuringInsert: true,
    defaultConstraints: GeneratedColumn.constraintIsAlways(
      'REFERENCES kitty_cycles (id) ON DELETE CASCADE',
    ),
  );
  static const VerificationMeta _amountPaiseMeta = const VerificationMeta(
    'amountPaise',
  );
  @override
  late final GeneratedColumn<int> amountPaise = GeneratedColumn<int>(
    'amount_paise',
    aliasedName,
    false,
    type: DriftSqlType.int,
    requiredDuringInsert: true,
  );
  static const VerificationMeta _paidAtMeta = const VerificationMeta('paidAt');
  @override
  late final GeneratedColumn<int> paidAt = GeneratedColumn<int>(
    'paid_at',
    aliasedName,
    false,
    type: DriftSqlType.int,
    requiredDuringInsert: true,
  );
  static const VerificationMeta _paymentModeMeta = const VerificationMeta(
    'paymentMode',
  );
  @override
  late final GeneratedColumn<String> paymentMode = GeneratedColumn<String>(
    'payment_mode',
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
    requiredDuringInsert: false,
    defaultValue: const Constant('paid'),
  );
  static const VerificationMeta _receiptUriMeta = const VerificationMeta(
    'receiptUri',
  );
  @override
  late final GeneratedColumn<String> receiptUri = GeneratedColumn<String>(
    'receipt_uri',
    aliasedName,
    true,
    type: DriftSqlType.string,
    requiredDuringInsert: false,
  );
  static const VerificationMeta _signatureUriMeta = const VerificationMeta(
    'signatureUri',
  );
  @override
  late final GeneratedColumn<String> signatureUri = GeneratedColumn<String>(
    'signature_uri',
    aliasedName,
    true,
    type: DriftSqlType.string,
    requiredDuringInsert: false,
  );
  @override
  List<GeneratedColumn> get $columns => [
    id,
    cycleId,
    amountPaise,
    paidAt,
    paymentMode,
    status,
    receiptUri,
    signatureUri,
  ];
  @override
  String get aliasedName => _alias ?? actualTableName;
  @override
  String get actualTableName => $name;
  static const String $name = 'payouts';
  @override
  VerificationContext validateIntegrity(
    Insertable<Payout> instance, {
    bool isInserting = false,
  }) {
    final context = VerificationContext();
    final data = instance.toColumns(true);
    if (data.containsKey('id')) {
      context.handle(_idMeta, id.isAcceptableOrUnknown(data['id']!, _idMeta));
    } else if (isInserting) {
      context.missing(_idMeta);
    }
    if (data.containsKey('cycle_id')) {
      context.handle(
        _cycleIdMeta,
        cycleId.isAcceptableOrUnknown(data['cycle_id']!, _cycleIdMeta),
      );
    } else if (isInserting) {
      context.missing(_cycleIdMeta);
    }
    if (data.containsKey('amount_paise')) {
      context.handle(
        _amountPaiseMeta,
        amountPaise.isAcceptableOrUnknown(
          data['amount_paise']!,
          _amountPaiseMeta,
        ),
      );
    } else if (isInserting) {
      context.missing(_amountPaiseMeta);
    }
    if (data.containsKey('paid_at')) {
      context.handle(
        _paidAtMeta,
        paidAt.isAcceptableOrUnknown(data['paid_at']!, _paidAtMeta),
      );
    } else if (isInserting) {
      context.missing(_paidAtMeta);
    }
    if (data.containsKey('payment_mode')) {
      context.handle(
        _paymentModeMeta,
        paymentMode.isAcceptableOrUnknown(
          data['payment_mode']!,
          _paymentModeMeta,
        ),
      );
    } else if (isInserting) {
      context.missing(_paymentModeMeta);
    }
    if (data.containsKey('status')) {
      context.handle(
        _statusMeta,
        status.isAcceptableOrUnknown(data['status']!, _statusMeta),
      );
    }
    if (data.containsKey('receipt_uri')) {
      context.handle(
        _receiptUriMeta,
        receiptUri.isAcceptableOrUnknown(data['receipt_uri']!, _receiptUriMeta),
      );
    }
    if (data.containsKey('signature_uri')) {
      context.handle(
        _signatureUriMeta,
        signatureUri.isAcceptableOrUnknown(
          data['signature_uri']!,
          _signatureUriMeta,
        ),
      );
    }
    return context;
  }

  @override
  Set<GeneratedColumn> get $primaryKey => {id};
  @override
  List<Set<GeneratedColumn>> get uniqueKeys => [
    {cycleId},
  ];
  @override
  Payout map(Map<String, dynamic> data, {String? tablePrefix}) {
    final effectivePrefix = tablePrefix != null ? '$tablePrefix.' : '';
    return Payout(
      id: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}id'],
      )!,
      cycleId: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}cycle_id'],
      )!,
      amountPaise: attachedDatabase.typeMapping.read(
        DriftSqlType.int,
        data['${effectivePrefix}amount_paise'],
      )!,
      paidAt: attachedDatabase.typeMapping.read(
        DriftSqlType.int,
        data['${effectivePrefix}paid_at'],
      )!,
      paymentMode: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}payment_mode'],
      )!,
      status: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}status'],
      )!,
      receiptUri: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}receipt_uri'],
      ),
      signatureUri: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}signature_uri'],
      ),
    );
  }

  @override
  $PayoutsTable createAlias(String alias) {
    return $PayoutsTable(attachedDatabase, alias);
  }
}

class Payout extends DataClass implements Insertable<Payout> {
  final String id;
  final String cycleId;
  final int amountPaise;
  final int paidAt;
  final String paymentMode;
  final String status;
  final String? receiptUri;
  final String? signatureUri;
  const Payout({
    required this.id,
    required this.cycleId,
    required this.amountPaise,
    required this.paidAt,
    required this.paymentMode,
    required this.status,
    this.receiptUri,
    this.signatureUri,
  });
  @override
  Map<String, Expression> toColumns(bool nullToAbsent) {
    final map = <String, Expression>{};
    map['id'] = Variable<String>(id);
    map['cycle_id'] = Variable<String>(cycleId);
    map['amount_paise'] = Variable<int>(amountPaise);
    map['paid_at'] = Variable<int>(paidAt);
    map['payment_mode'] = Variable<String>(paymentMode);
    map['status'] = Variable<String>(status);
    if (!nullToAbsent || receiptUri != null) {
      map['receipt_uri'] = Variable<String>(receiptUri);
    }
    if (!nullToAbsent || signatureUri != null) {
      map['signature_uri'] = Variable<String>(signatureUri);
    }
    return map;
  }

  PayoutsCompanion toCompanion(bool nullToAbsent) {
    return PayoutsCompanion(
      id: Value(id),
      cycleId: Value(cycleId),
      amountPaise: Value(amountPaise),
      paidAt: Value(paidAt),
      paymentMode: Value(paymentMode),
      status: Value(status),
      receiptUri: receiptUri == null && nullToAbsent
          ? const Value.absent()
          : Value(receiptUri),
      signatureUri: signatureUri == null && nullToAbsent
          ? const Value.absent()
          : Value(signatureUri),
    );
  }

  factory Payout.fromJson(
    Map<String, dynamic> json, {
    ValueSerializer? serializer,
  }) {
    serializer ??= driftRuntimeOptions.defaultSerializer;
    return Payout(
      id: serializer.fromJson<String>(json['id']),
      cycleId: serializer.fromJson<String>(json['cycleId']),
      amountPaise: serializer.fromJson<int>(json['amountPaise']),
      paidAt: serializer.fromJson<int>(json['paidAt']),
      paymentMode: serializer.fromJson<String>(json['paymentMode']),
      status: serializer.fromJson<String>(json['status']),
      receiptUri: serializer.fromJson<String?>(json['receiptUri']),
      signatureUri: serializer.fromJson<String?>(json['signatureUri']),
    );
  }
  @override
  Map<String, dynamic> toJson({ValueSerializer? serializer}) {
    serializer ??= driftRuntimeOptions.defaultSerializer;
    return <String, dynamic>{
      'id': serializer.toJson<String>(id),
      'cycleId': serializer.toJson<String>(cycleId),
      'amountPaise': serializer.toJson<int>(amountPaise),
      'paidAt': serializer.toJson<int>(paidAt),
      'paymentMode': serializer.toJson<String>(paymentMode),
      'status': serializer.toJson<String>(status),
      'receiptUri': serializer.toJson<String?>(receiptUri),
      'signatureUri': serializer.toJson<String?>(signatureUri),
    };
  }

  Payout copyWith({
    String? id,
    String? cycleId,
    int? amountPaise,
    int? paidAt,
    String? paymentMode,
    String? status,
    Value<String?> receiptUri = const Value.absent(),
    Value<String?> signatureUri = const Value.absent(),
  }) => Payout(
    id: id ?? this.id,
    cycleId: cycleId ?? this.cycleId,
    amountPaise: amountPaise ?? this.amountPaise,
    paidAt: paidAt ?? this.paidAt,
    paymentMode: paymentMode ?? this.paymentMode,
    status: status ?? this.status,
    receiptUri: receiptUri.present ? receiptUri.value : this.receiptUri,
    signatureUri: signatureUri.present ? signatureUri.value : this.signatureUri,
  );
  Payout copyWithCompanion(PayoutsCompanion data) {
    return Payout(
      id: data.id.present ? data.id.value : this.id,
      cycleId: data.cycleId.present ? data.cycleId.value : this.cycleId,
      amountPaise: data.amountPaise.present
          ? data.amountPaise.value
          : this.amountPaise,
      paidAt: data.paidAt.present ? data.paidAt.value : this.paidAt,
      paymentMode: data.paymentMode.present
          ? data.paymentMode.value
          : this.paymentMode,
      status: data.status.present ? data.status.value : this.status,
      receiptUri: data.receiptUri.present
          ? data.receiptUri.value
          : this.receiptUri,
      signatureUri: data.signatureUri.present
          ? data.signatureUri.value
          : this.signatureUri,
    );
  }

  @override
  String toString() {
    return (StringBuffer('Payout(')
          ..write('id: $id, ')
          ..write('cycleId: $cycleId, ')
          ..write('amountPaise: $amountPaise, ')
          ..write('paidAt: $paidAt, ')
          ..write('paymentMode: $paymentMode, ')
          ..write('status: $status, ')
          ..write('receiptUri: $receiptUri, ')
          ..write('signatureUri: $signatureUri')
          ..write(')'))
        .toString();
  }

  @override
  int get hashCode => Object.hash(
    id,
    cycleId,
    amountPaise,
    paidAt,
    paymentMode,
    status,
    receiptUri,
    signatureUri,
  );
  @override
  bool operator ==(Object other) =>
      identical(this, other) ||
      (other is Payout &&
          other.id == this.id &&
          other.cycleId == this.cycleId &&
          other.amountPaise == this.amountPaise &&
          other.paidAt == this.paidAt &&
          other.paymentMode == this.paymentMode &&
          other.status == this.status &&
          other.receiptUri == this.receiptUri &&
          other.signatureUri == this.signatureUri);
}

class PayoutsCompanion extends UpdateCompanion<Payout> {
  final Value<String> id;
  final Value<String> cycleId;
  final Value<int> amountPaise;
  final Value<int> paidAt;
  final Value<String> paymentMode;
  final Value<String> status;
  final Value<String?> receiptUri;
  final Value<String?> signatureUri;
  final Value<int> rowid;
  const PayoutsCompanion({
    this.id = const Value.absent(),
    this.cycleId = const Value.absent(),
    this.amountPaise = const Value.absent(),
    this.paidAt = const Value.absent(),
    this.paymentMode = const Value.absent(),
    this.status = const Value.absent(),
    this.receiptUri = const Value.absent(),
    this.signatureUri = const Value.absent(),
    this.rowid = const Value.absent(),
  });
  PayoutsCompanion.insert({
    required String id,
    required String cycleId,
    required int amountPaise,
    required int paidAt,
    required String paymentMode,
    this.status = const Value.absent(),
    this.receiptUri = const Value.absent(),
    this.signatureUri = const Value.absent(),
    this.rowid = const Value.absent(),
  }) : id = Value(id),
       cycleId = Value(cycleId),
       amountPaise = Value(amountPaise),
       paidAt = Value(paidAt),
       paymentMode = Value(paymentMode);
  static Insertable<Payout> custom({
    Expression<String>? id,
    Expression<String>? cycleId,
    Expression<int>? amountPaise,
    Expression<int>? paidAt,
    Expression<String>? paymentMode,
    Expression<String>? status,
    Expression<String>? receiptUri,
    Expression<String>? signatureUri,
    Expression<int>? rowid,
  }) {
    return RawValuesInsertable({
      if (id != null) 'id': id,
      if (cycleId != null) 'cycle_id': cycleId,
      if (amountPaise != null) 'amount_paise': amountPaise,
      if (paidAt != null) 'paid_at': paidAt,
      if (paymentMode != null) 'payment_mode': paymentMode,
      if (status != null) 'status': status,
      if (receiptUri != null) 'receipt_uri': receiptUri,
      if (signatureUri != null) 'signature_uri': signatureUri,
      if (rowid != null) 'rowid': rowid,
    });
  }

  PayoutsCompanion copyWith({
    Value<String>? id,
    Value<String>? cycleId,
    Value<int>? amountPaise,
    Value<int>? paidAt,
    Value<String>? paymentMode,
    Value<String>? status,
    Value<String?>? receiptUri,
    Value<String?>? signatureUri,
    Value<int>? rowid,
  }) {
    return PayoutsCompanion(
      id: id ?? this.id,
      cycleId: cycleId ?? this.cycleId,
      amountPaise: amountPaise ?? this.amountPaise,
      paidAt: paidAt ?? this.paidAt,
      paymentMode: paymentMode ?? this.paymentMode,
      status: status ?? this.status,
      receiptUri: receiptUri ?? this.receiptUri,
      signatureUri: signatureUri ?? this.signatureUri,
      rowid: rowid ?? this.rowid,
    );
  }

  @override
  Map<String, Expression> toColumns(bool nullToAbsent) {
    final map = <String, Expression>{};
    if (id.present) {
      map['id'] = Variable<String>(id.value);
    }
    if (cycleId.present) {
      map['cycle_id'] = Variable<String>(cycleId.value);
    }
    if (amountPaise.present) {
      map['amount_paise'] = Variable<int>(amountPaise.value);
    }
    if (paidAt.present) {
      map['paid_at'] = Variable<int>(paidAt.value);
    }
    if (paymentMode.present) {
      map['payment_mode'] = Variable<String>(paymentMode.value);
    }
    if (status.present) {
      map['status'] = Variable<String>(status.value);
    }
    if (receiptUri.present) {
      map['receipt_uri'] = Variable<String>(receiptUri.value);
    }
    if (signatureUri.present) {
      map['signature_uri'] = Variable<String>(signatureUri.value);
    }
    if (rowid.present) {
      map['rowid'] = Variable<int>(rowid.value);
    }
    return map;
  }

  @override
  String toString() {
    return (StringBuffer('PayoutsCompanion(')
          ..write('id: $id, ')
          ..write('cycleId: $cycleId, ')
          ..write('amountPaise: $amountPaise, ')
          ..write('paidAt: $paidAt, ')
          ..write('paymentMode: $paymentMode, ')
          ..write('status: $status, ')
          ..write('receiptUri: $receiptUri, ')
          ..write('signatureUri: $signatureUri, ')
          ..write('rowid: $rowid')
          ..write(')'))
        .toString();
  }
}

class $PayoutAllocationsTable extends PayoutAllocations
    with TableInfo<$PayoutAllocationsTable, PayoutAllocation> {
  @override
  final GeneratedDatabase attachedDatabase;
  final String? _alias;
  $PayoutAllocationsTable(this.attachedDatabase, [this._alias]);
  static const VerificationMeta _idMeta = const VerificationMeta('id');
  @override
  late final GeneratedColumn<String> id = GeneratedColumn<String>(
    'id',
    aliasedName,
    false,
    type: DriftSqlType.string,
    requiredDuringInsert: true,
  );
  static const VerificationMeta _payoutIdMeta = const VerificationMeta(
    'payoutId',
  );
  @override
  late final GeneratedColumn<String> payoutId = GeneratedColumn<String>(
    'payout_id',
    aliasedName,
    false,
    type: DriftSqlType.string,
    requiredDuringInsert: true,
    defaultConstraints: GeneratedColumn.constraintIsAlways(
      'REFERENCES payouts (id) ON DELETE CASCADE',
    ),
  );
  static const VerificationMeta _slotHolderIdMeta = const VerificationMeta(
    'slotHolderId',
  );
  @override
  late final GeneratedColumn<String> slotHolderId = GeneratedColumn<String>(
    'slot_holder_id',
    aliasedName,
    false,
    type: DriftSqlType.string,
    requiredDuringInsert: true,
    defaultConstraints: GeneratedColumn.constraintIsAlways(
      'REFERENCES slot_holders (id) ON DELETE RESTRICT',
    ),
  );
  static const VerificationMeta _amountPaiseMeta = const VerificationMeta(
    'amountPaise',
  );
  @override
  late final GeneratedColumn<int> amountPaise = GeneratedColumn<int>(
    'amount_paise',
    aliasedName,
    false,
    type: DriftSqlType.int,
    requiredDuringInsert: true,
  );
  @override
  List<GeneratedColumn> get $columns => [
    id,
    payoutId,
    slotHolderId,
    amountPaise,
  ];
  @override
  String get aliasedName => _alias ?? actualTableName;
  @override
  String get actualTableName => $name;
  static const String $name = 'payout_allocations';
  @override
  VerificationContext validateIntegrity(
    Insertable<PayoutAllocation> instance, {
    bool isInserting = false,
  }) {
    final context = VerificationContext();
    final data = instance.toColumns(true);
    if (data.containsKey('id')) {
      context.handle(_idMeta, id.isAcceptableOrUnknown(data['id']!, _idMeta));
    } else if (isInserting) {
      context.missing(_idMeta);
    }
    if (data.containsKey('payout_id')) {
      context.handle(
        _payoutIdMeta,
        payoutId.isAcceptableOrUnknown(data['payout_id']!, _payoutIdMeta),
      );
    } else if (isInserting) {
      context.missing(_payoutIdMeta);
    }
    if (data.containsKey('slot_holder_id')) {
      context.handle(
        _slotHolderIdMeta,
        slotHolderId.isAcceptableOrUnknown(
          data['slot_holder_id']!,
          _slotHolderIdMeta,
        ),
      );
    } else if (isInserting) {
      context.missing(_slotHolderIdMeta);
    }
    if (data.containsKey('amount_paise')) {
      context.handle(
        _amountPaiseMeta,
        amountPaise.isAcceptableOrUnknown(
          data['amount_paise']!,
          _amountPaiseMeta,
        ),
      );
    } else if (isInserting) {
      context.missing(_amountPaiseMeta);
    }
    return context;
  }

  @override
  Set<GeneratedColumn> get $primaryKey => {id};
  @override
  List<Set<GeneratedColumn>> get uniqueKeys => [
    {payoutId, slotHolderId},
  ];
  @override
  PayoutAllocation map(Map<String, dynamic> data, {String? tablePrefix}) {
    final effectivePrefix = tablePrefix != null ? '$tablePrefix.' : '';
    return PayoutAllocation(
      id: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}id'],
      )!,
      payoutId: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}payout_id'],
      )!,
      slotHolderId: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}slot_holder_id'],
      )!,
      amountPaise: attachedDatabase.typeMapping.read(
        DriftSqlType.int,
        data['${effectivePrefix}amount_paise'],
      )!,
    );
  }

  @override
  $PayoutAllocationsTable createAlias(String alias) {
    return $PayoutAllocationsTable(attachedDatabase, alias);
  }
}

class PayoutAllocation extends DataClass
    implements Insertable<PayoutAllocation> {
  final String id;
  final String payoutId;
  final String slotHolderId;
  final int amountPaise;
  const PayoutAllocation({
    required this.id,
    required this.payoutId,
    required this.slotHolderId,
    required this.amountPaise,
  });
  @override
  Map<String, Expression> toColumns(bool nullToAbsent) {
    final map = <String, Expression>{};
    map['id'] = Variable<String>(id);
    map['payout_id'] = Variable<String>(payoutId);
    map['slot_holder_id'] = Variable<String>(slotHolderId);
    map['amount_paise'] = Variable<int>(amountPaise);
    return map;
  }

  PayoutAllocationsCompanion toCompanion(bool nullToAbsent) {
    return PayoutAllocationsCompanion(
      id: Value(id),
      payoutId: Value(payoutId),
      slotHolderId: Value(slotHolderId),
      amountPaise: Value(amountPaise),
    );
  }

  factory PayoutAllocation.fromJson(
    Map<String, dynamic> json, {
    ValueSerializer? serializer,
  }) {
    serializer ??= driftRuntimeOptions.defaultSerializer;
    return PayoutAllocation(
      id: serializer.fromJson<String>(json['id']),
      payoutId: serializer.fromJson<String>(json['payoutId']),
      slotHolderId: serializer.fromJson<String>(json['slotHolderId']),
      amountPaise: serializer.fromJson<int>(json['amountPaise']),
    );
  }
  @override
  Map<String, dynamic> toJson({ValueSerializer? serializer}) {
    serializer ??= driftRuntimeOptions.defaultSerializer;
    return <String, dynamic>{
      'id': serializer.toJson<String>(id),
      'payoutId': serializer.toJson<String>(payoutId),
      'slotHolderId': serializer.toJson<String>(slotHolderId),
      'amountPaise': serializer.toJson<int>(amountPaise),
    };
  }

  PayoutAllocation copyWith({
    String? id,
    String? payoutId,
    String? slotHolderId,
    int? amountPaise,
  }) => PayoutAllocation(
    id: id ?? this.id,
    payoutId: payoutId ?? this.payoutId,
    slotHolderId: slotHolderId ?? this.slotHolderId,
    amountPaise: amountPaise ?? this.amountPaise,
  );
  PayoutAllocation copyWithCompanion(PayoutAllocationsCompanion data) {
    return PayoutAllocation(
      id: data.id.present ? data.id.value : this.id,
      payoutId: data.payoutId.present ? data.payoutId.value : this.payoutId,
      slotHolderId: data.slotHolderId.present
          ? data.slotHolderId.value
          : this.slotHolderId,
      amountPaise: data.amountPaise.present
          ? data.amountPaise.value
          : this.amountPaise,
    );
  }

  @override
  String toString() {
    return (StringBuffer('PayoutAllocation(')
          ..write('id: $id, ')
          ..write('payoutId: $payoutId, ')
          ..write('slotHolderId: $slotHolderId, ')
          ..write('amountPaise: $amountPaise')
          ..write(')'))
        .toString();
  }

  @override
  int get hashCode => Object.hash(id, payoutId, slotHolderId, amountPaise);
  @override
  bool operator ==(Object other) =>
      identical(this, other) ||
      (other is PayoutAllocation &&
          other.id == this.id &&
          other.payoutId == this.payoutId &&
          other.slotHolderId == this.slotHolderId &&
          other.amountPaise == this.amountPaise);
}

class PayoutAllocationsCompanion extends UpdateCompanion<PayoutAllocation> {
  final Value<String> id;
  final Value<String> payoutId;
  final Value<String> slotHolderId;
  final Value<int> amountPaise;
  final Value<int> rowid;
  const PayoutAllocationsCompanion({
    this.id = const Value.absent(),
    this.payoutId = const Value.absent(),
    this.slotHolderId = const Value.absent(),
    this.amountPaise = const Value.absent(),
    this.rowid = const Value.absent(),
  });
  PayoutAllocationsCompanion.insert({
    required String id,
    required String payoutId,
    required String slotHolderId,
    required int amountPaise,
    this.rowid = const Value.absent(),
  }) : id = Value(id),
       payoutId = Value(payoutId),
       slotHolderId = Value(slotHolderId),
       amountPaise = Value(amountPaise);
  static Insertable<PayoutAllocation> custom({
    Expression<String>? id,
    Expression<String>? payoutId,
    Expression<String>? slotHolderId,
    Expression<int>? amountPaise,
    Expression<int>? rowid,
  }) {
    return RawValuesInsertable({
      if (id != null) 'id': id,
      if (payoutId != null) 'payout_id': payoutId,
      if (slotHolderId != null) 'slot_holder_id': slotHolderId,
      if (amountPaise != null) 'amount_paise': amountPaise,
      if (rowid != null) 'rowid': rowid,
    });
  }

  PayoutAllocationsCompanion copyWith({
    Value<String>? id,
    Value<String>? payoutId,
    Value<String>? slotHolderId,
    Value<int>? amountPaise,
    Value<int>? rowid,
  }) {
    return PayoutAllocationsCompanion(
      id: id ?? this.id,
      payoutId: payoutId ?? this.payoutId,
      slotHolderId: slotHolderId ?? this.slotHolderId,
      amountPaise: amountPaise ?? this.amountPaise,
      rowid: rowid ?? this.rowid,
    );
  }

  @override
  Map<String, Expression> toColumns(bool nullToAbsent) {
    final map = <String, Expression>{};
    if (id.present) {
      map['id'] = Variable<String>(id.value);
    }
    if (payoutId.present) {
      map['payout_id'] = Variable<String>(payoutId.value);
    }
    if (slotHolderId.present) {
      map['slot_holder_id'] = Variable<String>(slotHolderId.value);
    }
    if (amountPaise.present) {
      map['amount_paise'] = Variable<int>(amountPaise.value);
    }
    if (rowid.present) {
      map['rowid'] = Variable<int>(rowid.value);
    }
    return map;
  }

  @override
  String toString() {
    return (StringBuffer('PayoutAllocationsCompanion(')
          ..write('id: $id, ')
          ..write('payoutId: $payoutId, ')
          ..write('slotHolderId: $slotHolderId, ')
          ..write('amountPaise: $amountPaise, ')
          ..write('rowid: $rowid')
          ..write(')'))
        .toString();
  }
}

class $RetailValuationsTable extends RetailValuations
    with TableInfo<$RetailValuationsTable, RetailValuation> {
  @override
  final GeneratedDatabase attachedDatabase;
  final String? _alias;
  $RetailValuationsTable(this.attachedDatabase, [this._alias]);
  static const VerificationMeta _idMeta = const VerificationMeta('id');
  @override
  late final GeneratedColumn<String> id = GeneratedColumn<String>(
    'id',
    aliasedName,
    false,
    type: DriftSqlType.string,
    requiredDuringInsert: true,
  );
  static const VerificationMeta _cycleIdMeta = const VerificationMeta(
    'cycleId',
  );
  @override
  late final GeneratedColumn<String> cycleId = GeneratedColumn<String>(
    'cycle_id',
    aliasedName,
    false,
    type: DriftSqlType.string,
    requiredDuringInsert: true,
    defaultConstraints: GeneratedColumn.constraintIsAlways(
      'REFERENCES kitty_cycles (id) ON DELETE CASCADE',
    ),
  );
  static const VerificationMeta _slotIdMeta = const VerificationMeta('slotId');
  @override
  late final GeneratedColumn<String> slotId = GeneratedColumn<String>(
    'slot_id',
    aliasedName,
    false,
    type: DriftSqlType.string,
    requiredDuringInsert: true,
    defaultConstraints: GeneratedColumn.constraintIsAlways(
      'REFERENCES kitty_slots (id) ON DELETE RESTRICT',
    ),
  );
  static const VerificationMeta _goldRatePaisePerGramMeta =
      const VerificationMeta('goldRatePaisePerGram');
  @override
  late final GeneratedColumn<int> goldRatePaisePerGram = GeneratedColumn<int>(
    'gold_rate_paise_per_gram',
    aliasedName,
    true,
    type: DriftSqlType.int,
    requiredDuringInsert: false,
  );
  static const VerificationMeta _lockedWeightMilliGramsMeta =
      const VerificationMeta('lockedWeightMilliGrams');
  @override
  late final GeneratedColumn<int> lockedWeightMilliGrams = GeneratedColumn<int>(
    'locked_weight_milli_grams',
    aliasedName,
    true,
    type: DriftSqlType.int,
    requiredDuringInsert: false,
  );
  static const VerificationMeta _cashValuePaiseMeta = const VerificationMeta(
    'cashValuePaise',
  );
  @override
  late final GeneratedColumn<int> cashValuePaise = GeneratedColumn<int>(
    'cash_value_paise',
    aliasedName,
    true,
    type: DriftSqlType.int,
    requiredDuringInsert: false,
  );
  @override
  List<GeneratedColumn> get $columns => [
    id,
    cycleId,
    slotId,
    goldRatePaisePerGram,
    lockedWeightMilliGrams,
    cashValuePaise,
  ];
  @override
  String get aliasedName => _alias ?? actualTableName;
  @override
  String get actualTableName => $name;
  static const String $name = 'retail_valuations';
  @override
  VerificationContext validateIntegrity(
    Insertable<RetailValuation> instance, {
    bool isInserting = false,
  }) {
    final context = VerificationContext();
    final data = instance.toColumns(true);
    if (data.containsKey('id')) {
      context.handle(_idMeta, id.isAcceptableOrUnknown(data['id']!, _idMeta));
    } else if (isInserting) {
      context.missing(_idMeta);
    }
    if (data.containsKey('cycle_id')) {
      context.handle(
        _cycleIdMeta,
        cycleId.isAcceptableOrUnknown(data['cycle_id']!, _cycleIdMeta),
      );
    } else if (isInserting) {
      context.missing(_cycleIdMeta);
    }
    if (data.containsKey('slot_id')) {
      context.handle(
        _slotIdMeta,
        slotId.isAcceptableOrUnknown(data['slot_id']!, _slotIdMeta),
      );
    } else if (isInserting) {
      context.missing(_slotIdMeta);
    }
    if (data.containsKey('gold_rate_paise_per_gram')) {
      context.handle(
        _goldRatePaisePerGramMeta,
        goldRatePaisePerGram.isAcceptableOrUnknown(
          data['gold_rate_paise_per_gram']!,
          _goldRatePaisePerGramMeta,
        ),
      );
    }
    if (data.containsKey('locked_weight_milli_grams')) {
      context.handle(
        _lockedWeightMilliGramsMeta,
        lockedWeightMilliGrams.isAcceptableOrUnknown(
          data['locked_weight_milli_grams']!,
          _lockedWeightMilliGramsMeta,
        ),
      );
    }
    if (data.containsKey('cash_value_paise')) {
      context.handle(
        _cashValuePaiseMeta,
        cashValuePaise.isAcceptableOrUnknown(
          data['cash_value_paise']!,
          _cashValuePaiseMeta,
        ),
      );
    }
    return context;
  }

  @override
  Set<GeneratedColumn> get $primaryKey => {id};
  @override
  List<Set<GeneratedColumn>> get uniqueKeys => [
    {cycleId, slotId},
  ];
  @override
  RetailValuation map(Map<String, dynamic> data, {String? tablePrefix}) {
    final effectivePrefix = tablePrefix != null ? '$tablePrefix.' : '';
    return RetailValuation(
      id: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}id'],
      )!,
      cycleId: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}cycle_id'],
      )!,
      slotId: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}slot_id'],
      )!,
      goldRatePaisePerGram: attachedDatabase.typeMapping.read(
        DriftSqlType.int,
        data['${effectivePrefix}gold_rate_paise_per_gram'],
      ),
      lockedWeightMilliGrams: attachedDatabase.typeMapping.read(
        DriftSqlType.int,
        data['${effectivePrefix}locked_weight_milli_grams'],
      ),
      cashValuePaise: attachedDatabase.typeMapping.read(
        DriftSqlType.int,
        data['${effectivePrefix}cash_value_paise'],
      ),
    );
  }

  @override
  $RetailValuationsTable createAlias(String alias) {
    return $RetailValuationsTable(attachedDatabase, alias);
  }
}

class RetailValuation extends DataClass implements Insertable<RetailValuation> {
  final String id;
  final String cycleId;
  final String slotId;
  final int? goldRatePaisePerGram;
  final int? lockedWeightMilliGrams;
  final int? cashValuePaise;
  const RetailValuation({
    required this.id,
    required this.cycleId,
    required this.slotId,
    this.goldRatePaisePerGram,
    this.lockedWeightMilliGrams,
    this.cashValuePaise,
  });
  @override
  Map<String, Expression> toColumns(bool nullToAbsent) {
    final map = <String, Expression>{};
    map['id'] = Variable<String>(id);
    map['cycle_id'] = Variable<String>(cycleId);
    map['slot_id'] = Variable<String>(slotId);
    if (!nullToAbsent || goldRatePaisePerGram != null) {
      map['gold_rate_paise_per_gram'] = Variable<int>(goldRatePaisePerGram);
    }
    if (!nullToAbsent || lockedWeightMilliGrams != null) {
      map['locked_weight_milli_grams'] = Variable<int>(lockedWeightMilliGrams);
    }
    if (!nullToAbsent || cashValuePaise != null) {
      map['cash_value_paise'] = Variable<int>(cashValuePaise);
    }
    return map;
  }

  RetailValuationsCompanion toCompanion(bool nullToAbsent) {
    return RetailValuationsCompanion(
      id: Value(id),
      cycleId: Value(cycleId),
      slotId: Value(slotId),
      goldRatePaisePerGram: goldRatePaisePerGram == null && nullToAbsent
          ? const Value.absent()
          : Value(goldRatePaisePerGram),
      lockedWeightMilliGrams: lockedWeightMilliGrams == null && nullToAbsent
          ? const Value.absent()
          : Value(lockedWeightMilliGrams),
      cashValuePaise: cashValuePaise == null && nullToAbsent
          ? const Value.absent()
          : Value(cashValuePaise),
    );
  }

  factory RetailValuation.fromJson(
    Map<String, dynamic> json, {
    ValueSerializer? serializer,
  }) {
    serializer ??= driftRuntimeOptions.defaultSerializer;
    return RetailValuation(
      id: serializer.fromJson<String>(json['id']),
      cycleId: serializer.fromJson<String>(json['cycleId']),
      slotId: serializer.fromJson<String>(json['slotId']),
      goldRatePaisePerGram: serializer.fromJson<int?>(
        json['goldRatePaisePerGram'],
      ),
      lockedWeightMilliGrams: serializer.fromJson<int?>(
        json['lockedWeightMilliGrams'],
      ),
      cashValuePaise: serializer.fromJson<int?>(json['cashValuePaise']),
    );
  }
  @override
  Map<String, dynamic> toJson({ValueSerializer? serializer}) {
    serializer ??= driftRuntimeOptions.defaultSerializer;
    return <String, dynamic>{
      'id': serializer.toJson<String>(id),
      'cycleId': serializer.toJson<String>(cycleId),
      'slotId': serializer.toJson<String>(slotId),
      'goldRatePaisePerGram': serializer.toJson<int?>(goldRatePaisePerGram),
      'lockedWeightMilliGrams': serializer.toJson<int?>(lockedWeightMilliGrams),
      'cashValuePaise': serializer.toJson<int?>(cashValuePaise),
    };
  }

  RetailValuation copyWith({
    String? id,
    String? cycleId,
    String? slotId,
    Value<int?> goldRatePaisePerGram = const Value.absent(),
    Value<int?> lockedWeightMilliGrams = const Value.absent(),
    Value<int?> cashValuePaise = const Value.absent(),
  }) => RetailValuation(
    id: id ?? this.id,
    cycleId: cycleId ?? this.cycleId,
    slotId: slotId ?? this.slotId,
    goldRatePaisePerGram: goldRatePaisePerGram.present
        ? goldRatePaisePerGram.value
        : this.goldRatePaisePerGram,
    lockedWeightMilliGrams: lockedWeightMilliGrams.present
        ? lockedWeightMilliGrams.value
        : this.lockedWeightMilliGrams,
    cashValuePaise: cashValuePaise.present
        ? cashValuePaise.value
        : this.cashValuePaise,
  );
  RetailValuation copyWithCompanion(RetailValuationsCompanion data) {
    return RetailValuation(
      id: data.id.present ? data.id.value : this.id,
      cycleId: data.cycleId.present ? data.cycleId.value : this.cycleId,
      slotId: data.slotId.present ? data.slotId.value : this.slotId,
      goldRatePaisePerGram: data.goldRatePaisePerGram.present
          ? data.goldRatePaisePerGram.value
          : this.goldRatePaisePerGram,
      lockedWeightMilliGrams: data.lockedWeightMilliGrams.present
          ? data.lockedWeightMilliGrams.value
          : this.lockedWeightMilliGrams,
      cashValuePaise: data.cashValuePaise.present
          ? data.cashValuePaise.value
          : this.cashValuePaise,
    );
  }

  @override
  String toString() {
    return (StringBuffer('RetailValuation(')
          ..write('id: $id, ')
          ..write('cycleId: $cycleId, ')
          ..write('slotId: $slotId, ')
          ..write('goldRatePaisePerGram: $goldRatePaisePerGram, ')
          ..write('lockedWeightMilliGrams: $lockedWeightMilliGrams, ')
          ..write('cashValuePaise: $cashValuePaise')
          ..write(')'))
        .toString();
  }

  @override
  int get hashCode => Object.hash(
    id,
    cycleId,
    slotId,
    goldRatePaisePerGram,
    lockedWeightMilliGrams,
    cashValuePaise,
  );
  @override
  bool operator ==(Object other) =>
      identical(this, other) ||
      (other is RetailValuation &&
          other.id == this.id &&
          other.cycleId == this.cycleId &&
          other.slotId == this.slotId &&
          other.goldRatePaisePerGram == this.goldRatePaisePerGram &&
          other.lockedWeightMilliGrams == this.lockedWeightMilliGrams &&
          other.cashValuePaise == this.cashValuePaise);
}

class RetailValuationsCompanion extends UpdateCompanion<RetailValuation> {
  final Value<String> id;
  final Value<String> cycleId;
  final Value<String> slotId;
  final Value<int?> goldRatePaisePerGram;
  final Value<int?> lockedWeightMilliGrams;
  final Value<int?> cashValuePaise;
  final Value<int> rowid;
  const RetailValuationsCompanion({
    this.id = const Value.absent(),
    this.cycleId = const Value.absent(),
    this.slotId = const Value.absent(),
    this.goldRatePaisePerGram = const Value.absent(),
    this.lockedWeightMilliGrams = const Value.absent(),
    this.cashValuePaise = const Value.absent(),
    this.rowid = const Value.absent(),
  });
  RetailValuationsCompanion.insert({
    required String id,
    required String cycleId,
    required String slotId,
    this.goldRatePaisePerGram = const Value.absent(),
    this.lockedWeightMilliGrams = const Value.absent(),
    this.cashValuePaise = const Value.absent(),
    this.rowid = const Value.absent(),
  }) : id = Value(id),
       cycleId = Value(cycleId),
       slotId = Value(slotId);
  static Insertable<RetailValuation> custom({
    Expression<String>? id,
    Expression<String>? cycleId,
    Expression<String>? slotId,
    Expression<int>? goldRatePaisePerGram,
    Expression<int>? lockedWeightMilliGrams,
    Expression<int>? cashValuePaise,
    Expression<int>? rowid,
  }) {
    return RawValuesInsertable({
      if (id != null) 'id': id,
      if (cycleId != null) 'cycle_id': cycleId,
      if (slotId != null) 'slot_id': slotId,
      if (goldRatePaisePerGram != null)
        'gold_rate_paise_per_gram': goldRatePaisePerGram,
      if (lockedWeightMilliGrams != null)
        'locked_weight_milli_grams': lockedWeightMilliGrams,
      if (cashValuePaise != null) 'cash_value_paise': cashValuePaise,
      if (rowid != null) 'rowid': rowid,
    });
  }

  RetailValuationsCompanion copyWith({
    Value<String>? id,
    Value<String>? cycleId,
    Value<String>? slotId,
    Value<int?>? goldRatePaisePerGram,
    Value<int?>? lockedWeightMilliGrams,
    Value<int?>? cashValuePaise,
    Value<int>? rowid,
  }) {
    return RetailValuationsCompanion(
      id: id ?? this.id,
      cycleId: cycleId ?? this.cycleId,
      slotId: slotId ?? this.slotId,
      goldRatePaisePerGram: goldRatePaisePerGram ?? this.goldRatePaisePerGram,
      lockedWeightMilliGrams:
          lockedWeightMilliGrams ?? this.lockedWeightMilliGrams,
      cashValuePaise: cashValuePaise ?? this.cashValuePaise,
      rowid: rowid ?? this.rowid,
    );
  }

  @override
  Map<String, Expression> toColumns(bool nullToAbsent) {
    final map = <String, Expression>{};
    if (id.present) {
      map['id'] = Variable<String>(id.value);
    }
    if (cycleId.present) {
      map['cycle_id'] = Variable<String>(cycleId.value);
    }
    if (slotId.present) {
      map['slot_id'] = Variable<String>(slotId.value);
    }
    if (goldRatePaisePerGram.present) {
      map['gold_rate_paise_per_gram'] = Variable<int>(
        goldRatePaisePerGram.value,
      );
    }
    if (lockedWeightMilliGrams.present) {
      map['locked_weight_milli_grams'] = Variable<int>(
        lockedWeightMilliGrams.value,
      );
    }
    if (cashValuePaise.present) {
      map['cash_value_paise'] = Variable<int>(cashValuePaise.value);
    }
    if (rowid.present) {
      map['rowid'] = Variable<int>(rowid.value);
    }
    return map;
  }

  @override
  String toString() {
    return (StringBuffer('RetailValuationsCompanion(')
          ..write('id: $id, ')
          ..write('cycleId: $cycleId, ')
          ..write('slotId: $slotId, ')
          ..write('goldRatePaisePerGram: $goldRatePaisePerGram, ')
          ..write('lockedWeightMilliGrams: $lockedWeightMilliGrams, ')
          ..write('cashValuePaise: $cashValuePaise, ')
          ..write('rowid: $rowid')
          ..write(')'))
        .toString();
  }
}

class $DividendEntriesTable extends DividendEntries
    with TableInfo<$DividendEntriesTable, DividendEntry> {
  @override
  final GeneratedDatabase attachedDatabase;
  final String? _alias;
  $DividendEntriesTable(this.attachedDatabase, [this._alias]);
  static const VerificationMeta _idMeta = const VerificationMeta('id');
  @override
  late final GeneratedColumn<String> id = GeneratedColumn<String>(
    'id',
    aliasedName,
    false,
    type: DriftSqlType.string,
    requiredDuringInsert: true,
  );
  static const VerificationMeta _cycleIdMeta = const VerificationMeta(
    'cycleId',
  );
  @override
  late final GeneratedColumn<String> cycleId = GeneratedColumn<String>(
    'cycle_id',
    aliasedName,
    false,
    type: DriftSqlType.string,
    requiredDuringInsert: true,
    defaultConstraints: GeneratedColumn.constraintIsAlways(
      'REFERENCES kitty_cycles (id) ON DELETE CASCADE',
    ),
  );
  static const VerificationMeta _recipientTypeMeta = const VerificationMeta(
    'recipientType',
  );
  @override
  late final GeneratedColumn<String> recipientType = GeneratedColumn<String>(
    'recipient_type',
    aliasedName,
    false,
    type: DriftSqlType.string,
    requiredDuringInsert: true,
  );
  static const VerificationMeta _recipientIdMeta = const VerificationMeta(
    'recipientId',
  );
  @override
  late final GeneratedColumn<String> recipientId = GeneratedColumn<String>(
    'recipient_id',
    aliasedName,
    false,
    type: DriftSqlType.string,
    requiredDuringInsert: true,
  );
  static const VerificationMeta _amountPaiseMeta = const VerificationMeta(
    'amountPaise',
  );
  @override
  late final GeneratedColumn<int> amountPaise = GeneratedColumn<int>(
    'amount_paise',
    aliasedName,
    false,
    type: DriftSqlType.int,
    requiredDuringInsert: true,
  );
  static const VerificationMeta _dispositionMeta = const VerificationMeta(
    'disposition',
  );
  @override
  late final GeneratedColumn<String> disposition = GeneratedColumn<String>(
    'disposition',
    aliasedName,
    false,
    type: DriftSqlType.string,
    requiredDuringInsert: true,
  );
  static const VerificationMeta _dueIdMeta = const VerificationMeta('dueId');
  @override
  late final GeneratedColumn<String> dueId = GeneratedColumn<String>(
    'due_id',
    aliasedName,
    true,
    type: DriftSqlType.string,
    requiredDuringInsert: false,
    defaultConstraints: GeneratedColumn.constraintIsAlways(
      'REFERENCES installment_dues (id) ON DELETE SET NULL',
    ),
  );
  @override
  List<GeneratedColumn> get $columns => [
    id,
    cycleId,
    recipientType,
    recipientId,
    amountPaise,
    disposition,
    dueId,
  ];
  @override
  String get aliasedName => _alias ?? actualTableName;
  @override
  String get actualTableName => $name;
  static const String $name = 'dividend_entries';
  @override
  VerificationContext validateIntegrity(
    Insertable<DividendEntry> instance, {
    bool isInserting = false,
  }) {
    final context = VerificationContext();
    final data = instance.toColumns(true);
    if (data.containsKey('id')) {
      context.handle(_idMeta, id.isAcceptableOrUnknown(data['id']!, _idMeta));
    } else if (isInserting) {
      context.missing(_idMeta);
    }
    if (data.containsKey('cycle_id')) {
      context.handle(
        _cycleIdMeta,
        cycleId.isAcceptableOrUnknown(data['cycle_id']!, _cycleIdMeta),
      );
    } else if (isInserting) {
      context.missing(_cycleIdMeta);
    }
    if (data.containsKey('recipient_type')) {
      context.handle(
        _recipientTypeMeta,
        recipientType.isAcceptableOrUnknown(
          data['recipient_type']!,
          _recipientTypeMeta,
        ),
      );
    } else if (isInserting) {
      context.missing(_recipientTypeMeta);
    }
    if (data.containsKey('recipient_id')) {
      context.handle(
        _recipientIdMeta,
        recipientId.isAcceptableOrUnknown(
          data['recipient_id']!,
          _recipientIdMeta,
        ),
      );
    } else if (isInserting) {
      context.missing(_recipientIdMeta);
    }
    if (data.containsKey('amount_paise')) {
      context.handle(
        _amountPaiseMeta,
        amountPaise.isAcceptableOrUnknown(
          data['amount_paise']!,
          _amountPaiseMeta,
        ),
      );
    } else if (isInserting) {
      context.missing(_amountPaiseMeta);
    }
    if (data.containsKey('disposition')) {
      context.handle(
        _dispositionMeta,
        disposition.isAcceptableOrUnknown(
          data['disposition']!,
          _dispositionMeta,
        ),
      );
    } else if (isInserting) {
      context.missing(_dispositionMeta);
    }
    if (data.containsKey('due_id')) {
      context.handle(
        _dueIdMeta,
        dueId.isAcceptableOrUnknown(data['due_id']!, _dueIdMeta),
      );
    }
    return context;
  }

  @override
  Set<GeneratedColumn> get $primaryKey => {id};
  @override
  DividendEntry map(Map<String, dynamic> data, {String? tablePrefix}) {
    final effectivePrefix = tablePrefix != null ? '$tablePrefix.' : '';
    return DividendEntry(
      id: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}id'],
      )!,
      cycleId: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}cycle_id'],
      )!,
      recipientType: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}recipient_type'],
      )!,
      recipientId: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}recipient_id'],
      )!,
      amountPaise: attachedDatabase.typeMapping.read(
        DriftSqlType.int,
        data['${effectivePrefix}amount_paise'],
      )!,
      disposition: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}disposition'],
      )!,
      dueId: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}due_id'],
      ),
    );
  }

  @override
  $DividendEntriesTable createAlias(String alias) {
    return $DividendEntriesTable(attachedDatabase, alias);
  }
}

class DividendEntry extends DataClass implements Insertable<DividendEntry> {
  final String id;
  final String cycleId;
  final String recipientType;
  final String recipientId;
  final int amountPaise;
  final String disposition;
  final String? dueId;
  const DividendEntry({
    required this.id,
    required this.cycleId,
    required this.recipientType,
    required this.recipientId,
    required this.amountPaise,
    required this.disposition,
    this.dueId,
  });
  @override
  Map<String, Expression> toColumns(bool nullToAbsent) {
    final map = <String, Expression>{};
    map['id'] = Variable<String>(id);
    map['cycle_id'] = Variable<String>(cycleId);
    map['recipient_type'] = Variable<String>(recipientType);
    map['recipient_id'] = Variable<String>(recipientId);
    map['amount_paise'] = Variable<int>(amountPaise);
    map['disposition'] = Variable<String>(disposition);
    if (!nullToAbsent || dueId != null) {
      map['due_id'] = Variable<String>(dueId);
    }
    return map;
  }

  DividendEntriesCompanion toCompanion(bool nullToAbsent) {
    return DividendEntriesCompanion(
      id: Value(id),
      cycleId: Value(cycleId),
      recipientType: Value(recipientType),
      recipientId: Value(recipientId),
      amountPaise: Value(amountPaise),
      disposition: Value(disposition),
      dueId: dueId == null && nullToAbsent
          ? const Value.absent()
          : Value(dueId),
    );
  }

  factory DividendEntry.fromJson(
    Map<String, dynamic> json, {
    ValueSerializer? serializer,
  }) {
    serializer ??= driftRuntimeOptions.defaultSerializer;
    return DividendEntry(
      id: serializer.fromJson<String>(json['id']),
      cycleId: serializer.fromJson<String>(json['cycleId']),
      recipientType: serializer.fromJson<String>(json['recipientType']),
      recipientId: serializer.fromJson<String>(json['recipientId']),
      amountPaise: serializer.fromJson<int>(json['amountPaise']),
      disposition: serializer.fromJson<String>(json['disposition']),
      dueId: serializer.fromJson<String?>(json['dueId']),
    );
  }
  @override
  Map<String, dynamic> toJson({ValueSerializer? serializer}) {
    serializer ??= driftRuntimeOptions.defaultSerializer;
    return <String, dynamic>{
      'id': serializer.toJson<String>(id),
      'cycleId': serializer.toJson<String>(cycleId),
      'recipientType': serializer.toJson<String>(recipientType),
      'recipientId': serializer.toJson<String>(recipientId),
      'amountPaise': serializer.toJson<int>(amountPaise),
      'disposition': serializer.toJson<String>(disposition),
      'dueId': serializer.toJson<String?>(dueId),
    };
  }

  DividendEntry copyWith({
    String? id,
    String? cycleId,
    String? recipientType,
    String? recipientId,
    int? amountPaise,
    String? disposition,
    Value<String?> dueId = const Value.absent(),
  }) => DividendEntry(
    id: id ?? this.id,
    cycleId: cycleId ?? this.cycleId,
    recipientType: recipientType ?? this.recipientType,
    recipientId: recipientId ?? this.recipientId,
    amountPaise: amountPaise ?? this.amountPaise,
    disposition: disposition ?? this.disposition,
    dueId: dueId.present ? dueId.value : this.dueId,
  );
  DividendEntry copyWithCompanion(DividendEntriesCompanion data) {
    return DividendEntry(
      id: data.id.present ? data.id.value : this.id,
      cycleId: data.cycleId.present ? data.cycleId.value : this.cycleId,
      recipientType: data.recipientType.present
          ? data.recipientType.value
          : this.recipientType,
      recipientId: data.recipientId.present
          ? data.recipientId.value
          : this.recipientId,
      amountPaise: data.amountPaise.present
          ? data.amountPaise.value
          : this.amountPaise,
      disposition: data.disposition.present
          ? data.disposition.value
          : this.disposition,
      dueId: data.dueId.present ? data.dueId.value : this.dueId,
    );
  }

  @override
  String toString() {
    return (StringBuffer('DividendEntry(')
          ..write('id: $id, ')
          ..write('cycleId: $cycleId, ')
          ..write('recipientType: $recipientType, ')
          ..write('recipientId: $recipientId, ')
          ..write('amountPaise: $amountPaise, ')
          ..write('disposition: $disposition, ')
          ..write('dueId: $dueId')
          ..write(')'))
        .toString();
  }

  @override
  int get hashCode => Object.hash(
    id,
    cycleId,
    recipientType,
    recipientId,
    amountPaise,
    disposition,
    dueId,
  );
  @override
  bool operator ==(Object other) =>
      identical(this, other) ||
      (other is DividendEntry &&
          other.id == this.id &&
          other.cycleId == this.cycleId &&
          other.recipientType == this.recipientType &&
          other.recipientId == this.recipientId &&
          other.amountPaise == this.amountPaise &&
          other.disposition == this.disposition &&
          other.dueId == this.dueId);
}

class DividendEntriesCompanion extends UpdateCompanion<DividendEntry> {
  final Value<String> id;
  final Value<String> cycleId;
  final Value<String> recipientType;
  final Value<String> recipientId;
  final Value<int> amountPaise;
  final Value<String> disposition;
  final Value<String?> dueId;
  final Value<int> rowid;
  const DividendEntriesCompanion({
    this.id = const Value.absent(),
    this.cycleId = const Value.absent(),
    this.recipientType = const Value.absent(),
    this.recipientId = const Value.absent(),
    this.amountPaise = const Value.absent(),
    this.disposition = const Value.absent(),
    this.dueId = const Value.absent(),
    this.rowid = const Value.absent(),
  });
  DividendEntriesCompanion.insert({
    required String id,
    required String cycleId,
    required String recipientType,
    required String recipientId,
    required int amountPaise,
    required String disposition,
    this.dueId = const Value.absent(),
    this.rowid = const Value.absent(),
  }) : id = Value(id),
       cycleId = Value(cycleId),
       recipientType = Value(recipientType),
       recipientId = Value(recipientId),
       amountPaise = Value(amountPaise),
       disposition = Value(disposition);
  static Insertable<DividendEntry> custom({
    Expression<String>? id,
    Expression<String>? cycleId,
    Expression<String>? recipientType,
    Expression<String>? recipientId,
    Expression<int>? amountPaise,
    Expression<String>? disposition,
    Expression<String>? dueId,
    Expression<int>? rowid,
  }) {
    return RawValuesInsertable({
      if (id != null) 'id': id,
      if (cycleId != null) 'cycle_id': cycleId,
      if (recipientType != null) 'recipient_type': recipientType,
      if (recipientId != null) 'recipient_id': recipientId,
      if (amountPaise != null) 'amount_paise': amountPaise,
      if (disposition != null) 'disposition': disposition,
      if (dueId != null) 'due_id': dueId,
      if (rowid != null) 'rowid': rowid,
    });
  }

  DividendEntriesCompanion copyWith({
    Value<String>? id,
    Value<String>? cycleId,
    Value<String>? recipientType,
    Value<String>? recipientId,
    Value<int>? amountPaise,
    Value<String>? disposition,
    Value<String?>? dueId,
    Value<int>? rowid,
  }) {
    return DividendEntriesCompanion(
      id: id ?? this.id,
      cycleId: cycleId ?? this.cycleId,
      recipientType: recipientType ?? this.recipientType,
      recipientId: recipientId ?? this.recipientId,
      amountPaise: amountPaise ?? this.amountPaise,
      disposition: disposition ?? this.disposition,
      dueId: dueId ?? this.dueId,
      rowid: rowid ?? this.rowid,
    );
  }

  @override
  Map<String, Expression> toColumns(bool nullToAbsent) {
    final map = <String, Expression>{};
    if (id.present) {
      map['id'] = Variable<String>(id.value);
    }
    if (cycleId.present) {
      map['cycle_id'] = Variable<String>(cycleId.value);
    }
    if (recipientType.present) {
      map['recipient_type'] = Variable<String>(recipientType.value);
    }
    if (recipientId.present) {
      map['recipient_id'] = Variable<String>(recipientId.value);
    }
    if (amountPaise.present) {
      map['amount_paise'] = Variable<int>(amountPaise.value);
    }
    if (disposition.present) {
      map['disposition'] = Variable<String>(disposition.value);
    }
    if (dueId.present) {
      map['due_id'] = Variable<String>(dueId.value);
    }
    if (rowid.present) {
      map['rowid'] = Variable<int>(rowid.value);
    }
    return map;
  }

  @override
  String toString() {
    return (StringBuffer('DividendEntriesCompanion(')
          ..write('id: $id, ')
          ..write('cycleId: $cycleId, ')
          ..write('recipientType: $recipientType, ')
          ..write('recipientId: $recipientId, ')
          ..write('amountPaise: $amountPaise, ')
          ..write('disposition: $disposition, ')
          ..write('dueId: $dueId, ')
          ..write('rowid: $rowid')
          ..write(')'))
        .toString();
  }
}

class $MemberReliabilityTable extends MemberReliability
    with TableInfo<$MemberReliabilityTable, MemberReliabilityData> {
  @override
  final GeneratedDatabase attachedDatabase;
  final String? _alias;
  $MemberReliabilityTable(this.attachedDatabase, [this._alias]);
  static const VerificationMeta _idMeta = const VerificationMeta('id');
  @override
  late final GeneratedColumn<String> id = GeneratedColumn<String>(
    'id',
    aliasedName,
    false,
    type: DriftSqlType.string,
    requiredDuringInsert: true,
  );
  static const VerificationMeta _memberIdMeta = const VerificationMeta(
    'memberId',
  );
  @override
  late final GeneratedColumn<String> memberId = GeneratedColumn<String>(
    'member_id',
    aliasedName,
    false,
    type: DriftSqlType.string,
    requiredDuringInsert: true,
    defaultConstraints: GeneratedColumn.constraintIsAlways(
      'REFERENCES members (id) ON DELETE CASCADE',
    ),
  );
  static const VerificationMeta _kittyIdMeta = const VerificationMeta(
    'kittyId',
  );
  @override
  late final GeneratedColumn<String> kittyId = GeneratedColumn<String>(
    'kitty_id',
    aliasedName,
    true,
    type: DriftSqlType.string,
    requiredDuringInsert: false,
    defaultConstraints: GeneratedColumn.constraintIsAlways(
      'REFERENCES kitties (id) ON DELETE SET NULL',
    ),
  );
  static const VerificationMeta _tagMeta = const VerificationMeta('tag');
  @override
  late final GeneratedColumn<String> tag = GeneratedColumn<String>(
    'tag',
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
  static const VerificationMeta _createdAtMeta = const VerificationMeta(
    'createdAt',
  );
  @override
  late final GeneratedColumn<int> createdAt = GeneratedColumn<int>(
    'created_at',
    aliasedName,
    false,
    type: DriftSqlType.int,
    requiredDuringInsert: true,
  );
  @override
  List<GeneratedColumn> get $columns => [
    id,
    memberId,
    kittyId,
    tag,
    note,
    createdAt,
  ];
  @override
  String get aliasedName => _alias ?? actualTableName;
  @override
  String get actualTableName => $name;
  static const String $name = 'member_reliability';
  @override
  VerificationContext validateIntegrity(
    Insertable<MemberReliabilityData> instance, {
    bool isInserting = false,
  }) {
    final context = VerificationContext();
    final data = instance.toColumns(true);
    if (data.containsKey('id')) {
      context.handle(_idMeta, id.isAcceptableOrUnknown(data['id']!, _idMeta));
    } else if (isInserting) {
      context.missing(_idMeta);
    }
    if (data.containsKey('member_id')) {
      context.handle(
        _memberIdMeta,
        memberId.isAcceptableOrUnknown(data['member_id']!, _memberIdMeta),
      );
    } else if (isInserting) {
      context.missing(_memberIdMeta);
    }
    if (data.containsKey('kitty_id')) {
      context.handle(
        _kittyIdMeta,
        kittyId.isAcceptableOrUnknown(data['kitty_id']!, _kittyIdMeta),
      );
    }
    if (data.containsKey('tag')) {
      context.handle(
        _tagMeta,
        tag.isAcceptableOrUnknown(data['tag']!, _tagMeta),
      );
    } else if (isInserting) {
      context.missing(_tagMeta);
    }
    if (data.containsKey('note')) {
      context.handle(
        _noteMeta,
        note.isAcceptableOrUnknown(data['note']!, _noteMeta),
      );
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
  MemberReliabilityData map(Map<String, dynamic> data, {String? tablePrefix}) {
    final effectivePrefix = tablePrefix != null ? '$tablePrefix.' : '';
    return MemberReliabilityData(
      id: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}id'],
      )!,
      memberId: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}member_id'],
      )!,
      kittyId: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}kitty_id'],
      ),
      tag: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}tag'],
      )!,
      note: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}note'],
      ),
      createdAt: attachedDatabase.typeMapping.read(
        DriftSqlType.int,
        data['${effectivePrefix}created_at'],
      )!,
    );
  }

  @override
  $MemberReliabilityTable createAlias(String alias) {
    return $MemberReliabilityTable(attachedDatabase, alias);
  }
}

class MemberReliabilityData extends DataClass
    implements Insertable<MemberReliabilityData> {
  final String id;
  final String memberId;
  final String? kittyId;
  final String tag;
  final String? note;
  final int createdAt;
  const MemberReliabilityData({
    required this.id,
    required this.memberId,
    this.kittyId,
    required this.tag,
    this.note,
    required this.createdAt,
  });
  @override
  Map<String, Expression> toColumns(bool nullToAbsent) {
    final map = <String, Expression>{};
    map['id'] = Variable<String>(id);
    map['member_id'] = Variable<String>(memberId);
    if (!nullToAbsent || kittyId != null) {
      map['kitty_id'] = Variable<String>(kittyId);
    }
    map['tag'] = Variable<String>(tag);
    if (!nullToAbsent || note != null) {
      map['note'] = Variable<String>(note);
    }
    map['created_at'] = Variable<int>(createdAt);
    return map;
  }

  MemberReliabilityCompanion toCompanion(bool nullToAbsent) {
    return MemberReliabilityCompanion(
      id: Value(id),
      memberId: Value(memberId),
      kittyId: kittyId == null && nullToAbsent
          ? const Value.absent()
          : Value(kittyId),
      tag: Value(tag),
      note: note == null && nullToAbsent ? const Value.absent() : Value(note),
      createdAt: Value(createdAt),
    );
  }

  factory MemberReliabilityData.fromJson(
    Map<String, dynamic> json, {
    ValueSerializer? serializer,
  }) {
    serializer ??= driftRuntimeOptions.defaultSerializer;
    return MemberReliabilityData(
      id: serializer.fromJson<String>(json['id']),
      memberId: serializer.fromJson<String>(json['memberId']),
      kittyId: serializer.fromJson<String?>(json['kittyId']),
      tag: serializer.fromJson<String>(json['tag']),
      note: serializer.fromJson<String?>(json['note']),
      createdAt: serializer.fromJson<int>(json['createdAt']),
    );
  }
  @override
  Map<String, dynamic> toJson({ValueSerializer? serializer}) {
    serializer ??= driftRuntimeOptions.defaultSerializer;
    return <String, dynamic>{
      'id': serializer.toJson<String>(id),
      'memberId': serializer.toJson<String>(memberId),
      'kittyId': serializer.toJson<String?>(kittyId),
      'tag': serializer.toJson<String>(tag),
      'note': serializer.toJson<String?>(note),
      'createdAt': serializer.toJson<int>(createdAt),
    };
  }

  MemberReliabilityData copyWith({
    String? id,
    String? memberId,
    Value<String?> kittyId = const Value.absent(),
    String? tag,
    Value<String?> note = const Value.absent(),
    int? createdAt,
  }) => MemberReliabilityData(
    id: id ?? this.id,
    memberId: memberId ?? this.memberId,
    kittyId: kittyId.present ? kittyId.value : this.kittyId,
    tag: tag ?? this.tag,
    note: note.present ? note.value : this.note,
    createdAt: createdAt ?? this.createdAt,
  );
  MemberReliabilityData copyWithCompanion(MemberReliabilityCompanion data) {
    return MemberReliabilityData(
      id: data.id.present ? data.id.value : this.id,
      memberId: data.memberId.present ? data.memberId.value : this.memberId,
      kittyId: data.kittyId.present ? data.kittyId.value : this.kittyId,
      tag: data.tag.present ? data.tag.value : this.tag,
      note: data.note.present ? data.note.value : this.note,
      createdAt: data.createdAt.present ? data.createdAt.value : this.createdAt,
    );
  }

  @override
  String toString() {
    return (StringBuffer('MemberReliabilityData(')
          ..write('id: $id, ')
          ..write('memberId: $memberId, ')
          ..write('kittyId: $kittyId, ')
          ..write('tag: $tag, ')
          ..write('note: $note, ')
          ..write('createdAt: $createdAt')
          ..write(')'))
        .toString();
  }

  @override
  int get hashCode => Object.hash(id, memberId, kittyId, tag, note, createdAt);
  @override
  bool operator ==(Object other) =>
      identical(this, other) ||
      (other is MemberReliabilityData &&
          other.id == this.id &&
          other.memberId == this.memberId &&
          other.kittyId == this.kittyId &&
          other.tag == this.tag &&
          other.note == this.note &&
          other.createdAt == this.createdAt);
}

class MemberReliabilityCompanion
    extends UpdateCompanion<MemberReliabilityData> {
  final Value<String> id;
  final Value<String> memberId;
  final Value<String?> kittyId;
  final Value<String> tag;
  final Value<String?> note;
  final Value<int> createdAt;
  final Value<int> rowid;
  const MemberReliabilityCompanion({
    this.id = const Value.absent(),
    this.memberId = const Value.absent(),
    this.kittyId = const Value.absent(),
    this.tag = const Value.absent(),
    this.note = const Value.absent(),
    this.createdAt = const Value.absent(),
    this.rowid = const Value.absent(),
  });
  MemberReliabilityCompanion.insert({
    required String id,
    required String memberId,
    this.kittyId = const Value.absent(),
    required String tag,
    this.note = const Value.absent(),
    required int createdAt,
    this.rowid = const Value.absent(),
  }) : id = Value(id),
       memberId = Value(memberId),
       tag = Value(tag),
       createdAt = Value(createdAt);
  static Insertable<MemberReliabilityData> custom({
    Expression<String>? id,
    Expression<String>? memberId,
    Expression<String>? kittyId,
    Expression<String>? tag,
    Expression<String>? note,
    Expression<int>? createdAt,
    Expression<int>? rowid,
  }) {
    return RawValuesInsertable({
      if (id != null) 'id': id,
      if (memberId != null) 'member_id': memberId,
      if (kittyId != null) 'kitty_id': kittyId,
      if (tag != null) 'tag': tag,
      if (note != null) 'note': note,
      if (createdAt != null) 'created_at': createdAt,
      if (rowid != null) 'rowid': rowid,
    });
  }

  MemberReliabilityCompanion copyWith({
    Value<String>? id,
    Value<String>? memberId,
    Value<String?>? kittyId,
    Value<String>? tag,
    Value<String?>? note,
    Value<int>? createdAt,
    Value<int>? rowid,
  }) {
    return MemberReliabilityCompanion(
      id: id ?? this.id,
      memberId: memberId ?? this.memberId,
      kittyId: kittyId ?? this.kittyId,
      tag: tag ?? this.tag,
      note: note ?? this.note,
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
    if (memberId.present) {
      map['member_id'] = Variable<String>(memberId.value);
    }
    if (kittyId.present) {
      map['kitty_id'] = Variable<String>(kittyId.value);
    }
    if (tag.present) {
      map['tag'] = Variable<String>(tag.value);
    }
    if (note.present) {
      map['note'] = Variable<String>(note.value);
    }
    if (createdAt.present) {
      map['created_at'] = Variable<int>(createdAt.value);
    }
    if (rowid.present) {
      map['rowid'] = Variable<int>(rowid.value);
    }
    return map;
  }

  @override
  String toString() {
    return (StringBuffer('MemberReliabilityCompanion(')
          ..write('id: $id, ')
          ..write('memberId: $memberId, ')
          ..write('kittyId: $kittyId, ')
          ..write('tag: $tag, ')
          ..write('note: $note, ')
          ..write('createdAt: $createdAt, ')
          ..write('rowid: $rowid')
          ..write(')'))
        .toString();
  }
}

class $AuditEntriesTable extends AuditEntries
    with TableInfo<$AuditEntriesTable, AuditEntry> {
  @override
  final GeneratedDatabase attachedDatabase;
  final String? _alias;
  $AuditEntriesTable(this.attachedDatabase, [this._alias]);
  static const VerificationMeta _idMeta = const VerificationMeta('id');
  @override
  late final GeneratedColumn<String> id = GeneratedColumn<String>(
    'id',
    aliasedName,
    false,
    type: DriftSqlType.string,
    requiredDuringInsert: true,
  );
  static const VerificationMeta _entityTypeMeta = const VerificationMeta(
    'entityType',
  );
  @override
  late final GeneratedColumn<String> entityType = GeneratedColumn<String>(
    'entity_type',
    aliasedName,
    false,
    type: DriftSqlType.string,
    requiredDuringInsert: true,
  );
  static const VerificationMeta _entityIdMeta = const VerificationMeta(
    'entityId',
  );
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
  static const VerificationMeta _payloadJsonMeta = const VerificationMeta(
    'payloadJson',
  );
  @override
  late final GeneratedColumn<String> payloadJson = GeneratedColumn<String>(
    'payload_json',
    aliasedName,
    false,
    type: DriftSqlType.string,
    requiredDuringInsert: true,
  );
  static const VerificationMeta _createdAtMeta = const VerificationMeta(
    'createdAt',
  );
  @override
  late final GeneratedColumn<int> createdAt = GeneratedColumn<int>(
    'created_at',
    aliasedName,
    false,
    type: DriftSqlType.int,
    requiredDuringInsert: true,
  );
  @override
  List<GeneratedColumn> get $columns => [
    id,
    entityType,
    entityId,
    action,
    payloadJson,
    createdAt,
  ];
  @override
  String get aliasedName => _alias ?? actualTableName;
  @override
  String get actualTableName => $name;
  static const String $name = 'audit_entries';
  @override
  VerificationContext validateIntegrity(
    Insertable<AuditEntry> instance, {
    bool isInserting = false,
  }) {
    final context = VerificationContext();
    final data = instance.toColumns(true);
    if (data.containsKey('id')) {
      context.handle(_idMeta, id.isAcceptableOrUnknown(data['id']!, _idMeta));
    } else if (isInserting) {
      context.missing(_idMeta);
    }
    if (data.containsKey('entity_type')) {
      context.handle(
        _entityTypeMeta,
        entityType.isAcceptableOrUnknown(data['entity_type']!, _entityTypeMeta),
      );
    } else if (isInserting) {
      context.missing(_entityTypeMeta);
    }
    if (data.containsKey('entity_id')) {
      context.handle(
        _entityIdMeta,
        entityId.isAcceptableOrUnknown(data['entity_id']!, _entityIdMeta),
      );
    } else if (isInserting) {
      context.missing(_entityIdMeta);
    }
    if (data.containsKey('action')) {
      context.handle(
        _actionMeta,
        action.isAcceptableOrUnknown(data['action']!, _actionMeta),
      );
    } else if (isInserting) {
      context.missing(_actionMeta);
    }
    if (data.containsKey('payload_json')) {
      context.handle(
        _payloadJsonMeta,
        payloadJson.isAcceptableOrUnknown(
          data['payload_json']!,
          _payloadJsonMeta,
        ),
      );
    } else if (isInserting) {
      context.missing(_payloadJsonMeta);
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
  AuditEntry map(Map<String, dynamic> data, {String? tablePrefix}) {
    final effectivePrefix = tablePrefix != null ? '$tablePrefix.' : '';
    return AuditEntry(
      id: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}id'],
      )!,
      entityType: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}entity_type'],
      )!,
      entityId: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}entity_id'],
      )!,
      action: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}action'],
      )!,
      payloadJson: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}payload_json'],
      )!,
      createdAt: attachedDatabase.typeMapping.read(
        DriftSqlType.int,
        data['${effectivePrefix}created_at'],
      )!,
    );
  }

  @override
  $AuditEntriesTable createAlias(String alias) {
    return $AuditEntriesTable(attachedDatabase, alias);
  }
}

class AuditEntry extends DataClass implements Insertable<AuditEntry> {
  final String id;
  final String entityType;
  final String entityId;
  final String action;
  final String payloadJson;
  final int createdAt;
  const AuditEntry({
    required this.id,
    required this.entityType,
    required this.entityId,
    required this.action,
    required this.payloadJson,
    required this.createdAt,
  });
  @override
  Map<String, Expression> toColumns(bool nullToAbsent) {
    final map = <String, Expression>{};
    map['id'] = Variable<String>(id);
    map['entity_type'] = Variable<String>(entityType);
    map['entity_id'] = Variable<String>(entityId);
    map['action'] = Variable<String>(action);
    map['payload_json'] = Variable<String>(payloadJson);
    map['created_at'] = Variable<int>(createdAt);
    return map;
  }

  AuditEntriesCompanion toCompanion(bool nullToAbsent) {
    return AuditEntriesCompanion(
      id: Value(id),
      entityType: Value(entityType),
      entityId: Value(entityId),
      action: Value(action),
      payloadJson: Value(payloadJson),
      createdAt: Value(createdAt),
    );
  }

  factory AuditEntry.fromJson(
    Map<String, dynamic> json, {
    ValueSerializer? serializer,
  }) {
    serializer ??= driftRuntimeOptions.defaultSerializer;
    return AuditEntry(
      id: serializer.fromJson<String>(json['id']),
      entityType: serializer.fromJson<String>(json['entityType']),
      entityId: serializer.fromJson<String>(json['entityId']),
      action: serializer.fromJson<String>(json['action']),
      payloadJson: serializer.fromJson<String>(json['payloadJson']),
      createdAt: serializer.fromJson<int>(json['createdAt']),
    );
  }
  @override
  Map<String, dynamic> toJson({ValueSerializer? serializer}) {
    serializer ??= driftRuntimeOptions.defaultSerializer;
    return <String, dynamic>{
      'id': serializer.toJson<String>(id),
      'entityType': serializer.toJson<String>(entityType),
      'entityId': serializer.toJson<String>(entityId),
      'action': serializer.toJson<String>(action),
      'payloadJson': serializer.toJson<String>(payloadJson),
      'createdAt': serializer.toJson<int>(createdAt),
    };
  }

  AuditEntry copyWith({
    String? id,
    String? entityType,
    String? entityId,
    String? action,
    String? payloadJson,
    int? createdAt,
  }) => AuditEntry(
    id: id ?? this.id,
    entityType: entityType ?? this.entityType,
    entityId: entityId ?? this.entityId,
    action: action ?? this.action,
    payloadJson: payloadJson ?? this.payloadJson,
    createdAt: createdAt ?? this.createdAt,
  );
  AuditEntry copyWithCompanion(AuditEntriesCompanion data) {
    return AuditEntry(
      id: data.id.present ? data.id.value : this.id,
      entityType: data.entityType.present
          ? data.entityType.value
          : this.entityType,
      entityId: data.entityId.present ? data.entityId.value : this.entityId,
      action: data.action.present ? data.action.value : this.action,
      payloadJson: data.payloadJson.present
          ? data.payloadJson.value
          : this.payloadJson,
      createdAt: data.createdAt.present ? data.createdAt.value : this.createdAt,
    );
  }

  @override
  String toString() {
    return (StringBuffer('AuditEntry(')
          ..write('id: $id, ')
          ..write('entityType: $entityType, ')
          ..write('entityId: $entityId, ')
          ..write('action: $action, ')
          ..write('payloadJson: $payloadJson, ')
          ..write('createdAt: $createdAt')
          ..write(')'))
        .toString();
  }

  @override
  int get hashCode =>
      Object.hash(id, entityType, entityId, action, payloadJson, createdAt);
  @override
  bool operator ==(Object other) =>
      identical(this, other) ||
      (other is AuditEntry &&
          other.id == this.id &&
          other.entityType == this.entityType &&
          other.entityId == this.entityId &&
          other.action == this.action &&
          other.payloadJson == this.payloadJson &&
          other.createdAt == this.createdAt);
}

class AuditEntriesCompanion extends UpdateCompanion<AuditEntry> {
  final Value<String> id;
  final Value<String> entityType;
  final Value<String> entityId;
  final Value<String> action;
  final Value<String> payloadJson;
  final Value<int> createdAt;
  final Value<int> rowid;
  const AuditEntriesCompanion({
    this.id = const Value.absent(),
    this.entityType = const Value.absent(),
    this.entityId = const Value.absent(),
    this.action = const Value.absent(),
    this.payloadJson = const Value.absent(),
    this.createdAt = const Value.absent(),
    this.rowid = const Value.absent(),
  });
  AuditEntriesCompanion.insert({
    required String id,
    required String entityType,
    required String entityId,
    required String action,
    required String payloadJson,
    required int createdAt,
    this.rowid = const Value.absent(),
  }) : id = Value(id),
       entityType = Value(entityType),
       entityId = Value(entityId),
       action = Value(action),
       payloadJson = Value(payloadJson),
       createdAt = Value(createdAt);
  static Insertable<AuditEntry> custom({
    Expression<String>? id,
    Expression<String>? entityType,
    Expression<String>? entityId,
    Expression<String>? action,
    Expression<String>? payloadJson,
    Expression<int>? createdAt,
    Expression<int>? rowid,
  }) {
    return RawValuesInsertable({
      if (id != null) 'id': id,
      if (entityType != null) 'entity_type': entityType,
      if (entityId != null) 'entity_id': entityId,
      if (action != null) 'action': action,
      if (payloadJson != null) 'payload_json': payloadJson,
      if (createdAt != null) 'created_at': createdAt,
      if (rowid != null) 'rowid': rowid,
    });
  }

  AuditEntriesCompanion copyWith({
    Value<String>? id,
    Value<String>? entityType,
    Value<String>? entityId,
    Value<String>? action,
    Value<String>? payloadJson,
    Value<int>? createdAt,
    Value<int>? rowid,
  }) {
    return AuditEntriesCompanion(
      id: id ?? this.id,
      entityType: entityType ?? this.entityType,
      entityId: entityId ?? this.entityId,
      action: action ?? this.action,
      payloadJson: payloadJson ?? this.payloadJson,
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
    if (entityType.present) {
      map['entity_type'] = Variable<String>(entityType.value);
    }
    if (entityId.present) {
      map['entity_id'] = Variable<String>(entityId.value);
    }
    if (action.present) {
      map['action'] = Variable<String>(action.value);
    }
    if (payloadJson.present) {
      map['payload_json'] = Variable<String>(payloadJson.value);
    }
    if (createdAt.present) {
      map['created_at'] = Variable<int>(createdAt.value);
    }
    if (rowid.present) {
      map['rowid'] = Variable<int>(rowid.value);
    }
    return map;
  }

  @override
  String toString() {
    return (StringBuffer('AuditEntriesCompanion(')
          ..write('id: $id, ')
          ..write('entityType: $entityType, ')
          ..write('entityId: $entityId, ')
          ..write('action: $action, ')
          ..write('payloadJson: $payloadJson, ')
          ..write('createdAt: $createdAt, ')
          ..write('rowid: $rowid')
          ..write(')'))
        .toString();
  }
}

abstract class _$AppDatabase extends GeneratedDatabase {
  _$AppDatabase(QueryExecutor e) : super(e);
  $AppDatabaseManager get managers => $AppDatabaseManager(this);
  late final $KittiesTable kitties = $KittiesTable(this);
  late final $MembersTable members = $MembersTable(this);
  late final $KittySlotsTable kittySlots = $KittySlotsTable(this);
  late final $SlotHoldersTable slotHolders = $SlotHoldersTable(this);
  late final $KittyCyclesTable kittyCycles = $KittyCyclesTable(this);
  late final $InstallmentDuesTable installmentDues = $InstallmentDuesTable(
    this,
  );
  late final $PaymentsTable payments = $PaymentsTable(this);
  late final $PayoutsTable payouts = $PayoutsTable(this);
  late final $PayoutAllocationsTable payoutAllocations =
      $PayoutAllocationsTable(this);
  late final $RetailValuationsTable retailValuations = $RetailValuationsTable(
    this,
  );
  late final $DividendEntriesTable dividendEntries = $DividendEntriesTable(
    this,
  );
  late final $MemberReliabilityTable memberReliability =
      $MemberReliabilityTable(this);
  late final $AuditEntriesTable auditEntries = $AuditEntriesTable(this);
  late final Index kittiesStatusCreated = Index(
    'kitties_status_created',
    'CREATE INDEX kitties_status_created ON kitties (status, created_at)',
  );
  late final Index membersName = Index(
    'members_name',
    'CREATE INDEX members_name ON members (name)',
  );
  late final Index slotsKittyActive = Index(
    'slots_kitty_active',
    'CREATE INDEX slots_kitty_active ON kitty_slots (kitty_id, is_active)',
  );
  late final Index slotHoldersMember = Index(
    'slot_holders_member',
    'CREATE INDEX slot_holders_member ON slot_holders (member_id, slot_id)',
  );
  late final Index cyclesKittyDue = Index(
    'cycles_kitty_due',
    'CREATE INDEX cycles_kitty_due ON kitty_cycles (kitty_id, due_at)',
  );
  late final Index duesCycleHolder = Index(
    'dues_cycle_holder',
    'CREATE INDEX dues_cycle_holder ON installment_dues (cycle_id, slot_holder_id)',
  );
  late final Index paymentsDueDate = Index(
    'payments_due_date',
    'CREATE INDEX payments_due_date ON payments (due_id, paid_at)',
  );
  late final Index payoutAllocationsSlotHolder = Index(
    'payout_allocations_slot_holder',
    'CREATE INDEX payout_allocations_slot_holder ON payout_allocations (slot_holder_id, payout_id)',
  );
  late final Index memberReliabilityMemberTime = Index(
    'member_reliability_member_time',
    'CREATE INDEX member_reliability_member_time ON member_reliability (member_id, created_at)',
  );
  late final Index auditEntityTime = Index(
    'audit_entity_time',
    'CREATE INDEX audit_entity_time ON audit_entries (entity_type, entity_id, created_at)',
  );
  @override
  Iterable<TableInfo<Table, Object?>> get allTables =>
      allSchemaEntities.whereType<TableInfo<Table, Object?>>();
  @override
  List<DatabaseSchemaEntity> get allSchemaEntities => [
    kitties,
    members,
    kittySlots,
    slotHolders,
    kittyCycles,
    installmentDues,
    payments,
    payouts,
    payoutAllocations,
    retailValuations,
    dividendEntries,
    memberReliability,
    auditEntries,
    kittiesStatusCreated,
    membersName,
    slotsKittyActive,
    slotHoldersMember,
    cyclesKittyDue,
    duesCycleHolder,
    paymentsDueDate,
    payoutAllocationsSlotHolder,
    memberReliabilityMemberTime,
    auditEntityTime,
  ];
  @override
  StreamQueryUpdateRules get streamUpdateRules => const StreamQueryUpdateRules([
    WritePropagation(
      on: TableUpdateQuery.onTableName(
        'kitties',
        limitUpdateKind: UpdateKind.delete,
      ),
      result: [TableUpdate('kitty_slots', kind: UpdateKind.delete)],
    ),
    WritePropagation(
      on: TableUpdateQuery.onTableName(
        'kitty_slots',
        limitUpdateKind: UpdateKind.delete,
      ),
      result: [TableUpdate('slot_holders', kind: UpdateKind.delete)],
    ),
    WritePropagation(
      on: TableUpdateQuery.onTableName(
        'kitties',
        limitUpdateKind: UpdateKind.delete,
      ),
      result: [TableUpdate('kitty_cycles', kind: UpdateKind.delete)],
    ),
    WritePropagation(
      on: TableUpdateQuery.onTableName(
        'kitty_cycles',
        limitUpdateKind: UpdateKind.delete,
      ),
      result: [TableUpdate('installment_dues', kind: UpdateKind.delete)],
    ),
    WritePropagation(
      on: TableUpdateQuery.onTableName(
        'installment_dues',
        limitUpdateKind: UpdateKind.delete,
      ),
      result: [TableUpdate('payments', kind: UpdateKind.delete)],
    ),
    WritePropagation(
      on: TableUpdateQuery.onTableName(
        'kitty_cycles',
        limitUpdateKind: UpdateKind.delete,
      ),
      result: [TableUpdate('payouts', kind: UpdateKind.delete)],
    ),
    WritePropagation(
      on: TableUpdateQuery.onTableName(
        'payouts',
        limitUpdateKind: UpdateKind.delete,
      ),
      result: [TableUpdate('payout_allocations', kind: UpdateKind.delete)],
    ),
    WritePropagation(
      on: TableUpdateQuery.onTableName(
        'kitty_cycles',
        limitUpdateKind: UpdateKind.delete,
      ),
      result: [TableUpdate('retail_valuations', kind: UpdateKind.delete)],
    ),
    WritePropagation(
      on: TableUpdateQuery.onTableName(
        'kitty_cycles',
        limitUpdateKind: UpdateKind.delete,
      ),
      result: [TableUpdate('dividend_entries', kind: UpdateKind.delete)],
    ),
    WritePropagation(
      on: TableUpdateQuery.onTableName(
        'installment_dues',
        limitUpdateKind: UpdateKind.delete,
      ),
      result: [TableUpdate('dividend_entries', kind: UpdateKind.update)],
    ),
    WritePropagation(
      on: TableUpdateQuery.onTableName(
        'members',
        limitUpdateKind: UpdateKind.delete,
      ),
      result: [TableUpdate('member_reliability', kind: UpdateKind.delete)],
    ),
    WritePropagation(
      on: TableUpdateQuery.onTableName(
        'kitties',
        limitUpdateKind: UpdateKind.delete,
      ),
      result: [TableUpdate('member_reliability', kind: UpdateKind.update)],
    ),
  ]);
}

typedef $$KittiesTableCreateCompanionBuilder = KittiesCompanion Function({
  required String id,
  required String name,
  required String mode,
  required int installmentPaise,
  required int cycleCount,
  required String frequency,
  required int firstDueAt,
  Value<int?> commissionBasisPoints,
  Value<String?> dividendBasis,
  Value<String?> dividendDisposition,
  Value<String?> retailBonusKind,
  Value<int?> retailBonusValue,
  Value<String?> redemptionMode,
  Value<int> graceDays,
  Value<String?> lateFeeKind,
  Value<int?> lateFeePaise,
  Value<int?> lateFeeBasisPoints,
  Value<String> status,
  Value<int?> redeemedAt,
  required int createdAt,
  Value<int> rowid,
});
typedef $$KittiesTableUpdateCompanionBuilder = KittiesCompanion Function({
  Value<String> id,
  Value<String> name,
  Value<String> mode,
  Value<int> installmentPaise,
  Value<int> cycleCount,
  Value<String> frequency,
  Value<int> firstDueAt,
  Value<int?> commissionBasisPoints,
  Value<String?> dividendBasis,
  Value<String?> dividendDisposition,
  Value<String?> retailBonusKind,
  Value<int?> retailBonusValue,
  Value<String?> redemptionMode,
  Value<int> graceDays,
  Value<String?> lateFeeKind,
  Value<int?> lateFeePaise,
  Value<int?> lateFeeBasisPoints,
  Value<String> status,
  Value<int?> redeemedAt,
  Value<int> createdAt,
  Value<int> rowid,
});

final class $$KittiesTableReferences
    extends BaseReferences<_$AppDatabase, $KittiesTable, Kitty> {
  $$KittiesTableReferences(super.$_db, super.$_table, super.$_typedResult);

  static MultiTypedResultKey<$KittySlotsTable, List<KittySlot>>
  _kittySlotsRefsTable(_$AppDatabase db) => MultiTypedResultKey.fromTable(
    db.kittySlots,
    aliasName: 'kitties__id__kitty_slots__kitty_id',
  );

  $$KittySlotsTableProcessedTableManager get kittySlotsRefs {
    final manager = $$KittySlotsTableTableManager(
      $_db,
      $_db.kittySlots,
    ).filter((f) => f.kittyId.id.sqlEquals($_itemColumn<String>('id')!));

    final cache = $_typedResult.readTableOrNull(_kittySlotsRefsTable($_db));
    return ProcessedTableManager(
      manager.$state.copyWith(prefetchedData: cache),
    );
  }

  static MultiTypedResultKey<$KittyCyclesTable, List<KittyCycle>>
  _kittyCyclesRefsTable(_$AppDatabase db) => MultiTypedResultKey.fromTable(
    db.kittyCycles,
    aliasName: 'kitties__id__kitty_cycles__kitty_id',
  );

  $$KittyCyclesTableProcessedTableManager get kittyCyclesRefs {
    final manager = $$KittyCyclesTableTableManager(
      $_db,
      $_db.kittyCycles,
    ).filter((f) => f.kittyId.id.sqlEquals($_itemColumn<String>('id')!));

    final cache = $_typedResult.readTableOrNull(_kittyCyclesRefsTable($_db));
    return ProcessedTableManager(
      manager.$state.copyWith(prefetchedData: cache),
    );
  }

  static MultiTypedResultKey<
    $MemberReliabilityTable,
    List<MemberReliabilityData>
  >
  _memberReliabilityRefsTable(_$AppDatabase db) =>
      MultiTypedResultKey.fromTable(
        db.memberReliability,
        aliasName: 'kitties__id__member_reliability__kitty_id',
      );

  $$MemberReliabilityTableProcessedTableManager get memberReliabilityRefs {
    final manager = $$MemberReliabilityTableTableManager(
      $_db,
      $_db.memberReliability,
    ).filter((f) => f.kittyId.id.sqlEquals($_itemColumn<String>('id')!));

    final cache = $_typedResult.readTableOrNull(
      _memberReliabilityRefsTable($_db),
    );
    return ProcessedTableManager(
      manager.$state.copyWith(prefetchedData: cache),
    );
  }
}

class $$KittiesTableFilterComposer
    extends Composer<_$AppDatabase, $KittiesTable> {
  $$KittiesTableFilterComposer({
    required super.$db,
    required super.$table,
    super.joinBuilder,
    super.$addJoinBuilderToRootComposer,
    super.$removeJoinBuilderFromRootComposer,
  });
  ColumnFilters<String> get id => $composableBuilder(
    column: $table.id,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<String> get name => $composableBuilder(
    column: $table.name,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<String> get mode => $composableBuilder(
    column: $table.mode,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<int> get installmentPaise => $composableBuilder(
    column: $table.installmentPaise,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<int> get cycleCount => $composableBuilder(
    column: $table.cycleCount,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<String> get frequency => $composableBuilder(
    column: $table.frequency,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<int> get firstDueAt => $composableBuilder(
    column: $table.firstDueAt,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<int> get commissionBasisPoints => $composableBuilder(
    column: $table.commissionBasisPoints,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<String> get dividendBasis => $composableBuilder(
    column: $table.dividendBasis,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<String> get dividendDisposition => $composableBuilder(
    column: $table.dividendDisposition,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<String> get retailBonusKind => $composableBuilder(
    column: $table.retailBonusKind,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<int> get retailBonusValue => $composableBuilder(
    column: $table.retailBonusValue,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<String> get redemptionMode => $composableBuilder(
    column: $table.redemptionMode,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<int> get graceDays => $composableBuilder(
    column: $table.graceDays,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<String> get lateFeeKind => $composableBuilder(
    column: $table.lateFeeKind,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<int> get lateFeePaise => $composableBuilder(
    column: $table.lateFeePaise,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<int> get lateFeeBasisPoints => $composableBuilder(
    column: $table.lateFeeBasisPoints,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<String> get status => $composableBuilder(
    column: $table.status,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<int> get redeemedAt => $composableBuilder(
    column: $table.redeemedAt,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<int> get createdAt => $composableBuilder(
    column: $table.createdAt,
    builder: (column) => ColumnFilters(column),
  );

  Expression<bool> kittySlotsRefs(
    Expression<bool> Function($$KittySlotsTableFilterComposer f) f,
  ) {
    final $$KittySlotsTableFilterComposer composer = $composerBuilder(
      composer: this,
      getCurrentColumn: (t) => t.id,
      referencedTable: $db.kittySlots,
      getReferencedColumn: (t) => t.kittyId,
      builder:
          (
            joinBuilder, {
            $addJoinBuilderToRootComposer,
            $removeJoinBuilderFromRootComposer,
          }) => $$KittySlotsTableFilterComposer(
            $db: $db,
            $table: $db.kittySlots,
            $addJoinBuilderToRootComposer: $addJoinBuilderToRootComposer,
            joinBuilder: joinBuilder,
            $removeJoinBuilderFromRootComposer:
                $removeJoinBuilderFromRootComposer,
          ),
    );
    return f(composer);
  }

  Expression<bool> kittyCyclesRefs(
    Expression<bool> Function($$KittyCyclesTableFilterComposer f) f,
  ) {
    final $$KittyCyclesTableFilterComposer composer = $composerBuilder(
      composer: this,
      getCurrentColumn: (t) => t.id,
      referencedTable: $db.kittyCycles,
      getReferencedColumn: (t) => t.kittyId,
      builder:
          (
            joinBuilder, {
            $addJoinBuilderToRootComposer,
            $removeJoinBuilderFromRootComposer,
          }) => $$KittyCyclesTableFilterComposer(
            $db: $db,
            $table: $db.kittyCycles,
            $addJoinBuilderToRootComposer: $addJoinBuilderToRootComposer,
            joinBuilder: joinBuilder,
            $removeJoinBuilderFromRootComposer:
                $removeJoinBuilderFromRootComposer,
          ),
    );
    return f(composer);
  }

  Expression<bool> memberReliabilityRefs(
    Expression<bool> Function($$MemberReliabilityTableFilterComposer f) f,
  ) {
    final $$MemberReliabilityTableFilterComposer composer = $composerBuilder(
      composer: this,
      getCurrentColumn: (t) => t.id,
      referencedTable: $db.memberReliability,
      getReferencedColumn: (t) => t.kittyId,
      builder:
          (
            joinBuilder, {
            $addJoinBuilderToRootComposer,
            $removeJoinBuilderFromRootComposer,
          }) => $$MemberReliabilityTableFilterComposer(
            $db: $db,
            $table: $db.memberReliability,
            $addJoinBuilderToRootComposer: $addJoinBuilderToRootComposer,
            joinBuilder: joinBuilder,
            $removeJoinBuilderFromRootComposer:
                $removeJoinBuilderFromRootComposer,
          ),
    );
    return f(composer);
  }
}

class $$KittiesTableOrderingComposer
    extends Composer<_$AppDatabase, $KittiesTable> {
  $$KittiesTableOrderingComposer({
    required super.$db,
    required super.$table,
    super.joinBuilder,
    super.$addJoinBuilderToRootComposer,
    super.$removeJoinBuilderFromRootComposer,
  });
  ColumnOrderings<String> get id => $composableBuilder(
    column: $table.id,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get name => $composableBuilder(
    column: $table.name,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get mode => $composableBuilder(
    column: $table.mode,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<int> get installmentPaise => $composableBuilder(
    column: $table.installmentPaise,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<int> get cycleCount => $composableBuilder(
    column: $table.cycleCount,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get frequency => $composableBuilder(
    column: $table.frequency,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<int> get firstDueAt => $composableBuilder(
    column: $table.firstDueAt,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<int> get commissionBasisPoints => $composableBuilder(
    column: $table.commissionBasisPoints,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get dividendBasis => $composableBuilder(
    column: $table.dividendBasis,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get dividendDisposition => $composableBuilder(
    column: $table.dividendDisposition,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get retailBonusKind => $composableBuilder(
    column: $table.retailBonusKind,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<int> get retailBonusValue => $composableBuilder(
    column: $table.retailBonusValue,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get redemptionMode => $composableBuilder(
    column: $table.redemptionMode,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<int> get graceDays => $composableBuilder(
    column: $table.graceDays,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get lateFeeKind => $composableBuilder(
    column: $table.lateFeeKind,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<int> get lateFeePaise => $composableBuilder(
    column: $table.lateFeePaise,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<int> get lateFeeBasisPoints => $composableBuilder(
    column: $table.lateFeeBasisPoints,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get status => $composableBuilder(
    column: $table.status,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<int> get redeemedAt => $composableBuilder(
    column: $table.redeemedAt,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<int> get createdAt => $composableBuilder(
    column: $table.createdAt,
    builder: (column) => ColumnOrderings(column),
  );
}

class $$KittiesTableAnnotationComposer
    extends Composer<_$AppDatabase, $KittiesTable> {
  $$KittiesTableAnnotationComposer({
    required super.$db,
    required super.$table,
    super.joinBuilder,
    super.$addJoinBuilderToRootComposer,
    super.$removeJoinBuilderFromRootComposer,
  });
  GeneratedColumn<String> get id =>
      $composableBuilder(column: $table.id, builder: (column) => column);

  GeneratedColumn<String> get name =>
      $composableBuilder(column: $table.name, builder: (column) => column);

  GeneratedColumn<String> get mode =>
      $composableBuilder(column: $table.mode, builder: (column) => column);

  GeneratedColumn<int> get installmentPaise => $composableBuilder(
    column: $table.installmentPaise,
    builder: (column) => column,
  );

  GeneratedColumn<int> get cycleCount => $composableBuilder(
    column: $table.cycleCount,
    builder: (column) => column,
  );

  GeneratedColumn<String> get frequency =>
      $composableBuilder(column: $table.frequency, builder: (column) => column);

  GeneratedColumn<int> get firstDueAt => $composableBuilder(
    column: $table.firstDueAt,
    builder: (column) => column,
  );

  GeneratedColumn<int> get commissionBasisPoints => $composableBuilder(
    column: $table.commissionBasisPoints,
    builder: (column) => column,
  );

  GeneratedColumn<String> get dividendBasis => $composableBuilder(
    column: $table.dividendBasis,
    builder: (column) => column,
  );

  GeneratedColumn<String> get dividendDisposition => $composableBuilder(
    column: $table.dividendDisposition,
    builder: (column) => column,
  );

  GeneratedColumn<String> get retailBonusKind => $composableBuilder(
    column: $table.retailBonusKind,
    builder: (column) => column,
  );

  GeneratedColumn<int> get retailBonusValue => $composableBuilder(
    column: $table.retailBonusValue,
    builder: (column) => column,
  );

  GeneratedColumn<String> get redemptionMode => $composableBuilder(
    column: $table.redemptionMode,
    builder: (column) => column,
  );

  GeneratedColumn<int> get graceDays =>
      $composableBuilder(column: $table.graceDays, builder: (column) => column);

  GeneratedColumn<String> get lateFeeKind => $composableBuilder(
    column: $table.lateFeeKind,
    builder: (column) => column,
  );

  GeneratedColumn<int> get lateFeePaise => $composableBuilder(
    column: $table.lateFeePaise,
    builder: (column) => column,
  );

  GeneratedColumn<int> get lateFeeBasisPoints => $composableBuilder(
    column: $table.lateFeeBasisPoints,
    builder: (column) => column,
  );

  GeneratedColumn<String> get status =>
      $composableBuilder(column: $table.status, builder: (column) => column);

  GeneratedColumn<int> get redeemedAt => $composableBuilder(
    column: $table.redeemedAt,
    builder: (column) => column,
  );

  GeneratedColumn<int> get createdAt =>
      $composableBuilder(column: $table.createdAt, builder: (column) => column);

  Expression<T> kittySlotsRefs<T extends Object>(
    Expression<T> Function($$KittySlotsTableAnnotationComposer a) f,
  ) {
    final $$KittySlotsTableAnnotationComposer composer = $composerBuilder(
      composer: this,
      getCurrentColumn: (t) => t.id,
      referencedTable: $db.kittySlots,
      getReferencedColumn: (t) => t.kittyId,
      builder:
          (
            joinBuilder, {
            $addJoinBuilderToRootComposer,
            $removeJoinBuilderFromRootComposer,
          }) => $$KittySlotsTableAnnotationComposer(
            $db: $db,
            $table: $db.kittySlots,
            $addJoinBuilderToRootComposer: $addJoinBuilderToRootComposer,
            joinBuilder: joinBuilder,
            $removeJoinBuilderFromRootComposer:
                $removeJoinBuilderFromRootComposer,
          ),
    );
    return f(composer);
  }

  Expression<T> kittyCyclesRefs<T extends Object>(
    Expression<T> Function($$KittyCyclesTableAnnotationComposer a) f,
  ) {
    final $$KittyCyclesTableAnnotationComposer composer = $composerBuilder(
      composer: this,
      getCurrentColumn: (t) => t.id,
      referencedTable: $db.kittyCycles,
      getReferencedColumn: (t) => t.kittyId,
      builder:
          (
            joinBuilder, {
            $addJoinBuilderToRootComposer,
            $removeJoinBuilderFromRootComposer,
          }) => $$KittyCyclesTableAnnotationComposer(
            $db: $db,
            $table: $db.kittyCycles,
            $addJoinBuilderToRootComposer: $addJoinBuilderToRootComposer,
            joinBuilder: joinBuilder,
            $removeJoinBuilderFromRootComposer:
                $removeJoinBuilderFromRootComposer,
          ),
    );
    return f(composer);
  }

  Expression<T> memberReliabilityRefs<T extends Object>(
    Expression<T> Function($$MemberReliabilityTableAnnotationComposer a) f,
  ) {
    final $$MemberReliabilityTableAnnotationComposer composer =
        $composerBuilder(
          composer: this,
          getCurrentColumn: (t) => t.id,
          referencedTable: $db.memberReliability,
          getReferencedColumn: (t) => t.kittyId,
          builder:
              (
                joinBuilder, {
                $addJoinBuilderToRootComposer,
                $removeJoinBuilderFromRootComposer,
              }) => $$MemberReliabilityTableAnnotationComposer(
                $db: $db,
                $table: $db.memberReliability,
                $addJoinBuilderToRootComposer: $addJoinBuilderToRootComposer,
                joinBuilder: joinBuilder,
                $removeJoinBuilderFromRootComposer:
                    $removeJoinBuilderFromRootComposer,
              ),
        );
    return f(composer);
  }
}

class $$KittiesTableTableManager
    extends
        RootTableManager<
          _$AppDatabase,
          $KittiesTable,
          Kitty,
          $$KittiesTableFilterComposer,
          $$KittiesTableOrderingComposer,
          $$KittiesTableAnnotationComposer,
          $$KittiesTableCreateCompanionBuilder,
          $$KittiesTableUpdateCompanionBuilder,
          (Kitty, $$KittiesTableReferences),
          Kitty,
          PrefetchHooks Function({
            bool kittySlotsRefs,
            bool kittyCyclesRefs,
            bool memberReliabilityRefs,
          })
        > {
  $$KittiesTableTableManager(_$AppDatabase db, $KittiesTable table)
    : super(
        TableManagerState(
          db: db,
          table: table,
          createFilteringComposer: () =>
              $$KittiesTableFilterComposer($db: db, $table: table),
          createOrderingComposer: () =>
              $$KittiesTableOrderingComposer($db: db, $table: table),
          createComputedFieldComposer: () =>
              $$KittiesTableAnnotationComposer($db: db, $table: table),
          updateCompanionCallback:
              ({
                Value<String> id = const Value.absent(),
                Value<String> name = const Value.absent(),
                Value<String> mode = const Value.absent(),
                Value<int> installmentPaise = const Value.absent(),
                Value<int> cycleCount = const Value.absent(),
                Value<String> frequency = const Value.absent(),
                Value<int> firstDueAt = const Value.absent(),
                Value<int?> commissionBasisPoints = const Value.absent(),
                Value<String?> dividendBasis = const Value.absent(),
                Value<String?> dividendDisposition = const Value.absent(),
                Value<String?> retailBonusKind = const Value.absent(),
                Value<int?> retailBonusValue = const Value.absent(),
                Value<String?> redemptionMode = const Value.absent(),
                Value<int> graceDays = const Value.absent(),
                Value<String?> lateFeeKind = const Value.absent(),
                Value<int?> lateFeePaise = const Value.absent(),
                Value<int?> lateFeeBasisPoints = const Value.absent(),
                Value<String> status = const Value.absent(),
                Value<int?> redeemedAt = const Value.absent(),
                Value<int> createdAt = const Value.absent(),
                Value<int> rowid = const Value.absent(),
              }) => KittiesCompanion(
                id: id,
                name: name,
                mode: mode,
                installmentPaise: installmentPaise,
                cycleCount: cycleCount,
                frequency: frequency,
                firstDueAt: firstDueAt,
                commissionBasisPoints: commissionBasisPoints,
                dividendBasis: dividendBasis,
                dividendDisposition: dividendDisposition,
                retailBonusKind: retailBonusKind,
                retailBonusValue: retailBonusValue,
                redemptionMode: redemptionMode,
                graceDays: graceDays,
                lateFeeKind: lateFeeKind,
                lateFeePaise: lateFeePaise,
                lateFeeBasisPoints: lateFeeBasisPoints,
                status: status,
                redeemedAt: redeemedAt,
                createdAt: createdAt,
                rowid: rowid,
              ),
          createCompanionCallback:
              ({
                required String id,
                required String name,
                required String mode,
                required int installmentPaise,
                required int cycleCount,
                required String frequency,
                required int firstDueAt,
                Value<int?> commissionBasisPoints = const Value.absent(),
                Value<String?> dividendBasis = const Value.absent(),
                Value<String?> dividendDisposition = const Value.absent(),
                Value<String?> retailBonusKind = const Value.absent(),
                Value<int?> retailBonusValue = const Value.absent(),
                Value<String?> redemptionMode = const Value.absent(),
                Value<int> graceDays = const Value.absent(),
                Value<String?> lateFeeKind = const Value.absent(),
                Value<int?> lateFeePaise = const Value.absent(),
                Value<int?> lateFeeBasisPoints = const Value.absent(),
                Value<String> status = const Value.absent(),
                Value<int?> redeemedAt = const Value.absent(),
                required int createdAt,
                Value<int> rowid = const Value.absent(),
              }) => KittiesCompanion.insert(
                id: id,
                name: name,
                mode: mode,
                installmentPaise: installmentPaise,
                cycleCount: cycleCount,
                frequency: frequency,
                firstDueAt: firstDueAt,
                commissionBasisPoints: commissionBasisPoints,
                dividendBasis: dividendBasis,
                dividendDisposition: dividendDisposition,
                retailBonusKind: retailBonusKind,
                retailBonusValue: retailBonusValue,
                redemptionMode: redemptionMode,
                graceDays: graceDays,
                lateFeeKind: lateFeeKind,
                lateFeePaise: lateFeePaise,
                lateFeeBasisPoints: lateFeeBasisPoints,
                status: status,
                redeemedAt: redeemedAt,
                createdAt: createdAt,
                rowid: rowid,
              ),
          withReferenceMapper: (p0) => p0
              .map(
                (e) => (
                  e.readTable<$KittiesTable, Kitty>(table),
                  $$KittiesTableReferences(db, table, e),
                ),
              )
              .toList(),
          prefetchHooksCallback:
              ({
                kittySlotsRefs = false,
                kittyCyclesRefs = false,
                memberReliabilityRefs = false,
              }) {
                return PrefetchHooks(
                  db: db,
                  explicitlyWatchedTables: [
                    if (kittySlotsRefs) db.kittySlots,
                    if (kittyCyclesRefs) db.kittyCycles,
                    if (memberReliabilityRefs) db.memberReliability,
                  ],
                  addJoins: null,
                  getPrefetchedDataCallback: (items) async {
                    return [
                      if (kittySlotsRefs)
                        await $_getPrefetchedDataByColumns<
                          Kitty,
                          $KittiesTable,
                          KittySlot,
                          $KittySlotsTable
                        >(
                          currentTable: table,
                          referencedTable: $$KittiesTableReferences
                              ._kittySlotsRefsTable(db),
                          managerFromTypedResult: (p0) =>
                              $$KittiesTableReferences(
                                db,
                                table,
                                p0,
                              ).kittySlotsRefs,
                          currentColumn: 'id',
                          referencedColumn: 'kitty_id',
                          typedResults: items,
                        ),
                      if (kittyCyclesRefs)
                        await $_getPrefetchedDataByColumns<
                          Kitty,
                          $KittiesTable,
                          KittyCycle,
                          $KittyCyclesTable
                        >(
                          currentTable: table,
                          referencedTable: $$KittiesTableReferences
                              ._kittyCyclesRefsTable(db),
                          managerFromTypedResult: (p0) =>
                              $$KittiesTableReferences(
                                db,
                                table,
                                p0,
                              ).kittyCyclesRefs,
                          currentColumn: 'id',
                          referencedColumn: 'kitty_id',
                          typedResults: items,
                        ),
                      if (memberReliabilityRefs)
                        await $_getPrefetchedDataByColumns<
                          Kitty,
                          $KittiesTable,
                          MemberReliabilityData,
                          $MemberReliabilityTable
                        >(
                          currentTable: table,
                          referencedTable: $$KittiesTableReferences
                              ._memberReliabilityRefsTable(db),
                          managerFromTypedResult: (p0) =>
                              $$KittiesTableReferences(
                                db,
                                table,
                                p0,
                              ).memberReliabilityRefs,
                          currentColumn: 'id',
                          referencedColumn: 'kitty_id',
                          typedResults: items,
                        ),
                    ];
                  },
                );
              },
        ),
      );
}

typedef $$KittiesTableProcessedTableManager =
    ProcessedTableManager<
      _$AppDatabase,
      $KittiesTable,
      Kitty,
      $$KittiesTableFilterComposer,
      $$KittiesTableOrderingComposer,
      $$KittiesTableAnnotationComposer,
      $$KittiesTableCreateCompanionBuilder,
      $$KittiesTableUpdateCompanionBuilder,
      (Kitty, $$KittiesTableReferences),
      Kitty,
      PrefetchHooks Function({
        bool kittySlotsRefs,
        bool kittyCyclesRefs,
        bool memberReliabilityRefs,
      })
    >;
typedef $$MembersTableCreateCompanionBuilder = MembersCompanion Function({
  required String id,
  required String name,
  Value<String?> phone,
  Value<String?> upiId,
  Value<String?> notes,
  Value<String?> nominee,
  Value<String?> reference,
  required int createdAt,
  Value<int> rowid,
});
typedef $$MembersTableUpdateCompanionBuilder = MembersCompanion Function({
  Value<String> id,
  Value<String> name,
  Value<String?> phone,
  Value<String?> upiId,
  Value<String?> notes,
  Value<String?> nominee,
  Value<String?> reference,
  Value<int> createdAt,
  Value<int> rowid,
});

final class $$MembersTableReferences
    extends BaseReferences<_$AppDatabase, $MembersTable, Member> {
  $$MembersTableReferences(super.$_db, super.$_table, super.$_typedResult);

  static MultiTypedResultKey<$SlotHoldersTable, List<SlotHolder>>
  _slotHoldersRefsTable(_$AppDatabase db) => MultiTypedResultKey.fromTable(
    db.slotHolders,
    aliasName: 'members__id__slot_holders__member_id',
  );

  $$SlotHoldersTableProcessedTableManager get slotHoldersRefs {
    final manager = $$SlotHoldersTableTableManager(
      $_db,
      $_db.slotHolders,
    ).filter((f) => f.memberId.id.sqlEquals($_itemColumn<String>('id')!));

    final cache = $_typedResult.readTableOrNull(_slotHoldersRefsTable($_db));
    return ProcessedTableManager(
      manager.$state.copyWith(prefetchedData: cache),
    );
  }

  static MultiTypedResultKey<$KittyCyclesTable, List<KittyCycle>>
  _kittyCyclesRefsTable(_$AppDatabase db) => MultiTypedResultKey.fromTable(
    db.kittyCycles,
    aliasName: 'members__id__kitty_cycles__winner_member_id',
  );

  $$KittyCyclesTableProcessedTableManager get kittyCyclesRefs {
    final manager = $$KittyCyclesTableTableManager(
      $_db,
      $_db.kittyCycles,
    ).filter((f) => f.winnerMemberId.id.sqlEquals($_itemColumn<String>('id')!));

    final cache = $_typedResult.readTableOrNull(_kittyCyclesRefsTable($_db));
    return ProcessedTableManager(
      manager.$state.copyWith(prefetchedData: cache),
    );
  }

  static MultiTypedResultKey<
    $MemberReliabilityTable,
    List<MemberReliabilityData>
  >
  _memberReliabilityRefsTable(_$AppDatabase db) =>
      MultiTypedResultKey.fromTable(
        db.memberReliability,
        aliasName: 'members__id__member_reliability__member_id',
      );

  $$MemberReliabilityTableProcessedTableManager get memberReliabilityRefs {
    final manager = $$MemberReliabilityTableTableManager(
      $_db,
      $_db.memberReliability,
    ).filter((f) => f.memberId.id.sqlEquals($_itemColumn<String>('id')!));

    final cache = $_typedResult.readTableOrNull(
      _memberReliabilityRefsTable($_db),
    );
    return ProcessedTableManager(
      manager.$state.copyWith(prefetchedData: cache),
    );
  }
}

class $$MembersTableFilterComposer
    extends Composer<_$AppDatabase, $MembersTable> {
  $$MembersTableFilterComposer({
    required super.$db,
    required super.$table,
    super.joinBuilder,
    super.$addJoinBuilderToRootComposer,
    super.$removeJoinBuilderFromRootComposer,
  });
  ColumnFilters<String> get id => $composableBuilder(
    column: $table.id,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<String> get name => $composableBuilder(
    column: $table.name,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<String> get phone => $composableBuilder(
    column: $table.phone,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<String> get upiId => $composableBuilder(
    column: $table.upiId,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<String> get notes => $composableBuilder(
    column: $table.notes,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<String> get nominee => $composableBuilder(
    column: $table.nominee,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<String> get reference => $composableBuilder(
    column: $table.reference,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<int> get createdAt => $composableBuilder(
    column: $table.createdAt,
    builder: (column) => ColumnFilters(column),
  );

  Expression<bool> slotHoldersRefs(
    Expression<bool> Function($$SlotHoldersTableFilterComposer f) f,
  ) {
    final $$SlotHoldersTableFilterComposer composer = $composerBuilder(
      composer: this,
      getCurrentColumn: (t) => t.id,
      referencedTable: $db.slotHolders,
      getReferencedColumn: (t) => t.memberId,
      builder:
          (
            joinBuilder, {
            $addJoinBuilderToRootComposer,
            $removeJoinBuilderFromRootComposer,
          }) => $$SlotHoldersTableFilterComposer(
            $db: $db,
            $table: $db.slotHolders,
            $addJoinBuilderToRootComposer: $addJoinBuilderToRootComposer,
            joinBuilder: joinBuilder,
            $removeJoinBuilderFromRootComposer:
                $removeJoinBuilderFromRootComposer,
          ),
    );
    return f(composer);
  }

  Expression<bool> kittyCyclesRefs(
    Expression<bool> Function($$KittyCyclesTableFilterComposer f) f,
  ) {
    final $$KittyCyclesTableFilterComposer composer = $composerBuilder(
      composer: this,
      getCurrentColumn: (t) => t.id,
      referencedTable: $db.kittyCycles,
      getReferencedColumn: (t) => t.winnerMemberId,
      builder:
          (
            joinBuilder, {
            $addJoinBuilderToRootComposer,
            $removeJoinBuilderFromRootComposer,
          }) => $$KittyCyclesTableFilterComposer(
            $db: $db,
            $table: $db.kittyCycles,
            $addJoinBuilderToRootComposer: $addJoinBuilderToRootComposer,
            joinBuilder: joinBuilder,
            $removeJoinBuilderFromRootComposer:
                $removeJoinBuilderFromRootComposer,
          ),
    );
    return f(composer);
  }

  Expression<bool> memberReliabilityRefs(
    Expression<bool> Function($$MemberReliabilityTableFilterComposer f) f,
  ) {
    final $$MemberReliabilityTableFilterComposer composer = $composerBuilder(
      composer: this,
      getCurrentColumn: (t) => t.id,
      referencedTable: $db.memberReliability,
      getReferencedColumn: (t) => t.memberId,
      builder:
          (
            joinBuilder, {
            $addJoinBuilderToRootComposer,
            $removeJoinBuilderFromRootComposer,
          }) => $$MemberReliabilityTableFilterComposer(
            $db: $db,
            $table: $db.memberReliability,
            $addJoinBuilderToRootComposer: $addJoinBuilderToRootComposer,
            joinBuilder: joinBuilder,
            $removeJoinBuilderFromRootComposer:
                $removeJoinBuilderFromRootComposer,
          ),
    );
    return f(composer);
  }
}

class $$MembersTableOrderingComposer
    extends Composer<_$AppDatabase, $MembersTable> {
  $$MembersTableOrderingComposer({
    required super.$db,
    required super.$table,
    super.joinBuilder,
    super.$addJoinBuilderToRootComposer,
    super.$removeJoinBuilderFromRootComposer,
  });
  ColumnOrderings<String> get id => $composableBuilder(
    column: $table.id,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get name => $composableBuilder(
    column: $table.name,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get phone => $composableBuilder(
    column: $table.phone,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get upiId => $composableBuilder(
    column: $table.upiId,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get notes => $composableBuilder(
    column: $table.notes,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get nominee => $composableBuilder(
    column: $table.nominee,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get reference => $composableBuilder(
    column: $table.reference,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<int> get createdAt => $composableBuilder(
    column: $table.createdAt,
    builder: (column) => ColumnOrderings(column),
  );
}

class $$MembersTableAnnotationComposer
    extends Composer<_$AppDatabase, $MembersTable> {
  $$MembersTableAnnotationComposer({
    required super.$db,
    required super.$table,
    super.joinBuilder,
    super.$addJoinBuilderToRootComposer,
    super.$removeJoinBuilderFromRootComposer,
  });
  GeneratedColumn<String> get id =>
      $composableBuilder(column: $table.id, builder: (column) => column);

  GeneratedColumn<String> get name =>
      $composableBuilder(column: $table.name, builder: (column) => column);

  GeneratedColumn<String> get phone =>
      $composableBuilder(column: $table.phone, builder: (column) => column);

  GeneratedColumn<String> get upiId =>
      $composableBuilder(column: $table.upiId, builder: (column) => column);

  GeneratedColumn<String> get notes =>
      $composableBuilder(column: $table.notes, builder: (column) => column);

  GeneratedColumn<String> get nominee =>
      $composableBuilder(column: $table.nominee, builder: (column) => column);

  GeneratedColumn<String> get reference =>
      $composableBuilder(column: $table.reference, builder: (column) => column);

  GeneratedColumn<int> get createdAt =>
      $composableBuilder(column: $table.createdAt, builder: (column) => column);

  Expression<T> slotHoldersRefs<T extends Object>(
    Expression<T> Function($$SlotHoldersTableAnnotationComposer a) f,
  ) {
    final $$SlotHoldersTableAnnotationComposer composer = $composerBuilder(
      composer: this,
      getCurrentColumn: (t) => t.id,
      referencedTable: $db.slotHolders,
      getReferencedColumn: (t) => t.memberId,
      builder:
          (
            joinBuilder, {
            $addJoinBuilderToRootComposer,
            $removeJoinBuilderFromRootComposer,
          }) => $$SlotHoldersTableAnnotationComposer(
            $db: $db,
            $table: $db.slotHolders,
            $addJoinBuilderToRootComposer: $addJoinBuilderToRootComposer,
            joinBuilder: joinBuilder,
            $removeJoinBuilderFromRootComposer:
                $removeJoinBuilderFromRootComposer,
          ),
    );
    return f(composer);
  }

  Expression<T> kittyCyclesRefs<T extends Object>(
    Expression<T> Function($$KittyCyclesTableAnnotationComposer a) f,
  ) {
    final $$KittyCyclesTableAnnotationComposer composer = $composerBuilder(
      composer: this,
      getCurrentColumn: (t) => t.id,
      referencedTable: $db.kittyCycles,
      getReferencedColumn: (t) => t.winnerMemberId,
      builder:
          (
            joinBuilder, {
            $addJoinBuilderToRootComposer,
            $removeJoinBuilderFromRootComposer,
          }) => $$KittyCyclesTableAnnotationComposer(
            $db: $db,
            $table: $db.kittyCycles,
            $addJoinBuilderToRootComposer: $addJoinBuilderToRootComposer,
            joinBuilder: joinBuilder,
            $removeJoinBuilderFromRootComposer:
                $removeJoinBuilderFromRootComposer,
          ),
    );
    return f(composer);
  }

  Expression<T> memberReliabilityRefs<T extends Object>(
    Expression<T> Function($$MemberReliabilityTableAnnotationComposer a) f,
  ) {
    final $$MemberReliabilityTableAnnotationComposer composer =
        $composerBuilder(
          composer: this,
          getCurrentColumn: (t) => t.id,
          referencedTable: $db.memberReliability,
          getReferencedColumn: (t) => t.memberId,
          builder:
              (
                joinBuilder, {
                $addJoinBuilderToRootComposer,
                $removeJoinBuilderFromRootComposer,
              }) => $$MemberReliabilityTableAnnotationComposer(
                $db: $db,
                $table: $db.memberReliability,
                $addJoinBuilderToRootComposer: $addJoinBuilderToRootComposer,
                joinBuilder: joinBuilder,
                $removeJoinBuilderFromRootComposer:
                    $removeJoinBuilderFromRootComposer,
              ),
        );
    return f(composer);
  }
}

class $$MembersTableTableManager
    extends
        RootTableManager<
          _$AppDatabase,
          $MembersTable,
          Member,
          $$MembersTableFilterComposer,
          $$MembersTableOrderingComposer,
          $$MembersTableAnnotationComposer,
          $$MembersTableCreateCompanionBuilder,
          $$MembersTableUpdateCompanionBuilder,
          (Member, $$MembersTableReferences),
          Member,
          PrefetchHooks Function({
            bool slotHoldersRefs,
            bool kittyCyclesRefs,
            bool memberReliabilityRefs,
          })
        > {
  $$MembersTableTableManager(_$AppDatabase db, $MembersTable table)
    : super(
        TableManagerState(
          db: db,
          table: table,
          createFilteringComposer: () =>
              $$MembersTableFilterComposer($db: db, $table: table),
          createOrderingComposer: () =>
              $$MembersTableOrderingComposer($db: db, $table: table),
          createComputedFieldComposer: () =>
              $$MembersTableAnnotationComposer($db: db, $table: table),
          updateCompanionCallback:
              ({
                Value<String> id = const Value.absent(),
                Value<String> name = const Value.absent(),
                Value<String?> phone = const Value.absent(),
                Value<String?> upiId = const Value.absent(),
                Value<String?> notes = const Value.absent(),
                Value<String?> nominee = const Value.absent(),
                Value<String?> reference = const Value.absent(),
                Value<int> createdAt = const Value.absent(),
                Value<int> rowid = const Value.absent(),
              }) => MembersCompanion(
                id: id,
                name: name,
                phone: phone,
                upiId: upiId,
                notes: notes,
                nominee: nominee,
                reference: reference,
                createdAt: createdAt,
                rowid: rowid,
              ),
          createCompanionCallback:
              ({
                required String id,
                required String name,
                Value<String?> phone = const Value.absent(),
                Value<String?> upiId = const Value.absent(),
                Value<String?> notes = const Value.absent(),
                Value<String?> nominee = const Value.absent(),
                Value<String?> reference = const Value.absent(),
                required int createdAt,
                Value<int> rowid = const Value.absent(),
              }) => MembersCompanion.insert(
                id: id,
                name: name,
                phone: phone,
                upiId: upiId,
                notes: notes,
                nominee: nominee,
                reference: reference,
                createdAt: createdAt,
                rowid: rowid,
              ),
          withReferenceMapper: (p0) => p0
              .map(
                (e) => (
                  e.readTable<$MembersTable, Member>(table),
                  $$MembersTableReferences(db, table, e),
                ),
              )
              .toList(),
          prefetchHooksCallback:
              ({
                slotHoldersRefs = false,
                kittyCyclesRefs = false,
                memberReliabilityRefs = false,
              }) {
                return PrefetchHooks(
                  db: db,
                  explicitlyWatchedTables: [
                    if (slotHoldersRefs) db.slotHolders,
                    if (kittyCyclesRefs) db.kittyCycles,
                    if (memberReliabilityRefs) db.memberReliability,
                  ],
                  addJoins: null,
                  getPrefetchedDataCallback: (items) async {
                    return [
                      if (slotHoldersRefs)
                        await $_getPrefetchedDataByColumns<
                          Member,
                          $MembersTable,
                          SlotHolder,
                          $SlotHoldersTable
                        >(
                          currentTable: table,
                          referencedTable: $$MembersTableReferences
                              ._slotHoldersRefsTable(db),
                          managerFromTypedResult: (p0) =>
                              $$MembersTableReferences(
                                db,
                                table,
                                p0,
                              ).slotHoldersRefs,
                          currentColumn: 'id',
                          referencedColumn: 'member_id',
                          typedResults: items,
                        ),
                      if (kittyCyclesRefs)
                        await $_getPrefetchedDataByColumns<
                          Member,
                          $MembersTable,
                          KittyCycle,
                          $KittyCyclesTable
                        >(
                          currentTable: table,
                          referencedTable: $$MembersTableReferences
                              ._kittyCyclesRefsTable(db),
                          managerFromTypedResult: (p0) =>
                              $$MembersTableReferences(
                                db,
                                table,
                                p0,
                              ).kittyCyclesRefs,
                          currentColumn: 'id',
                          referencedColumn: 'winner_member_id',
                          typedResults: items,
                        ),
                      if (memberReliabilityRefs)
                        await $_getPrefetchedDataByColumns<
                          Member,
                          $MembersTable,
                          MemberReliabilityData,
                          $MemberReliabilityTable
                        >(
                          currentTable: table,
                          referencedTable: $$MembersTableReferences
                              ._memberReliabilityRefsTable(db),
                          managerFromTypedResult: (p0) =>
                              $$MembersTableReferences(
                                db,
                                table,
                                p0,
                              ).memberReliabilityRefs,
                          currentColumn: 'id',
                          referencedColumn: 'member_id',
                          typedResults: items,
                        ),
                    ];
                  },
                );
              },
        ),
      );
}

typedef $$MembersTableProcessedTableManager =
    ProcessedTableManager<
      _$AppDatabase,
      $MembersTable,
      Member,
      $$MembersTableFilterComposer,
      $$MembersTableOrderingComposer,
      $$MembersTableAnnotationComposer,
      $$MembersTableCreateCompanionBuilder,
      $$MembersTableUpdateCompanionBuilder,
      (Member, $$MembersTableReferences),
      Member,
      PrefetchHooks Function({
        bool slotHoldersRefs,
        bool kittyCyclesRefs,
        bool memberReliabilityRefs,
      })
    >;
typedef $$KittySlotsTableCreateCompanionBuilder = KittySlotsCompanion Function({
  required String id,
  required String kittyId,
  required int slotNumber,
  Value<bool> isActive,
  Value<int> rowid,
});
typedef $$KittySlotsTableUpdateCompanionBuilder = KittySlotsCompanion Function({
  Value<String> id,
  Value<String> kittyId,
  Value<int> slotNumber,
  Value<bool> isActive,
  Value<int> rowid,
});

final class $$KittySlotsTableReferences
    extends BaseReferences<_$AppDatabase, $KittySlotsTable, KittySlot> {
  $$KittySlotsTableReferences(super.$_db, super.$_table, super.$_typedResult);

  static $KittiesTable _kittyIdTable(_$AppDatabase db) =>
      db.kitties.createAlias('kitty_slots__kitty_id__kitties__id');

  $$KittiesTableProcessedTableManager get kittyId {
    final $_column = $_itemColumn<String>('kitty_id')!;

    final manager = $$KittiesTableTableManager(
      $_db,
      $_db.kitties,
    ).filter((f) => f.id.sqlEquals($_column));
    final item = $_typedResult.readTableOrNull(_kittyIdTable($_db));
    if (item == null) return manager;
    return ProcessedTableManager(
      manager.$state.copyWith(prefetchedData: [item]),
    );
  }

  static MultiTypedResultKey<$SlotHoldersTable, List<SlotHolder>>
  _slotHoldersRefsTable(_$AppDatabase db) => MultiTypedResultKey.fromTable(
    db.slotHolders,
    aliasName: 'kitty_slots__id__slot_holders__slot_id',
  );

  $$SlotHoldersTableProcessedTableManager get slotHoldersRefs {
    final manager = $$SlotHoldersTableTableManager(
      $_db,
      $_db.slotHolders,
    ).filter((f) => f.slotId.id.sqlEquals($_itemColumn<String>('id')!));

    final cache = $_typedResult.readTableOrNull(_slotHoldersRefsTable($_db));
    return ProcessedTableManager(
      manager.$state.copyWith(prefetchedData: cache),
    );
  }

  static MultiTypedResultKey<$KittyCyclesTable, List<KittyCycle>>
  _kittyCyclesRefsTable(_$AppDatabase db) => MultiTypedResultKey.fromTable(
    db.kittyCycles,
    aliasName: 'kitty_slots__id__kitty_cycles__winner_slot_id',
  );

  $$KittyCyclesTableProcessedTableManager get kittyCyclesRefs {
    final manager = $$KittyCyclesTableTableManager(
      $_db,
      $_db.kittyCycles,
    ).filter((f) => f.winnerSlotId.id.sqlEquals($_itemColumn<String>('id')!));

    final cache = $_typedResult.readTableOrNull(_kittyCyclesRefsTable($_db));
    return ProcessedTableManager(
      manager.$state.copyWith(prefetchedData: cache),
    );
  }

  static MultiTypedResultKey<$RetailValuationsTable, List<RetailValuation>>
  _retailValuationsRefsTable(_$AppDatabase db) => MultiTypedResultKey.fromTable(
    db.retailValuations,
    aliasName: 'kitty_slots__id__retail_valuations__slot_id',
  );

  $$RetailValuationsTableProcessedTableManager get retailValuationsRefs {
    final manager = $$RetailValuationsTableTableManager(
      $_db,
      $_db.retailValuations,
    ).filter((f) => f.slotId.id.sqlEquals($_itemColumn<String>('id')!));

    final cache = $_typedResult.readTableOrNull(
      _retailValuationsRefsTable($_db),
    );
    return ProcessedTableManager(
      manager.$state.copyWith(prefetchedData: cache),
    );
  }
}

class $$KittySlotsTableFilterComposer
    extends Composer<_$AppDatabase, $KittySlotsTable> {
  $$KittySlotsTableFilterComposer({
    required super.$db,
    required super.$table,
    super.joinBuilder,
    super.$addJoinBuilderToRootComposer,
    super.$removeJoinBuilderFromRootComposer,
  });
  ColumnFilters<String> get id => $composableBuilder(
    column: $table.id,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<int> get slotNumber => $composableBuilder(
    column: $table.slotNumber,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<bool> get isActive => $composableBuilder(
    column: $table.isActive,
    builder: (column) => ColumnFilters(column),
  );

  $$KittiesTableFilterComposer get kittyId {
    final $$KittiesTableFilterComposer composer = $composerBuilder(
      composer: this,
      getCurrentColumn: (t) => t.kittyId,
      referencedTable: $db.kitties,
      getReferencedColumn: (t) => t.id,
      builder:
          (
            joinBuilder, {
            $addJoinBuilderToRootComposer,
            $removeJoinBuilderFromRootComposer,
          }) => $$KittiesTableFilterComposer(
            $db: $db,
            $table: $db.kitties,
            $addJoinBuilderToRootComposer: $addJoinBuilderToRootComposer,
            joinBuilder: joinBuilder,
            $removeJoinBuilderFromRootComposer:
                $removeJoinBuilderFromRootComposer,
          ),
    );
    return composer;
  }

  Expression<bool> slotHoldersRefs(
    Expression<bool> Function($$SlotHoldersTableFilterComposer f) f,
  ) {
    final $$SlotHoldersTableFilterComposer composer = $composerBuilder(
      composer: this,
      getCurrentColumn: (t) => t.id,
      referencedTable: $db.slotHolders,
      getReferencedColumn: (t) => t.slotId,
      builder:
          (
            joinBuilder, {
            $addJoinBuilderToRootComposer,
            $removeJoinBuilderFromRootComposer,
          }) => $$SlotHoldersTableFilterComposer(
            $db: $db,
            $table: $db.slotHolders,
            $addJoinBuilderToRootComposer: $addJoinBuilderToRootComposer,
            joinBuilder: joinBuilder,
            $removeJoinBuilderFromRootComposer:
                $removeJoinBuilderFromRootComposer,
          ),
    );
    return f(composer);
  }

  Expression<bool> kittyCyclesRefs(
    Expression<bool> Function($$KittyCyclesTableFilterComposer f) f,
  ) {
    final $$KittyCyclesTableFilterComposer composer = $composerBuilder(
      composer: this,
      getCurrentColumn: (t) => t.id,
      referencedTable: $db.kittyCycles,
      getReferencedColumn: (t) => t.winnerSlotId,
      builder:
          (
            joinBuilder, {
            $addJoinBuilderToRootComposer,
            $removeJoinBuilderFromRootComposer,
          }) => $$KittyCyclesTableFilterComposer(
            $db: $db,
            $table: $db.kittyCycles,
            $addJoinBuilderToRootComposer: $addJoinBuilderToRootComposer,
            joinBuilder: joinBuilder,
            $removeJoinBuilderFromRootComposer:
                $removeJoinBuilderFromRootComposer,
          ),
    );
    return f(composer);
  }

  Expression<bool> retailValuationsRefs(
    Expression<bool> Function($$RetailValuationsTableFilterComposer f) f,
  ) {
    final $$RetailValuationsTableFilterComposer composer = $composerBuilder(
      composer: this,
      getCurrentColumn: (t) => t.id,
      referencedTable: $db.retailValuations,
      getReferencedColumn: (t) => t.slotId,
      builder:
          (
            joinBuilder, {
            $addJoinBuilderToRootComposer,
            $removeJoinBuilderFromRootComposer,
          }) => $$RetailValuationsTableFilterComposer(
            $db: $db,
            $table: $db.retailValuations,
            $addJoinBuilderToRootComposer: $addJoinBuilderToRootComposer,
            joinBuilder: joinBuilder,
            $removeJoinBuilderFromRootComposer:
                $removeJoinBuilderFromRootComposer,
          ),
    );
    return f(composer);
  }
}

class $$KittySlotsTableOrderingComposer
    extends Composer<_$AppDatabase, $KittySlotsTable> {
  $$KittySlotsTableOrderingComposer({
    required super.$db,
    required super.$table,
    super.joinBuilder,
    super.$addJoinBuilderToRootComposer,
    super.$removeJoinBuilderFromRootComposer,
  });
  ColumnOrderings<String> get id => $composableBuilder(
    column: $table.id,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<int> get slotNumber => $composableBuilder(
    column: $table.slotNumber,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<bool> get isActive => $composableBuilder(
    column: $table.isActive,
    builder: (column) => ColumnOrderings(column),
  );

  $$KittiesTableOrderingComposer get kittyId {
    final $$KittiesTableOrderingComposer composer = $composerBuilder(
      composer: this,
      getCurrentColumn: (t) => t.kittyId,
      referencedTable: $db.kitties,
      getReferencedColumn: (t) => t.id,
      builder:
          (
            joinBuilder, {
            $addJoinBuilderToRootComposer,
            $removeJoinBuilderFromRootComposer,
          }) => $$KittiesTableOrderingComposer(
            $db: $db,
            $table: $db.kitties,
            $addJoinBuilderToRootComposer: $addJoinBuilderToRootComposer,
            joinBuilder: joinBuilder,
            $removeJoinBuilderFromRootComposer:
                $removeJoinBuilderFromRootComposer,
          ),
    );
    return composer;
  }
}

class $$KittySlotsTableAnnotationComposer
    extends Composer<_$AppDatabase, $KittySlotsTable> {
  $$KittySlotsTableAnnotationComposer({
    required super.$db,
    required super.$table,
    super.joinBuilder,
    super.$addJoinBuilderToRootComposer,
    super.$removeJoinBuilderFromRootComposer,
  });
  GeneratedColumn<String> get id =>
      $composableBuilder(column: $table.id, builder: (column) => column);

  GeneratedColumn<int> get slotNumber => $composableBuilder(
    column: $table.slotNumber,
    builder: (column) => column,
  );

  GeneratedColumn<bool> get isActive =>
      $composableBuilder(column: $table.isActive, builder: (column) => column);

  $$KittiesTableAnnotationComposer get kittyId {
    final $$KittiesTableAnnotationComposer composer = $composerBuilder(
      composer: this,
      getCurrentColumn: (t) => t.kittyId,
      referencedTable: $db.kitties,
      getReferencedColumn: (t) => t.id,
      builder:
          (
            joinBuilder, {
            $addJoinBuilderToRootComposer,
            $removeJoinBuilderFromRootComposer,
          }) => $$KittiesTableAnnotationComposer(
            $db: $db,
            $table: $db.kitties,
            $addJoinBuilderToRootComposer: $addJoinBuilderToRootComposer,
            joinBuilder: joinBuilder,
            $removeJoinBuilderFromRootComposer:
                $removeJoinBuilderFromRootComposer,
          ),
    );
    return composer;
  }

  Expression<T> slotHoldersRefs<T extends Object>(
    Expression<T> Function($$SlotHoldersTableAnnotationComposer a) f,
  ) {
    final $$SlotHoldersTableAnnotationComposer composer = $composerBuilder(
      composer: this,
      getCurrentColumn: (t) => t.id,
      referencedTable: $db.slotHolders,
      getReferencedColumn: (t) => t.slotId,
      builder:
          (
            joinBuilder, {
            $addJoinBuilderToRootComposer,
            $removeJoinBuilderFromRootComposer,
          }) => $$SlotHoldersTableAnnotationComposer(
            $db: $db,
            $table: $db.slotHolders,
            $addJoinBuilderToRootComposer: $addJoinBuilderToRootComposer,
            joinBuilder: joinBuilder,
            $removeJoinBuilderFromRootComposer:
                $removeJoinBuilderFromRootComposer,
          ),
    );
    return f(composer);
  }

  Expression<T> kittyCyclesRefs<T extends Object>(
    Expression<T> Function($$KittyCyclesTableAnnotationComposer a) f,
  ) {
    final $$KittyCyclesTableAnnotationComposer composer = $composerBuilder(
      composer: this,
      getCurrentColumn: (t) => t.id,
      referencedTable: $db.kittyCycles,
      getReferencedColumn: (t) => t.winnerSlotId,
      builder:
          (
            joinBuilder, {
            $addJoinBuilderToRootComposer,
            $removeJoinBuilderFromRootComposer,
          }) => $$KittyCyclesTableAnnotationComposer(
            $db: $db,
            $table: $db.kittyCycles,
            $addJoinBuilderToRootComposer: $addJoinBuilderToRootComposer,
            joinBuilder: joinBuilder,
            $removeJoinBuilderFromRootComposer:
                $removeJoinBuilderFromRootComposer,
          ),
    );
    return f(composer);
  }

  Expression<T> retailValuationsRefs<T extends Object>(
    Expression<T> Function($$RetailValuationsTableAnnotationComposer a) f,
  ) {
    final $$RetailValuationsTableAnnotationComposer composer = $composerBuilder(
      composer: this,
      getCurrentColumn: (t) => t.id,
      referencedTable: $db.retailValuations,
      getReferencedColumn: (t) => t.slotId,
      builder:
          (
            joinBuilder, {
            $addJoinBuilderToRootComposer,
            $removeJoinBuilderFromRootComposer,
          }) => $$RetailValuationsTableAnnotationComposer(
            $db: $db,
            $table: $db.retailValuations,
            $addJoinBuilderToRootComposer: $addJoinBuilderToRootComposer,
            joinBuilder: joinBuilder,
            $removeJoinBuilderFromRootComposer:
                $removeJoinBuilderFromRootComposer,
          ),
    );
    return f(composer);
  }
}

class $$KittySlotsTableTableManager
    extends
        RootTableManager<
          _$AppDatabase,
          $KittySlotsTable,
          KittySlot,
          $$KittySlotsTableFilterComposer,
          $$KittySlotsTableOrderingComposer,
          $$KittySlotsTableAnnotationComposer,
          $$KittySlotsTableCreateCompanionBuilder,
          $$KittySlotsTableUpdateCompanionBuilder,
          (KittySlot, $$KittySlotsTableReferences),
          KittySlot,
          PrefetchHooks Function({
            bool kittyId,
            bool slotHoldersRefs,
            bool kittyCyclesRefs,
            bool retailValuationsRefs,
          })
        > {
  $$KittySlotsTableTableManager(_$AppDatabase db, $KittySlotsTable table)
    : super(
        TableManagerState(
          db: db,
          table: table,
          createFilteringComposer: () =>
              $$KittySlotsTableFilterComposer($db: db, $table: table),
          createOrderingComposer: () =>
              $$KittySlotsTableOrderingComposer($db: db, $table: table),
          createComputedFieldComposer: () =>
              $$KittySlotsTableAnnotationComposer($db: db, $table: table),
          updateCompanionCallback:
              ({
                Value<String> id = const Value.absent(),
                Value<String> kittyId = const Value.absent(),
                Value<int> slotNumber = const Value.absent(),
                Value<bool> isActive = const Value.absent(),
                Value<int> rowid = const Value.absent(),
              }) => KittySlotsCompanion(
                id: id,
                kittyId: kittyId,
                slotNumber: slotNumber,
                isActive: isActive,
                rowid: rowid,
              ),
          createCompanionCallback:
              ({
                required String id,
                required String kittyId,
                required int slotNumber,
                Value<bool> isActive = const Value.absent(),
                Value<int> rowid = const Value.absent(),
              }) => KittySlotsCompanion.insert(
                id: id,
                kittyId: kittyId,
                slotNumber: slotNumber,
                isActive: isActive,
                rowid: rowid,
              ),
          withReferenceMapper: (p0) => p0
              .map(
                (e) => (
                  e.readTable<$KittySlotsTable, KittySlot>(table),
                  $$KittySlotsTableReferences(db, table, e),
                ),
              )
              .toList(),
          prefetchHooksCallback:
              ({
                kittyId = false,
                slotHoldersRefs = false,
                kittyCyclesRefs = false,
                retailValuationsRefs = false,
              }) {
                return PrefetchHooks(
                  db: db,
                  explicitlyWatchedTables: [
                    if (slotHoldersRefs) db.slotHolders,
                    if (kittyCyclesRefs) db.kittyCycles,
                    if (retailValuationsRefs) db.retailValuations,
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
                        if (kittyId) {
                          state = state.withJoin(
                            currentTable: table,
                            currentColumn: table.kittyId,
                            referencedTable: $$KittySlotsTableReferences
                                ._kittyIdTable(db),
                            referencedColumn: $$KittySlotsTableReferences
                                ._kittyIdTable(db)
                                .id,
                          ) as T;
                        }

                        return state;
                      },
                  getPrefetchedDataCallback: (items) async {
                    return [
                      if (slotHoldersRefs)
                        await $_getPrefetchedDataByColumns<
                          KittySlot,
                          $KittySlotsTable,
                          SlotHolder,
                          $SlotHoldersTable
                        >(
                          currentTable: table,
                          referencedTable: $$KittySlotsTableReferences
                              ._slotHoldersRefsTable(db),
                          managerFromTypedResult: (p0) =>
                              $$KittySlotsTableReferences(
                                db,
                                table,
                                p0,
                              ).slotHoldersRefs,
                          currentColumn: 'id',
                          referencedColumn: 'slot_id',
                          typedResults: items,
                        ),
                      if (kittyCyclesRefs)
                        await $_getPrefetchedDataByColumns<
                          KittySlot,
                          $KittySlotsTable,
                          KittyCycle,
                          $KittyCyclesTable
                        >(
                          currentTable: table,
                          referencedTable: $$KittySlotsTableReferences
                              ._kittyCyclesRefsTable(db),
                          managerFromTypedResult: (p0) =>
                              $$KittySlotsTableReferences(
                                db,
                                table,
                                p0,
                              ).kittyCyclesRefs,
                          currentColumn: 'id',
                          referencedColumn: 'winner_slot_id',
                          typedResults: items,
                        ),
                      if (retailValuationsRefs)
                        await $_getPrefetchedDataByColumns<
                          KittySlot,
                          $KittySlotsTable,
                          RetailValuation,
                          $RetailValuationsTable
                        >(
                          currentTable: table,
                          referencedTable: $$KittySlotsTableReferences
                              ._retailValuationsRefsTable(db),
                          managerFromTypedResult: (p0) =>
                              $$KittySlotsTableReferences(
                                db,
                                table,
                                p0,
                              ).retailValuationsRefs,
                          currentColumn: 'id',
                          referencedColumn: 'slot_id',
                          typedResults: items,
                        ),
                    ];
                  },
                );
              },
        ),
      );
}

typedef $$KittySlotsTableProcessedTableManager =
    ProcessedTableManager<
      _$AppDatabase,
      $KittySlotsTable,
      KittySlot,
      $$KittySlotsTableFilterComposer,
      $$KittySlotsTableOrderingComposer,
      $$KittySlotsTableAnnotationComposer,
      $$KittySlotsTableCreateCompanionBuilder,
      $$KittySlotsTableUpdateCompanionBuilder,
      (KittySlot, $$KittySlotsTableReferences),
      KittySlot,
      PrefetchHooks Function({
        bool kittyId,
        bool slotHoldersRefs,
        bool kittyCyclesRefs,
        bool retailValuationsRefs,
      })
    >;
typedef $$SlotHoldersTableCreateCompanionBuilder =
    SlotHoldersCompanion Function({
      required String id,
      required String slotId,
      required String memberId,
      required int shareBasisPoints,
      Value<int> rowid,
    });
typedef $$SlotHoldersTableUpdateCompanionBuilder =
    SlotHoldersCompanion Function({
      Value<String> id,
      Value<String> slotId,
      Value<String> memberId,
      Value<int> shareBasisPoints,
      Value<int> rowid,
    });

final class $$SlotHoldersTableReferences
    extends BaseReferences<_$AppDatabase, $SlotHoldersTable, SlotHolder> {
  $$SlotHoldersTableReferences(super.$_db, super.$_table, super.$_typedResult);

  static $KittySlotsTable _slotIdTable(_$AppDatabase db) =>
      db.kittySlots.createAlias('slot_holders__slot_id__kitty_slots__id');

  $$KittySlotsTableProcessedTableManager get slotId {
    final $_column = $_itemColumn<String>('slot_id')!;

    final manager = $$KittySlotsTableTableManager(
      $_db,
      $_db.kittySlots,
    ).filter((f) => f.id.sqlEquals($_column));
    final item = $_typedResult.readTableOrNull(_slotIdTable($_db));
    if (item == null) return manager;
    return ProcessedTableManager(
      manager.$state.copyWith(prefetchedData: [item]),
    );
  }

  static $MembersTable _memberIdTable(_$AppDatabase db) =>
      db.members.createAlias('slot_holders__member_id__members__id');

  $$MembersTableProcessedTableManager get memberId {
    final $_column = $_itemColumn<String>('member_id')!;

    final manager = $$MembersTableTableManager(
      $_db,
      $_db.members,
    ).filter((f) => f.id.sqlEquals($_column));
    final item = $_typedResult.readTableOrNull(_memberIdTable($_db));
    if (item == null) return manager;
    return ProcessedTableManager(
      manager.$state.copyWith(prefetchedData: [item]),
    );
  }

  static MultiTypedResultKey<$InstallmentDuesTable, List<InstallmentDue>>
  _installmentDuesRefsTable(_$AppDatabase db) => MultiTypedResultKey.fromTable(
    db.installmentDues,
    aliasName: 'slot_holders__id__installment_dues__slot_holder_id',
  );

  $$InstallmentDuesTableProcessedTableManager get installmentDuesRefs {
    final manager = $$InstallmentDuesTableTableManager(
      $_db,
      $_db.installmentDues,
    ).filter((f) => f.slotHolderId.id.sqlEquals($_itemColumn<String>('id')!));

    final cache = $_typedResult.readTableOrNull(
      _installmentDuesRefsTable($_db),
    );
    return ProcessedTableManager(
      manager.$state.copyWith(prefetchedData: cache),
    );
  }

  static MultiTypedResultKey<$PayoutAllocationsTable, List<PayoutAllocation>>
  _payoutAllocationsRefsTable(_$AppDatabase db) =>
      MultiTypedResultKey.fromTable(
        db.payoutAllocations,
        aliasName: 'slot_holders__id__payout_allocations__slot_holder_id',
      );

  $$PayoutAllocationsTableProcessedTableManager get payoutAllocationsRefs {
    final manager = $$PayoutAllocationsTableTableManager(
      $_db,
      $_db.payoutAllocations,
    ).filter((f) => f.slotHolderId.id.sqlEquals($_itemColumn<String>('id')!));

    final cache = $_typedResult.readTableOrNull(
      _payoutAllocationsRefsTable($_db),
    );
    return ProcessedTableManager(
      manager.$state.copyWith(prefetchedData: cache),
    );
  }
}

class $$SlotHoldersTableFilterComposer
    extends Composer<_$AppDatabase, $SlotHoldersTable> {
  $$SlotHoldersTableFilterComposer({
    required super.$db,
    required super.$table,
    super.joinBuilder,
    super.$addJoinBuilderToRootComposer,
    super.$removeJoinBuilderFromRootComposer,
  });
  ColumnFilters<String> get id => $composableBuilder(
    column: $table.id,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<int> get shareBasisPoints => $composableBuilder(
    column: $table.shareBasisPoints,
    builder: (column) => ColumnFilters(column),
  );

  $$KittySlotsTableFilterComposer get slotId {
    final $$KittySlotsTableFilterComposer composer = $composerBuilder(
      composer: this,
      getCurrentColumn: (t) => t.slotId,
      referencedTable: $db.kittySlots,
      getReferencedColumn: (t) => t.id,
      builder:
          (
            joinBuilder, {
            $addJoinBuilderToRootComposer,
            $removeJoinBuilderFromRootComposer,
          }) => $$KittySlotsTableFilterComposer(
            $db: $db,
            $table: $db.kittySlots,
            $addJoinBuilderToRootComposer: $addJoinBuilderToRootComposer,
            joinBuilder: joinBuilder,
            $removeJoinBuilderFromRootComposer:
                $removeJoinBuilderFromRootComposer,
          ),
    );
    return composer;
  }

  $$MembersTableFilterComposer get memberId {
    final $$MembersTableFilterComposer composer = $composerBuilder(
      composer: this,
      getCurrentColumn: (t) => t.memberId,
      referencedTable: $db.members,
      getReferencedColumn: (t) => t.id,
      builder:
          (
            joinBuilder, {
            $addJoinBuilderToRootComposer,
            $removeJoinBuilderFromRootComposer,
          }) => $$MembersTableFilterComposer(
            $db: $db,
            $table: $db.members,
            $addJoinBuilderToRootComposer: $addJoinBuilderToRootComposer,
            joinBuilder: joinBuilder,
            $removeJoinBuilderFromRootComposer:
                $removeJoinBuilderFromRootComposer,
          ),
    );
    return composer;
  }

  Expression<bool> installmentDuesRefs(
    Expression<bool> Function($$InstallmentDuesTableFilterComposer f) f,
  ) {
    final $$InstallmentDuesTableFilterComposer composer = $composerBuilder(
      composer: this,
      getCurrentColumn: (t) => t.id,
      referencedTable: $db.installmentDues,
      getReferencedColumn: (t) => t.slotHolderId,
      builder:
          (
            joinBuilder, {
            $addJoinBuilderToRootComposer,
            $removeJoinBuilderFromRootComposer,
          }) => $$InstallmentDuesTableFilterComposer(
            $db: $db,
            $table: $db.installmentDues,
            $addJoinBuilderToRootComposer: $addJoinBuilderToRootComposer,
            joinBuilder: joinBuilder,
            $removeJoinBuilderFromRootComposer:
                $removeJoinBuilderFromRootComposer,
          ),
    );
    return f(composer);
  }

  Expression<bool> payoutAllocationsRefs(
    Expression<bool> Function($$PayoutAllocationsTableFilterComposer f) f,
  ) {
    final $$PayoutAllocationsTableFilterComposer composer = $composerBuilder(
      composer: this,
      getCurrentColumn: (t) => t.id,
      referencedTable: $db.payoutAllocations,
      getReferencedColumn: (t) => t.slotHolderId,
      builder:
          (
            joinBuilder, {
            $addJoinBuilderToRootComposer,
            $removeJoinBuilderFromRootComposer,
          }) => $$PayoutAllocationsTableFilterComposer(
            $db: $db,
            $table: $db.payoutAllocations,
            $addJoinBuilderToRootComposer: $addJoinBuilderToRootComposer,
            joinBuilder: joinBuilder,
            $removeJoinBuilderFromRootComposer:
                $removeJoinBuilderFromRootComposer,
          ),
    );
    return f(composer);
  }
}

class $$SlotHoldersTableOrderingComposer
    extends Composer<_$AppDatabase, $SlotHoldersTable> {
  $$SlotHoldersTableOrderingComposer({
    required super.$db,
    required super.$table,
    super.joinBuilder,
    super.$addJoinBuilderToRootComposer,
    super.$removeJoinBuilderFromRootComposer,
  });
  ColumnOrderings<String> get id => $composableBuilder(
    column: $table.id,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<int> get shareBasisPoints => $composableBuilder(
    column: $table.shareBasisPoints,
    builder: (column) => ColumnOrderings(column),
  );

  $$KittySlotsTableOrderingComposer get slotId {
    final $$KittySlotsTableOrderingComposer composer = $composerBuilder(
      composer: this,
      getCurrentColumn: (t) => t.slotId,
      referencedTable: $db.kittySlots,
      getReferencedColumn: (t) => t.id,
      builder:
          (
            joinBuilder, {
            $addJoinBuilderToRootComposer,
            $removeJoinBuilderFromRootComposer,
          }) => $$KittySlotsTableOrderingComposer(
            $db: $db,
            $table: $db.kittySlots,
            $addJoinBuilderToRootComposer: $addJoinBuilderToRootComposer,
            joinBuilder: joinBuilder,
            $removeJoinBuilderFromRootComposer:
                $removeJoinBuilderFromRootComposer,
          ),
    );
    return composer;
  }

  $$MembersTableOrderingComposer get memberId {
    final $$MembersTableOrderingComposer composer = $composerBuilder(
      composer: this,
      getCurrentColumn: (t) => t.memberId,
      referencedTable: $db.members,
      getReferencedColumn: (t) => t.id,
      builder:
          (
            joinBuilder, {
            $addJoinBuilderToRootComposer,
            $removeJoinBuilderFromRootComposer,
          }) => $$MembersTableOrderingComposer(
            $db: $db,
            $table: $db.members,
            $addJoinBuilderToRootComposer: $addJoinBuilderToRootComposer,
            joinBuilder: joinBuilder,
            $removeJoinBuilderFromRootComposer:
                $removeJoinBuilderFromRootComposer,
          ),
    );
    return composer;
  }
}

class $$SlotHoldersTableAnnotationComposer
    extends Composer<_$AppDatabase, $SlotHoldersTable> {
  $$SlotHoldersTableAnnotationComposer({
    required super.$db,
    required super.$table,
    super.joinBuilder,
    super.$addJoinBuilderToRootComposer,
    super.$removeJoinBuilderFromRootComposer,
  });
  GeneratedColumn<String> get id =>
      $composableBuilder(column: $table.id, builder: (column) => column);

  GeneratedColumn<int> get shareBasisPoints => $composableBuilder(
    column: $table.shareBasisPoints,
    builder: (column) => column,
  );

  $$KittySlotsTableAnnotationComposer get slotId {
    final $$KittySlotsTableAnnotationComposer composer = $composerBuilder(
      composer: this,
      getCurrentColumn: (t) => t.slotId,
      referencedTable: $db.kittySlots,
      getReferencedColumn: (t) => t.id,
      builder:
          (
            joinBuilder, {
            $addJoinBuilderToRootComposer,
            $removeJoinBuilderFromRootComposer,
          }) => $$KittySlotsTableAnnotationComposer(
            $db: $db,
            $table: $db.kittySlots,
            $addJoinBuilderToRootComposer: $addJoinBuilderToRootComposer,
            joinBuilder: joinBuilder,
            $removeJoinBuilderFromRootComposer:
                $removeJoinBuilderFromRootComposer,
          ),
    );
    return composer;
  }

  $$MembersTableAnnotationComposer get memberId {
    final $$MembersTableAnnotationComposer composer = $composerBuilder(
      composer: this,
      getCurrentColumn: (t) => t.memberId,
      referencedTable: $db.members,
      getReferencedColumn: (t) => t.id,
      builder:
          (
            joinBuilder, {
            $addJoinBuilderToRootComposer,
            $removeJoinBuilderFromRootComposer,
          }) => $$MembersTableAnnotationComposer(
            $db: $db,
            $table: $db.members,
            $addJoinBuilderToRootComposer: $addJoinBuilderToRootComposer,
            joinBuilder: joinBuilder,
            $removeJoinBuilderFromRootComposer:
                $removeJoinBuilderFromRootComposer,
          ),
    );
    return composer;
  }

  Expression<T> installmentDuesRefs<T extends Object>(
    Expression<T> Function($$InstallmentDuesTableAnnotationComposer a) f,
  ) {
    final $$InstallmentDuesTableAnnotationComposer composer = $composerBuilder(
      composer: this,
      getCurrentColumn: (t) => t.id,
      referencedTable: $db.installmentDues,
      getReferencedColumn: (t) => t.slotHolderId,
      builder:
          (
            joinBuilder, {
            $addJoinBuilderToRootComposer,
            $removeJoinBuilderFromRootComposer,
          }) => $$InstallmentDuesTableAnnotationComposer(
            $db: $db,
            $table: $db.installmentDues,
            $addJoinBuilderToRootComposer: $addJoinBuilderToRootComposer,
            joinBuilder: joinBuilder,
            $removeJoinBuilderFromRootComposer:
                $removeJoinBuilderFromRootComposer,
          ),
    );
    return f(composer);
  }

  Expression<T> payoutAllocationsRefs<T extends Object>(
    Expression<T> Function($$PayoutAllocationsTableAnnotationComposer a) f,
  ) {
    final $$PayoutAllocationsTableAnnotationComposer composer =
        $composerBuilder(
          composer: this,
          getCurrentColumn: (t) => t.id,
          referencedTable: $db.payoutAllocations,
          getReferencedColumn: (t) => t.slotHolderId,
          builder:
              (
                joinBuilder, {
                $addJoinBuilderToRootComposer,
                $removeJoinBuilderFromRootComposer,
              }) => $$PayoutAllocationsTableAnnotationComposer(
                $db: $db,
                $table: $db.payoutAllocations,
                $addJoinBuilderToRootComposer: $addJoinBuilderToRootComposer,
                joinBuilder: joinBuilder,
                $removeJoinBuilderFromRootComposer:
                    $removeJoinBuilderFromRootComposer,
              ),
        );
    return f(composer);
  }
}

class $$SlotHoldersTableTableManager
    extends
        RootTableManager<
          _$AppDatabase,
          $SlotHoldersTable,
          SlotHolder,
          $$SlotHoldersTableFilterComposer,
          $$SlotHoldersTableOrderingComposer,
          $$SlotHoldersTableAnnotationComposer,
          $$SlotHoldersTableCreateCompanionBuilder,
          $$SlotHoldersTableUpdateCompanionBuilder,
          (SlotHolder, $$SlotHoldersTableReferences),
          SlotHolder,
          PrefetchHooks Function({
            bool slotId,
            bool memberId,
            bool installmentDuesRefs,
            bool payoutAllocationsRefs,
          })
        > {
  $$SlotHoldersTableTableManager(_$AppDatabase db, $SlotHoldersTable table)
    : super(
        TableManagerState(
          db: db,
          table: table,
          createFilteringComposer: () =>
              $$SlotHoldersTableFilterComposer($db: db, $table: table),
          createOrderingComposer: () =>
              $$SlotHoldersTableOrderingComposer($db: db, $table: table),
          createComputedFieldComposer: () =>
              $$SlotHoldersTableAnnotationComposer($db: db, $table: table),
          updateCompanionCallback:
              ({
                Value<String> id = const Value.absent(),
                Value<String> slotId = const Value.absent(),
                Value<String> memberId = const Value.absent(),
                Value<int> shareBasisPoints = const Value.absent(),
                Value<int> rowid = const Value.absent(),
              }) => SlotHoldersCompanion(
                id: id,
                slotId: slotId,
                memberId: memberId,
                shareBasisPoints: shareBasisPoints,
                rowid: rowid,
              ),
          createCompanionCallback:
              ({
                required String id,
                required String slotId,
                required String memberId,
                required int shareBasisPoints,
                Value<int> rowid = const Value.absent(),
              }) => SlotHoldersCompanion.insert(
                id: id,
                slotId: slotId,
                memberId: memberId,
                shareBasisPoints: shareBasisPoints,
                rowid: rowid,
              ),
          withReferenceMapper: (p0) => p0
              .map(
                (e) => (
                  e.readTable<$SlotHoldersTable, SlotHolder>(table),
                  $$SlotHoldersTableReferences(db, table, e),
                ),
              )
              .toList(),
          prefetchHooksCallback:
              ({
                slotId = false,
                memberId = false,
                installmentDuesRefs = false,
                payoutAllocationsRefs = false,
              }) {
                return PrefetchHooks(
                  db: db,
                  explicitlyWatchedTables: [
                    if (installmentDuesRefs) db.installmentDues,
                    if (payoutAllocationsRefs) db.payoutAllocations,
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
                        if (slotId) {
                          state = state.withJoin(
                            currentTable: table,
                            currentColumn: table.slotId,
                            referencedTable: $$SlotHoldersTableReferences
                                ._slotIdTable(db),
                            referencedColumn: $$SlotHoldersTableReferences
                                ._slotIdTable(db)
                                .id,
                          ) as T;
                        }
                        if (memberId) {
                          state = state.withJoin(
                            currentTable: table,
                            currentColumn: table.memberId,
                            referencedTable: $$SlotHoldersTableReferences
                                ._memberIdTable(db),
                            referencedColumn: $$SlotHoldersTableReferences
                                ._memberIdTable(db)
                                .id,
                          ) as T;
                        }

                        return state;
                      },
                  getPrefetchedDataCallback: (items) async {
                    return [
                      if (installmentDuesRefs)
                        await $_getPrefetchedDataByColumns<
                          SlotHolder,
                          $SlotHoldersTable,
                          InstallmentDue,
                          $InstallmentDuesTable
                        >(
                          currentTable: table,
                          referencedTable: $$SlotHoldersTableReferences
                              ._installmentDuesRefsTable(db),
                          managerFromTypedResult: (p0) =>
                              $$SlotHoldersTableReferences(
                                db,
                                table,
                                p0,
                              ).installmentDuesRefs,
                          currentColumn: 'id',
                          referencedColumn: 'slot_holder_id',
                          typedResults: items,
                        ),
                      if (payoutAllocationsRefs)
                        await $_getPrefetchedDataByColumns<
                          SlotHolder,
                          $SlotHoldersTable,
                          PayoutAllocation,
                          $PayoutAllocationsTable
                        >(
                          currentTable: table,
                          referencedTable: $$SlotHoldersTableReferences
                              ._payoutAllocationsRefsTable(db),
                          managerFromTypedResult: (p0) =>
                              $$SlotHoldersTableReferences(
                                db,
                                table,
                                p0,
                              ).payoutAllocationsRefs,
                          currentColumn: 'id',
                          referencedColumn: 'slot_holder_id',
                          typedResults: items,
                        ),
                    ];
                  },
                );
              },
        ),
      );
}

typedef $$SlotHoldersTableProcessedTableManager =
    ProcessedTableManager<
      _$AppDatabase,
      $SlotHoldersTable,
      SlotHolder,
      $$SlotHoldersTableFilterComposer,
      $$SlotHoldersTableOrderingComposer,
      $$SlotHoldersTableAnnotationComposer,
      $$SlotHoldersTableCreateCompanionBuilder,
      $$SlotHoldersTableUpdateCompanionBuilder,
      (SlotHolder, $$SlotHoldersTableReferences),
      SlotHolder,
      PrefetchHooks Function({
        bool slotId,
        bool memberId,
        bool installmentDuesRefs,
        bool payoutAllocationsRefs,
      })
    >;
typedef $$KittyCyclesTableCreateCompanionBuilder =
    KittyCyclesCompanion Function({
      required String id,
      required String kittyId,
      required int cycleNumber,
      required int dueAt,
      Value<bool> isFreeInstallment,
      Value<int> retailBonusPaise,
      Value<String?> winnerMemberId,
      Value<String?> winnerSlotId,
      Value<int?> bidDiscountPaise,
      Value<int?> commissionPaise,
      Value<int?> payoutPaise,
      Value<String> payoutStatus,
      Value<int?> payoutAt,
      Value<int> rowid,
    });
typedef $$KittyCyclesTableUpdateCompanionBuilder =
    KittyCyclesCompanion Function({
      Value<String> id,
      Value<String> kittyId,
      Value<int> cycleNumber,
      Value<int> dueAt,
      Value<bool> isFreeInstallment,
      Value<int> retailBonusPaise,
      Value<String?> winnerMemberId,
      Value<String?> winnerSlotId,
      Value<int?> bidDiscountPaise,
      Value<int?> commissionPaise,
      Value<int?> payoutPaise,
      Value<String> payoutStatus,
      Value<int?> payoutAt,
      Value<int> rowid,
    });

final class $$KittyCyclesTableReferences
    extends BaseReferences<_$AppDatabase, $KittyCyclesTable, KittyCycle> {
  $$KittyCyclesTableReferences(super.$_db, super.$_table, super.$_typedResult);

  static $KittiesTable _kittyIdTable(_$AppDatabase db) =>
      db.kitties.createAlias('kitty_cycles__kitty_id__kitties__id');

  $$KittiesTableProcessedTableManager get kittyId {
    final $_column = $_itemColumn<String>('kitty_id')!;

    final manager = $$KittiesTableTableManager(
      $_db,
      $_db.kitties,
    ).filter((f) => f.id.sqlEquals($_column));
    final item = $_typedResult.readTableOrNull(_kittyIdTable($_db));
    if (item == null) return manager;
    return ProcessedTableManager(
      manager.$state.copyWith(prefetchedData: [item]),
    );
  }

  static $MembersTable _winnerMemberIdTable(_$AppDatabase db) =>
      db.members.createAlias('kitty_cycles__winner_member_id__members__id');

  $$MembersTableProcessedTableManager? get winnerMemberId {
    final $_column = $_itemColumn<String>('winner_member_id');
    if ($_column == null) return null;
    final manager = $$MembersTableTableManager(
      $_db,
      $_db.members,
    ).filter((f) => f.id.sqlEquals($_column));
    final item = $_typedResult.readTableOrNull(_winnerMemberIdTable($_db));
    if (item == null) return manager;
    return ProcessedTableManager(
      manager.$state.copyWith(prefetchedData: [item]),
    );
  }

  static $KittySlotsTable _winnerSlotIdTable(_$AppDatabase db) => db.kittySlots
      .createAlias('kitty_cycles__winner_slot_id__kitty_slots__id');

  $$KittySlotsTableProcessedTableManager? get winnerSlotId {
    final $_column = $_itemColumn<String>('winner_slot_id');
    if ($_column == null) return null;
    final manager = $$KittySlotsTableTableManager(
      $_db,
      $_db.kittySlots,
    ).filter((f) => f.id.sqlEquals($_column));
    final item = $_typedResult.readTableOrNull(_winnerSlotIdTable($_db));
    if (item == null) return manager;
    return ProcessedTableManager(
      manager.$state.copyWith(prefetchedData: [item]),
    );
  }

  static MultiTypedResultKey<$InstallmentDuesTable, List<InstallmentDue>>
  _installmentDuesRefsTable(_$AppDatabase db) => MultiTypedResultKey.fromTable(
    db.installmentDues,
    aliasName: 'kitty_cycles__id__installment_dues__cycle_id',
  );

  $$InstallmentDuesTableProcessedTableManager get installmentDuesRefs {
    final manager = $$InstallmentDuesTableTableManager(
      $_db,
      $_db.installmentDues,
    ).filter((f) => f.cycleId.id.sqlEquals($_itemColumn<String>('id')!));

    final cache = $_typedResult.readTableOrNull(
      _installmentDuesRefsTable($_db),
    );
    return ProcessedTableManager(
      manager.$state.copyWith(prefetchedData: cache),
    );
  }

  static MultiTypedResultKey<$PayoutsTable, List<Payout>> _payoutsRefsTable(
    _$AppDatabase db,
  ) => MultiTypedResultKey.fromTable(
    db.payouts,
    aliasName: 'kitty_cycles__id__payouts__cycle_id',
  );

  $$PayoutsTableProcessedTableManager get payoutsRefs {
    final manager = $$PayoutsTableTableManager(
      $_db,
      $_db.payouts,
    ).filter((f) => f.cycleId.id.sqlEquals($_itemColumn<String>('id')!));

    final cache = $_typedResult.readTableOrNull(_payoutsRefsTable($_db));
    return ProcessedTableManager(
      manager.$state.copyWith(prefetchedData: cache),
    );
  }

  static MultiTypedResultKey<$RetailValuationsTable, List<RetailValuation>>
  _retailValuationsRefsTable(_$AppDatabase db) => MultiTypedResultKey.fromTable(
    db.retailValuations,
    aliasName: 'kitty_cycles__id__retail_valuations__cycle_id',
  );

  $$RetailValuationsTableProcessedTableManager get retailValuationsRefs {
    final manager = $$RetailValuationsTableTableManager(
      $_db,
      $_db.retailValuations,
    ).filter((f) => f.cycleId.id.sqlEquals($_itemColumn<String>('id')!));

    final cache = $_typedResult.readTableOrNull(
      _retailValuationsRefsTable($_db),
    );
    return ProcessedTableManager(
      manager.$state.copyWith(prefetchedData: cache),
    );
  }

  static MultiTypedResultKey<$DividendEntriesTable, List<DividendEntry>>
  _dividendEntriesRefsTable(_$AppDatabase db) => MultiTypedResultKey.fromTable(
    db.dividendEntries,
    aliasName: 'kitty_cycles__id__dividend_entries__cycle_id',
  );

  $$DividendEntriesTableProcessedTableManager get dividendEntriesRefs {
    final manager = $$DividendEntriesTableTableManager(
      $_db,
      $_db.dividendEntries,
    ).filter((f) => f.cycleId.id.sqlEquals($_itemColumn<String>('id')!));

    final cache = $_typedResult.readTableOrNull(
      _dividendEntriesRefsTable($_db),
    );
    return ProcessedTableManager(
      manager.$state.copyWith(prefetchedData: cache),
    );
  }
}

class $$KittyCyclesTableFilterComposer
    extends Composer<_$AppDatabase, $KittyCyclesTable> {
  $$KittyCyclesTableFilterComposer({
    required super.$db,
    required super.$table,
    super.joinBuilder,
    super.$addJoinBuilderToRootComposer,
    super.$removeJoinBuilderFromRootComposer,
  });
  ColumnFilters<String> get id => $composableBuilder(
    column: $table.id,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<int> get cycleNumber => $composableBuilder(
    column: $table.cycleNumber,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<int> get dueAt => $composableBuilder(
    column: $table.dueAt,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<bool> get isFreeInstallment => $composableBuilder(
    column: $table.isFreeInstallment,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<int> get retailBonusPaise => $composableBuilder(
    column: $table.retailBonusPaise,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<int> get bidDiscountPaise => $composableBuilder(
    column: $table.bidDiscountPaise,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<int> get commissionPaise => $composableBuilder(
    column: $table.commissionPaise,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<int> get payoutPaise => $composableBuilder(
    column: $table.payoutPaise,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<String> get payoutStatus => $composableBuilder(
    column: $table.payoutStatus,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<int> get payoutAt => $composableBuilder(
    column: $table.payoutAt,
    builder: (column) => ColumnFilters(column),
  );

  $$KittiesTableFilterComposer get kittyId {
    final $$KittiesTableFilterComposer composer = $composerBuilder(
      composer: this,
      getCurrentColumn: (t) => t.kittyId,
      referencedTable: $db.kitties,
      getReferencedColumn: (t) => t.id,
      builder:
          (
            joinBuilder, {
            $addJoinBuilderToRootComposer,
            $removeJoinBuilderFromRootComposer,
          }) => $$KittiesTableFilterComposer(
            $db: $db,
            $table: $db.kitties,
            $addJoinBuilderToRootComposer: $addJoinBuilderToRootComposer,
            joinBuilder: joinBuilder,
            $removeJoinBuilderFromRootComposer:
                $removeJoinBuilderFromRootComposer,
          ),
    );
    return composer;
  }

  $$MembersTableFilterComposer get winnerMemberId {
    final $$MembersTableFilterComposer composer = $composerBuilder(
      composer: this,
      getCurrentColumn: (t) => t.winnerMemberId,
      referencedTable: $db.members,
      getReferencedColumn: (t) => t.id,
      builder:
          (
            joinBuilder, {
            $addJoinBuilderToRootComposer,
            $removeJoinBuilderFromRootComposer,
          }) => $$MembersTableFilterComposer(
            $db: $db,
            $table: $db.members,
            $addJoinBuilderToRootComposer: $addJoinBuilderToRootComposer,
            joinBuilder: joinBuilder,
            $removeJoinBuilderFromRootComposer:
                $removeJoinBuilderFromRootComposer,
          ),
    );
    return composer;
  }

  $$KittySlotsTableFilterComposer get winnerSlotId {
    final $$KittySlotsTableFilterComposer composer = $composerBuilder(
      composer: this,
      getCurrentColumn: (t) => t.winnerSlotId,
      referencedTable: $db.kittySlots,
      getReferencedColumn: (t) => t.id,
      builder:
          (
            joinBuilder, {
            $addJoinBuilderToRootComposer,
            $removeJoinBuilderFromRootComposer,
          }) => $$KittySlotsTableFilterComposer(
            $db: $db,
            $table: $db.kittySlots,
            $addJoinBuilderToRootComposer: $addJoinBuilderToRootComposer,
            joinBuilder: joinBuilder,
            $removeJoinBuilderFromRootComposer:
                $removeJoinBuilderFromRootComposer,
          ),
    );
    return composer;
  }

  Expression<bool> installmentDuesRefs(
    Expression<bool> Function($$InstallmentDuesTableFilterComposer f) f,
  ) {
    final $$InstallmentDuesTableFilterComposer composer = $composerBuilder(
      composer: this,
      getCurrentColumn: (t) => t.id,
      referencedTable: $db.installmentDues,
      getReferencedColumn: (t) => t.cycleId,
      builder:
          (
            joinBuilder, {
            $addJoinBuilderToRootComposer,
            $removeJoinBuilderFromRootComposer,
          }) => $$InstallmentDuesTableFilterComposer(
            $db: $db,
            $table: $db.installmentDues,
            $addJoinBuilderToRootComposer: $addJoinBuilderToRootComposer,
            joinBuilder: joinBuilder,
            $removeJoinBuilderFromRootComposer:
                $removeJoinBuilderFromRootComposer,
          ),
    );
    return f(composer);
  }

  Expression<bool> payoutsRefs(
    Expression<bool> Function($$PayoutsTableFilterComposer f) f,
  ) {
    final $$PayoutsTableFilterComposer composer = $composerBuilder(
      composer: this,
      getCurrentColumn: (t) => t.id,
      referencedTable: $db.payouts,
      getReferencedColumn: (t) => t.cycleId,
      builder:
          (
            joinBuilder, {
            $addJoinBuilderToRootComposer,
            $removeJoinBuilderFromRootComposer,
          }) => $$PayoutsTableFilterComposer(
            $db: $db,
            $table: $db.payouts,
            $addJoinBuilderToRootComposer: $addJoinBuilderToRootComposer,
            joinBuilder: joinBuilder,
            $removeJoinBuilderFromRootComposer:
                $removeJoinBuilderFromRootComposer,
          ),
    );
    return f(composer);
  }

  Expression<bool> retailValuationsRefs(
    Expression<bool> Function($$RetailValuationsTableFilterComposer f) f,
  ) {
    final $$RetailValuationsTableFilterComposer composer = $composerBuilder(
      composer: this,
      getCurrentColumn: (t) => t.id,
      referencedTable: $db.retailValuations,
      getReferencedColumn: (t) => t.cycleId,
      builder:
          (
            joinBuilder, {
            $addJoinBuilderToRootComposer,
            $removeJoinBuilderFromRootComposer,
          }) => $$RetailValuationsTableFilterComposer(
            $db: $db,
            $table: $db.retailValuations,
            $addJoinBuilderToRootComposer: $addJoinBuilderToRootComposer,
            joinBuilder: joinBuilder,
            $removeJoinBuilderFromRootComposer:
                $removeJoinBuilderFromRootComposer,
          ),
    );
    return f(composer);
  }

  Expression<bool> dividendEntriesRefs(
    Expression<bool> Function($$DividendEntriesTableFilterComposer f) f,
  ) {
    final $$DividendEntriesTableFilterComposer composer = $composerBuilder(
      composer: this,
      getCurrentColumn: (t) => t.id,
      referencedTable: $db.dividendEntries,
      getReferencedColumn: (t) => t.cycleId,
      builder:
          (
            joinBuilder, {
            $addJoinBuilderToRootComposer,
            $removeJoinBuilderFromRootComposer,
          }) => $$DividendEntriesTableFilterComposer(
            $db: $db,
            $table: $db.dividendEntries,
            $addJoinBuilderToRootComposer: $addJoinBuilderToRootComposer,
            joinBuilder: joinBuilder,
            $removeJoinBuilderFromRootComposer:
                $removeJoinBuilderFromRootComposer,
          ),
    );
    return f(composer);
  }
}

class $$KittyCyclesTableOrderingComposer
    extends Composer<_$AppDatabase, $KittyCyclesTable> {
  $$KittyCyclesTableOrderingComposer({
    required super.$db,
    required super.$table,
    super.joinBuilder,
    super.$addJoinBuilderToRootComposer,
    super.$removeJoinBuilderFromRootComposer,
  });
  ColumnOrderings<String> get id => $composableBuilder(
    column: $table.id,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<int> get cycleNumber => $composableBuilder(
    column: $table.cycleNumber,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<int> get dueAt => $composableBuilder(
    column: $table.dueAt,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<bool> get isFreeInstallment => $composableBuilder(
    column: $table.isFreeInstallment,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<int> get retailBonusPaise => $composableBuilder(
    column: $table.retailBonusPaise,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<int> get bidDiscountPaise => $composableBuilder(
    column: $table.bidDiscountPaise,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<int> get commissionPaise => $composableBuilder(
    column: $table.commissionPaise,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<int> get payoutPaise => $composableBuilder(
    column: $table.payoutPaise,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get payoutStatus => $composableBuilder(
    column: $table.payoutStatus,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<int> get payoutAt => $composableBuilder(
    column: $table.payoutAt,
    builder: (column) => ColumnOrderings(column),
  );

  $$KittiesTableOrderingComposer get kittyId {
    final $$KittiesTableOrderingComposer composer = $composerBuilder(
      composer: this,
      getCurrentColumn: (t) => t.kittyId,
      referencedTable: $db.kitties,
      getReferencedColumn: (t) => t.id,
      builder:
          (
            joinBuilder, {
            $addJoinBuilderToRootComposer,
            $removeJoinBuilderFromRootComposer,
          }) => $$KittiesTableOrderingComposer(
            $db: $db,
            $table: $db.kitties,
            $addJoinBuilderToRootComposer: $addJoinBuilderToRootComposer,
            joinBuilder: joinBuilder,
            $removeJoinBuilderFromRootComposer:
                $removeJoinBuilderFromRootComposer,
          ),
    );
    return composer;
  }

  $$MembersTableOrderingComposer get winnerMemberId {
    final $$MembersTableOrderingComposer composer = $composerBuilder(
      composer: this,
      getCurrentColumn: (t) => t.winnerMemberId,
      referencedTable: $db.members,
      getReferencedColumn: (t) => t.id,
      builder:
          (
            joinBuilder, {
            $addJoinBuilderToRootComposer,
            $removeJoinBuilderFromRootComposer,
          }) => $$MembersTableOrderingComposer(
            $db: $db,
            $table: $db.members,
            $addJoinBuilderToRootComposer: $addJoinBuilderToRootComposer,
            joinBuilder: joinBuilder,
            $removeJoinBuilderFromRootComposer:
                $removeJoinBuilderFromRootComposer,
          ),
    );
    return composer;
  }

  $$KittySlotsTableOrderingComposer get winnerSlotId {
    final $$KittySlotsTableOrderingComposer composer = $composerBuilder(
      composer: this,
      getCurrentColumn: (t) => t.winnerSlotId,
      referencedTable: $db.kittySlots,
      getReferencedColumn: (t) => t.id,
      builder:
          (
            joinBuilder, {
            $addJoinBuilderToRootComposer,
            $removeJoinBuilderFromRootComposer,
          }) => $$KittySlotsTableOrderingComposer(
            $db: $db,
            $table: $db.kittySlots,
            $addJoinBuilderToRootComposer: $addJoinBuilderToRootComposer,
            joinBuilder: joinBuilder,
            $removeJoinBuilderFromRootComposer:
                $removeJoinBuilderFromRootComposer,
          ),
    );
    return composer;
  }
}

class $$KittyCyclesTableAnnotationComposer
    extends Composer<_$AppDatabase, $KittyCyclesTable> {
  $$KittyCyclesTableAnnotationComposer({
    required super.$db,
    required super.$table,
    super.joinBuilder,
    super.$addJoinBuilderToRootComposer,
    super.$removeJoinBuilderFromRootComposer,
  });
  GeneratedColumn<String> get id =>
      $composableBuilder(column: $table.id, builder: (column) => column);

  GeneratedColumn<int> get cycleNumber => $composableBuilder(
    column: $table.cycleNumber,
    builder: (column) => column,
  );

  GeneratedColumn<int> get dueAt =>
      $composableBuilder(column: $table.dueAt, builder: (column) => column);

  GeneratedColumn<bool> get isFreeInstallment => $composableBuilder(
    column: $table.isFreeInstallment,
    builder: (column) => column,
  );

  GeneratedColumn<int> get retailBonusPaise => $composableBuilder(
    column: $table.retailBonusPaise,
    builder: (column) => column,
  );

  GeneratedColumn<int> get bidDiscountPaise => $composableBuilder(
    column: $table.bidDiscountPaise,
    builder: (column) => column,
  );

  GeneratedColumn<int> get commissionPaise => $composableBuilder(
    column: $table.commissionPaise,
    builder: (column) => column,
  );

  GeneratedColumn<int> get payoutPaise => $composableBuilder(
    column: $table.payoutPaise,
    builder: (column) => column,
  );

  GeneratedColumn<String> get payoutStatus => $composableBuilder(
    column: $table.payoutStatus,
    builder: (column) => column,
  );

  GeneratedColumn<int> get payoutAt =>
      $composableBuilder(column: $table.payoutAt, builder: (column) => column);

  $$KittiesTableAnnotationComposer get kittyId {
    final $$KittiesTableAnnotationComposer composer = $composerBuilder(
      composer: this,
      getCurrentColumn: (t) => t.kittyId,
      referencedTable: $db.kitties,
      getReferencedColumn: (t) => t.id,
      builder:
          (
            joinBuilder, {
            $addJoinBuilderToRootComposer,
            $removeJoinBuilderFromRootComposer,
          }) => $$KittiesTableAnnotationComposer(
            $db: $db,
            $table: $db.kitties,
            $addJoinBuilderToRootComposer: $addJoinBuilderToRootComposer,
            joinBuilder: joinBuilder,
            $removeJoinBuilderFromRootComposer:
                $removeJoinBuilderFromRootComposer,
          ),
    );
    return composer;
  }

  $$MembersTableAnnotationComposer get winnerMemberId {
    final $$MembersTableAnnotationComposer composer = $composerBuilder(
      composer: this,
      getCurrentColumn: (t) => t.winnerMemberId,
      referencedTable: $db.members,
      getReferencedColumn: (t) => t.id,
      builder:
          (
            joinBuilder, {
            $addJoinBuilderToRootComposer,
            $removeJoinBuilderFromRootComposer,
          }) => $$MembersTableAnnotationComposer(
            $db: $db,
            $table: $db.members,
            $addJoinBuilderToRootComposer: $addJoinBuilderToRootComposer,
            joinBuilder: joinBuilder,
            $removeJoinBuilderFromRootComposer:
                $removeJoinBuilderFromRootComposer,
          ),
    );
    return composer;
  }

  $$KittySlotsTableAnnotationComposer get winnerSlotId {
    final $$KittySlotsTableAnnotationComposer composer = $composerBuilder(
      composer: this,
      getCurrentColumn: (t) => t.winnerSlotId,
      referencedTable: $db.kittySlots,
      getReferencedColumn: (t) => t.id,
      builder:
          (
            joinBuilder, {
            $addJoinBuilderToRootComposer,
            $removeJoinBuilderFromRootComposer,
          }) => $$KittySlotsTableAnnotationComposer(
            $db: $db,
            $table: $db.kittySlots,
            $addJoinBuilderToRootComposer: $addJoinBuilderToRootComposer,
            joinBuilder: joinBuilder,
            $removeJoinBuilderFromRootComposer:
                $removeJoinBuilderFromRootComposer,
          ),
    );
    return composer;
  }

  Expression<T> installmentDuesRefs<T extends Object>(
    Expression<T> Function($$InstallmentDuesTableAnnotationComposer a) f,
  ) {
    final $$InstallmentDuesTableAnnotationComposer composer = $composerBuilder(
      composer: this,
      getCurrentColumn: (t) => t.id,
      referencedTable: $db.installmentDues,
      getReferencedColumn: (t) => t.cycleId,
      builder:
          (
            joinBuilder, {
            $addJoinBuilderToRootComposer,
            $removeJoinBuilderFromRootComposer,
          }) => $$InstallmentDuesTableAnnotationComposer(
            $db: $db,
            $table: $db.installmentDues,
            $addJoinBuilderToRootComposer: $addJoinBuilderToRootComposer,
            joinBuilder: joinBuilder,
            $removeJoinBuilderFromRootComposer:
                $removeJoinBuilderFromRootComposer,
          ),
    );
    return f(composer);
  }

  Expression<T> payoutsRefs<T extends Object>(
    Expression<T> Function($$PayoutsTableAnnotationComposer a) f,
  ) {
    final $$PayoutsTableAnnotationComposer composer = $composerBuilder(
      composer: this,
      getCurrentColumn: (t) => t.id,
      referencedTable: $db.payouts,
      getReferencedColumn: (t) => t.cycleId,
      builder:
          (
            joinBuilder, {
            $addJoinBuilderToRootComposer,
            $removeJoinBuilderFromRootComposer,
          }) => $$PayoutsTableAnnotationComposer(
            $db: $db,
            $table: $db.payouts,
            $addJoinBuilderToRootComposer: $addJoinBuilderToRootComposer,
            joinBuilder: joinBuilder,
            $removeJoinBuilderFromRootComposer:
                $removeJoinBuilderFromRootComposer,
          ),
    );
    return f(composer);
  }

  Expression<T> retailValuationsRefs<T extends Object>(
    Expression<T> Function($$RetailValuationsTableAnnotationComposer a) f,
  ) {
    final $$RetailValuationsTableAnnotationComposer composer = $composerBuilder(
      composer: this,
      getCurrentColumn: (t) => t.id,
      referencedTable: $db.retailValuations,
      getReferencedColumn: (t) => t.cycleId,
      builder:
          (
            joinBuilder, {
            $addJoinBuilderToRootComposer,
            $removeJoinBuilderFromRootComposer,
          }) => $$RetailValuationsTableAnnotationComposer(
            $db: $db,
            $table: $db.retailValuations,
            $addJoinBuilderToRootComposer: $addJoinBuilderToRootComposer,
            joinBuilder: joinBuilder,
            $removeJoinBuilderFromRootComposer:
                $removeJoinBuilderFromRootComposer,
          ),
    );
    return f(composer);
  }

  Expression<T> dividendEntriesRefs<T extends Object>(
    Expression<T> Function($$DividendEntriesTableAnnotationComposer a) f,
  ) {
    final $$DividendEntriesTableAnnotationComposer composer = $composerBuilder(
      composer: this,
      getCurrentColumn: (t) => t.id,
      referencedTable: $db.dividendEntries,
      getReferencedColumn: (t) => t.cycleId,
      builder:
          (
            joinBuilder, {
            $addJoinBuilderToRootComposer,
            $removeJoinBuilderFromRootComposer,
          }) => $$DividendEntriesTableAnnotationComposer(
            $db: $db,
            $table: $db.dividendEntries,
            $addJoinBuilderToRootComposer: $addJoinBuilderToRootComposer,
            joinBuilder: joinBuilder,
            $removeJoinBuilderFromRootComposer:
                $removeJoinBuilderFromRootComposer,
          ),
    );
    return f(composer);
  }
}

class $$KittyCyclesTableTableManager
    extends
        RootTableManager<
          _$AppDatabase,
          $KittyCyclesTable,
          KittyCycle,
          $$KittyCyclesTableFilterComposer,
          $$KittyCyclesTableOrderingComposer,
          $$KittyCyclesTableAnnotationComposer,
          $$KittyCyclesTableCreateCompanionBuilder,
          $$KittyCyclesTableUpdateCompanionBuilder,
          (KittyCycle, $$KittyCyclesTableReferences),
          KittyCycle,
          PrefetchHooks Function({
            bool kittyId,
            bool winnerMemberId,
            bool winnerSlotId,
            bool installmentDuesRefs,
            bool payoutsRefs,
            bool retailValuationsRefs,
            bool dividendEntriesRefs,
          })
        > {
  $$KittyCyclesTableTableManager(_$AppDatabase db, $KittyCyclesTable table)
    : super(
        TableManagerState(
          db: db,
          table: table,
          createFilteringComposer: () =>
              $$KittyCyclesTableFilterComposer($db: db, $table: table),
          createOrderingComposer: () =>
              $$KittyCyclesTableOrderingComposer($db: db, $table: table),
          createComputedFieldComposer: () =>
              $$KittyCyclesTableAnnotationComposer($db: db, $table: table),
          updateCompanionCallback:
              ({
                Value<String> id = const Value.absent(),
                Value<String> kittyId = const Value.absent(),
                Value<int> cycleNumber = const Value.absent(),
                Value<int> dueAt = const Value.absent(),
                Value<bool> isFreeInstallment = const Value.absent(),
                Value<int> retailBonusPaise = const Value.absent(),
                Value<String?> winnerMemberId = const Value.absent(),
                Value<String?> winnerSlotId = const Value.absent(),
                Value<int?> bidDiscountPaise = const Value.absent(),
                Value<int?> commissionPaise = const Value.absent(),
                Value<int?> payoutPaise = const Value.absent(),
                Value<String> payoutStatus = const Value.absent(),
                Value<int?> payoutAt = const Value.absent(),
                Value<int> rowid = const Value.absent(),
              }) => KittyCyclesCompanion(
                id: id,
                kittyId: kittyId,
                cycleNumber: cycleNumber,
                dueAt: dueAt,
                isFreeInstallment: isFreeInstallment,
                retailBonusPaise: retailBonusPaise,
                winnerMemberId: winnerMemberId,
                winnerSlotId: winnerSlotId,
                bidDiscountPaise: bidDiscountPaise,
                commissionPaise: commissionPaise,
                payoutPaise: payoutPaise,
                payoutStatus: payoutStatus,
                payoutAt: payoutAt,
                rowid: rowid,
              ),
          createCompanionCallback:
              ({
                required String id,
                required String kittyId,
                required int cycleNumber,
                required int dueAt,
                Value<bool> isFreeInstallment = const Value.absent(),
                Value<int> retailBonusPaise = const Value.absent(),
                Value<String?> winnerMemberId = const Value.absent(),
                Value<String?> winnerSlotId = const Value.absent(),
                Value<int?> bidDiscountPaise = const Value.absent(),
                Value<int?> commissionPaise = const Value.absent(),
                Value<int?> payoutPaise = const Value.absent(),
                Value<String> payoutStatus = const Value.absent(),
                Value<int?> payoutAt = const Value.absent(),
                Value<int> rowid = const Value.absent(),
              }) => KittyCyclesCompanion.insert(
                id: id,
                kittyId: kittyId,
                cycleNumber: cycleNumber,
                dueAt: dueAt,
                isFreeInstallment: isFreeInstallment,
                retailBonusPaise: retailBonusPaise,
                winnerMemberId: winnerMemberId,
                winnerSlotId: winnerSlotId,
                bidDiscountPaise: bidDiscountPaise,
                commissionPaise: commissionPaise,
                payoutPaise: payoutPaise,
                payoutStatus: payoutStatus,
                payoutAt: payoutAt,
                rowid: rowid,
              ),
          withReferenceMapper: (p0) => p0
              .map(
                (e) => (
                  e.readTable<$KittyCyclesTable, KittyCycle>(table),
                  $$KittyCyclesTableReferences(db, table, e),
                ),
              )
              .toList(),
          prefetchHooksCallback:
              ({
                kittyId = false,
                winnerMemberId = false,
                winnerSlotId = false,
                installmentDuesRefs = false,
                payoutsRefs = false,
                retailValuationsRefs = false,
                dividendEntriesRefs = false,
              }) {
                return PrefetchHooks(
                  db: db,
                  explicitlyWatchedTables: [
                    if (installmentDuesRefs) db.installmentDues,
                    if (payoutsRefs) db.payouts,
                    if (retailValuationsRefs) db.retailValuations,
                    if (dividendEntriesRefs) db.dividendEntries,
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
                        if (kittyId) {
                          state = state.withJoin(
                            currentTable: table,
                            currentColumn: table.kittyId,
                            referencedTable: $$KittyCyclesTableReferences
                                ._kittyIdTable(db),
                            referencedColumn: $$KittyCyclesTableReferences
                                ._kittyIdTable(db)
                                .id,
                          ) as T;
                        }
                        if (winnerMemberId) {
                          state = state.withJoin(
                            currentTable: table,
                            currentColumn: table.winnerMemberId,
                            referencedTable: $$KittyCyclesTableReferences
                                ._winnerMemberIdTable(db),
                            referencedColumn: $$KittyCyclesTableReferences
                                ._winnerMemberIdTable(db)
                                .id,
                          ) as T;
                        }
                        if (winnerSlotId) {
                          state = state.withJoin(
                            currentTable: table,
                            currentColumn: table.winnerSlotId,
                            referencedTable: $$KittyCyclesTableReferences
                                ._winnerSlotIdTable(db),
                            referencedColumn: $$KittyCyclesTableReferences
                                ._winnerSlotIdTable(db)
                                .id,
                          ) as T;
                        }

                        return state;
                      },
                  getPrefetchedDataCallback: (items) async {
                    return [
                      if (installmentDuesRefs)
                        await $_getPrefetchedDataByColumns<
                          KittyCycle,
                          $KittyCyclesTable,
                          InstallmentDue,
                          $InstallmentDuesTable
                        >(
                          currentTable: table,
                          referencedTable: $$KittyCyclesTableReferences
                              ._installmentDuesRefsTable(db),
                          managerFromTypedResult: (p0) =>
                              $$KittyCyclesTableReferences(
                                db,
                                table,
                                p0,
                              ).installmentDuesRefs,
                          currentColumn: 'id',
                          referencedColumn: 'cycle_id',
                          typedResults: items,
                        ),
                      if (payoutsRefs)
                        await $_getPrefetchedDataByColumns<
                          KittyCycle,
                          $KittyCyclesTable,
                          Payout,
                          $PayoutsTable
                        >(
                          currentTable: table,
                          referencedTable: $$KittyCyclesTableReferences
                              ._payoutsRefsTable(db),
                          managerFromTypedResult: (p0) =>
                              $$KittyCyclesTableReferences(
                                db,
                                table,
                                p0,
                              ).payoutsRefs,
                          currentColumn: 'id',
                          referencedColumn: 'cycle_id',
                          typedResults: items,
                        ),
                      if (retailValuationsRefs)
                        await $_getPrefetchedDataByColumns<
                          KittyCycle,
                          $KittyCyclesTable,
                          RetailValuation,
                          $RetailValuationsTable
                        >(
                          currentTable: table,
                          referencedTable: $$KittyCyclesTableReferences
                              ._retailValuationsRefsTable(db),
                          managerFromTypedResult: (p0) =>
                              $$KittyCyclesTableReferences(
                                db,
                                table,
                                p0,
                              ).retailValuationsRefs,
                          currentColumn: 'id',
                          referencedColumn: 'cycle_id',
                          typedResults: items,
                        ),
                      if (dividendEntriesRefs)
                        await $_getPrefetchedDataByColumns<
                          KittyCycle,
                          $KittyCyclesTable,
                          DividendEntry,
                          $DividendEntriesTable
                        >(
                          currentTable: table,
                          referencedTable: $$KittyCyclesTableReferences
                              ._dividendEntriesRefsTable(db),
                          managerFromTypedResult: (p0) =>
                              $$KittyCyclesTableReferences(
                                db,
                                table,
                                p0,
                              ).dividendEntriesRefs,
                          currentColumn: 'id',
                          referencedColumn: 'cycle_id',
                          typedResults: items,
                        ),
                    ];
                  },
                );
              },
        ),
      );
}

typedef $$KittyCyclesTableProcessedTableManager =
    ProcessedTableManager<
      _$AppDatabase,
      $KittyCyclesTable,
      KittyCycle,
      $$KittyCyclesTableFilterComposer,
      $$KittyCyclesTableOrderingComposer,
      $$KittyCyclesTableAnnotationComposer,
      $$KittyCyclesTableCreateCompanionBuilder,
      $$KittyCyclesTableUpdateCompanionBuilder,
      (KittyCycle, $$KittyCyclesTableReferences),
      KittyCycle,
      PrefetchHooks Function({
        bool kittyId,
        bool winnerMemberId,
        bool winnerSlotId,
        bool installmentDuesRefs,
        bool payoutsRefs,
        bool retailValuationsRefs,
        bool dividendEntriesRefs,
      })
    >;
typedef $$InstallmentDuesTableCreateCompanionBuilder =
    InstallmentDuesCompanion Function({
      required String id,
      required String cycleId,
      required String slotHolderId,
      required int amountPaise,
      Value<int> penaltyPaise,
      Value<int> dividendCreditPaise,
      Value<int> rowid,
    });
typedef $$InstallmentDuesTableUpdateCompanionBuilder =
    InstallmentDuesCompanion Function({
      Value<String> id,
      Value<String> cycleId,
      Value<String> slotHolderId,
      Value<int> amountPaise,
      Value<int> penaltyPaise,
      Value<int> dividendCreditPaise,
      Value<int> rowid,
    });

final class $$InstallmentDuesTableReferences
    extends
        BaseReferences<_$AppDatabase, $InstallmentDuesTable, InstallmentDue> {
  $$InstallmentDuesTableReferences(
    super.$_db,
    super.$_table,
    super.$_typedResult,
  );

  static $KittyCyclesTable _cycleIdTable(_$AppDatabase db) => db.kittyCycles
      .createAlias('installment_dues__cycle_id__kitty_cycles__id');

  $$KittyCyclesTableProcessedTableManager get cycleId {
    final $_column = $_itemColumn<String>('cycle_id')!;

    final manager = $$KittyCyclesTableTableManager(
      $_db,
      $_db.kittyCycles,
    ).filter((f) => f.id.sqlEquals($_column));
    final item = $_typedResult.readTableOrNull(_cycleIdTable($_db));
    if (item == null) return manager;
    return ProcessedTableManager(
      manager.$state.copyWith(prefetchedData: [item]),
    );
  }

  static $SlotHoldersTable _slotHolderIdTable(_$AppDatabase db) => db
      .slotHolders
      .createAlias('installment_dues__slot_holder_id__slot_holders__id');

  $$SlotHoldersTableProcessedTableManager get slotHolderId {
    final $_column = $_itemColumn<String>('slot_holder_id')!;

    final manager = $$SlotHoldersTableTableManager(
      $_db,
      $_db.slotHolders,
    ).filter((f) => f.id.sqlEquals($_column));
    final item = $_typedResult.readTableOrNull(_slotHolderIdTable($_db));
    if (item == null) return manager;
    return ProcessedTableManager(
      manager.$state.copyWith(prefetchedData: [item]),
    );
  }

  static MultiTypedResultKey<$PaymentsTable, List<Payment>> _paymentsRefsTable(
    _$AppDatabase db,
  ) => MultiTypedResultKey.fromTable(
    db.payments,
    aliasName: 'installment_dues__id__payments__due_id',
  );

  $$PaymentsTableProcessedTableManager get paymentsRefs {
    final manager = $$PaymentsTableTableManager(
      $_db,
      $_db.payments,
    ).filter((f) => f.dueId.id.sqlEquals($_itemColumn<String>('id')!));

    final cache = $_typedResult.readTableOrNull(_paymentsRefsTable($_db));
    return ProcessedTableManager(
      manager.$state.copyWith(prefetchedData: cache),
    );
  }

  static MultiTypedResultKey<$DividendEntriesTable, List<DividendEntry>>
  _dividendEntriesRefsTable(_$AppDatabase db) => MultiTypedResultKey.fromTable(
    db.dividendEntries,
    aliasName: 'installment_dues__id__dividend_entries__due_id',
  );

  $$DividendEntriesTableProcessedTableManager get dividendEntriesRefs {
    final manager = $$DividendEntriesTableTableManager(
      $_db,
      $_db.dividendEntries,
    ).filter((f) => f.dueId.id.sqlEquals($_itemColumn<String>('id')!));

    final cache = $_typedResult.readTableOrNull(
      _dividendEntriesRefsTable($_db),
    );
    return ProcessedTableManager(
      manager.$state.copyWith(prefetchedData: cache),
    );
  }
}

class $$InstallmentDuesTableFilterComposer
    extends Composer<_$AppDatabase, $InstallmentDuesTable> {
  $$InstallmentDuesTableFilterComposer({
    required super.$db,
    required super.$table,
    super.joinBuilder,
    super.$addJoinBuilderToRootComposer,
    super.$removeJoinBuilderFromRootComposer,
  });
  ColumnFilters<String> get id => $composableBuilder(
    column: $table.id,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<int> get amountPaise => $composableBuilder(
    column: $table.amountPaise,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<int> get penaltyPaise => $composableBuilder(
    column: $table.penaltyPaise,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<int> get dividendCreditPaise => $composableBuilder(
    column: $table.dividendCreditPaise,
    builder: (column) => ColumnFilters(column),
  );

  $$KittyCyclesTableFilterComposer get cycleId {
    final $$KittyCyclesTableFilterComposer composer = $composerBuilder(
      composer: this,
      getCurrentColumn: (t) => t.cycleId,
      referencedTable: $db.kittyCycles,
      getReferencedColumn: (t) => t.id,
      builder:
          (
            joinBuilder, {
            $addJoinBuilderToRootComposer,
            $removeJoinBuilderFromRootComposer,
          }) => $$KittyCyclesTableFilterComposer(
            $db: $db,
            $table: $db.kittyCycles,
            $addJoinBuilderToRootComposer: $addJoinBuilderToRootComposer,
            joinBuilder: joinBuilder,
            $removeJoinBuilderFromRootComposer:
                $removeJoinBuilderFromRootComposer,
          ),
    );
    return composer;
  }

  $$SlotHoldersTableFilterComposer get slotHolderId {
    final $$SlotHoldersTableFilterComposer composer = $composerBuilder(
      composer: this,
      getCurrentColumn: (t) => t.slotHolderId,
      referencedTable: $db.slotHolders,
      getReferencedColumn: (t) => t.id,
      builder:
          (
            joinBuilder, {
            $addJoinBuilderToRootComposer,
            $removeJoinBuilderFromRootComposer,
          }) => $$SlotHoldersTableFilterComposer(
            $db: $db,
            $table: $db.slotHolders,
            $addJoinBuilderToRootComposer: $addJoinBuilderToRootComposer,
            joinBuilder: joinBuilder,
            $removeJoinBuilderFromRootComposer:
                $removeJoinBuilderFromRootComposer,
          ),
    );
    return composer;
  }

  Expression<bool> paymentsRefs(
    Expression<bool> Function($$PaymentsTableFilterComposer f) f,
  ) {
    final $$PaymentsTableFilterComposer composer = $composerBuilder(
      composer: this,
      getCurrentColumn: (t) => t.id,
      referencedTable: $db.payments,
      getReferencedColumn: (t) => t.dueId,
      builder:
          (
            joinBuilder, {
            $addJoinBuilderToRootComposer,
            $removeJoinBuilderFromRootComposer,
          }) => $$PaymentsTableFilterComposer(
            $db: $db,
            $table: $db.payments,
            $addJoinBuilderToRootComposer: $addJoinBuilderToRootComposer,
            joinBuilder: joinBuilder,
            $removeJoinBuilderFromRootComposer:
                $removeJoinBuilderFromRootComposer,
          ),
    );
    return f(composer);
  }

  Expression<bool> dividendEntriesRefs(
    Expression<bool> Function($$DividendEntriesTableFilterComposer f) f,
  ) {
    final $$DividendEntriesTableFilterComposer composer = $composerBuilder(
      composer: this,
      getCurrentColumn: (t) => t.id,
      referencedTable: $db.dividendEntries,
      getReferencedColumn: (t) => t.dueId,
      builder:
          (
            joinBuilder, {
            $addJoinBuilderToRootComposer,
            $removeJoinBuilderFromRootComposer,
          }) => $$DividendEntriesTableFilterComposer(
            $db: $db,
            $table: $db.dividendEntries,
            $addJoinBuilderToRootComposer: $addJoinBuilderToRootComposer,
            joinBuilder: joinBuilder,
            $removeJoinBuilderFromRootComposer:
                $removeJoinBuilderFromRootComposer,
          ),
    );
    return f(composer);
  }
}

class $$InstallmentDuesTableOrderingComposer
    extends Composer<_$AppDatabase, $InstallmentDuesTable> {
  $$InstallmentDuesTableOrderingComposer({
    required super.$db,
    required super.$table,
    super.joinBuilder,
    super.$addJoinBuilderToRootComposer,
    super.$removeJoinBuilderFromRootComposer,
  });
  ColumnOrderings<String> get id => $composableBuilder(
    column: $table.id,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<int> get amountPaise => $composableBuilder(
    column: $table.amountPaise,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<int> get penaltyPaise => $composableBuilder(
    column: $table.penaltyPaise,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<int> get dividendCreditPaise => $composableBuilder(
    column: $table.dividendCreditPaise,
    builder: (column) => ColumnOrderings(column),
  );

  $$KittyCyclesTableOrderingComposer get cycleId {
    final $$KittyCyclesTableOrderingComposer composer = $composerBuilder(
      composer: this,
      getCurrentColumn: (t) => t.cycleId,
      referencedTable: $db.kittyCycles,
      getReferencedColumn: (t) => t.id,
      builder:
          (
            joinBuilder, {
            $addJoinBuilderToRootComposer,
            $removeJoinBuilderFromRootComposer,
          }) => $$KittyCyclesTableOrderingComposer(
            $db: $db,
            $table: $db.kittyCycles,
            $addJoinBuilderToRootComposer: $addJoinBuilderToRootComposer,
            joinBuilder: joinBuilder,
            $removeJoinBuilderFromRootComposer:
                $removeJoinBuilderFromRootComposer,
          ),
    );
    return composer;
  }

  $$SlotHoldersTableOrderingComposer get slotHolderId {
    final $$SlotHoldersTableOrderingComposer composer = $composerBuilder(
      composer: this,
      getCurrentColumn: (t) => t.slotHolderId,
      referencedTable: $db.slotHolders,
      getReferencedColumn: (t) => t.id,
      builder:
          (
            joinBuilder, {
            $addJoinBuilderToRootComposer,
            $removeJoinBuilderFromRootComposer,
          }) => $$SlotHoldersTableOrderingComposer(
            $db: $db,
            $table: $db.slotHolders,
            $addJoinBuilderToRootComposer: $addJoinBuilderToRootComposer,
            joinBuilder: joinBuilder,
            $removeJoinBuilderFromRootComposer:
                $removeJoinBuilderFromRootComposer,
          ),
    );
    return composer;
  }
}

class $$InstallmentDuesTableAnnotationComposer
    extends Composer<_$AppDatabase, $InstallmentDuesTable> {
  $$InstallmentDuesTableAnnotationComposer({
    required super.$db,
    required super.$table,
    super.joinBuilder,
    super.$addJoinBuilderToRootComposer,
    super.$removeJoinBuilderFromRootComposer,
  });
  GeneratedColumn<String> get id =>
      $composableBuilder(column: $table.id, builder: (column) => column);

  GeneratedColumn<int> get amountPaise => $composableBuilder(
    column: $table.amountPaise,
    builder: (column) => column,
  );

  GeneratedColumn<int> get penaltyPaise => $composableBuilder(
    column: $table.penaltyPaise,
    builder: (column) => column,
  );

  GeneratedColumn<int> get dividendCreditPaise => $composableBuilder(
    column: $table.dividendCreditPaise,
    builder: (column) => column,
  );

  $$KittyCyclesTableAnnotationComposer get cycleId {
    final $$KittyCyclesTableAnnotationComposer composer = $composerBuilder(
      composer: this,
      getCurrentColumn: (t) => t.cycleId,
      referencedTable: $db.kittyCycles,
      getReferencedColumn: (t) => t.id,
      builder:
          (
            joinBuilder, {
            $addJoinBuilderToRootComposer,
            $removeJoinBuilderFromRootComposer,
          }) => $$KittyCyclesTableAnnotationComposer(
            $db: $db,
            $table: $db.kittyCycles,
            $addJoinBuilderToRootComposer: $addJoinBuilderToRootComposer,
            joinBuilder: joinBuilder,
            $removeJoinBuilderFromRootComposer:
                $removeJoinBuilderFromRootComposer,
          ),
    );
    return composer;
  }

  $$SlotHoldersTableAnnotationComposer get slotHolderId {
    final $$SlotHoldersTableAnnotationComposer composer = $composerBuilder(
      composer: this,
      getCurrentColumn: (t) => t.slotHolderId,
      referencedTable: $db.slotHolders,
      getReferencedColumn: (t) => t.id,
      builder:
          (
            joinBuilder, {
            $addJoinBuilderToRootComposer,
            $removeJoinBuilderFromRootComposer,
          }) => $$SlotHoldersTableAnnotationComposer(
            $db: $db,
            $table: $db.slotHolders,
            $addJoinBuilderToRootComposer: $addJoinBuilderToRootComposer,
            joinBuilder: joinBuilder,
            $removeJoinBuilderFromRootComposer:
                $removeJoinBuilderFromRootComposer,
          ),
    );
    return composer;
  }

  Expression<T> paymentsRefs<T extends Object>(
    Expression<T> Function($$PaymentsTableAnnotationComposer a) f,
  ) {
    final $$PaymentsTableAnnotationComposer composer = $composerBuilder(
      composer: this,
      getCurrentColumn: (t) => t.id,
      referencedTable: $db.payments,
      getReferencedColumn: (t) => t.dueId,
      builder:
          (
            joinBuilder, {
            $addJoinBuilderToRootComposer,
            $removeJoinBuilderFromRootComposer,
          }) => $$PaymentsTableAnnotationComposer(
            $db: $db,
            $table: $db.payments,
            $addJoinBuilderToRootComposer: $addJoinBuilderToRootComposer,
            joinBuilder: joinBuilder,
            $removeJoinBuilderFromRootComposer:
                $removeJoinBuilderFromRootComposer,
          ),
    );
    return f(composer);
  }

  Expression<T> dividendEntriesRefs<T extends Object>(
    Expression<T> Function($$DividendEntriesTableAnnotationComposer a) f,
  ) {
    final $$DividendEntriesTableAnnotationComposer composer = $composerBuilder(
      composer: this,
      getCurrentColumn: (t) => t.id,
      referencedTable: $db.dividendEntries,
      getReferencedColumn: (t) => t.dueId,
      builder:
          (
            joinBuilder, {
            $addJoinBuilderToRootComposer,
            $removeJoinBuilderFromRootComposer,
          }) => $$DividendEntriesTableAnnotationComposer(
            $db: $db,
            $table: $db.dividendEntries,
            $addJoinBuilderToRootComposer: $addJoinBuilderToRootComposer,
            joinBuilder: joinBuilder,
            $removeJoinBuilderFromRootComposer:
                $removeJoinBuilderFromRootComposer,
          ),
    );
    return f(composer);
  }
}

class $$InstallmentDuesTableTableManager
    extends
        RootTableManager<
          _$AppDatabase,
          $InstallmentDuesTable,
          InstallmentDue,
          $$InstallmentDuesTableFilterComposer,
          $$InstallmentDuesTableOrderingComposer,
          $$InstallmentDuesTableAnnotationComposer,
          $$InstallmentDuesTableCreateCompanionBuilder,
          $$InstallmentDuesTableUpdateCompanionBuilder,
          (InstallmentDue, $$InstallmentDuesTableReferences),
          InstallmentDue,
          PrefetchHooks Function({
            bool cycleId,
            bool slotHolderId,
            bool paymentsRefs,
            bool dividendEntriesRefs,
          })
        > {
  $$InstallmentDuesTableTableManager(
    _$AppDatabase db,
    $InstallmentDuesTable table,
  ) : super(
        TableManagerState(
          db: db,
          table: table,
          createFilteringComposer: () =>
              $$InstallmentDuesTableFilterComposer($db: db, $table: table),
          createOrderingComposer: () =>
              $$InstallmentDuesTableOrderingComposer($db: db, $table: table),
          createComputedFieldComposer: () =>
              $$InstallmentDuesTableAnnotationComposer($db: db, $table: table),
          updateCompanionCallback:
              ({
                Value<String> id = const Value.absent(),
                Value<String> cycleId = const Value.absent(),
                Value<String> slotHolderId = const Value.absent(),
                Value<int> amountPaise = const Value.absent(),
                Value<int> penaltyPaise = const Value.absent(),
                Value<int> dividendCreditPaise = const Value.absent(),
                Value<int> rowid = const Value.absent(),
              }) => InstallmentDuesCompanion(
                id: id,
                cycleId: cycleId,
                slotHolderId: slotHolderId,
                amountPaise: amountPaise,
                penaltyPaise: penaltyPaise,
                dividendCreditPaise: dividendCreditPaise,
                rowid: rowid,
              ),
          createCompanionCallback:
              ({
                required String id,
                required String cycleId,
                required String slotHolderId,
                required int amountPaise,
                Value<int> penaltyPaise = const Value.absent(),
                Value<int> dividendCreditPaise = const Value.absent(),
                Value<int> rowid = const Value.absent(),
              }) => InstallmentDuesCompanion.insert(
                id: id,
                cycleId: cycleId,
                slotHolderId: slotHolderId,
                amountPaise: amountPaise,
                penaltyPaise: penaltyPaise,
                dividendCreditPaise: dividendCreditPaise,
                rowid: rowid,
              ),
          withReferenceMapper: (p0) => p0
              .map(
                (e) => (
                  e.readTable<$InstallmentDuesTable, InstallmentDue>(table),
                  $$InstallmentDuesTableReferences(db, table, e),
                ),
              )
              .toList(),
          prefetchHooksCallback:
              ({
                cycleId = false,
                slotHolderId = false,
                paymentsRefs = false,
                dividendEntriesRefs = false,
              }) {
                return PrefetchHooks(
                  db: db,
                  explicitlyWatchedTables: [
                    if (paymentsRefs) db.payments,
                    if (dividendEntriesRefs) db.dividendEntries,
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
                        if (cycleId) {
                          state = state.withJoin(
                            currentTable: table,
                            currentColumn: table.cycleId,
                            referencedTable: $$InstallmentDuesTableReferences
                                ._cycleIdTable(db),
                            referencedColumn: $$InstallmentDuesTableReferences
                                ._cycleIdTable(db)
                                .id,
                          ) as T;
                        }
                        if (slotHolderId) {
                          state = state.withJoin(
                            currentTable: table,
                            currentColumn: table.slotHolderId,
                            referencedTable: $$InstallmentDuesTableReferences
                                ._slotHolderIdTable(db),
                            referencedColumn: $$InstallmentDuesTableReferences
                                ._slotHolderIdTable(db)
                                .id,
                          ) as T;
                        }

                        return state;
                      },
                  getPrefetchedDataCallback: (items) async {
                    return [
                      if (paymentsRefs)
                        await $_getPrefetchedDataByColumns<
                          InstallmentDue,
                          $InstallmentDuesTable,
                          Payment,
                          $PaymentsTable
                        >(
                          currentTable: table,
                          referencedTable: $$InstallmentDuesTableReferences
                              ._paymentsRefsTable(db),
                          managerFromTypedResult: (p0) =>
                              $$InstallmentDuesTableReferences(
                                db,
                                table,
                                p0,
                              ).paymentsRefs,
                          currentColumn: 'id',
                          referencedColumn: 'due_id',
                          typedResults: items,
                        ),
                      if (dividendEntriesRefs)
                        await $_getPrefetchedDataByColumns<
                          InstallmentDue,
                          $InstallmentDuesTable,
                          DividendEntry,
                          $DividendEntriesTable
                        >(
                          currentTable: table,
                          referencedTable: $$InstallmentDuesTableReferences
                              ._dividendEntriesRefsTable(db),
                          managerFromTypedResult: (p0) =>
                              $$InstallmentDuesTableReferences(
                                db,
                                table,
                                p0,
                              ).dividendEntriesRefs,
                          currentColumn: 'id',
                          referencedColumn: 'due_id',
                          typedResults: items,
                        ),
                    ];
                  },
                );
              },
        ),
      );
}

typedef $$InstallmentDuesTableProcessedTableManager =
    ProcessedTableManager<
      _$AppDatabase,
      $InstallmentDuesTable,
      InstallmentDue,
      $$InstallmentDuesTableFilterComposer,
      $$InstallmentDuesTableOrderingComposer,
      $$InstallmentDuesTableAnnotationComposer,
      $$InstallmentDuesTableCreateCompanionBuilder,
      $$InstallmentDuesTableUpdateCompanionBuilder,
      (InstallmentDue, $$InstallmentDuesTableReferences),
      InstallmentDue,
      PrefetchHooks Function({
        bool cycleId,
        bool slotHolderId,
        bool paymentsRefs,
        bool dividendEntriesRefs,
      })
    >;
typedef $$PaymentsTableCreateCompanionBuilder = PaymentsCompanion Function({
  required String id,
  required String dueId,
  required int amountPaise,
  required int paidAt,
  required String paymentMode,
  Value<String?> reference,
  Value<String?> notes,
  Value<String?> receiptUri,
  Value<int> rowid,
});
typedef $$PaymentsTableUpdateCompanionBuilder = PaymentsCompanion Function({
  Value<String> id,
  Value<String> dueId,
  Value<int> amountPaise,
  Value<int> paidAt,
  Value<String> paymentMode,
  Value<String?> reference,
  Value<String?> notes,
  Value<String?> receiptUri,
  Value<int> rowid,
});

final class $$PaymentsTableReferences
    extends BaseReferences<_$AppDatabase, $PaymentsTable, Payment> {
  $$PaymentsTableReferences(super.$_db, super.$_table, super.$_typedResult);

  static $InstallmentDuesTable _dueIdTable(_$AppDatabase db) =>
      db.installmentDues.createAlias('payments__due_id__installment_dues__id');

  $$InstallmentDuesTableProcessedTableManager get dueId {
    final $_column = $_itemColumn<String>('due_id')!;

    final manager = $$InstallmentDuesTableTableManager(
      $_db,
      $_db.installmentDues,
    ).filter((f) => f.id.sqlEquals($_column));
    final item = $_typedResult.readTableOrNull(_dueIdTable($_db));
    if (item == null) return manager;
    return ProcessedTableManager(
      manager.$state.copyWith(prefetchedData: [item]),
    );
  }
}

class $$PaymentsTableFilterComposer
    extends Composer<_$AppDatabase, $PaymentsTable> {
  $$PaymentsTableFilterComposer({
    required super.$db,
    required super.$table,
    super.joinBuilder,
    super.$addJoinBuilderToRootComposer,
    super.$removeJoinBuilderFromRootComposer,
  });
  ColumnFilters<String> get id => $composableBuilder(
    column: $table.id,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<int> get amountPaise => $composableBuilder(
    column: $table.amountPaise,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<int> get paidAt => $composableBuilder(
    column: $table.paidAt,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<String> get paymentMode => $composableBuilder(
    column: $table.paymentMode,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<String> get reference => $composableBuilder(
    column: $table.reference,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<String> get notes => $composableBuilder(
    column: $table.notes,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<String> get receiptUri => $composableBuilder(
    column: $table.receiptUri,
    builder: (column) => ColumnFilters(column),
  );

  $$InstallmentDuesTableFilterComposer get dueId {
    final $$InstallmentDuesTableFilterComposer composer = $composerBuilder(
      composer: this,
      getCurrentColumn: (t) => t.dueId,
      referencedTable: $db.installmentDues,
      getReferencedColumn: (t) => t.id,
      builder:
          (
            joinBuilder, {
            $addJoinBuilderToRootComposer,
            $removeJoinBuilderFromRootComposer,
          }) => $$InstallmentDuesTableFilterComposer(
            $db: $db,
            $table: $db.installmentDues,
            $addJoinBuilderToRootComposer: $addJoinBuilderToRootComposer,
            joinBuilder: joinBuilder,
            $removeJoinBuilderFromRootComposer:
                $removeJoinBuilderFromRootComposer,
          ),
    );
    return composer;
  }
}

class $$PaymentsTableOrderingComposer
    extends Composer<_$AppDatabase, $PaymentsTable> {
  $$PaymentsTableOrderingComposer({
    required super.$db,
    required super.$table,
    super.joinBuilder,
    super.$addJoinBuilderToRootComposer,
    super.$removeJoinBuilderFromRootComposer,
  });
  ColumnOrderings<String> get id => $composableBuilder(
    column: $table.id,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<int> get amountPaise => $composableBuilder(
    column: $table.amountPaise,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<int> get paidAt => $composableBuilder(
    column: $table.paidAt,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get paymentMode => $composableBuilder(
    column: $table.paymentMode,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get reference => $composableBuilder(
    column: $table.reference,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get notes => $composableBuilder(
    column: $table.notes,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get receiptUri => $composableBuilder(
    column: $table.receiptUri,
    builder: (column) => ColumnOrderings(column),
  );

  $$InstallmentDuesTableOrderingComposer get dueId {
    final $$InstallmentDuesTableOrderingComposer composer = $composerBuilder(
      composer: this,
      getCurrentColumn: (t) => t.dueId,
      referencedTable: $db.installmentDues,
      getReferencedColumn: (t) => t.id,
      builder:
          (
            joinBuilder, {
            $addJoinBuilderToRootComposer,
            $removeJoinBuilderFromRootComposer,
          }) => $$InstallmentDuesTableOrderingComposer(
            $db: $db,
            $table: $db.installmentDues,
            $addJoinBuilderToRootComposer: $addJoinBuilderToRootComposer,
            joinBuilder: joinBuilder,
            $removeJoinBuilderFromRootComposer:
                $removeJoinBuilderFromRootComposer,
          ),
    );
    return composer;
  }
}

class $$PaymentsTableAnnotationComposer
    extends Composer<_$AppDatabase, $PaymentsTable> {
  $$PaymentsTableAnnotationComposer({
    required super.$db,
    required super.$table,
    super.joinBuilder,
    super.$addJoinBuilderToRootComposer,
    super.$removeJoinBuilderFromRootComposer,
  });
  GeneratedColumn<String> get id =>
      $composableBuilder(column: $table.id, builder: (column) => column);

  GeneratedColumn<int> get amountPaise => $composableBuilder(
    column: $table.amountPaise,
    builder: (column) => column,
  );

  GeneratedColumn<int> get paidAt =>
      $composableBuilder(column: $table.paidAt, builder: (column) => column);

  GeneratedColumn<String> get paymentMode => $composableBuilder(
    column: $table.paymentMode,
    builder: (column) => column,
  );

  GeneratedColumn<String> get reference =>
      $composableBuilder(column: $table.reference, builder: (column) => column);

  GeneratedColumn<String> get notes =>
      $composableBuilder(column: $table.notes, builder: (column) => column);

  GeneratedColumn<String> get receiptUri => $composableBuilder(
    column: $table.receiptUri,
    builder: (column) => column,
  );

  $$InstallmentDuesTableAnnotationComposer get dueId {
    final $$InstallmentDuesTableAnnotationComposer composer = $composerBuilder(
      composer: this,
      getCurrentColumn: (t) => t.dueId,
      referencedTable: $db.installmentDues,
      getReferencedColumn: (t) => t.id,
      builder:
          (
            joinBuilder, {
            $addJoinBuilderToRootComposer,
            $removeJoinBuilderFromRootComposer,
          }) => $$InstallmentDuesTableAnnotationComposer(
            $db: $db,
            $table: $db.installmentDues,
            $addJoinBuilderToRootComposer: $addJoinBuilderToRootComposer,
            joinBuilder: joinBuilder,
            $removeJoinBuilderFromRootComposer:
                $removeJoinBuilderFromRootComposer,
          ),
    );
    return composer;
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
          PrefetchHooks Function({bool dueId})
        > {
  $$PaymentsTableTableManager(_$AppDatabase db, $PaymentsTable table)
    : super(
        TableManagerState(
          db: db,
          table: table,
          createFilteringComposer: () =>
              $$PaymentsTableFilterComposer($db: db, $table: table),
          createOrderingComposer: () =>
              $$PaymentsTableOrderingComposer($db: db, $table: table),
          createComputedFieldComposer: () =>
              $$PaymentsTableAnnotationComposer($db: db, $table: table),
          updateCompanionCallback:
              ({
                Value<String> id = const Value.absent(),
                Value<String> dueId = const Value.absent(),
                Value<int> amountPaise = const Value.absent(),
                Value<int> paidAt = const Value.absent(),
                Value<String> paymentMode = const Value.absent(),
                Value<String?> reference = const Value.absent(),
                Value<String?> notes = const Value.absent(),
                Value<String?> receiptUri = const Value.absent(),
                Value<int> rowid = const Value.absent(),
              }) => PaymentsCompanion(
                id: id,
                dueId: dueId,
                amountPaise: amountPaise,
                paidAt: paidAt,
                paymentMode: paymentMode,
                reference: reference,
                notes: notes,
                receiptUri: receiptUri,
                rowid: rowid,
              ),
          createCompanionCallback:
              ({
                required String id,
                required String dueId,
                required int amountPaise,
                required int paidAt,
                required String paymentMode,
                Value<String?> reference = const Value.absent(),
                Value<String?> notes = const Value.absent(),
                Value<String?> receiptUri = const Value.absent(),
                Value<int> rowid = const Value.absent(),
              }) => PaymentsCompanion.insert(
                id: id,
                dueId: dueId,
                amountPaise: amountPaise,
                paidAt: paidAt,
                paymentMode: paymentMode,
                reference: reference,
                notes: notes,
                receiptUri: receiptUri,
                rowid: rowid,
              ),
          withReferenceMapper: (p0) => p0
              .map(
                (e) => (
                  e.readTable<$PaymentsTable, Payment>(table),
                  $$PaymentsTableReferences(db, table, e),
                ),
              )
              .toList(),
          prefetchHooksCallback: ({dueId = false}) {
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
                    if (dueId) {
                      state = state.withJoin(
                        currentTable: table,
                        currentColumn: table.dueId,
                        referencedTable: $$PaymentsTableReferences._dueIdTable(
                          db,
                        ),
                        referencedColumn: $$PaymentsTableReferences
                            ._dueIdTable(db)
                            .id,
                      ) as T;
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
      PrefetchHooks Function({bool dueId})
    >;
typedef $$PayoutsTableCreateCompanionBuilder = PayoutsCompanion Function({
  required String id,
  required String cycleId,
  required int amountPaise,
  required int paidAt,
  required String paymentMode,
  Value<String> status,
  Value<String?> receiptUri,
  Value<String?> signatureUri,
  Value<int> rowid,
});
typedef $$PayoutsTableUpdateCompanionBuilder = PayoutsCompanion Function({
  Value<String> id,
  Value<String> cycleId,
  Value<int> amountPaise,
  Value<int> paidAt,
  Value<String> paymentMode,
  Value<String> status,
  Value<String?> receiptUri,
  Value<String?> signatureUri,
  Value<int> rowid,
});

final class $$PayoutsTableReferences
    extends BaseReferences<_$AppDatabase, $PayoutsTable, Payout> {
  $$PayoutsTableReferences(super.$_db, super.$_table, super.$_typedResult);

  static $KittyCyclesTable _cycleIdTable(_$AppDatabase db) =>
      db.kittyCycles.createAlias('payouts__cycle_id__kitty_cycles__id');

  $$KittyCyclesTableProcessedTableManager get cycleId {
    final $_column = $_itemColumn<String>('cycle_id')!;

    final manager = $$KittyCyclesTableTableManager(
      $_db,
      $_db.kittyCycles,
    ).filter((f) => f.id.sqlEquals($_column));
    final item = $_typedResult.readTableOrNull(_cycleIdTable($_db));
    if (item == null) return manager;
    return ProcessedTableManager(
      manager.$state.copyWith(prefetchedData: [item]),
    );
  }

  static MultiTypedResultKey<$PayoutAllocationsTable, List<PayoutAllocation>>
  _payoutAllocationsRefsTable(_$AppDatabase db) =>
      MultiTypedResultKey.fromTable(
        db.payoutAllocations,
        aliasName: 'payouts__id__payout_allocations__payout_id',
      );

  $$PayoutAllocationsTableProcessedTableManager get payoutAllocationsRefs {
    final manager = $$PayoutAllocationsTableTableManager(
      $_db,
      $_db.payoutAllocations,
    ).filter((f) => f.payoutId.id.sqlEquals($_itemColumn<String>('id')!));

    final cache = $_typedResult.readTableOrNull(
      _payoutAllocationsRefsTable($_db),
    );
    return ProcessedTableManager(
      manager.$state.copyWith(prefetchedData: cache),
    );
  }
}

class $$PayoutsTableFilterComposer
    extends Composer<_$AppDatabase, $PayoutsTable> {
  $$PayoutsTableFilterComposer({
    required super.$db,
    required super.$table,
    super.joinBuilder,
    super.$addJoinBuilderToRootComposer,
    super.$removeJoinBuilderFromRootComposer,
  });
  ColumnFilters<String> get id => $composableBuilder(
    column: $table.id,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<int> get amountPaise => $composableBuilder(
    column: $table.amountPaise,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<int> get paidAt => $composableBuilder(
    column: $table.paidAt,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<String> get paymentMode => $composableBuilder(
    column: $table.paymentMode,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<String> get status => $composableBuilder(
    column: $table.status,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<String> get receiptUri => $composableBuilder(
    column: $table.receiptUri,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<String> get signatureUri => $composableBuilder(
    column: $table.signatureUri,
    builder: (column) => ColumnFilters(column),
  );

  $$KittyCyclesTableFilterComposer get cycleId {
    final $$KittyCyclesTableFilterComposer composer = $composerBuilder(
      composer: this,
      getCurrentColumn: (t) => t.cycleId,
      referencedTable: $db.kittyCycles,
      getReferencedColumn: (t) => t.id,
      builder:
          (
            joinBuilder, {
            $addJoinBuilderToRootComposer,
            $removeJoinBuilderFromRootComposer,
          }) => $$KittyCyclesTableFilterComposer(
            $db: $db,
            $table: $db.kittyCycles,
            $addJoinBuilderToRootComposer: $addJoinBuilderToRootComposer,
            joinBuilder: joinBuilder,
            $removeJoinBuilderFromRootComposer:
                $removeJoinBuilderFromRootComposer,
          ),
    );
    return composer;
  }

  Expression<bool> payoutAllocationsRefs(
    Expression<bool> Function($$PayoutAllocationsTableFilterComposer f) f,
  ) {
    final $$PayoutAllocationsTableFilterComposer composer = $composerBuilder(
      composer: this,
      getCurrentColumn: (t) => t.id,
      referencedTable: $db.payoutAllocations,
      getReferencedColumn: (t) => t.payoutId,
      builder:
          (
            joinBuilder, {
            $addJoinBuilderToRootComposer,
            $removeJoinBuilderFromRootComposer,
          }) => $$PayoutAllocationsTableFilterComposer(
            $db: $db,
            $table: $db.payoutAllocations,
            $addJoinBuilderToRootComposer: $addJoinBuilderToRootComposer,
            joinBuilder: joinBuilder,
            $removeJoinBuilderFromRootComposer:
                $removeJoinBuilderFromRootComposer,
          ),
    );
    return f(composer);
  }
}

class $$PayoutsTableOrderingComposer
    extends Composer<_$AppDatabase, $PayoutsTable> {
  $$PayoutsTableOrderingComposer({
    required super.$db,
    required super.$table,
    super.joinBuilder,
    super.$addJoinBuilderToRootComposer,
    super.$removeJoinBuilderFromRootComposer,
  });
  ColumnOrderings<String> get id => $composableBuilder(
    column: $table.id,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<int> get amountPaise => $composableBuilder(
    column: $table.amountPaise,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<int> get paidAt => $composableBuilder(
    column: $table.paidAt,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get paymentMode => $composableBuilder(
    column: $table.paymentMode,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get status => $composableBuilder(
    column: $table.status,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get receiptUri => $composableBuilder(
    column: $table.receiptUri,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get signatureUri => $composableBuilder(
    column: $table.signatureUri,
    builder: (column) => ColumnOrderings(column),
  );

  $$KittyCyclesTableOrderingComposer get cycleId {
    final $$KittyCyclesTableOrderingComposer composer = $composerBuilder(
      composer: this,
      getCurrentColumn: (t) => t.cycleId,
      referencedTable: $db.kittyCycles,
      getReferencedColumn: (t) => t.id,
      builder:
          (
            joinBuilder, {
            $addJoinBuilderToRootComposer,
            $removeJoinBuilderFromRootComposer,
          }) => $$KittyCyclesTableOrderingComposer(
            $db: $db,
            $table: $db.kittyCycles,
            $addJoinBuilderToRootComposer: $addJoinBuilderToRootComposer,
            joinBuilder: joinBuilder,
            $removeJoinBuilderFromRootComposer:
                $removeJoinBuilderFromRootComposer,
          ),
    );
    return composer;
  }
}

class $$PayoutsTableAnnotationComposer
    extends Composer<_$AppDatabase, $PayoutsTable> {
  $$PayoutsTableAnnotationComposer({
    required super.$db,
    required super.$table,
    super.joinBuilder,
    super.$addJoinBuilderToRootComposer,
    super.$removeJoinBuilderFromRootComposer,
  });
  GeneratedColumn<String> get id =>
      $composableBuilder(column: $table.id, builder: (column) => column);

  GeneratedColumn<int> get amountPaise => $composableBuilder(
    column: $table.amountPaise,
    builder: (column) => column,
  );

  GeneratedColumn<int> get paidAt =>
      $composableBuilder(column: $table.paidAt, builder: (column) => column);

  GeneratedColumn<String> get paymentMode => $composableBuilder(
    column: $table.paymentMode,
    builder: (column) => column,
  );

  GeneratedColumn<String> get status =>
      $composableBuilder(column: $table.status, builder: (column) => column);

  GeneratedColumn<String> get receiptUri => $composableBuilder(
    column: $table.receiptUri,
    builder: (column) => column,
  );

  GeneratedColumn<String> get signatureUri => $composableBuilder(
    column: $table.signatureUri,
    builder: (column) => column,
  );

  $$KittyCyclesTableAnnotationComposer get cycleId {
    final $$KittyCyclesTableAnnotationComposer composer = $composerBuilder(
      composer: this,
      getCurrentColumn: (t) => t.cycleId,
      referencedTable: $db.kittyCycles,
      getReferencedColumn: (t) => t.id,
      builder:
          (
            joinBuilder, {
            $addJoinBuilderToRootComposer,
            $removeJoinBuilderFromRootComposer,
          }) => $$KittyCyclesTableAnnotationComposer(
            $db: $db,
            $table: $db.kittyCycles,
            $addJoinBuilderToRootComposer: $addJoinBuilderToRootComposer,
            joinBuilder: joinBuilder,
            $removeJoinBuilderFromRootComposer:
                $removeJoinBuilderFromRootComposer,
          ),
    );
    return composer;
  }

  Expression<T> payoutAllocationsRefs<T extends Object>(
    Expression<T> Function($$PayoutAllocationsTableAnnotationComposer a) f,
  ) {
    final $$PayoutAllocationsTableAnnotationComposer composer =
        $composerBuilder(
          composer: this,
          getCurrentColumn: (t) => t.id,
          referencedTable: $db.payoutAllocations,
          getReferencedColumn: (t) => t.payoutId,
          builder:
              (
                joinBuilder, {
                $addJoinBuilderToRootComposer,
                $removeJoinBuilderFromRootComposer,
              }) => $$PayoutAllocationsTableAnnotationComposer(
                $db: $db,
                $table: $db.payoutAllocations,
                $addJoinBuilderToRootComposer: $addJoinBuilderToRootComposer,
                joinBuilder: joinBuilder,
                $removeJoinBuilderFromRootComposer:
                    $removeJoinBuilderFromRootComposer,
              ),
        );
    return f(composer);
  }
}

class $$PayoutsTableTableManager
    extends
        RootTableManager<
          _$AppDatabase,
          $PayoutsTable,
          Payout,
          $$PayoutsTableFilterComposer,
          $$PayoutsTableOrderingComposer,
          $$PayoutsTableAnnotationComposer,
          $$PayoutsTableCreateCompanionBuilder,
          $$PayoutsTableUpdateCompanionBuilder,
          (Payout, $$PayoutsTableReferences),
          Payout,
          PrefetchHooks Function({bool cycleId, bool payoutAllocationsRefs})
        > {
  $$PayoutsTableTableManager(_$AppDatabase db, $PayoutsTable table)
    : super(
        TableManagerState(
          db: db,
          table: table,
          createFilteringComposer: () =>
              $$PayoutsTableFilterComposer($db: db, $table: table),
          createOrderingComposer: () =>
              $$PayoutsTableOrderingComposer($db: db, $table: table),
          createComputedFieldComposer: () =>
              $$PayoutsTableAnnotationComposer($db: db, $table: table),
          updateCompanionCallback:
              ({
                Value<String> id = const Value.absent(),
                Value<String> cycleId = const Value.absent(),
                Value<int> amountPaise = const Value.absent(),
                Value<int> paidAt = const Value.absent(),
                Value<String> paymentMode = const Value.absent(),
                Value<String> status = const Value.absent(),
                Value<String?> receiptUri = const Value.absent(),
                Value<String?> signatureUri = const Value.absent(),
                Value<int> rowid = const Value.absent(),
              }) => PayoutsCompanion(
                id: id,
                cycleId: cycleId,
                amountPaise: amountPaise,
                paidAt: paidAt,
                paymentMode: paymentMode,
                status: status,
                receiptUri: receiptUri,
                signatureUri: signatureUri,
                rowid: rowid,
              ),
          createCompanionCallback:
              ({
                required String id,
                required String cycleId,
                required int amountPaise,
                required int paidAt,
                required String paymentMode,
                Value<String> status = const Value.absent(),
                Value<String?> receiptUri = const Value.absent(),
                Value<String?> signatureUri = const Value.absent(),
                Value<int> rowid = const Value.absent(),
              }) => PayoutsCompanion.insert(
                id: id,
                cycleId: cycleId,
                amountPaise: amountPaise,
                paidAt: paidAt,
                paymentMode: paymentMode,
                status: status,
                receiptUri: receiptUri,
                signatureUri: signatureUri,
                rowid: rowid,
              ),
          withReferenceMapper: (p0) => p0
              .map(
                (e) => (
                  e.readTable<$PayoutsTable, Payout>(table),
                  $$PayoutsTableReferences(db, table, e),
                ),
              )
              .toList(),
          prefetchHooksCallback:
              ({cycleId = false, payoutAllocationsRefs = false}) {
                return PrefetchHooks(
                  db: db,
                  explicitlyWatchedTables: [
                    if (payoutAllocationsRefs) db.payoutAllocations,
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
                        if (cycleId) {
                          state = state.withJoin(
                            currentTable: table,
                            currentColumn: table.cycleId,
                            referencedTable: $$PayoutsTableReferences
                                ._cycleIdTable(db),
                            referencedColumn: $$PayoutsTableReferences
                                ._cycleIdTable(db)
                                .id,
                          ) as T;
                        }

                        return state;
                      },
                  getPrefetchedDataCallback: (items) async {
                    return [
                      if (payoutAllocationsRefs)
                        await $_getPrefetchedDataByColumns<
                          Payout,
                          $PayoutsTable,
                          PayoutAllocation,
                          $PayoutAllocationsTable
                        >(
                          currentTable: table,
                          referencedTable: $$PayoutsTableReferences
                              ._payoutAllocationsRefsTable(db),
                          managerFromTypedResult: (p0) =>
                              $$PayoutsTableReferences(
                                db,
                                table,
                                p0,
                              ).payoutAllocationsRefs,
                          currentColumn: 'id',
                          referencedColumn: 'payout_id',
                          typedResults: items,
                        ),
                    ];
                  },
                );
              },
        ),
      );
}

typedef $$PayoutsTableProcessedTableManager =
    ProcessedTableManager<
      _$AppDatabase,
      $PayoutsTable,
      Payout,
      $$PayoutsTableFilterComposer,
      $$PayoutsTableOrderingComposer,
      $$PayoutsTableAnnotationComposer,
      $$PayoutsTableCreateCompanionBuilder,
      $$PayoutsTableUpdateCompanionBuilder,
      (Payout, $$PayoutsTableReferences),
      Payout,
      PrefetchHooks Function({bool cycleId, bool payoutAllocationsRefs})
    >;
typedef $$PayoutAllocationsTableCreateCompanionBuilder =
    PayoutAllocationsCompanion Function({
      required String id,
      required String payoutId,
      required String slotHolderId,
      required int amountPaise,
      Value<int> rowid,
    });
typedef $$PayoutAllocationsTableUpdateCompanionBuilder =
    PayoutAllocationsCompanion Function({
      Value<String> id,
      Value<String> payoutId,
      Value<String> slotHolderId,
      Value<int> amountPaise,
      Value<int> rowid,
    });

final class $$PayoutAllocationsTableReferences
    extends
        BaseReferences<
          _$AppDatabase,
          $PayoutAllocationsTable,
          PayoutAllocation
        > {
  $$PayoutAllocationsTableReferences(
    super.$_db,
    super.$_table,
    super.$_typedResult,
  );

  static $PayoutsTable _payoutIdTable(_$AppDatabase db) =>
      db.payouts.createAlias('payout_allocations__payout_id__payouts__id');

  $$PayoutsTableProcessedTableManager get payoutId {
    final $_column = $_itemColumn<String>('payout_id')!;

    final manager = $$PayoutsTableTableManager(
      $_db,
      $_db.payouts,
    ).filter((f) => f.id.sqlEquals($_column));
    final item = $_typedResult.readTableOrNull(_payoutIdTable($_db));
    if (item == null) return manager;
    return ProcessedTableManager(
      manager.$state.copyWith(prefetchedData: [item]),
    );
  }

  static $SlotHoldersTable _slotHolderIdTable(_$AppDatabase db) => db
      .slotHolders
      .createAlias('payout_allocations__slot_holder_id__slot_holders__id');

  $$SlotHoldersTableProcessedTableManager get slotHolderId {
    final $_column = $_itemColumn<String>('slot_holder_id')!;

    final manager = $$SlotHoldersTableTableManager(
      $_db,
      $_db.slotHolders,
    ).filter((f) => f.id.sqlEquals($_column));
    final item = $_typedResult.readTableOrNull(_slotHolderIdTable($_db));
    if (item == null) return manager;
    return ProcessedTableManager(
      manager.$state.copyWith(prefetchedData: [item]),
    );
  }
}

class $$PayoutAllocationsTableFilterComposer
    extends Composer<_$AppDatabase, $PayoutAllocationsTable> {
  $$PayoutAllocationsTableFilterComposer({
    required super.$db,
    required super.$table,
    super.joinBuilder,
    super.$addJoinBuilderToRootComposer,
    super.$removeJoinBuilderFromRootComposer,
  });
  ColumnFilters<String> get id => $composableBuilder(
    column: $table.id,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<int> get amountPaise => $composableBuilder(
    column: $table.amountPaise,
    builder: (column) => ColumnFilters(column),
  );

  $$PayoutsTableFilterComposer get payoutId {
    final $$PayoutsTableFilterComposer composer = $composerBuilder(
      composer: this,
      getCurrentColumn: (t) => t.payoutId,
      referencedTable: $db.payouts,
      getReferencedColumn: (t) => t.id,
      builder:
          (
            joinBuilder, {
            $addJoinBuilderToRootComposer,
            $removeJoinBuilderFromRootComposer,
          }) => $$PayoutsTableFilterComposer(
            $db: $db,
            $table: $db.payouts,
            $addJoinBuilderToRootComposer: $addJoinBuilderToRootComposer,
            joinBuilder: joinBuilder,
            $removeJoinBuilderFromRootComposer:
                $removeJoinBuilderFromRootComposer,
          ),
    );
    return composer;
  }

  $$SlotHoldersTableFilterComposer get slotHolderId {
    final $$SlotHoldersTableFilterComposer composer = $composerBuilder(
      composer: this,
      getCurrentColumn: (t) => t.slotHolderId,
      referencedTable: $db.slotHolders,
      getReferencedColumn: (t) => t.id,
      builder:
          (
            joinBuilder, {
            $addJoinBuilderToRootComposer,
            $removeJoinBuilderFromRootComposer,
          }) => $$SlotHoldersTableFilterComposer(
            $db: $db,
            $table: $db.slotHolders,
            $addJoinBuilderToRootComposer: $addJoinBuilderToRootComposer,
            joinBuilder: joinBuilder,
            $removeJoinBuilderFromRootComposer:
                $removeJoinBuilderFromRootComposer,
          ),
    );
    return composer;
  }
}

class $$PayoutAllocationsTableOrderingComposer
    extends Composer<_$AppDatabase, $PayoutAllocationsTable> {
  $$PayoutAllocationsTableOrderingComposer({
    required super.$db,
    required super.$table,
    super.joinBuilder,
    super.$addJoinBuilderToRootComposer,
    super.$removeJoinBuilderFromRootComposer,
  });
  ColumnOrderings<String> get id => $composableBuilder(
    column: $table.id,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<int> get amountPaise => $composableBuilder(
    column: $table.amountPaise,
    builder: (column) => ColumnOrderings(column),
  );

  $$PayoutsTableOrderingComposer get payoutId {
    final $$PayoutsTableOrderingComposer composer = $composerBuilder(
      composer: this,
      getCurrentColumn: (t) => t.payoutId,
      referencedTable: $db.payouts,
      getReferencedColumn: (t) => t.id,
      builder:
          (
            joinBuilder, {
            $addJoinBuilderToRootComposer,
            $removeJoinBuilderFromRootComposer,
          }) => $$PayoutsTableOrderingComposer(
            $db: $db,
            $table: $db.payouts,
            $addJoinBuilderToRootComposer: $addJoinBuilderToRootComposer,
            joinBuilder: joinBuilder,
            $removeJoinBuilderFromRootComposer:
                $removeJoinBuilderFromRootComposer,
          ),
    );
    return composer;
  }

  $$SlotHoldersTableOrderingComposer get slotHolderId {
    final $$SlotHoldersTableOrderingComposer composer = $composerBuilder(
      composer: this,
      getCurrentColumn: (t) => t.slotHolderId,
      referencedTable: $db.slotHolders,
      getReferencedColumn: (t) => t.id,
      builder:
          (
            joinBuilder, {
            $addJoinBuilderToRootComposer,
            $removeJoinBuilderFromRootComposer,
          }) => $$SlotHoldersTableOrderingComposer(
            $db: $db,
            $table: $db.slotHolders,
            $addJoinBuilderToRootComposer: $addJoinBuilderToRootComposer,
            joinBuilder: joinBuilder,
            $removeJoinBuilderFromRootComposer:
                $removeJoinBuilderFromRootComposer,
          ),
    );
    return composer;
  }
}

class $$PayoutAllocationsTableAnnotationComposer
    extends Composer<_$AppDatabase, $PayoutAllocationsTable> {
  $$PayoutAllocationsTableAnnotationComposer({
    required super.$db,
    required super.$table,
    super.joinBuilder,
    super.$addJoinBuilderToRootComposer,
    super.$removeJoinBuilderFromRootComposer,
  });
  GeneratedColumn<String> get id =>
      $composableBuilder(column: $table.id, builder: (column) => column);

  GeneratedColumn<int> get amountPaise => $composableBuilder(
    column: $table.amountPaise,
    builder: (column) => column,
  );

  $$PayoutsTableAnnotationComposer get payoutId {
    final $$PayoutsTableAnnotationComposer composer = $composerBuilder(
      composer: this,
      getCurrentColumn: (t) => t.payoutId,
      referencedTable: $db.payouts,
      getReferencedColumn: (t) => t.id,
      builder:
          (
            joinBuilder, {
            $addJoinBuilderToRootComposer,
            $removeJoinBuilderFromRootComposer,
          }) => $$PayoutsTableAnnotationComposer(
            $db: $db,
            $table: $db.payouts,
            $addJoinBuilderToRootComposer: $addJoinBuilderToRootComposer,
            joinBuilder: joinBuilder,
            $removeJoinBuilderFromRootComposer:
                $removeJoinBuilderFromRootComposer,
          ),
    );
    return composer;
  }

  $$SlotHoldersTableAnnotationComposer get slotHolderId {
    final $$SlotHoldersTableAnnotationComposer composer = $composerBuilder(
      composer: this,
      getCurrentColumn: (t) => t.slotHolderId,
      referencedTable: $db.slotHolders,
      getReferencedColumn: (t) => t.id,
      builder:
          (
            joinBuilder, {
            $addJoinBuilderToRootComposer,
            $removeJoinBuilderFromRootComposer,
          }) => $$SlotHoldersTableAnnotationComposer(
            $db: $db,
            $table: $db.slotHolders,
            $addJoinBuilderToRootComposer: $addJoinBuilderToRootComposer,
            joinBuilder: joinBuilder,
            $removeJoinBuilderFromRootComposer:
                $removeJoinBuilderFromRootComposer,
          ),
    );
    return composer;
  }
}

class $$PayoutAllocationsTableTableManager
    extends
        RootTableManager<
          _$AppDatabase,
          $PayoutAllocationsTable,
          PayoutAllocation,
          $$PayoutAllocationsTableFilterComposer,
          $$PayoutAllocationsTableOrderingComposer,
          $$PayoutAllocationsTableAnnotationComposer,
          $$PayoutAllocationsTableCreateCompanionBuilder,
          $$PayoutAllocationsTableUpdateCompanionBuilder,
          (PayoutAllocation, $$PayoutAllocationsTableReferences),
          PayoutAllocation,
          PrefetchHooks Function({bool payoutId, bool slotHolderId})
        > {
  $$PayoutAllocationsTableTableManager(
    _$AppDatabase db,
    $PayoutAllocationsTable table,
  ) : super(
        TableManagerState(
          db: db,
          table: table,
          createFilteringComposer: () =>
              $$PayoutAllocationsTableFilterComposer($db: db, $table: table),
          createOrderingComposer: () =>
              $$PayoutAllocationsTableOrderingComposer($db: db, $table: table),
          createComputedFieldComposer: () =>
              $$PayoutAllocationsTableAnnotationComposer(
                $db: db,
                $table: table,
              ),
          updateCompanionCallback:
              ({
                Value<String> id = const Value.absent(),
                Value<String> payoutId = const Value.absent(),
                Value<String> slotHolderId = const Value.absent(),
                Value<int> amountPaise = const Value.absent(),
                Value<int> rowid = const Value.absent(),
              }) => PayoutAllocationsCompanion(
                id: id,
                payoutId: payoutId,
                slotHolderId: slotHolderId,
                amountPaise: amountPaise,
                rowid: rowid,
              ),
          createCompanionCallback:
              ({
                required String id,
                required String payoutId,
                required String slotHolderId,
                required int amountPaise,
                Value<int> rowid = const Value.absent(),
              }) => PayoutAllocationsCompanion.insert(
                id: id,
                payoutId: payoutId,
                slotHolderId: slotHolderId,
                amountPaise: amountPaise,
                rowid: rowid,
              ),
          withReferenceMapper: (p0) => p0
              .map(
                (e) => (
                  e.readTable<$PayoutAllocationsTable, PayoutAllocation>(table),
                  $$PayoutAllocationsTableReferences(db, table, e),
                ),
              )
              .toList(),
          prefetchHooksCallback: ({payoutId = false, slotHolderId = false}) {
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
                    if (payoutId) {
                      state = state.withJoin(
                        currentTable: table,
                        currentColumn: table.payoutId,
                        referencedTable: $$PayoutAllocationsTableReferences
                            ._payoutIdTable(db),
                        referencedColumn: $$PayoutAllocationsTableReferences
                            ._payoutIdTable(db)
                            .id,
                      ) as T;
                    }
                    if (slotHolderId) {
                      state = state.withJoin(
                        currentTable: table,
                        currentColumn: table.slotHolderId,
                        referencedTable: $$PayoutAllocationsTableReferences
                            ._slotHolderIdTable(db),
                        referencedColumn: $$PayoutAllocationsTableReferences
                            ._slotHolderIdTable(db)
                            .id,
                      ) as T;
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

typedef $$PayoutAllocationsTableProcessedTableManager =
    ProcessedTableManager<
      _$AppDatabase,
      $PayoutAllocationsTable,
      PayoutAllocation,
      $$PayoutAllocationsTableFilterComposer,
      $$PayoutAllocationsTableOrderingComposer,
      $$PayoutAllocationsTableAnnotationComposer,
      $$PayoutAllocationsTableCreateCompanionBuilder,
      $$PayoutAllocationsTableUpdateCompanionBuilder,
      (PayoutAllocation, $$PayoutAllocationsTableReferences),
      PayoutAllocation,
      PrefetchHooks Function({bool payoutId, bool slotHolderId})
    >;
typedef $$RetailValuationsTableCreateCompanionBuilder =
    RetailValuationsCompanion Function({
      required String id,
      required String cycleId,
      required String slotId,
      Value<int?> goldRatePaisePerGram,
      Value<int?> lockedWeightMilliGrams,
      Value<int?> cashValuePaise,
      Value<int> rowid,
    });
typedef $$RetailValuationsTableUpdateCompanionBuilder =
    RetailValuationsCompanion Function({
      Value<String> id,
      Value<String> cycleId,
      Value<String> slotId,
      Value<int?> goldRatePaisePerGram,
      Value<int?> lockedWeightMilliGrams,
      Value<int?> cashValuePaise,
      Value<int> rowid,
    });

final class $$RetailValuationsTableReferences
    extends
        BaseReferences<_$AppDatabase, $RetailValuationsTable, RetailValuation> {
  $$RetailValuationsTableReferences(
    super.$_db,
    super.$_table,
    super.$_typedResult,
  );

  static $KittyCyclesTable _cycleIdTable(_$AppDatabase db) => db.kittyCycles
      .createAlias('retail_valuations__cycle_id__kitty_cycles__id');

  $$KittyCyclesTableProcessedTableManager get cycleId {
    final $_column = $_itemColumn<String>('cycle_id')!;

    final manager = $$KittyCyclesTableTableManager(
      $_db,
      $_db.kittyCycles,
    ).filter((f) => f.id.sqlEquals($_column));
    final item = $_typedResult.readTableOrNull(_cycleIdTable($_db));
    if (item == null) return manager;
    return ProcessedTableManager(
      manager.$state.copyWith(prefetchedData: [item]),
    );
  }

  static $KittySlotsTable _slotIdTable(_$AppDatabase db) =>
      db.kittySlots.createAlias('retail_valuations__slot_id__kitty_slots__id');

  $$KittySlotsTableProcessedTableManager get slotId {
    final $_column = $_itemColumn<String>('slot_id')!;

    final manager = $$KittySlotsTableTableManager(
      $_db,
      $_db.kittySlots,
    ).filter((f) => f.id.sqlEquals($_column));
    final item = $_typedResult.readTableOrNull(_slotIdTable($_db));
    if (item == null) return manager;
    return ProcessedTableManager(
      manager.$state.copyWith(prefetchedData: [item]),
    );
  }
}

class $$RetailValuationsTableFilterComposer
    extends Composer<_$AppDatabase, $RetailValuationsTable> {
  $$RetailValuationsTableFilterComposer({
    required super.$db,
    required super.$table,
    super.joinBuilder,
    super.$addJoinBuilderToRootComposer,
    super.$removeJoinBuilderFromRootComposer,
  });
  ColumnFilters<String> get id => $composableBuilder(
    column: $table.id,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<int> get goldRatePaisePerGram => $composableBuilder(
    column: $table.goldRatePaisePerGram,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<int> get lockedWeightMilliGrams => $composableBuilder(
    column: $table.lockedWeightMilliGrams,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<int> get cashValuePaise => $composableBuilder(
    column: $table.cashValuePaise,
    builder: (column) => ColumnFilters(column),
  );

  $$KittyCyclesTableFilterComposer get cycleId {
    final $$KittyCyclesTableFilterComposer composer = $composerBuilder(
      composer: this,
      getCurrentColumn: (t) => t.cycleId,
      referencedTable: $db.kittyCycles,
      getReferencedColumn: (t) => t.id,
      builder:
          (
            joinBuilder, {
            $addJoinBuilderToRootComposer,
            $removeJoinBuilderFromRootComposer,
          }) => $$KittyCyclesTableFilterComposer(
            $db: $db,
            $table: $db.kittyCycles,
            $addJoinBuilderToRootComposer: $addJoinBuilderToRootComposer,
            joinBuilder: joinBuilder,
            $removeJoinBuilderFromRootComposer:
                $removeJoinBuilderFromRootComposer,
          ),
    );
    return composer;
  }

  $$KittySlotsTableFilterComposer get slotId {
    final $$KittySlotsTableFilterComposer composer = $composerBuilder(
      composer: this,
      getCurrentColumn: (t) => t.slotId,
      referencedTable: $db.kittySlots,
      getReferencedColumn: (t) => t.id,
      builder:
          (
            joinBuilder, {
            $addJoinBuilderToRootComposer,
            $removeJoinBuilderFromRootComposer,
          }) => $$KittySlotsTableFilterComposer(
            $db: $db,
            $table: $db.kittySlots,
            $addJoinBuilderToRootComposer: $addJoinBuilderToRootComposer,
            joinBuilder: joinBuilder,
            $removeJoinBuilderFromRootComposer:
                $removeJoinBuilderFromRootComposer,
          ),
    );
    return composer;
  }
}

class $$RetailValuationsTableOrderingComposer
    extends Composer<_$AppDatabase, $RetailValuationsTable> {
  $$RetailValuationsTableOrderingComposer({
    required super.$db,
    required super.$table,
    super.joinBuilder,
    super.$addJoinBuilderToRootComposer,
    super.$removeJoinBuilderFromRootComposer,
  });
  ColumnOrderings<String> get id => $composableBuilder(
    column: $table.id,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<int> get goldRatePaisePerGram => $composableBuilder(
    column: $table.goldRatePaisePerGram,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<int> get lockedWeightMilliGrams => $composableBuilder(
    column: $table.lockedWeightMilliGrams,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<int> get cashValuePaise => $composableBuilder(
    column: $table.cashValuePaise,
    builder: (column) => ColumnOrderings(column),
  );

  $$KittyCyclesTableOrderingComposer get cycleId {
    final $$KittyCyclesTableOrderingComposer composer = $composerBuilder(
      composer: this,
      getCurrentColumn: (t) => t.cycleId,
      referencedTable: $db.kittyCycles,
      getReferencedColumn: (t) => t.id,
      builder:
          (
            joinBuilder, {
            $addJoinBuilderToRootComposer,
            $removeJoinBuilderFromRootComposer,
          }) => $$KittyCyclesTableOrderingComposer(
            $db: $db,
            $table: $db.kittyCycles,
            $addJoinBuilderToRootComposer: $addJoinBuilderToRootComposer,
            joinBuilder: joinBuilder,
            $removeJoinBuilderFromRootComposer:
                $removeJoinBuilderFromRootComposer,
          ),
    );
    return composer;
  }

  $$KittySlotsTableOrderingComposer get slotId {
    final $$KittySlotsTableOrderingComposer composer = $composerBuilder(
      composer: this,
      getCurrentColumn: (t) => t.slotId,
      referencedTable: $db.kittySlots,
      getReferencedColumn: (t) => t.id,
      builder:
          (
            joinBuilder, {
            $addJoinBuilderToRootComposer,
            $removeJoinBuilderFromRootComposer,
          }) => $$KittySlotsTableOrderingComposer(
            $db: $db,
            $table: $db.kittySlots,
            $addJoinBuilderToRootComposer: $addJoinBuilderToRootComposer,
            joinBuilder: joinBuilder,
            $removeJoinBuilderFromRootComposer:
                $removeJoinBuilderFromRootComposer,
          ),
    );
    return composer;
  }
}

class $$RetailValuationsTableAnnotationComposer
    extends Composer<_$AppDatabase, $RetailValuationsTable> {
  $$RetailValuationsTableAnnotationComposer({
    required super.$db,
    required super.$table,
    super.joinBuilder,
    super.$addJoinBuilderToRootComposer,
    super.$removeJoinBuilderFromRootComposer,
  });
  GeneratedColumn<String> get id =>
      $composableBuilder(column: $table.id, builder: (column) => column);

  GeneratedColumn<int> get goldRatePaisePerGram => $composableBuilder(
    column: $table.goldRatePaisePerGram,
    builder: (column) => column,
  );

  GeneratedColumn<int> get lockedWeightMilliGrams => $composableBuilder(
    column: $table.lockedWeightMilliGrams,
    builder: (column) => column,
  );

  GeneratedColumn<int> get cashValuePaise => $composableBuilder(
    column: $table.cashValuePaise,
    builder: (column) => column,
  );

  $$KittyCyclesTableAnnotationComposer get cycleId {
    final $$KittyCyclesTableAnnotationComposer composer = $composerBuilder(
      composer: this,
      getCurrentColumn: (t) => t.cycleId,
      referencedTable: $db.kittyCycles,
      getReferencedColumn: (t) => t.id,
      builder:
          (
            joinBuilder, {
            $addJoinBuilderToRootComposer,
            $removeJoinBuilderFromRootComposer,
          }) => $$KittyCyclesTableAnnotationComposer(
            $db: $db,
            $table: $db.kittyCycles,
            $addJoinBuilderToRootComposer: $addJoinBuilderToRootComposer,
            joinBuilder: joinBuilder,
            $removeJoinBuilderFromRootComposer:
                $removeJoinBuilderFromRootComposer,
          ),
    );
    return composer;
  }

  $$KittySlotsTableAnnotationComposer get slotId {
    final $$KittySlotsTableAnnotationComposer composer = $composerBuilder(
      composer: this,
      getCurrentColumn: (t) => t.slotId,
      referencedTable: $db.kittySlots,
      getReferencedColumn: (t) => t.id,
      builder:
          (
            joinBuilder, {
            $addJoinBuilderToRootComposer,
            $removeJoinBuilderFromRootComposer,
          }) => $$KittySlotsTableAnnotationComposer(
            $db: $db,
            $table: $db.kittySlots,
            $addJoinBuilderToRootComposer: $addJoinBuilderToRootComposer,
            joinBuilder: joinBuilder,
            $removeJoinBuilderFromRootComposer:
                $removeJoinBuilderFromRootComposer,
          ),
    );
    return composer;
  }
}

class $$RetailValuationsTableTableManager
    extends
        RootTableManager<
          _$AppDatabase,
          $RetailValuationsTable,
          RetailValuation,
          $$RetailValuationsTableFilterComposer,
          $$RetailValuationsTableOrderingComposer,
          $$RetailValuationsTableAnnotationComposer,
          $$RetailValuationsTableCreateCompanionBuilder,
          $$RetailValuationsTableUpdateCompanionBuilder,
          (RetailValuation, $$RetailValuationsTableReferences),
          RetailValuation,
          PrefetchHooks Function({bool cycleId, bool slotId})
        > {
  $$RetailValuationsTableTableManager(
    _$AppDatabase db,
    $RetailValuationsTable table,
  ) : super(
        TableManagerState(
          db: db,
          table: table,
          createFilteringComposer: () =>
              $$RetailValuationsTableFilterComposer($db: db, $table: table),
          createOrderingComposer: () =>
              $$RetailValuationsTableOrderingComposer($db: db, $table: table),
          createComputedFieldComposer: () =>
              $$RetailValuationsTableAnnotationComposer($db: db, $table: table),
          updateCompanionCallback:
              ({
                Value<String> id = const Value.absent(),
                Value<String> cycleId = const Value.absent(),
                Value<String> slotId = const Value.absent(),
                Value<int?> goldRatePaisePerGram = const Value.absent(),
                Value<int?> lockedWeightMilliGrams = const Value.absent(),
                Value<int?> cashValuePaise = const Value.absent(),
                Value<int> rowid = const Value.absent(),
              }) => RetailValuationsCompanion(
                id: id,
                cycleId: cycleId,
                slotId: slotId,
                goldRatePaisePerGram: goldRatePaisePerGram,
                lockedWeightMilliGrams: lockedWeightMilliGrams,
                cashValuePaise: cashValuePaise,
                rowid: rowid,
              ),
          createCompanionCallback:
              ({
                required String id,
                required String cycleId,
                required String slotId,
                Value<int?> goldRatePaisePerGram = const Value.absent(),
                Value<int?> lockedWeightMilliGrams = const Value.absent(),
                Value<int?> cashValuePaise = const Value.absent(),
                Value<int> rowid = const Value.absent(),
              }) => RetailValuationsCompanion.insert(
                id: id,
                cycleId: cycleId,
                slotId: slotId,
                goldRatePaisePerGram: goldRatePaisePerGram,
                lockedWeightMilliGrams: lockedWeightMilliGrams,
                cashValuePaise: cashValuePaise,
                rowid: rowid,
              ),
          withReferenceMapper: (p0) => p0
              .map(
                (e) => (
                  e.readTable<$RetailValuationsTable, RetailValuation>(table),
                  $$RetailValuationsTableReferences(db, table, e),
                ),
              )
              .toList(),
          prefetchHooksCallback: ({cycleId = false, slotId = false}) {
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
                    if (cycleId) {
                      state = state.withJoin(
                        currentTable: table,
                        currentColumn: table.cycleId,
                        referencedTable: $$RetailValuationsTableReferences
                            ._cycleIdTable(db),
                        referencedColumn: $$RetailValuationsTableReferences
                            ._cycleIdTable(db)
                            .id,
                      ) as T;
                    }
                    if (slotId) {
                      state = state.withJoin(
                        currentTable: table,
                        currentColumn: table.slotId,
                        referencedTable: $$RetailValuationsTableReferences
                            ._slotIdTable(db),
                        referencedColumn: $$RetailValuationsTableReferences
                            ._slotIdTable(db)
                            .id,
                      ) as T;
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

typedef $$RetailValuationsTableProcessedTableManager =
    ProcessedTableManager<
      _$AppDatabase,
      $RetailValuationsTable,
      RetailValuation,
      $$RetailValuationsTableFilterComposer,
      $$RetailValuationsTableOrderingComposer,
      $$RetailValuationsTableAnnotationComposer,
      $$RetailValuationsTableCreateCompanionBuilder,
      $$RetailValuationsTableUpdateCompanionBuilder,
      (RetailValuation, $$RetailValuationsTableReferences),
      RetailValuation,
      PrefetchHooks Function({bool cycleId, bool slotId})
    >;
typedef $$DividendEntriesTableCreateCompanionBuilder =
    DividendEntriesCompanion Function({
      required String id,
      required String cycleId,
      required String recipientType,
      required String recipientId,
      required int amountPaise,
      required String disposition,
      Value<String?> dueId,
      Value<int> rowid,
    });
typedef $$DividendEntriesTableUpdateCompanionBuilder =
    DividendEntriesCompanion Function({
      Value<String> id,
      Value<String> cycleId,
      Value<String> recipientType,
      Value<String> recipientId,
      Value<int> amountPaise,
      Value<String> disposition,
      Value<String?> dueId,
      Value<int> rowid,
    });

final class $$DividendEntriesTableReferences
    extends
        BaseReferences<_$AppDatabase, $DividendEntriesTable, DividendEntry> {
  $$DividendEntriesTableReferences(
    super.$_db,
    super.$_table,
    super.$_typedResult,
  );

  static $KittyCyclesTable _cycleIdTable(_$AppDatabase db) => db.kittyCycles
      .createAlias('dividend_entries__cycle_id__kitty_cycles__id');

  $$KittyCyclesTableProcessedTableManager get cycleId {
    final $_column = $_itemColumn<String>('cycle_id')!;

    final manager = $$KittyCyclesTableTableManager(
      $_db,
      $_db.kittyCycles,
    ).filter((f) => f.id.sqlEquals($_column));
    final item = $_typedResult.readTableOrNull(_cycleIdTable($_db));
    if (item == null) return manager;
    return ProcessedTableManager(
      manager.$state.copyWith(prefetchedData: [item]),
    );
  }

  static $InstallmentDuesTable _dueIdTable(_$AppDatabase db) => db
      .installmentDues
      .createAlias('dividend_entries__due_id__installment_dues__id');

  $$InstallmentDuesTableProcessedTableManager? get dueId {
    final $_column = $_itemColumn<String>('due_id');
    if ($_column == null) return null;
    final manager = $$InstallmentDuesTableTableManager(
      $_db,
      $_db.installmentDues,
    ).filter((f) => f.id.sqlEquals($_column));
    final item = $_typedResult.readTableOrNull(_dueIdTable($_db));
    if (item == null) return manager;
    return ProcessedTableManager(
      manager.$state.copyWith(prefetchedData: [item]),
    );
  }
}

class $$DividendEntriesTableFilterComposer
    extends Composer<_$AppDatabase, $DividendEntriesTable> {
  $$DividendEntriesTableFilterComposer({
    required super.$db,
    required super.$table,
    super.joinBuilder,
    super.$addJoinBuilderToRootComposer,
    super.$removeJoinBuilderFromRootComposer,
  });
  ColumnFilters<String> get id => $composableBuilder(
    column: $table.id,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<String> get recipientType => $composableBuilder(
    column: $table.recipientType,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<String> get recipientId => $composableBuilder(
    column: $table.recipientId,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<int> get amountPaise => $composableBuilder(
    column: $table.amountPaise,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<String> get disposition => $composableBuilder(
    column: $table.disposition,
    builder: (column) => ColumnFilters(column),
  );

  $$KittyCyclesTableFilterComposer get cycleId {
    final $$KittyCyclesTableFilterComposer composer = $composerBuilder(
      composer: this,
      getCurrentColumn: (t) => t.cycleId,
      referencedTable: $db.kittyCycles,
      getReferencedColumn: (t) => t.id,
      builder:
          (
            joinBuilder, {
            $addJoinBuilderToRootComposer,
            $removeJoinBuilderFromRootComposer,
          }) => $$KittyCyclesTableFilterComposer(
            $db: $db,
            $table: $db.kittyCycles,
            $addJoinBuilderToRootComposer: $addJoinBuilderToRootComposer,
            joinBuilder: joinBuilder,
            $removeJoinBuilderFromRootComposer:
                $removeJoinBuilderFromRootComposer,
          ),
    );
    return composer;
  }

  $$InstallmentDuesTableFilterComposer get dueId {
    final $$InstallmentDuesTableFilterComposer composer = $composerBuilder(
      composer: this,
      getCurrentColumn: (t) => t.dueId,
      referencedTable: $db.installmentDues,
      getReferencedColumn: (t) => t.id,
      builder:
          (
            joinBuilder, {
            $addJoinBuilderToRootComposer,
            $removeJoinBuilderFromRootComposer,
          }) => $$InstallmentDuesTableFilterComposer(
            $db: $db,
            $table: $db.installmentDues,
            $addJoinBuilderToRootComposer: $addJoinBuilderToRootComposer,
            joinBuilder: joinBuilder,
            $removeJoinBuilderFromRootComposer:
                $removeJoinBuilderFromRootComposer,
          ),
    );
    return composer;
  }
}

class $$DividendEntriesTableOrderingComposer
    extends Composer<_$AppDatabase, $DividendEntriesTable> {
  $$DividendEntriesTableOrderingComposer({
    required super.$db,
    required super.$table,
    super.joinBuilder,
    super.$addJoinBuilderToRootComposer,
    super.$removeJoinBuilderFromRootComposer,
  });
  ColumnOrderings<String> get id => $composableBuilder(
    column: $table.id,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get recipientType => $composableBuilder(
    column: $table.recipientType,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get recipientId => $composableBuilder(
    column: $table.recipientId,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<int> get amountPaise => $composableBuilder(
    column: $table.amountPaise,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get disposition => $composableBuilder(
    column: $table.disposition,
    builder: (column) => ColumnOrderings(column),
  );

  $$KittyCyclesTableOrderingComposer get cycleId {
    final $$KittyCyclesTableOrderingComposer composer = $composerBuilder(
      composer: this,
      getCurrentColumn: (t) => t.cycleId,
      referencedTable: $db.kittyCycles,
      getReferencedColumn: (t) => t.id,
      builder:
          (
            joinBuilder, {
            $addJoinBuilderToRootComposer,
            $removeJoinBuilderFromRootComposer,
          }) => $$KittyCyclesTableOrderingComposer(
            $db: $db,
            $table: $db.kittyCycles,
            $addJoinBuilderToRootComposer: $addJoinBuilderToRootComposer,
            joinBuilder: joinBuilder,
            $removeJoinBuilderFromRootComposer:
                $removeJoinBuilderFromRootComposer,
          ),
    );
    return composer;
  }

  $$InstallmentDuesTableOrderingComposer get dueId {
    final $$InstallmentDuesTableOrderingComposer composer = $composerBuilder(
      composer: this,
      getCurrentColumn: (t) => t.dueId,
      referencedTable: $db.installmentDues,
      getReferencedColumn: (t) => t.id,
      builder:
          (
            joinBuilder, {
            $addJoinBuilderToRootComposer,
            $removeJoinBuilderFromRootComposer,
          }) => $$InstallmentDuesTableOrderingComposer(
            $db: $db,
            $table: $db.installmentDues,
            $addJoinBuilderToRootComposer: $addJoinBuilderToRootComposer,
            joinBuilder: joinBuilder,
            $removeJoinBuilderFromRootComposer:
                $removeJoinBuilderFromRootComposer,
          ),
    );
    return composer;
  }
}

class $$DividendEntriesTableAnnotationComposer
    extends Composer<_$AppDatabase, $DividendEntriesTable> {
  $$DividendEntriesTableAnnotationComposer({
    required super.$db,
    required super.$table,
    super.joinBuilder,
    super.$addJoinBuilderToRootComposer,
    super.$removeJoinBuilderFromRootComposer,
  });
  GeneratedColumn<String> get id =>
      $composableBuilder(column: $table.id, builder: (column) => column);

  GeneratedColumn<String> get recipientType => $composableBuilder(
    column: $table.recipientType,
    builder: (column) => column,
  );

  GeneratedColumn<String> get recipientId => $composableBuilder(
    column: $table.recipientId,
    builder: (column) => column,
  );

  GeneratedColumn<int> get amountPaise => $composableBuilder(
    column: $table.amountPaise,
    builder: (column) => column,
  );

  GeneratedColumn<String> get disposition => $composableBuilder(
    column: $table.disposition,
    builder: (column) => column,
  );

  $$KittyCyclesTableAnnotationComposer get cycleId {
    final $$KittyCyclesTableAnnotationComposer composer = $composerBuilder(
      composer: this,
      getCurrentColumn: (t) => t.cycleId,
      referencedTable: $db.kittyCycles,
      getReferencedColumn: (t) => t.id,
      builder:
          (
            joinBuilder, {
            $addJoinBuilderToRootComposer,
            $removeJoinBuilderFromRootComposer,
          }) => $$KittyCyclesTableAnnotationComposer(
            $db: $db,
            $table: $db.kittyCycles,
            $addJoinBuilderToRootComposer: $addJoinBuilderToRootComposer,
            joinBuilder: joinBuilder,
            $removeJoinBuilderFromRootComposer:
                $removeJoinBuilderFromRootComposer,
          ),
    );
    return composer;
  }

  $$InstallmentDuesTableAnnotationComposer get dueId {
    final $$InstallmentDuesTableAnnotationComposer composer = $composerBuilder(
      composer: this,
      getCurrentColumn: (t) => t.dueId,
      referencedTable: $db.installmentDues,
      getReferencedColumn: (t) => t.id,
      builder:
          (
            joinBuilder, {
            $addJoinBuilderToRootComposer,
            $removeJoinBuilderFromRootComposer,
          }) => $$InstallmentDuesTableAnnotationComposer(
            $db: $db,
            $table: $db.installmentDues,
            $addJoinBuilderToRootComposer: $addJoinBuilderToRootComposer,
            joinBuilder: joinBuilder,
            $removeJoinBuilderFromRootComposer:
                $removeJoinBuilderFromRootComposer,
          ),
    );
    return composer;
  }
}

class $$DividendEntriesTableTableManager
    extends
        RootTableManager<
          _$AppDatabase,
          $DividendEntriesTable,
          DividendEntry,
          $$DividendEntriesTableFilterComposer,
          $$DividendEntriesTableOrderingComposer,
          $$DividendEntriesTableAnnotationComposer,
          $$DividendEntriesTableCreateCompanionBuilder,
          $$DividendEntriesTableUpdateCompanionBuilder,
          (DividendEntry, $$DividendEntriesTableReferences),
          DividendEntry,
          PrefetchHooks Function({bool cycleId, bool dueId})
        > {
  $$DividendEntriesTableTableManager(
    _$AppDatabase db,
    $DividendEntriesTable table,
  ) : super(
        TableManagerState(
          db: db,
          table: table,
          createFilteringComposer: () =>
              $$DividendEntriesTableFilterComposer($db: db, $table: table),
          createOrderingComposer: () =>
              $$DividendEntriesTableOrderingComposer($db: db, $table: table),
          createComputedFieldComposer: () =>
              $$DividendEntriesTableAnnotationComposer($db: db, $table: table),
          updateCompanionCallback:
              ({
                Value<String> id = const Value.absent(),
                Value<String> cycleId = const Value.absent(),
                Value<String> recipientType = const Value.absent(),
                Value<String> recipientId = const Value.absent(),
                Value<int> amountPaise = const Value.absent(),
                Value<String> disposition = const Value.absent(),
                Value<String?> dueId = const Value.absent(),
                Value<int> rowid = const Value.absent(),
              }) => DividendEntriesCompanion(
                id: id,
                cycleId: cycleId,
                recipientType: recipientType,
                recipientId: recipientId,
                amountPaise: amountPaise,
                disposition: disposition,
                dueId: dueId,
                rowid: rowid,
              ),
          createCompanionCallback:
              ({
                required String id,
                required String cycleId,
                required String recipientType,
                required String recipientId,
                required int amountPaise,
                required String disposition,
                Value<String?> dueId = const Value.absent(),
                Value<int> rowid = const Value.absent(),
              }) => DividendEntriesCompanion.insert(
                id: id,
                cycleId: cycleId,
                recipientType: recipientType,
                recipientId: recipientId,
                amountPaise: amountPaise,
                disposition: disposition,
                dueId: dueId,
                rowid: rowid,
              ),
          withReferenceMapper: (p0) => p0
              .map(
                (e) => (
                  e.readTable<$DividendEntriesTable, DividendEntry>(table),
                  $$DividendEntriesTableReferences(db, table, e),
                ),
              )
              .toList(),
          prefetchHooksCallback: ({cycleId = false, dueId = false}) {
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
                    if (cycleId) {
                      state = state.withJoin(
                        currentTable: table,
                        currentColumn: table.cycleId,
                        referencedTable: $$DividendEntriesTableReferences
                            ._cycleIdTable(db),
                        referencedColumn: $$DividendEntriesTableReferences
                            ._cycleIdTable(db)
                            .id,
                      ) as T;
                    }
                    if (dueId) {
                      state = state.withJoin(
                        currentTable: table,
                        currentColumn: table.dueId,
                        referencedTable: $$DividendEntriesTableReferences
                            ._dueIdTable(db),
                        referencedColumn: $$DividendEntriesTableReferences
                            ._dueIdTable(db)
                            .id,
                      ) as T;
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

typedef $$DividendEntriesTableProcessedTableManager =
    ProcessedTableManager<
      _$AppDatabase,
      $DividendEntriesTable,
      DividendEntry,
      $$DividendEntriesTableFilterComposer,
      $$DividendEntriesTableOrderingComposer,
      $$DividendEntriesTableAnnotationComposer,
      $$DividendEntriesTableCreateCompanionBuilder,
      $$DividendEntriesTableUpdateCompanionBuilder,
      (DividendEntry, $$DividendEntriesTableReferences),
      DividendEntry,
      PrefetchHooks Function({bool cycleId, bool dueId})
    >;
typedef $$MemberReliabilityTableCreateCompanionBuilder =
    MemberReliabilityCompanion Function({
      required String id,
      required String memberId,
      Value<String?> kittyId,
      required String tag,
      Value<String?> note,
      required int createdAt,
      Value<int> rowid,
    });
typedef $$MemberReliabilityTableUpdateCompanionBuilder =
    MemberReliabilityCompanion Function({
      Value<String> id,
      Value<String> memberId,
      Value<String?> kittyId,
      Value<String> tag,
      Value<String?> note,
      Value<int> createdAt,
      Value<int> rowid,
    });

final class $$MemberReliabilityTableReferences
    extends
        BaseReferences<
          _$AppDatabase,
          $MemberReliabilityTable,
          MemberReliabilityData
        > {
  $$MemberReliabilityTableReferences(
    super.$_db,
    super.$_table,
    super.$_typedResult,
  );

  static $MembersTable _memberIdTable(_$AppDatabase db) =>
      db.members.createAlias('member_reliability__member_id__members__id');

  $$MembersTableProcessedTableManager get memberId {
    final $_column = $_itemColumn<String>('member_id')!;

    final manager = $$MembersTableTableManager(
      $_db,
      $_db.members,
    ).filter((f) => f.id.sqlEquals($_column));
    final item = $_typedResult.readTableOrNull(_memberIdTable($_db));
    if (item == null) return manager;
    return ProcessedTableManager(
      manager.$state.copyWith(prefetchedData: [item]),
    );
  }

  static $KittiesTable _kittyIdTable(_$AppDatabase db) =>
      db.kitties.createAlias('member_reliability__kitty_id__kitties__id');

  $$KittiesTableProcessedTableManager? get kittyId {
    final $_column = $_itemColumn<String>('kitty_id');
    if ($_column == null) return null;
    final manager = $$KittiesTableTableManager(
      $_db,
      $_db.kitties,
    ).filter((f) => f.id.sqlEquals($_column));
    final item = $_typedResult.readTableOrNull(_kittyIdTable($_db));
    if (item == null) return manager;
    return ProcessedTableManager(
      manager.$state.copyWith(prefetchedData: [item]),
    );
  }
}

class $$MemberReliabilityTableFilterComposer
    extends Composer<_$AppDatabase, $MemberReliabilityTable> {
  $$MemberReliabilityTableFilterComposer({
    required super.$db,
    required super.$table,
    super.joinBuilder,
    super.$addJoinBuilderToRootComposer,
    super.$removeJoinBuilderFromRootComposer,
  });
  ColumnFilters<String> get id => $composableBuilder(
    column: $table.id,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<String> get tag => $composableBuilder(
    column: $table.tag,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<String> get note => $composableBuilder(
    column: $table.note,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<int> get createdAt => $composableBuilder(
    column: $table.createdAt,
    builder: (column) => ColumnFilters(column),
  );

  $$MembersTableFilterComposer get memberId {
    final $$MembersTableFilterComposer composer = $composerBuilder(
      composer: this,
      getCurrentColumn: (t) => t.memberId,
      referencedTable: $db.members,
      getReferencedColumn: (t) => t.id,
      builder:
          (
            joinBuilder, {
            $addJoinBuilderToRootComposer,
            $removeJoinBuilderFromRootComposer,
          }) => $$MembersTableFilterComposer(
            $db: $db,
            $table: $db.members,
            $addJoinBuilderToRootComposer: $addJoinBuilderToRootComposer,
            joinBuilder: joinBuilder,
            $removeJoinBuilderFromRootComposer:
                $removeJoinBuilderFromRootComposer,
          ),
    );
    return composer;
  }

  $$KittiesTableFilterComposer get kittyId {
    final $$KittiesTableFilterComposer composer = $composerBuilder(
      composer: this,
      getCurrentColumn: (t) => t.kittyId,
      referencedTable: $db.kitties,
      getReferencedColumn: (t) => t.id,
      builder:
          (
            joinBuilder, {
            $addJoinBuilderToRootComposer,
            $removeJoinBuilderFromRootComposer,
          }) => $$KittiesTableFilterComposer(
            $db: $db,
            $table: $db.kitties,
            $addJoinBuilderToRootComposer: $addJoinBuilderToRootComposer,
            joinBuilder: joinBuilder,
            $removeJoinBuilderFromRootComposer:
                $removeJoinBuilderFromRootComposer,
          ),
    );
    return composer;
  }
}

class $$MemberReliabilityTableOrderingComposer
    extends Composer<_$AppDatabase, $MemberReliabilityTable> {
  $$MemberReliabilityTableOrderingComposer({
    required super.$db,
    required super.$table,
    super.joinBuilder,
    super.$addJoinBuilderToRootComposer,
    super.$removeJoinBuilderFromRootComposer,
  });
  ColumnOrderings<String> get id => $composableBuilder(
    column: $table.id,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get tag => $composableBuilder(
    column: $table.tag,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get note => $composableBuilder(
    column: $table.note,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<int> get createdAt => $composableBuilder(
    column: $table.createdAt,
    builder: (column) => ColumnOrderings(column),
  );

  $$MembersTableOrderingComposer get memberId {
    final $$MembersTableOrderingComposer composer = $composerBuilder(
      composer: this,
      getCurrentColumn: (t) => t.memberId,
      referencedTable: $db.members,
      getReferencedColumn: (t) => t.id,
      builder:
          (
            joinBuilder, {
            $addJoinBuilderToRootComposer,
            $removeJoinBuilderFromRootComposer,
          }) => $$MembersTableOrderingComposer(
            $db: $db,
            $table: $db.members,
            $addJoinBuilderToRootComposer: $addJoinBuilderToRootComposer,
            joinBuilder: joinBuilder,
            $removeJoinBuilderFromRootComposer:
                $removeJoinBuilderFromRootComposer,
          ),
    );
    return composer;
  }

  $$KittiesTableOrderingComposer get kittyId {
    final $$KittiesTableOrderingComposer composer = $composerBuilder(
      composer: this,
      getCurrentColumn: (t) => t.kittyId,
      referencedTable: $db.kitties,
      getReferencedColumn: (t) => t.id,
      builder:
          (
            joinBuilder, {
            $addJoinBuilderToRootComposer,
            $removeJoinBuilderFromRootComposer,
          }) => $$KittiesTableOrderingComposer(
            $db: $db,
            $table: $db.kitties,
            $addJoinBuilderToRootComposer: $addJoinBuilderToRootComposer,
            joinBuilder: joinBuilder,
            $removeJoinBuilderFromRootComposer:
                $removeJoinBuilderFromRootComposer,
          ),
    );
    return composer;
  }
}

class $$MemberReliabilityTableAnnotationComposer
    extends Composer<_$AppDatabase, $MemberReliabilityTable> {
  $$MemberReliabilityTableAnnotationComposer({
    required super.$db,
    required super.$table,
    super.joinBuilder,
    super.$addJoinBuilderToRootComposer,
    super.$removeJoinBuilderFromRootComposer,
  });
  GeneratedColumn<String> get id =>
      $composableBuilder(column: $table.id, builder: (column) => column);

  GeneratedColumn<String> get tag =>
      $composableBuilder(column: $table.tag, builder: (column) => column);

  GeneratedColumn<String> get note =>
      $composableBuilder(column: $table.note, builder: (column) => column);

  GeneratedColumn<int> get createdAt =>
      $composableBuilder(column: $table.createdAt, builder: (column) => column);

  $$MembersTableAnnotationComposer get memberId {
    final $$MembersTableAnnotationComposer composer = $composerBuilder(
      composer: this,
      getCurrentColumn: (t) => t.memberId,
      referencedTable: $db.members,
      getReferencedColumn: (t) => t.id,
      builder:
          (
            joinBuilder, {
            $addJoinBuilderToRootComposer,
            $removeJoinBuilderFromRootComposer,
          }) => $$MembersTableAnnotationComposer(
            $db: $db,
            $table: $db.members,
            $addJoinBuilderToRootComposer: $addJoinBuilderToRootComposer,
            joinBuilder: joinBuilder,
            $removeJoinBuilderFromRootComposer:
                $removeJoinBuilderFromRootComposer,
          ),
    );
    return composer;
  }

  $$KittiesTableAnnotationComposer get kittyId {
    final $$KittiesTableAnnotationComposer composer = $composerBuilder(
      composer: this,
      getCurrentColumn: (t) => t.kittyId,
      referencedTable: $db.kitties,
      getReferencedColumn: (t) => t.id,
      builder:
          (
            joinBuilder, {
            $addJoinBuilderToRootComposer,
            $removeJoinBuilderFromRootComposer,
          }) => $$KittiesTableAnnotationComposer(
            $db: $db,
            $table: $db.kitties,
            $addJoinBuilderToRootComposer: $addJoinBuilderToRootComposer,
            joinBuilder: joinBuilder,
            $removeJoinBuilderFromRootComposer:
                $removeJoinBuilderFromRootComposer,
          ),
    );
    return composer;
  }
}

class $$MemberReliabilityTableTableManager
    extends
        RootTableManager<
          _$AppDatabase,
          $MemberReliabilityTable,
          MemberReliabilityData,
          $$MemberReliabilityTableFilterComposer,
          $$MemberReliabilityTableOrderingComposer,
          $$MemberReliabilityTableAnnotationComposer,
          $$MemberReliabilityTableCreateCompanionBuilder,
          $$MemberReliabilityTableUpdateCompanionBuilder,
          (MemberReliabilityData, $$MemberReliabilityTableReferences),
          MemberReliabilityData,
          PrefetchHooks Function({bool memberId, bool kittyId})
        > {
  $$MemberReliabilityTableTableManager(
    _$AppDatabase db,
    $MemberReliabilityTable table,
  ) : super(
        TableManagerState(
          db: db,
          table: table,
          createFilteringComposer: () =>
              $$MemberReliabilityTableFilterComposer($db: db, $table: table),
          createOrderingComposer: () =>
              $$MemberReliabilityTableOrderingComposer($db: db, $table: table),
          createComputedFieldComposer: () =>
              $$MemberReliabilityTableAnnotationComposer(
                $db: db,
                $table: table,
              ),
          updateCompanionCallback:
              ({
                Value<String> id = const Value.absent(),
                Value<String> memberId = const Value.absent(),
                Value<String?> kittyId = const Value.absent(),
                Value<String> tag = const Value.absent(),
                Value<String?> note = const Value.absent(),
                Value<int> createdAt = const Value.absent(),
                Value<int> rowid = const Value.absent(),
              }) => MemberReliabilityCompanion(
                id: id,
                memberId: memberId,
                kittyId: kittyId,
                tag: tag,
                note: note,
                createdAt: createdAt,
                rowid: rowid,
              ),
          createCompanionCallback:
              ({
                required String id,
                required String memberId,
                Value<String?> kittyId = const Value.absent(),
                required String tag,
                Value<String?> note = const Value.absent(),
                required int createdAt,
                Value<int> rowid = const Value.absent(),
              }) => MemberReliabilityCompanion.insert(
                id: id,
                memberId: memberId,
                kittyId: kittyId,
                tag: tag,
                note: note,
                createdAt: createdAt,
                rowid: rowid,
              ),
          withReferenceMapper: (p0) => p0
              .map(
                (e) => (
                  e.readTable<$MemberReliabilityTable, MemberReliabilityData>(
                    table,
                  ),
                  $$MemberReliabilityTableReferences(db, table, e),
                ),
              )
              .toList(),
          prefetchHooksCallback: ({memberId = false, kittyId = false}) {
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
                    if (memberId) {
                      state = state.withJoin(
                        currentTable: table,
                        currentColumn: table.memberId,
                        referencedTable: $$MemberReliabilityTableReferences
                            ._memberIdTable(db),
                        referencedColumn: $$MemberReliabilityTableReferences
                            ._memberIdTable(db)
                            .id,
                      ) as T;
                    }
                    if (kittyId) {
                      state = state.withJoin(
                        currentTable: table,
                        currentColumn: table.kittyId,
                        referencedTable: $$MemberReliabilityTableReferences
                            ._kittyIdTable(db),
                        referencedColumn: $$MemberReliabilityTableReferences
                            ._kittyIdTable(db)
                            .id,
                      ) as T;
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

typedef $$MemberReliabilityTableProcessedTableManager =
    ProcessedTableManager<
      _$AppDatabase,
      $MemberReliabilityTable,
      MemberReliabilityData,
      $$MemberReliabilityTableFilterComposer,
      $$MemberReliabilityTableOrderingComposer,
      $$MemberReliabilityTableAnnotationComposer,
      $$MemberReliabilityTableCreateCompanionBuilder,
      $$MemberReliabilityTableUpdateCompanionBuilder,
      (MemberReliabilityData, $$MemberReliabilityTableReferences),
      MemberReliabilityData,
      PrefetchHooks Function({bool memberId, bool kittyId})
    >;
typedef $$AuditEntriesTableCreateCompanionBuilder =
    AuditEntriesCompanion Function({
      required String id,
      required String entityType,
      required String entityId,
      required String action,
      required String payloadJson,
      required int createdAt,
      Value<int> rowid,
    });
typedef $$AuditEntriesTableUpdateCompanionBuilder =
    AuditEntriesCompanion Function({
      Value<String> id,
      Value<String> entityType,
      Value<String> entityId,
      Value<String> action,
      Value<String> payloadJson,
      Value<int> createdAt,
      Value<int> rowid,
    });

class $$AuditEntriesTableFilterComposer
    extends Composer<_$AppDatabase, $AuditEntriesTable> {
  $$AuditEntriesTableFilterComposer({
    required super.$db,
    required super.$table,
    super.joinBuilder,
    super.$addJoinBuilderToRootComposer,
    super.$removeJoinBuilderFromRootComposer,
  });
  ColumnFilters<String> get id => $composableBuilder(
    column: $table.id,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<String> get entityType => $composableBuilder(
    column: $table.entityType,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<String> get entityId => $composableBuilder(
    column: $table.entityId,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<String> get action => $composableBuilder(
    column: $table.action,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<String> get payloadJson => $composableBuilder(
    column: $table.payloadJson,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<int> get createdAt => $composableBuilder(
    column: $table.createdAt,
    builder: (column) => ColumnFilters(column),
  );
}

class $$AuditEntriesTableOrderingComposer
    extends Composer<_$AppDatabase, $AuditEntriesTable> {
  $$AuditEntriesTableOrderingComposer({
    required super.$db,
    required super.$table,
    super.joinBuilder,
    super.$addJoinBuilderToRootComposer,
    super.$removeJoinBuilderFromRootComposer,
  });
  ColumnOrderings<String> get id => $composableBuilder(
    column: $table.id,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get entityType => $composableBuilder(
    column: $table.entityType,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get entityId => $composableBuilder(
    column: $table.entityId,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get action => $composableBuilder(
    column: $table.action,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get payloadJson => $composableBuilder(
    column: $table.payloadJson,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<int> get createdAt => $composableBuilder(
    column: $table.createdAt,
    builder: (column) => ColumnOrderings(column),
  );
}

class $$AuditEntriesTableAnnotationComposer
    extends Composer<_$AppDatabase, $AuditEntriesTable> {
  $$AuditEntriesTableAnnotationComposer({
    required super.$db,
    required super.$table,
    super.joinBuilder,
    super.$addJoinBuilderToRootComposer,
    super.$removeJoinBuilderFromRootComposer,
  });
  GeneratedColumn<String> get id =>
      $composableBuilder(column: $table.id, builder: (column) => column);

  GeneratedColumn<String> get entityType => $composableBuilder(
    column: $table.entityType,
    builder: (column) => column,
  );

  GeneratedColumn<String> get entityId =>
      $composableBuilder(column: $table.entityId, builder: (column) => column);

  GeneratedColumn<String> get action =>
      $composableBuilder(column: $table.action, builder: (column) => column);

  GeneratedColumn<String> get payloadJson => $composableBuilder(
    column: $table.payloadJson,
    builder: (column) => column,
  );

  GeneratedColumn<int> get createdAt =>
      $composableBuilder(column: $table.createdAt, builder: (column) => column);
}

class $$AuditEntriesTableTableManager
    extends
        RootTableManager<
          _$AppDatabase,
          $AuditEntriesTable,
          AuditEntry,
          $$AuditEntriesTableFilterComposer,
          $$AuditEntriesTableOrderingComposer,
          $$AuditEntriesTableAnnotationComposer,
          $$AuditEntriesTableCreateCompanionBuilder,
          $$AuditEntriesTableUpdateCompanionBuilder,
          (
            AuditEntry,
            BaseReferences<_$AppDatabase, $AuditEntriesTable, AuditEntry>,
          ),
          AuditEntry,
          PrefetchHooks Function()
        > {
  $$AuditEntriesTableTableManager(_$AppDatabase db, $AuditEntriesTable table)
    : super(
        TableManagerState(
          db: db,
          table: table,
          createFilteringComposer: () =>
              $$AuditEntriesTableFilterComposer($db: db, $table: table),
          createOrderingComposer: () =>
              $$AuditEntriesTableOrderingComposer($db: db, $table: table),
          createComputedFieldComposer: () =>
              $$AuditEntriesTableAnnotationComposer($db: db, $table: table),
          updateCompanionCallback:
              ({
                Value<String> id = const Value.absent(),
                Value<String> entityType = const Value.absent(),
                Value<String> entityId = const Value.absent(),
                Value<String> action = const Value.absent(),
                Value<String> payloadJson = const Value.absent(),
                Value<int> createdAt = const Value.absent(),
                Value<int> rowid = const Value.absent(),
              }) => AuditEntriesCompanion(
                id: id,
                entityType: entityType,
                entityId: entityId,
                action: action,
                payloadJson: payloadJson,
                createdAt: createdAt,
                rowid: rowid,
              ),
          createCompanionCallback:
              ({
                required String id,
                required String entityType,
                required String entityId,
                required String action,
                required String payloadJson,
                required int createdAt,
                Value<int> rowid = const Value.absent(),
              }) => AuditEntriesCompanion.insert(
                id: id,
                entityType: entityType,
                entityId: entityId,
                action: action,
                payloadJson: payloadJson,
                createdAt: createdAt,
                rowid: rowid,
              ),
          withReferenceMapper: (p0) => p0
              .map(
                (e) => (
                  e.readTable<$AuditEntriesTable, AuditEntry>(table),
                  BaseReferences<_$AppDatabase, $AuditEntriesTable, AuditEntry>(
                    db,
                    table,
                    e,
                  ),
                ),
              )
              .toList(),
          prefetchHooksCallback: null,
        ),
      );
}

typedef $$AuditEntriesTableProcessedTableManager =
    ProcessedTableManager<
      _$AppDatabase,
      $AuditEntriesTable,
      AuditEntry,
      $$AuditEntriesTableFilterComposer,
      $$AuditEntriesTableOrderingComposer,
      $$AuditEntriesTableAnnotationComposer,
      $$AuditEntriesTableCreateCompanionBuilder,
      $$AuditEntriesTableUpdateCompanionBuilder,
      (
        AuditEntry,
        BaseReferences<_$AppDatabase, $AuditEntriesTable, AuditEntry>,
      ),
      AuditEntry,
      PrefetchHooks Function()
    >;

class $AppDatabaseManager {
  final _$AppDatabase _db;
  $AppDatabaseManager(this._db);
  $$KittiesTableTableManager get kitties =>
      $$KittiesTableTableManager(_db, _db.kitties);
  $$MembersTableTableManager get members =>
      $$MembersTableTableManager(_db, _db.members);
  $$KittySlotsTableTableManager get kittySlots =>
      $$KittySlotsTableTableManager(_db, _db.kittySlots);
  $$SlotHoldersTableTableManager get slotHolders =>
      $$SlotHoldersTableTableManager(_db, _db.slotHolders);
  $$KittyCyclesTableTableManager get kittyCycles =>
      $$KittyCyclesTableTableManager(_db, _db.kittyCycles);
  $$InstallmentDuesTableTableManager get installmentDues =>
      $$InstallmentDuesTableTableManager(_db, _db.installmentDues);
  $$PaymentsTableTableManager get payments =>
      $$PaymentsTableTableManager(_db, _db.payments);
  $$PayoutsTableTableManager get payouts =>
      $$PayoutsTableTableManager(_db, _db.payouts);
  $$PayoutAllocationsTableTableManager get payoutAllocations =>
      $$PayoutAllocationsTableTableManager(_db, _db.payoutAllocations);
  $$RetailValuationsTableTableManager get retailValuations =>
      $$RetailValuationsTableTableManager(_db, _db.retailValuations);
  $$DividendEntriesTableTableManager get dividendEntries =>
      $$DividendEntriesTableTableManager(_db, _db.dividendEntries);
  $$MemberReliabilityTableTableManager get memberReliability =>
      $$MemberReliabilityTableTableManager(_db, _db.memberReliability);
  $$AuditEntriesTableTableManager get auditEntries =>
      $$AuditEntriesTableTableManager(_db, _db.auditEntries);
}
