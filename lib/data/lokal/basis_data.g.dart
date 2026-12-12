// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'basis_data.dart';

// ignore_for_file: type=lint
class $TabelGudangTable extends TabelGudang
    with TableInfo<$TabelGudangTable, BarisGudang> {
  @override
  final GeneratedDatabase attachedDatabase;
  final String? _alias;
  $TabelGudangTable(this.attachedDatabase, [this._alias]);
  static const VerificationMeta _idMeta = const VerificationMeta('id');
  @override
  late final GeneratedColumn<String> id = GeneratedColumn<String>(
    'id',
    aliasedName,
    false,
    type: DriftSqlType.string,
    requiredDuringInsert: true,
  );
  static const VerificationMeta _namaMeta = const VerificationMeta('nama');
  @override
  late final GeneratedColumn<String> nama = GeneratedColumn<String>(
    'nama',
    aliasedName,
    false,
    type: DriftSqlType.string,
    requiredDuringInsert: true,
  );
  static const VerificationMeta _kecamatanMeta = const VerificationMeta(
    'kecamatan',
  );
  @override
  late final GeneratedColumn<String> kecamatan = GeneratedColumn<String>(
    'kecamatan',
    aliasedName,
    false,
    type: DriftSqlType.string,
    requiredDuringInsert: true,
  );
  @override
  List<GeneratedColumn> get $columns => [id, nama, kecamatan];
  @override
  String get aliasedName => _alias ?? actualTableName;
  @override
  String get actualTableName => $name;
  static const String $name = 'gudang';
  @override
  VerificationContext validateIntegrity(
    Insertable<BarisGudang> instance, {
    bool isInserting = false,
  }) {
    final context = VerificationContext();
    final data = instance.toColumns(true);
    if (data.containsKey('id')) {
      context.handle(_idMeta, id.isAcceptableOrUnknown(data['id']!, _idMeta));
    } else if (isInserting) {
      context.missing(_idMeta);
    }
    if (data.containsKey('nama')) {
      context.handle(
        _namaMeta,
        nama.isAcceptableOrUnknown(data['nama']!, _namaMeta),
      );
    } else if (isInserting) {
      context.missing(_namaMeta);
    }
    if (data.containsKey('kecamatan')) {
      context.handle(
        _kecamatanMeta,
        kecamatan.isAcceptableOrUnknown(data['kecamatan']!, _kecamatanMeta),
      );
    } else if (isInserting) {
      context.missing(_kecamatanMeta);
    }
    return context;
  }

  @override
  Set<GeneratedColumn> get $primaryKey => {id};
  @override
  BarisGudang map(Map<String, dynamic> data, {String? tablePrefix}) {
    final effectivePrefix = tablePrefix != null ? '$tablePrefix.' : '';
    return BarisGudang(
      id: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}id'],
      )!,
      nama: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}nama'],
      )!,
      kecamatan: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}kecamatan'],
      )!,
    );
  }

  @override
  $TabelGudangTable createAlias(String alias) {
    return $TabelGudangTable(attachedDatabase, alias);
  }
}

class BarisGudang extends DataClass implements Insertable<BarisGudang> {
  final String id;
  final String nama;
  final String kecamatan;
  const BarisGudang({
    required this.id,
    required this.nama,
    required this.kecamatan,
  });
  @override
  Map<String, Expression> toColumns(bool nullToAbsent) {
    final map = <String, Expression>{};
    map['id'] = Variable<String>(id);
    map['nama'] = Variable<String>(nama);
    map['kecamatan'] = Variable<String>(kecamatan);
    return map;
  }

  TabelGudangCompanion toCompanion(bool nullToAbsent) {
    return TabelGudangCompanion(
      id: Value(id),
      nama: Value(nama),
      kecamatan: Value(kecamatan),
    );
  }

  factory BarisGudang.fromJson(
    Map<String, dynamic> json, {
    ValueSerializer? serializer,
  }) {
    serializer ??= driftRuntimeOptions.defaultSerializer;
    return BarisGudang(
      id: serializer.fromJson<String>(json['id']),
      nama: serializer.fromJson<String>(json['nama']),
      kecamatan: serializer.fromJson<String>(json['kecamatan']),
    );
  }
  @override
  Map<String, dynamic> toJson({ValueSerializer? serializer}) {
    serializer ??= driftRuntimeOptions.defaultSerializer;
    return <String, dynamic>{
      'id': serializer.toJson<String>(id),
      'nama': serializer.toJson<String>(nama),
      'kecamatan': serializer.toJson<String>(kecamatan),
    };
  }

  BarisGudang copyWith({String? id, String? nama, String? kecamatan}) =>
      BarisGudang(
        id: id ?? this.id,
        nama: nama ?? this.nama,
        kecamatan: kecamatan ?? this.kecamatan,
      );
  BarisGudang copyWithCompanion(TabelGudangCompanion data) {
    return BarisGudang(
      id: data.id.present ? data.id.value : this.id,
      nama: data.nama.present ? data.nama.value : this.nama,
      kecamatan: data.kecamatan.present ? data.kecamatan.value : this.kecamatan,
    );
  }

  @override
  String toString() {
    return (StringBuffer('BarisGudang(')
          ..write('id: $id, ')
          ..write('nama: $nama, ')
          ..write('kecamatan: $kecamatan')
          ..write(')'))
        .toString();
  }

  @override
  int get hashCode => Object.hash(id, nama, kecamatan);
  @override
  bool operator ==(Object other) =>
      identical(this, other) ||
      (other is BarisGudang &&
          other.id == this.id &&
          other.nama == this.nama &&
          other.kecamatan == this.kecamatan);
}

class TabelGudangCompanion extends UpdateCompanion<BarisGudang> {
  final Value<String> id;
  final Value<String> nama;
  final Value<String> kecamatan;
  final Value<int> rowid;
  const TabelGudangCompanion({
    this.id = const Value.absent(),
    this.nama = const Value.absent(),
    this.kecamatan = const Value.absent(),
    this.rowid = const Value.absent(),
  });
  TabelGudangCompanion.insert({
    required String id,
    required String nama,
    required String kecamatan,
    this.rowid = const Value.absent(),
  }) : id = Value(id),
       nama = Value(nama),
       kecamatan = Value(kecamatan);
  static Insertable<BarisGudang> custom({
    Expression<String>? id,
    Expression<String>? nama,
    Expression<String>? kecamatan,
    Expression<int>? rowid,
  }) {
    return RawValuesInsertable({
      if (id != null) 'id': id,
      if (nama != null) 'nama': nama,
      if (kecamatan != null) 'kecamatan': kecamatan,
      if (rowid != null) 'rowid': rowid,
    });
  }

  TabelGudangCompanion copyWith({
    Value<String>? id,
    Value<String>? nama,
    Value<String>? kecamatan,
    Value<int>? rowid,
  }) {
    return TabelGudangCompanion(
      id: id ?? this.id,
      nama: nama ?? this.nama,
      kecamatan: kecamatan ?? this.kecamatan,
      rowid: rowid ?? this.rowid,
    );
  }

  @override
  Map<String, Expression> toColumns(bool nullToAbsent) {
    final map = <String, Expression>{};
    if (id.present) {
      map['id'] = Variable<String>(id.value);
    }
    if (nama.present) {
      map['nama'] = Variable<String>(nama.value);
    }
    if (kecamatan.present) {
      map['kecamatan'] = Variable<String>(kecamatan.value);
    }
    if (rowid.present) {
      map['rowid'] = Variable<int>(rowid.value);
    }
    return map;
  }

  @override
  String toString() {
    return (StringBuffer('TabelGudangCompanion(')
          ..write('id: $id, ')
          ..write('nama: $nama, ')
          ..write('kecamatan: $kecamatan, ')
          ..write('rowid: $rowid')
          ..write(')'))
        .toString();
  }
}

class $TabelKomoditasTable extends TabelKomoditas
    with TableInfo<$TabelKomoditasTable, BarisKomoditas> {
  @override
  final GeneratedDatabase attachedDatabase;
  final String? _alias;
  $TabelKomoditasTable(this.attachedDatabase, [this._alias]);
  static const VerificationMeta _idMeta = const VerificationMeta('id');
  @override
  late final GeneratedColumn<String> id = GeneratedColumn<String>(
    'id',
    aliasedName,
    false,
    type: DriftSqlType.string,
    requiredDuringInsert: true,
  );
  static const VerificationMeta _namaMeta = const VerificationMeta('nama');
  @override
  late final GeneratedColumn<String> nama = GeneratedColumn<String>(
    'nama',
    aliasedName,
    false,
    type: DriftSqlType.string,
    requiredDuringInsert: true,
  );
  static const VerificationMeta _beratMinKgMeta = const VerificationMeta(
    'beratMinKg',
  );
  @override
  late final GeneratedColumn<double> beratMinKg = GeneratedColumn<double>(
    'berat_min_kg',
    aliasedName,
    false,
    type: DriftSqlType.double,
    requiredDuringInsert: false,
    defaultValue: const Constant(0.1),
  );
  static const VerificationMeta _beratMaksKgMeta = const VerificationMeta(
    'beratMaksKg',
  );
  @override
  late final GeneratedColumn<double> beratMaksKg = GeneratedColumn<double>(
    'berat_maks_kg',
    aliasedName,
    false,
    type: DriftSqlType.double,
    requiredDuringInsert: false,
    defaultValue: const Constant(5000),
  );
  static const VerificationMeta _hargaMinMeta = const VerificationMeta(
    'hargaMin',
  );
  @override
  late final GeneratedColumn<int> hargaMin = GeneratedColumn<int>(
    'harga_min',
    aliasedName,
    false,
    type: DriftSqlType.int,
    requiredDuringInsert: false,
    defaultValue: const Constant(0),
  );
  static const VerificationMeta _hargaMaksMeta = const VerificationMeta(
    'hargaMaks',
  );
  @override
  late final GeneratedColumn<int> hargaMaks = GeneratedColumn<int>(
    'harga_maks',
    aliasedName,
    false,
    type: DriftSqlType.int,
    requiredDuringInsert: false,
    defaultValue: const Constant(10000000),
  );
  @override
  List<GeneratedColumn> get $columns => [
    id,
    nama,
    beratMinKg,
    beratMaksKg,
    hargaMin,
    hargaMaks,
  ];
  @override
  String get aliasedName => _alias ?? actualTableName;
  @override
  String get actualTableName => $name;
  static const String $name = 'komoditas';
  @override
  VerificationContext validateIntegrity(
    Insertable<BarisKomoditas> instance, {
    bool isInserting = false,
  }) {
    final context = VerificationContext();
    final data = instance.toColumns(true);
    if (data.containsKey('id')) {
      context.handle(_idMeta, id.isAcceptableOrUnknown(data['id']!, _idMeta));
    } else if (isInserting) {
      context.missing(_idMeta);
    }
    if (data.containsKey('nama')) {
      context.handle(
        _namaMeta,
        nama.isAcceptableOrUnknown(data['nama']!, _namaMeta),
      );
    } else if (isInserting) {
      context.missing(_namaMeta);
    }
    if (data.containsKey('berat_min_kg')) {
      context.handle(
        _beratMinKgMeta,
        beratMinKg.isAcceptableOrUnknown(
          data['berat_min_kg']!,
          _beratMinKgMeta,
        ),
      );
    }
    if (data.containsKey('berat_maks_kg')) {
      context.handle(
        _beratMaksKgMeta,
        beratMaksKg.isAcceptableOrUnknown(
          data['berat_maks_kg']!,
          _beratMaksKgMeta,
        ),
      );
    }
    if (data.containsKey('harga_min')) {
      context.handle(
        _hargaMinMeta,
        hargaMin.isAcceptableOrUnknown(data['harga_min']!, _hargaMinMeta),
      );
    }
    if (data.containsKey('harga_maks')) {
      context.handle(
        _hargaMaksMeta,
        hargaMaks.isAcceptableOrUnknown(data['harga_maks']!, _hargaMaksMeta),
      );
    }
    return context;
  }

  @override
  Set<GeneratedColumn> get $primaryKey => {id};
  @override
  BarisKomoditas map(Map<String, dynamic> data, {String? tablePrefix}) {
    final effectivePrefix = tablePrefix != null ? '$tablePrefix.' : '';
    return BarisKomoditas(
      id: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}id'],
      )!,
      nama: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}nama'],
      )!,
      beratMinKg: attachedDatabase.typeMapping.read(
        DriftSqlType.double,
        data['${effectivePrefix}berat_min_kg'],
      )!,
      beratMaksKg: attachedDatabase.typeMapping.read(
        DriftSqlType.double,
        data['${effectivePrefix}berat_maks_kg'],
      )!,
      hargaMin: attachedDatabase.typeMapping.read(
        DriftSqlType.int,
        data['${effectivePrefix}harga_min'],
      )!,
      hargaMaks: attachedDatabase.typeMapping.read(
        DriftSqlType.int,
        data['${effectivePrefix}harga_maks'],
      )!,
    );
  }

  @override
  $TabelKomoditasTable createAlias(String alias) {
    return $TabelKomoditasTable(attachedDatabase, alias);
  }
}

class BarisKomoditas extends DataClass implements Insertable<BarisKomoditas> {
  final String id;
  final String nama;
  final double beratMinKg;
  final double beratMaksKg;
  final int hargaMin;
  final int hargaMaks;
  const BarisKomoditas({
    required this.id,
    required this.nama,
    required this.beratMinKg,
    required this.beratMaksKg,
    required this.hargaMin,
    required this.hargaMaks,
  });
  @override
  Map<String, Expression> toColumns(bool nullToAbsent) {
    final map = <String, Expression>{};
    map['id'] = Variable<String>(id);
    map['nama'] = Variable<String>(nama);
    map['berat_min_kg'] = Variable<double>(beratMinKg);
    map['berat_maks_kg'] = Variable<double>(beratMaksKg);
    map['harga_min'] = Variable<int>(hargaMin);
    map['harga_maks'] = Variable<int>(hargaMaks);
    return map;
  }

  TabelKomoditasCompanion toCompanion(bool nullToAbsent) {
    return TabelKomoditasCompanion(
      id: Value(id),
      nama: Value(nama),
      beratMinKg: Value(beratMinKg),
      beratMaksKg: Value(beratMaksKg),
      hargaMin: Value(hargaMin),
      hargaMaks: Value(hargaMaks),
    );
  }

  factory BarisKomoditas.fromJson(
    Map<String, dynamic> json, {
    ValueSerializer? serializer,
  }) {
    serializer ??= driftRuntimeOptions.defaultSerializer;
    return BarisKomoditas(
      id: serializer.fromJson<String>(json['id']),
      nama: serializer.fromJson<String>(json['nama']),
      beratMinKg: serializer.fromJson<double>(json['beratMinKg']),
      beratMaksKg: serializer.fromJson<double>(json['beratMaksKg']),
      hargaMin: serializer.fromJson<int>(json['hargaMin']),
      hargaMaks: serializer.fromJson<int>(json['hargaMaks']),
    );
  }
  @override
  Map<String, dynamic> toJson({ValueSerializer? serializer}) {
    serializer ??= driftRuntimeOptions.defaultSerializer;
    return <String, dynamic>{
      'id': serializer.toJson<String>(id),
      'nama': serializer.toJson<String>(nama),
      'beratMinKg': serializer.toJson<double>(beratMinKg),
      'beratMaksKg': serializer.toJson<double>(beratMaksKg),
      'hargaMin': serializer.toJson<int>(hargaMin),
      'hargaMaks': serializer.toJson<int>(hargaMaks),
    };
  }

  BarisKomoditas copyWith({
    String? id,
    String? nama,
    double? beratMinKg,
    double? beratMaksKg,
    int? hargaMin,
    int? hargaMaks,
  }) => BarisKomoditas(
    id: id ?? this.id,
    nama: nama ?? this.nama,
    beratMinKg: beratMinKg ?? this.beratMinKg,
    beratMaksKg: beratMaksKg ?? this.beratMaksKg,
    hargaMin: hargaMin ?? this.hargaMin,
    hargaMaks: hargaMaks ?? this.hargaMaks,
  );
  BarisKomoditas copyWithCompanion(TabelKomoditasCompanion data) {
    return BarisKomoditas(
      id: data.id.present ? data.id.value : this.id,
      nama: data.nama.present ? data.nama.value : this.nama,
      beratMinKg: data.beratMinKg.present
          ? data.beratMinKg.value
          : this.beratMinKg,
      beratMaksKg: data.beratMaksKg.present
          ? data.beratMaksKg.value
          : this.beratMaksKg,
      hargaMin: data.hargaMin.present ? data.hargaMin.value : this.hargaMin,
      hargaMaks: data.hargaMaks.present ? data.hargaMaks.value : this.hargaMaks,
    );
  }

  @override
  String toString() {
    return (StringBuffer('BarisKomoditas(')
          ..write('id: $id, ')
          ..write('nama: $nama, ')
          ..write('beratMinKg: $beratMinKg, ')
          ..write('beratMaksKg: $beratMaksKg, ')
          ..write('hargaMin: $hargaMin, ')
          ..write('hargaMaks: $hargaMaks')
          ..write(')'))
        .toString();
  }

  @override
  int get hashCode =>
      Object.hash(id, nama, beratMinKg, beratMaksKg, hargaMin, hargaMaks);
  @override
  bool operator ==(Object other) =>
      identical(this, other) ||
      (other is BarisKomoditas &&
          other.id == this.id &&
          other.nama == this.nama &&
          other.beratMinKg == this.beratMinKg &&
          other.beratMaksKg == this.beratMaksKg &&
          other.hargaMin == this.hargaMin &&
          other.hargaMaks == this.hargaMaks);
}

class TabelKomoditasCompanion extends UpdateCompanion<BarisKomoditas> {
  final Value<String> id;
  final Value<String> nama;
  final Value<double> beratMinKg;
  final Value<double> beratMaksKg;
  final Value<int> hargaMin;
  final Value<int> hargaMaks;
  final Value<int> rowid;
  const TabelKomoditasCompanion({
    this.id = const Value.absent(),
    this.nama = const Value.absent(),
    this.beratMinKg = const Value.absent(),
    this.beratMaksKg = const Value.absent(),
    this.hargaMin = const Value.absent(),
    this.hargaMaks = const Value.absent(),
    this.rowid = const Value.absent(),
  });
  TabelKomoditasCompanion.insert({
    required String id,
    required String nama,
    this.beratMinKg = const Value.absent(),
    this.beratMaksKg = const Value.absent(),
    this.hargaMin = const Value.absent(),
    this.hargaMaks = const Value.absent(),
    this.rowid = const Value.absent(),
  }) : id = Value(id),
       nama = Value(nama);
  static Insertable<BarisKomoditas> custom({
    Expression<String>? id,
    Expression<String>? nama,
    Expression<double>? beratMinKg,
    Expression<double>? beratMaksKg,
    Expression<int>? hargaMin,
    Expression<int>? hargaMaks,
    Expression<int>? rowid,
  }) {
    return RawValuesInsertable({
      if (id != null) 'id': id,
      if (nama != null) 'nama': nama,
      if (beratMinKg != null) 'berat_min_kg': beratMinKg,
      if (beratMaksKg != null) 'berat_maks_kg': beratMaksKg,
      if (hargaMin != null) 'harga_min': hargaMin,
      if (hargaMaks != null) 'harga_maks': hargaMaks,
      if (rowid != null) 'rowid': rowid,
    });
  }

  TabelKomoditasCompanion copyWith({
    Value<String>? id,
    Value<String>? nama,
    Value<double>? beratMinKg,
    Value<double>? beratMaksKg,
    Value<int>? hargaMin,
    Value<int>? hargaMaks,
    Value<int>? rowid,
  }) {
    return TabelKomoditasCompanion(
      id: id ?? this.id,
      nama: nama ?? this.nama,
      beratMinKg: beratMinKg ?? this.beratMinKg,
      beratMaksKg: beratMaksKg ?? this.beratMaksKg,
      hargaMin: hargaMin ?? this.hargaMin,
      hargaMaks: hargaMaks ?? this.hargaMaks,
      rowid: rowid ?? this.rowid,
    );
  }

  @override
  Map<String, Expression> toColumns(bool nullToAbsent) {
    final map = <String, Expression>{};
    if (id.present) {
      map['id'] = Variable<String>(id.value);
    }
    if (nama.present) {
      map['nama'] = Variable<String>(nama.value);
    }
    if (beratMinKg.present) {
      map['berat_min_kg'] = Variable<double>(beratMinKg.value);
    }
    if (beratMaksKg.present) {
      map['berat_maks_kg'] = Variable<double>(beratMaksKg.value);
    }
    if (hargaMin.present) {
      map['harga_min'] = Variable<int>(hargaMin.value);
    }
    if (hargaMaks.present) {
      map['harga_maks'] = Variable<int>(hargaMaks.value);
    }
    if (rowid.present) {
      map['rowid'] = Variable<int>(rowid.value);
    }
    return map;
  }

  @override
  String toString() {
    return (StringBuffer('TabelKomoditasCompanion(')
          ..write('id: $id, ')
          ..write('nama: $nama, ')
          ..write('beratMinKg: $beratMinKg, ')
          ..write('beratMaksKg: $beratMaksKg, ')
          ..write('hargaMin: $hargaMin, ')
          ..write('hargaMaks: $hargaMaks, ')
          ..write('rowid: $rowid')
          ..write(')'))
        .toString();
  }
}

class $TabelPetaniTable extends TabelPetani
    with TableInfo<$TabelPetaniTable, BarisPetani> {
  @override
  final GeneratedDatabase attachedDatabase;
  final String? _alias;
  $TabelPetaniTable(this.attachedDatabase, [this._alias]);
  static const VerificationMeta _kecamatanMeta = const VerificationMeta(
    'kecamatan',
  );
  @override
  late final GeneratedColumn<String> kecamatan = GeneratedColumn<String>(
    'kecamatan',
    aliasedName,
    false,
    type: DriftSqlType.string,
    requiredDuringInsert: true,
  );
  static const VerificationMeta _diubahPadaMeta = const VerificationMeta(
    'diubahPada',
  );
  @override
  late final GeneratedColumn<DateTime> diubahPada = GeneratedColumn<DateTime>(
    'diubah_pada',
    aliasedName,
    false,
    type: DriftSqlType.dateTime,
    requiredDuringInsert: true,
  );
  static const VerificationMeta _diubahOlehMeta = const VerificationMeta(
    'diubahOleh',
  );
  @override
  late final GeneratedColumn<String> diubahOleh = GeneratedColumn<String>(
    'diubah_oleh',
    aliasedName,
    false,
    type: DriftSqlType.string,
    requiredDuringInsert: true,
  );
  static const VerificationMeta _seqServerMeta = const VerificationMeta(
    'seqServer',
  );
  @override
  late final GeneratedColumn<int> seqServer = GeneratedColumn<int>(
    'seq_server',
    aliasedName,
    true,
    type: DriftSqlType.int,
    requiredDuringInsert: false,
  );
  static const VerificationMeta _idMeta = const VerificationMeta('id');
  @override
  late final GeneratedColumn<String> id = GeneratedColumn<String>(
    'id',
    aliasedName,
    false,
    type: DriftSqlType.string,
    requiredDuringInsert: true,
  );
  static const VerificationMeta _kodeMeta = const VerificationMeta('kode');
  @override
  late final GeneratedColumn<String> kode = GeneratedColumn<String>(
    'kode',
    aliasedName,
    false,
    type: DriftSqlType.string,
    requiredDuringInsert: true,
  );
  static const VerificationMeta _namaMeta = const VerificationMeta('nama');
  @override
  late final GeneratedColumn<String> nama = GeneratedColumn<String>(
    'nama',
    aliasedName,
    false,
    type: DriftSqlType.string,
    requiredDuringInsert: true,
  );
  static const VerificationMeta _nikSandiMeta = const VerificationMeta(
    'nikSandi',
  );
  @override
  late final GeneratedColumn<String> nikSandi = GeneratedColumn<String>(
    'nik_sandi',
    aliasedName,
    true,
    type: DriftSqlType.string,
    requiredDuringInsert: false,
  );
  static const VerificationMeta _nikIndeksMeta = const VerificationMeta(
    'nikIndeks',
  );
  @override
  late final GeneratedColumn<String> nikIndeks = GeneratedColumn<String>(
    'nik_indeks',
    aliasedName,
    true,
    type: DriftSqlType.string,
    requiredDuringInsert: false,
  );
  static const VerificationMeta _teleponSandiMeta = const VerificationMeta(
    'teleponSandi',
  );
  @override
  late final GeneratedColumn<String> teleponSandi = GeneratedColumn<String>(
    'telepon_sandi',
    aliasedName,
    true,
    type: DriftSqlType.string,
    requiredDuringInsert: false,
  );
  static const VerificationMeta _bankMeta = const VerificationMeta('bank');
  @override
  late final GeneratedColumn<String> bank = GeneratedColumn<String>(
    'bank',
    aliasedName,
    true,
    type: DriftSqlType.string,
    requiredDuringInsert: false,
  );
  static const VerificationMeta _rekeningSandiMeta = const VerificationMeta(
    'rekeningSandi',
  );
  @override
  late final GeneratedColumn<String> rekeningSandi = GeneratedColumn<String>(
    'rekening_sandi',
    aliasedName,
    true,
    type: DriftSqlType.string,
    requiredDuringInsert: false,
  );
  static const VerificationMeta _namaRekeningMeta = const VerificationMeta(
    'namaRekening',
  );
  @override
  late final GeneratedColumn<String> namaRekening = GeneratedColumn<String>(
    'nama_rekening',
    aliasedName,
    true,
    type: DriftSqlType.string,
    requiredDuringInsert: false,
  );
  static const VerificationMeta _desaMeta = const VerificationMeta('desa');
  @override
  late final GeneratedColumn<String> desa = GeneratedColumn<String>(
    'desa',
    aliasedName,
    false,
    type: DriftSqlType.string,
    requiredDuringInsert: true,
  );
  static const VerificationMeta _kelompokTaniMeta = const VerificationMeta(
    'kelompokTani',
  );
  @override
  late final GeneratedColumn<String> kelompokTani = GeneratedColumn<String>(
    'kelompok_tani',
    aliasedName,
    true,
    type: DriftSqlType.string,
    requiredDuringInsert: false,
  );
  static const VerificationMeta _persetujuanDataMeta = const VerificationMeta(
    'persetujuanData',
  );
  @override
  late final GeneratedColumn<bool> persetujuanData = GeneratedColumn<bool>(
    'persetujuan_data',
    aliasedName,
    false,
    type: DriftSqlType.bool,
    requiredDuringInsert: true,
    defaultConstraints: GeneratedColumn.constraintIsAlways(
      'CHECK ("persetujuan_data" IN (0, 1))',
    ),
  );
  static const VerificationMeta _persetujuanPadaMeta = const VerificationMeta(
    'persetujuanPada',
  );
  @override
  late final GeneratedColumn<DateTime> persetujuanPada =
      GeneratedColumn<DateTime>(
        'persetujuan_pada',
        aliasedName,
        true,
        type: DriftSqlType.dateTime,
        requiredDuringInsert: false,
      );
  static const VerificationMeta _aktifMeta = const VerificationMeta('aktif');
  @override
  late final GeneratedColumn<bool> aktif = GeneratedColumn<bool>(
    'aktif',
    aliasedName,
    false,
    type: DriftSqlType.bool,
    requiredDuringInsert: false,
    defaultConstraints: GeneratedColumn.constraintIsAlways(
      'CHECK ("aktif" IN (0, 1))',
    ),
    defaultValue: const Constant(true),
  );
  @override
  List<GeneratedColumn> get $columns => [
    kecamatan,
    diubahPada,
    diubahOleh,
    seqServer,
    id,
    kode,
    nama,
    nikSandi,
    nikIndeks,
    teleponSandi,
    bank,
    rekeningSandi,
    namaRekening,
    desa,
    kelompokTani,
    persetujuanData,
    persetujuanPada,
    aktif,
  ];
  @override
  String get aliasedName => _alias ?? actualTableName;
  @override
  String get actualTableName => $name;
  static const String $name = 'petani';
  @override
  VerificationContext validateIntegrity(
    Insertable<BarisPetani> instance, {
    bool isInserting = false,
  }) {
    final context = VerificationContext();
    final data = instance.toColumns(true);
    if (data.containsKey('kecamatan')) {
      context.handle(
        _kecamatanMeta,
        kecamatan.isAcceptableOrUnknown(data['kecamatan']!, _kecamatanMeta),
      );
    } else if (isInserting) {
      context.missing(_kecamatanMeta);
    }
    if (data.containsKey('diubah_pada')) {
      context.handle(
        _diubahPadaMeta,
        diubahPada.isAcceptableOrUnknown(data['diubah_pada']!, _diubahPadaMeta),
      );
    } else if (isInserting) {
      context.missing(_diubahPadaMeta);
    }
    if (data.containsKey('diubah_oleh')) {
      context.handle(
        _diubahOlehMeta,
        diubahOleh.isAcceptableOrUnknown(data['diubah_oleh']!, _diubahOlehMeta),
      );
    } else if (isInserting) {
      context.missing(_diubahOlehMeta);
    }
    if (data.containsKey('seq_server')) {
      context.handle(
        _seqServerMeta,
        seqServer.isAcceptableOrUnknown(data['seq_server']!, _seqServerMeta),
      );
    }
    if (data.containsKey('id')) {
      context.handle(_idMeta, id.isAcceptableOrUnknown(data['id']!, _idMeta));
    } else if (isInserting) {
      context.missing(_idMeta);
    }
    if (data.containsKey('kode')) {
      context.handle(
        _kodeMeta,
        kode.isAcceptableOrUnknown(data['kode']!, _kodeMeta),
      );
    } else if (isInserting) {
      context.missing(_kodeMeta);
    }
    if (data.containsKey('nama')) {
      context.handle(
        _namaMeta,
        nama.isAcceptableOrUnknown(data['nama']!, _namaMeta),
      );
    } else if (isInserting) {
      context.missing(_namaMeta);
    }
    if (data.containsKey('nik_sandi')) {
      context.handle(
        _nikSandiMeta,
        nikSandi.isAcceptableOrUnknown(data['nik_sandi']!, _nikSandiMeta),
      );
    }
    if (data.containsKey('nik_indeks')) {
      context.handle(
        _nikIndeksMeta,
        nikIndeks.isAcceptableOrUnknown(data['nik_indeks']!, _nikIndeksMeta),
      );
    }
    if (data.containsKey('telepon_sandi')) {
      context.handle(
        _teleponSandiMeta,
        teleponSandi.isAcceptableOrUnknown(
          data['telepon_sandi']!,
          _teleponSandiMeta,
        ),
      );
    }
    if (data.containsKey('bank')) {
      context.handle(
        _bankMeta,
        bank.isAcceptableOrUnknown(data['bank']!, _bankMeta),
      );
    }
    if (data.containsKey('rekening_sandi')) {
      context.handle(
        _rekeningSandiMeta,
        rekeningSandi.isAcceptableOrUnknown(
          data['rekening_sandi']!,
          _rekeningSandiMeta,
        ),
      );
    }
    if (data.containsKey('nama_rekening')) {
      context.handle(
        _namaRekeningMeta,
        namaRekening.isAcceptableOrUnknown(
          data['nama_rekening']!,
          _namaRekeningMeta,
        ),
      );
    }
    if (data.containsKey('desa')) {
      context.handle(
        _desaMeta,
        desa.isAcceptableOrUnknown(data['desa']!, _desaMeta),
      );
    } else if (isInserting) {
      context.missing(_desaMeta);
    }
    if (data.containsKey('kelompok_tani')) {
      context.handle(
        _kelompokTaniMeta,
        kelompokTani.isAcceptableOrUnknown(
          data['kelompok_tani']!,
          _kelompokTaniMeta,
        ),
      );
    }
    if (data.containsKey('persetujuan_data')) {
      context.handle(
        _persetujuanDataMeta,
        persetujuanData.isAcceptableOrUnknown(
          data['persetujuan_data']!,
          _persetujuanDataMeta,
        ),
      );
    } else if (isInserting) {
      context.missing(_persetujuanDataMeta);
    }
    if (data.containsKey('persetujuan_pada')) {
      context.handle(
        _persetujuanPadaMeta,
        persetujuanPada.isAcceptableOrUnknown(
          data['persetujuan_pada']!,
          _persetujuanPadaMeta,
        ),
      );
    }
    if (data.containsKey('aktif')) {
      context.handle(
        _aktifMeta,
        aktif.isAcceptableOrUnknown(data['aktif']!, _aktifMeta),
      );
    }
    return context;
  }

  @override
  Set<GeneratedColumn> get $primaryKey => {id};
  @override
  BarisPetani map(Map<String, dynamic> data, {String? tablePrefix}) {
    final effectivePrefix = tablePrefix != null ? '$tablePrefix.' : '';
    return BarisPetani(
      kecamatan: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}kecamatan'],
      )!,
      diubahPada: attachedDatabase.typeMapping.read(
        DriftSqlType.dateTime,
        data['${effectivePrefix}diubah_pada'],
      )!,
      diubahOleh: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}diubah_oleh'],
      )!,
      seqServer: attachedDatabase.typeMapping.read(
        DriftSqlType.int,
        data['${effectivePrefix}seq_server'],
      ),
      id: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}id'],
      )!,
      kode: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}kode'],
      )!,
      nama: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}nama'],
      )!,
      nikSandi: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}nik_sandi'],
      ),
      nikIndeks: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}nik_indeks'],
      ),
      teleponSandi: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}telepon_sandi'],
      ),
      bank: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}bank'],
      ),
      rekeningSandi: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}rekening_sandi'],
      ),
      namaRekening: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}nama_rekening'],
      ),
      desa: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}desa'],
      )!,
      kelompokTani: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}kelompok_tani'],
      ),
      persetujuanData: attachedDatabase.typeMapping.read(
        DriftSqlType.bool,
        data['${effectivePrefix}persetujuan_data'],
      )!,
      persetujuanPada: attachedDatabase.typeMapping.read(
        DriftSqlType.dateTime,
        data['${effectivePrefix}persetujuan_pada'],
      ),
      aktif: attachedDatabase.typeMapping.read(
        DriftSqlType.bool,
        data['${effectivePrefix}aktif'],
      )!,
    );
  }

  @override
  $TabelPetaniTable createAlias(String alias) {
    return $TabelPetaniTable(attachedDatabase, alias);
  }
}

class BarisPetani extends DataClass implements Insertable<BarisPetani> {
  final String kecamatan;
  final DateTime diubahPada;
  final String diubahOleh;

  /// Nomor urut server terakhir yang diketahui (null = belum pernah sampai
  /// server). Dipakai sebagai `seqDasar` saat mengubah data master.
  final int? seqServer;
  final String id;
  final String kode;
  final String nama;

  /// NIK terenkripsi AES-GCM (N9).
  final String? nikSandi;

  /// HMAC NIK untuk deteksi ganda tanpa menyimpan NIK asli.
  final String? nikIndeks;
  final String? teleponSandi;

  /// Rekening untuk transfer pembayaran (F5, F6). Nomor rekening terenkripsi.
  final String? bank;
  final String? rekeningSandi;
  final String? namaRekening;
  final String desa;
  final String? kelompokTani;
  final bool persetujuanData;
  final DateTime? persetujuanPada;
  final bool aktif;
  const BarisPetani({
    required this.kecamatan,
    required this.diubahPada,
    required this.diubahOleh,
    this.seqServer,
    required this.id,
    required this.kode,
    required this.nama,
    this.nikSandi,
    this.nikIndeks,
    this.teleponSandi,
    this.bank,
    this.rekeningSandi,
    this.namaRekening,
    required this.desa,
    this.kelompokTani,
    required this.persetujuanData,
    this.persetujuanPada,
    required this.aktif,
  });
  @override
  Map<String, Expression> toColumns(bool nullToAbsent) {
    final map = <String, Expression>{};
    map['kecamatan'] = Variable<String>(kecamatan);
    map['diubah_pada'] = Variable<DateTime>(diubahPada);
    map['diubah_oleh'] = Variable<String>(diubahOleh);
    if (!nullToAbsent || seqServer != null) {
      map['seq_server'] = Variable<int>(seqServer);
    }
    map['id'] = Variable<String>(id);
    map['kode'] = Variable<String>(kode);
    map['nama'] = Variable<String>(nama);
    if (!nullToAbsent || nikSandi != null) {
      map['nik_sandi'] = Variable<String>(nikSandi);
    }
    if (!nullToAbsent || nikIndeks != null) {
      map['nik_indeks'] = Variable<String>(nikIndeks);
    }
    if (!nullToAbsent || teleponSandi != null) {
      map['telepon_sandi'] = Variable<String>(teleponSandi);
    }
    if (!nullToAbsent || bank != null) {
      map['bank'] = Variable<String>(bank);
    }
    if (!nullToAbsent || rekeningSandi != null) {
      map['rekening_sandi'] = Variable<String>(rekeningSandi);
    }
    if (!nullToAbsent || namaRekening != null) {
      map['nama_rekening'] = Variable<String>(namaRekening);
    }
    map['desa'] = Variable<String>(desa);
    if (!nullToAbsent || kelompokTani != null) {
      map['kelompok_tani'] = Variable<String>(kelompokTani);
    }
    map['persetujuan_data'] = Variable<bool>(persetujuanData);
    if (!nullToAbsent || persetujuanPada != null) {
      map['persetujuan_pada'] = Variable<DateTime>(persetujuanPada);
    }
    map['aktif'] = Variable<bool>(aktif);
    return map;
  }

  TabelPetaniCompanion toCompanion(bool nullToAbsent) {
    return TabelPetaniCompanion(
      kecamatan: Value(kecamatan),
      diubahPada: Value(diubahPada),
      diubahOleh: Value(diubahOleh),
      seqServer: seqServer == null && nullToAbsent
          ? const Value.absent()
          : Value(seqServer),
      id: Value(id),
      kode: Value(kode),
      nama: Value(nama),
      nikSandi: nikSandi == null && nullToAbsent
          ? const Value.absent()
          : Value(nikSandi),
      nikIndeks: nikIndeks == null && nullToAbsent
          ? const Value.absent()
          : Value(nikIndeks),
      teleponSandi: teleponSandi == null && nullToAbsent
          ? const Value.absent()
          : Value(teleponSandi),
      bank: bank == null && nullToAbsent ? const Value.absent() : Value(bank),
      rekeningSandi: rekeningSandi == null && nullToAbsent
          ? const Value.absent()
          : Value(rekeningSandi),
      namaRekening: namaRekening == null && nullToAbsent
          ? const Value.absent()
          : Value(namaRekening),
      desa: Value(desa),
      kelompokTani: kelompokTani == null && nullToAbsent
          ? const Value.absent()
          : Value(kelompokTani),
      persetujuanData: Value(persetujuanData),
      persetujuanPada: persetujuanPada == null && nullToAbsent
          ? const Value.absent()
          : Value(persetujuanPada),
      aktif: Value(aktif),
    );
  }

  factory BarisPetani.fromJson(
    Map<String, dynamic> json, {
    ValueSerializer? serializer,
  }) {
    serializer ??= driftRuntimeOptions.defaultSerializer;
    return BarisPetani(
      kecamatan: serializer.fromJson<String>(json['kecamatan']),
      diubahPada: serializer.fromJson<DateTime>(json['diubahPada']),
      diubahOleh: serializer.fromJson<String>(json['diubahOleh']),
      seqServer: serializer.fromJson<int?>(json['seqServer']),
      id: serializer.fromJson<String>(json['id']),
      kode: serializer.fromJson<String>(json['kode']),
      nama: serializer.fromJson<String>(json['nama']),
      nikSandi: serializer.fromJson<String?>(json['nikSandi']),
      nikIndeks: serializer.fromJson<String?>(json['nikIndeks']),
      teleponSandi: serializer.fromJson<String?>(json['teleponSandi']),
      bank: serializer.fromJson<String?>(json['bank']),
      rekeningSandi: serializer.fromJson<String?>(json['rekeningSandi']),
      namaRekening: serializer.fromJson<String?>(json['namaRekening']),
      desa: serializer.fromJson<String>(json['desa']),
      kelompokTani: serializer.fromJson<String?>(json['kelompokTani']),
      persetujuanData: serializer.fromJson<bool>(json['persetujuanData']),
      persetujuanPada: serializer.fromJson<DateTime?>(json['persetujuanPada']),
      aktif: serializer.fromJson<bool>(json['aktif']),
    );
  }
  @override
  Map<String, dynamic> toJson({ValueSerializer? serializer}) {
    serializer ??= driftRuntimeOptions.defaultSerializer;
    return <String, dynamic>{
      'kecamatan': serializer.toJson<String>(kecamatan),
      'diubahPada': serializer.toJson<DateTime>(diubahPada),
      'diubahOleh': serializer.toJson<String>(diubahOleh),
      'seqServer': serializer.toJson<int?>(seqServer),
      'id': serializer.toJson<String>(id),
      'kode': serializer.toJson<String>(kode),
      'nama': serializer.toJson<String>(nama),
      'nikSandi': serializer.toJson<String?>(nikSandi),
      'nikIndeks': serializer.toJson<String?>(nikIndeks),
      'teleponSandi': serializer.toJson<String?>(teleponSandi),
      'bank': serializer.toJson<String?>(bank),
      'rekeningSandi': serializer.toJson<String?>(rekeningSandi),
      'namaRekening': serializer.toJson<String?>(namaRekening),
      'desa': serializer.toJson<String>(desa),
      'kelompokTani': serializer.toJson<String?>(kelompokTani),
      'persetujuanData': serializer.toJson<bool>(persetujuanData),
      'persetujuanPada': serializer.toJson<DateTime?>(persetujuanPada),
      'aktif': serializer.toJson<bool>(aktif),
    };
  }

  BarisPetani copyWith({
    String? kecamatan,
    DateTime? diubahPada,
    String? diubahOleh,
    Value<int?> seqServer = const Value.absent(),
    String? id,
    String? kode,
    String? nama,
    Value<String?> nikSandi = const Value.absent(),
    Value<String?> nikIndeks = const Value.absent(),
    Value<String?> teleponSandi = const Value.absent(),
    Value<String?> bank = const Value.absent(),
    Value<String?> rekeningSandi = const Value.absent(),
    Value<String?> namaRekening = const Value.absent(),
    String? desa,
    Value<String?> kelompokTani = const Value.absent(),
    bool? persetujuanData,
    Value<DateTime?> persetujuanPada = const Value.absent(),
    bool? aktif,
  }) => BarisPetani(
    kecamatan: kecamatan ?? this.kecamatan,
    diubahPada: diubahPada ?? this.diubahPada,
    diubahOleh: diubahOleh ?? this.diubahOleh,
    seqServer: seqServer.present ? seqServer.value : this.seqServer,
    id: id ?? this.id,
    kode: kode ?? this.kode,
    nama: nama ?? this.nama,
    nikSandi: nikSandi.present ? nikSandi.value : this.nikSandi,
    nikIndeks: nikIndeks.present ? nikIndeks.value : this.nikIndeks,
    teleponSandi: teleponSandi.present ? teleponSandi.value : this.teleponSandi,
    bank: bank.present ? bank.value : this.bank,
    rekeningSandi: rekeningSandi.present
        ? rekeningSandi.value
        : this.rekeningSandi,
    namaRekening: namaRekening.present ? namaRekening.value : this.namaRekening,
    desa: desa ?? this.desa,
    kelompokTani: kelompokTani.present ? kelompokTani.value : this.kelompokTani,
    persetujuanData: persetujuanData ?? this.persetujuanData,
    persetujuanPada: persetujuanPada.present
        ? persetujuanPada.value
        : this.persetujuanPada,
    aktif: aktif ?? this.aktif,
  );
  BarisPetani copyWithCompanion(TabelPetaniCompanion data) {
    return BarisPetani(
      kecamatan: data.kecamatan.present ? data.kecamatan.value : this.kecamatan,
      diubahPada: data.diubahPada.present
          ? data.diubahPada.value
          : this.diubahPada,
      diubahOleh: data.diubahOleh.present
          ? data.diubahOleh.value
          : this.diubahOleh,
      seqServer: data.seqServer.present ? data.seqServer.value : this.seqServer,
      id: data.id.present ? data.id.value : this.id,
      kode: data.kode.present ? data.kode.value : this.kode,
      nama: data.nama.present ? data.nama.value : this.nama,
      nikSandi: data.nikSandi.present ? data.nikSandi.value : this.nikSandi,
      nikIndeks: data.nikIndeks.present ? data.nikIndeks.value : this.nikIndeks,
      teleponSandi: data.teleponSandi.present
          ? data.teleponSandi.value
          : this.teleponSandi,
      bank: data.bank.present ? data.bank.value : this.bank,
      rekeningSandi: data.rekeningSandi.present
          ? data.rekeningSandi.value
          : this.rekeningSandi,
      namaRekening: data.namaRekening.present
          ? data.namaRekening.value
          : this.namaRekening,
      desa: data.desa.present ? data.desa.value : this.desa,
      kelompokTani: data.kelompokTani.present
          ? data.kelompokTani.value
          : this.kelompokTani,
      persetujuanData: data.persetujuanData.present
          ? data.persetujuanData.value
          : this.persetujuanData,
      persetujuanPada: data.persetujuanPada.present
          ? data.persetujuanPada.value
          : this.persetujuanPada,
      aktif: data.aktif.present ? data.aktif.value : this.aktif,
    );
  }

  @override
  String toString() {
    return (StringBuffer('BarisPetani(')
          ..write('kecamatan: $kecamatan, ')
          ..write('diubahPada: $diubahPada, ')
          ..write('diubahOleh: $diubahOleh, ')
          ..write('seqServer: $seqServer, ')
          ..write('id: $id, ')
          ..write('kode: $kode, ')
          ..write('nama: $nama, ')
          ..write('nikSandi: $nikSandi, ')
          ..write('nikIndeks: $nikIndeks, ')
          ..write('teleponSandi: $teleponSandi, ')
          ..write('bank: $bank, ')
          ..write('rekeningSandi: $rekeningSandi, ')
          ..write('namaRekening: $namaRekening, ')
          ..write('desa: $desa, ')
          ..write('kelompokTani: $kelompokTani, ')
          ..write('persetujuanData: $persetujuanData, ')
          ..write('persetujuanPada: $persetujuanPada, ')
          ..write('aktif: $aktif')
          ..write(')'))
        .toString();
  }

  @override
  int get hashCode => Object.hash(
    kecamatan,
    diubahPada,
    diubahOleh,
    seqServer,
    id,
    kode,
    nama,
    nikSandi,
    nikIndeks,
    teleponSandi,
    bank,
    rekeningSandi,
    namaRekening,
    desa,
    kelompokTani,
    persetujuanData,
    persetujuanPada,
    aktif,
  );
  @override
  bool operator ==(Object other) =>
      identical(this, other) ||
      (other is BarisPetani &&
          other.kecamatan == this.kecamatan &&
          other.diubahPada == this.diubahPada &&
          other.diubahOleh == this.diubahOleh &&
          other.seqServer == this.seqServer &&
          other.id == this.id &&
          other.kode == this.kode &&
          other.nama == this.nama &&
          other.nikSandi == this.nikSandi &&
          other.nikIndeks == this.nikIndeks &&
          other.teleponSandi == this.teleponSandi &&
          other.bank == this.bank &&
          other.rekeningSandi == this.rekeningSandi &&
          other.namaRekening == this.namaRekening &&
          other.desa == this.desa &&
          other.kelompokTani == this.kelompokTani &&
          other.persetujuanData == this.persetujuanData &&
          other.persetujuanPada == this.persetujuanPada &&
          other.aktif == this.aktif);
}

class TabelPetaniCompanion extends UpdateCompanion<BarisPetani> {
  final Value<String> kecamatan;
  final Value<DateTime> diubahPada;
  final Value<String> diubahOleh;
  final Value<int?> seqServer;
  final Value<String> id;
  final Value<String> kode;
  final Value<String> nama;
  final Value<String?> nikSandi;
  final Value<String?> nikIndeks;
  final Value<String?> teleponSandi;
  final Value<String?> bank;
  final Value<String?> rekeningSandi;
  final Value<String?> namaRekening;
  final Value<String> desa;
  final Value<String?> kelompokTani;
  final Value<bool> persetujuanData;
  final Value<DateTime?> persetujuanPada;
  final Value<bool> aktif;
  final Value<int> rowid;
  const TabelPetaniCompanion({
    this.kecamatan = const Value.absent(),
    this.diubahPada = const Value.absent(),
    this.diubahOleh = const Value.absent(),
    this.seqServer = const Value.absent(),
    this.id = const Value.absent(),
    this.kode = const Value.absent(),
    this.nama = const Value.absent(),
    this.nikSandi = const Value.absent(),
    this.nikIndeks = const Value.absent(),
    this.teleponSandi = const Value.absent(),
    this.bank = const Value.absent(),
    this.rekeningSandi = const Value.absent(),
    this.namaRekening = const Value.absent(),
    this.desa = const Value.absent(),
    this.kelompokTani = const Value.absent(),
    this.persetujuanData = const Value.absent(),
    this.persetujuanPada = const Value.absent(),
    this.aktif = const Value.absent(),
    this.rowid = const Value.absent(),
  });
  TabelPetaniCompanion.insert({
    required String kecamatan,
    required DateTime diubahPada,
    required String diubahOleh,
    this.seqServer = const Value.absent(),
    required String id,
    required String kode,
    required String nama,
    this.nikSandi = const Value.absent(),
    this.nikIndeks = const Value.absent(),
    this.teleponSandi = const Value.absent(),
    this.bank = const Value.absent(),
    this.rekeningSandi = const Value.absent(),
    this.namaRekening = const Value.absent(),
    required String desa,
    this.kelompokTani = const Value.absent(),
    required bool persetujuanData,
    this.persetujuanPada = const Value.absent(),
    this.aktif = const Value.absent(),
    this.rowid = const Value.absent(),
  }) : kecamatan = Value(kecamatan),
       diubahPada = Value(diubahPada),
       diubahOleh = Value(diubahOleh),
       id = Value(id),
       kode = Value(kode),
       nama = Value(nama),
       desa = Value(desa),
       persetujuanData = Value(persetujuanData);
  static Insertable<BarisPetani> custom({
    Expression<String>? kecamatan,
    Expression<DateTime>? diubahPada,
    Expression<String>? diubahOleh,
    Expression<int>? seqServer,
    Expression<String>? id,
    Expression<String>? kode,
    Expression<String>? nama,
    Expression<String>? nikSandi,
    Expression<String>? nikIndeks,
    Expression<String>? teleponSandi,
    Expression<String>? bank,
    Expression<String>? rekeningSandi,
    Expression<String>? namaRekening,
    Expression<String>? desa,
    Expression<String>? kelompokTani,
    Expression<bool>? persetujuanData,
    Expression<DateTime>? persetujuanPada,
    Expression<bool>? aktif,
    Expression<int>? rowid,
  }) {
    return RawValuesInsertable({
      if (kecamatan != null) 'kecamatan': kecamatan,
      if (diubahPada != null) 'diubah_pada': diubahPada,
      if (diubahOleh != null) 'diubah_oleh': diubahOleh,
      if (seqServer != null) 'seq_server': seqServer,
      if (id != null) 'id': id,
      if (kode != null) 'kode': kode,
      if (nama != null) 'nama': nama,
      if (nikSandi != null) 'nik_sandi': nikSandi,
      if (nikIndeks != null) 'nik_indeks': nikIndeks,
      if (teleponSandi != null) 'telepon_sandi': teleponSandi,
      if (bank != null) 'bank': bank,
      if (rekeningSandi != null) 'rekening_sandi': rekeningSandi,
      if (namaRekening != null) 'nama_rekening': namaRekening,
      if (desa != null) 'desa': desa,
      if (kelompokTani != null) 'kelompok_tani': kelompokTani,
      if (persetujuanData != null) 'persetujuan_data': persetujuanData,
      if (persetujuanPada != null) 'persetujuan_pada': persetujuanPada,
      if (aktif != null) 'aktif': aktif,
      if (rowid != null) 'rowid': rowid,
    });
  }

  TabelPetaniCompanion copyWith({
    Value<String>? kecamatan,
    Value<DateTime>? diubahPada,
    Value<String>? diubahOleh,
    Value<int?>? seqServer,
    Value<String>? id,
    Value<String>? kode,
    Value<String>? nama,
    Value<String?>? nikSandi,
    Value<String?>? nikIndeks,
    Value<String?>? teleponSandi,
    Value<String?>? bank,
    Value<String?>? rekeningSandi,
    Value<String?>? namaRekening,
    Value<String>? desa,
    Value<String?>? kelompokTani,
    Value<bool>? persetujuanData,
    Value<DateTime?>? persetujuanPada,
    Value<bool>? aktif,
    Value<int>? rowid,
  }) {
    return TabelPetaniCompanion(
      kecamatan: kecamatan ?? this.kecamatan,
      diubahPada: diubahPada ?? this.diubahPada,
      diubahOleh: diubahOleh ?? this.diubahOleh,
      seqServer: seqServer ?? this.seqServer,
      id: id ?? this.id,
      kode: kode ?? this.kode,
      nama: nama ?? this.nama,
      nikSandi: nikSandi ?? this.nikSandi,
      nikIndeks: nikIndeks ?? this.nikIndeks,
      teleponSandi: teleponSandi ?? this.teleponSandi,
      bank: bank ?? this.bank,
      rekeningSandi: rekeningSandi ?? this.rekeningSandi,
      namaRekening: namaRekening ?? this.namaRekening,
      desa: desa ?? this.desa,
      kelompokTani: kelompokTani ?? this.kelompokTani,
      persetujuanData: persetujuanData ?? this.persetujuanData,
      persetujuanPada: persetujuanPada ?? this.persetujuanPada,
      aktif: aktif ?? this.aktif,
      rowid: rowid ?? this.rowid,
    );
  }

  @override
  Map<String, Expression> toColumns(bool nullToAbsent) {
    final map = <String, Expression>{};
    if (kecamatan.present) {
      map['kecamatan'] = Variable<String>(kecamatan.value);
    }
    if (diubahPada.present) {
      map['diubah_pada'] = Variable<DateTime>(diubahPada.value);
    }
    if (diubahOleh.present) {
      map['diubah_oleh'] = Variable<String>(diubahOleh.value);
    }
    if (seqServer.present) {
      map['seq_server'] = Variable<int>(seqServer.value);
    }
    if (id.present) {
      map['id'] = Variable<String>(id.value);
    }
    if (kode.present) {
      map['kode'] = Variable<String>(kode.value);
    }
    if (nama.present) {
      map['nama'] = Variable<String>(nama.value);
    }
    if (nikSandi.present) {
      map['nik_sandi'] = Variable<String>(nikSandi.value);
    }
    if (nikIndeks.present) {
      map['nik_indeks'] = Variable<String>(nikIndeks.value);
    }
    if (teleponSandi.present) {
      map['telepon_sandi'] = Variable<String>(teleponSandi.value);
    }
    if (bank.present) {
      map['bank'] = Variable<String>(bank.value);
    }
    if (rekeningSandi.present) {
      map['rekening_sandi'] = Variable<String>(rekeningSandi.value);
    }
    if (namaRekening.present) {
      map['nama_rekening'] = Variable<String>(namaRekening.value);
    }
    if (desa.present) {
      map['desa'] = Variable<String>(desa.value);
    }
    if (kelompokTani.present) {
      map['kelompok_tani'] = Variable<String>(kelompokTani.value);
    }
    if (persetujuanData.present) {
      map['persetujuan_data'] = Variable<bool>(persetujuanData.value);
    }
    if (persetujuanPada.present) {
      map['persetujuan_pada'] = Variable<DateTime>(persetujuanPada.value);
    }
    if (aktif.present) {
      map['aktif'] = Variable<bool>(aktif.value);
    }
    if (rowid.present) {
      map['rowid'] = Variable<int>(rowid.value);
    }
    return map;
  }

  @override
  String toString() {
    return (StringBuffer('TabelPetaniCompanion(')
          ..write('kecamatan: $kecamatan, ')
          ..write('diubahPada: $diubahPada, ')
          ..write('diubahOleh: $diubahOleh, ')
          ..write('seqServer: $seqServer, ')
          ..write('id: $id, ')
          ..write('kode: $kode, ')
          ..write('nama: $nama, ')
          ..write('nikSandi: $nikSandi, ')
          ..write('nikIndeks: $nikIndeks, ')
          ..write('teleponSandi: $teleponSandi, ')
          ..write('bank: $bank, ')
          ..write('rekeningSandi: $rekeningSandi, ')
          ..write('namaRekening: $namaRekening, ')
          ..write('desa: $desa, ')
          ..write('kelompokTani: $kelompokTani, ')
          ..write('persetujuanData: $persetujuanData, ')
          ..write('persetujuanPada: $persetujuanPada, ')
          ..write('aktif: $aktif, ')
          ..write('rowid: $rowid')
          ..write(')'))
        .toString();
  }
}

class $TabelLahanTable extends TabelLahan
    with TableInfo<$TabelLahanTable, BarisLahan> {
  @override
  final GeneratedDatabase attachedDatabase;
  final String? _alias;
  $TabelLahanTable(this.attachedDatabase, [this._alias]);
  static const VerificationMeta _kecamatanMeta = const VerificationMeta(
    'kecamatan',
  );
  @override
  late final GeneratedColumn<String> kecamatan = GeneratedColumn<String>(
    'kecamatan',
    aliasedName,
    false,
    type: DriftSqlType.string,
    requiredDuringInsert: true,
  );
  static const VerificationMeta _diubahPadaMeta = const VerificationMeta(
    'diubahPada',
  );
  @override
  late final GeneratedColumn<DateTime> diubahPada = GeneratedColumn<DateTime>(
    'diubah_pada',
    aliasedName,
    false,
    type: DriftSqlType.dateTime,
    requiredDuringInsert: true,
  );
  static const VerificationMeta _diubahOlehMeta = const VerificationMeta(
    'diubahOleh',
  );
  @override
  late final GeneratedColumn<String> diubahOleh = GeneratedColumn<String>(
    'diubah_oleh',
    aliasedName,
    false,
    type: DriftSqlType.string,
    requiredDuringInsert: true,
  );
  static const VerificationMeta _seqServerMeta = const VerificationMeta(
    'seqServer',
  );
  @override
  late final GeneratedColumn<int> seqServer = GeneratedColumn<int>(
    'seq_server',
    aliasedName,
    true,
    type: DriftSqlType.int,
    requiredDuringInsert: false,
  );
  static const VerificationMeta _idMeta = const VerificationMeta('id');
  @override
  late final GeneratedColumn<String> id = GeneratedColumn<String>(
    'id',
    aliasedName,
    false,
    type: DriftSqlType.string,
    requiredDuringInsert: true,
  );
  static const VerificationMeta _petaniIdMeta = const VerificationMeta(
    'petaniId',
  );
  @override
  late final GeneratedColumn<String> petaniId = GeneratedColumn<String>(
    'petani_id',
    aliasedName,
    false,
    type: DriftSqlType.string,
    requiredDuringInsert: true,
  );
  static const VerificationMeta _namaMeta = const VerificationMeta('nama');
  @override
  late final GeneratedColumn<String> nama = GeneratedColumn<String>(
    'nama',
    aliasedName,
    false,
    type: DriftSqlType.string,
    requiredDuringInsert: true,
  );
  static const VerificationMeta _desaMeta = const VerificationMeta('desa');
  @override
  late final GeneratedColumn<String> desa = GeneratedColumn<String>(
    'desa',
    aliasedName,
    false,
    type: DriftSqlType.string,
    requiredDuringInsert: true,
  );
  static const VerificationMeta _luasHaMeta = const VerificationMeta('luasHa');
  @override
  late final GeneratedColumn<double> luasHa = GeneratedColumn<double>(
    'luas_ha',
    aliasedName,
    false,
    type: DriftSqlType.double,
    requiredDuringInsert: true,
  );
  static const VerificationMeta _komoditasMeta = const VerificationMeta(
    'komoditas',
  );
  @override
  late final GeneratedColumn<String> komoditas = GeneratedColumn<String>(
    'komoditas',
    aliasedName,
    false,
    type: DriftSqlType.string,
    requiredDuringInsert: true,
  );
  static const VerificationMeta _jumlahPohonMeta = const VerificationMeta(
    'jumlahPohon',
  );
  @override
  late final GeneratedColumn<int> jumlahPohon = GeneratedColumn<int>(
    'jumlah_pohon',
    aliasedName,
    true,
    type: DriftSqlType.int,
    requiredDuringInsert: false,
  );
  static const VerificationMeta _aktifMeta = const VerificationMeta('aktif');
  @override
  late final GeneratedColumn<bool> aktif = GeneratedColumn<bool>(
    'aktif',
    aliasedName,
    false,
    type: DriftSqlType.bool,
    requiredDuringInsert: false,
    defaultConstraints: GeneratedColumn.constraintIsAlways(
      'CHECK ("aktif" IN (0, 1))',
    ),
    defaultValue: const Constant(true),
  );
  @override
  List<GeneratedColumn> get $columns => [
    kecamatan,
    diubahPada,
    diubahOleh,
    seqServer,
    id,
    petaniId,
    nama,
    desa,
    luasHa,
    komoditas,
    jumlahPohon,
    aktif,
  ];
  @override
  String get aliasedName => _alias ?? actualTableName;
  @override
  String get actualTableName => $name;
  static const String $name = 'lahan';
  @override
  VerificationContext validateIntegrity(
    Insertable<BarisLahan> instance, {
    bool isInserting = false,
  }) {
    final context = VerificationContext();
    final data = instance.toColumns(true);
    if (data.containsKey('kecamatan')) {
      context.handle(
        _kecamatanMeta,
        kecamatan.isAcceptableOrUnknown(data['kecamatan']!, _kecamatanMeta),
      );
    } else if (isInserting) {
      context.missing(_kecamatanMeta);
    }
    if (data.containsKey('diubah_pada')) {
      context.handle(
        _diubahPadaMeta,
        diubahPada.isAcceptableOrUnknown(data['diubah_pada']!, _diubahPadaMeta),
      );
    } else if (isInserting) {
      context.missing(_diubahPadaMeta);
    }
    if (data.containsKey('diubah_oleh')) {
      context.handle(
        _diubahOlehMeta,
        diubahOleh.isAcceptableOrUnknown(data['diubah_oleh']!, _diubahOlehMeta),
      );
    } else if (isInserting) {
      context.missing(_diubahOlehMeta);
    }
    if (data.containsKey('seq_server')) {
      context.handle(
        _seqServerMeta,
        seqServer.isAcceptableOrUnknown(data['seq_server']!, _seqServerMeta),
      );
    }
    if (data.containsKey('id')) {
      context.handle(_idMeta, id.isAcceptableOrUnknown(data['id']!, _idMeta));
    } else if (isInserting) {
      context.missing(_idMeta);
    }
    if (data.containsKey('petani_id')) {
      context.handle(
        _petaniIdMeta,
        petaniId.isAcceptableOrUnknown(data['petani_id']!, _petaniIdMeta),
      );
    } else if (isInserting) {
      context.missing(_petaniIdMeta);
    }
    if (data.containsKey('nama')) {
      context.handle(
        _namaMeta,
        nama.isAcceptableOrUnknown(data['nama']!, _namaMeta),
      );
    } else if (isInserting) {
      context.missing(_namaMeta);
    }
    if (data.containsKey('desa')) {
      context.handle(
        _desaMeta,
        desa.isAcceptableOrUnknown(data['desa']!, _desaMeta),
      );
    } else if (isInserting) {
      context.missing(_desaMeta);
    }
    if (data.containsKey('luas_ha')) {
      context.handle(
        _luasHaMeta,
        luasHa.isAcceptableOrUnknown(data['luas_ha']!, _luasHaMeta),
      );
    } else if (isInserting) {
      context.missing(_luasHaMeta);
    }
    if (data.containsKey('komoditas')) {
      context.handle(
        _komoditasMeta,
        komoditas.isAcceptableOrUnknown(data['komoditas']!, _komoditasMeta),
      );
    } else if (isInserting) {
      context.missing(_komoditasMeta);
    }
    if (data.containsKey('jumlah_pohon')) {
      context.handle(
        _jumlahPohonMeta,
        jumlahPohon.isAcceptableOrUnknown(
          data['jumlah_pohon']!,
          _jumlahPohonMeta,
        ),
      );
    }
    if (data.containsKey('aktif')) {
      context.handle(
        _aktifMeta,
        aktif.isAcceptableOrUnknown(data['aktif']!, _aktifMeta),
      );
    }
    return context;
  }

  @override
  Set<GeneratedColumn> get $primaryKey => {id};
  @override
  BarisLahan map(Map<String, dynamic> data, {String? tablePrefix}) {
    final effectivePrefix = tablePrefix != null ? '$tablePrefix.' : '';
    return BarisLahan(
      kecamatan: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}kecamatan'],
      )!,
      diubahPada: attachedDatabase.typeMapping.read(
        DriftSqlType.dateTime,
        data['${effectivePrefix}diubah_pada'],
      )!,
      diubahOleh: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}diubah_oleh'],
      )!,
      seqServer: attachedDatabase.typeMapping.read(
        DriftSqlType.int,
        data['${effectivePrefix}seq_server'],
      ),
      id: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}id'],
      )!,
      petaniId: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}petani_id'],
      )!,
      nama: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}nama'],
      )!,
      desa: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}desa'],
      )!,
      luasHa: attachedDatabase.typeMapping.read(
        DriftSqlType.double,
        data['${effectivePrefix}luas_ha'],
      )!,
      komoditas: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}komoditas'],
      )!,
      jumlahPohon: attachedDatabase.typeMapping.read(
        DriftSqlType.int,
        data['${effectivePrefix}jumlah_pohon'],
      ),
      aktif: attachedDatabase.typeMapping.read(
        DriftSqlType.bool,
        data['${effectivePrefix}aktif'],
      )!,
    );
  }

  @override
  $TabelLahanTable createAlias(String alias) {
    return $TabelLahanTable(attachedDatabase, alias);
  }
}

class BarisLahan extends DataClass implements Insertable<BarisLahan> {
  final String kecamatan;
  final DateTime diubahPada;
  final String diubahOleh;

  /// Nomor urut server terakhir yang diketahui (null = belum pernah sampai
  /// server). Dipakai sebagai `seqDasar` saat mengubah data master.
  final int? seqServer;
  final String id;
  final String petaniId;
  final String nama;
  final String desa;
  final double luasHa;
  final String komoditas;
  final int? jumlahPohon;
  final bool aktif;
  const BarisLahan({
    required this.kecamatan,
    required this.diubahPada,
    required this.diubahOleh,
    this.seqServer,
    required this.id,
    required this.petaniId,
    required this.nama,
    required this.desa,
    required this.luasHa,
    required this.komoditas,
    this.jumlahPohon,
    required this.aktif,
  });
  @override
  Map<String, Expression> toColumns(bool nullToAbsent) {
    final map = <String, Expression>{};
    map['kecamatan'] = Variable<String>(kecamatan);
    map['diubah_pada'] = Variable<DateTime>(diubahPada);
    map['diubah_oleh'] = Variable<String>(diubahOleh);
    if (!nullToAbsent || seqServer != null) {
      map['seq_server'] = Variable<int>(seqServer);
    }
    map['id'] = Variable<String>(id);
    map['petani_id'] = Variable<String>(petaniId);
    map['nama'] = Variable<String>(nama);
    map['desa'] = Variable<String>(desa);
    map['luas_ha'] = Variable<double>(luasHa);
    map['komoditas'] = Variable<String>(komoditas);
    if (!nullToAbsent || jumlahPohon != null) {
      map['jumlah_pohon'] = Variable<int>(jumlahPohon);
    }
    map['aktif'] = Variable<bool>(aktif);
    return map;
  }

  TabelLahanCompanion toCompanion(bool nullToAbsent) {
    return TabelLahanCompanion(
      kecamatan: Value(kecamatan),
      diubahPada: Value(diubahPada),
      diubahOleh: Value(diubahOleh),
      seqServer: seqServer == null && nullToAbsent
          ? const Value.absent()
          : Value(seqServer),
      id: Value(id),
      petaniId: Value(petaniId),
      nama: Value(nama),
      desa: Value(desa),
      luasHa: Value(luasHa),
      komoditas: Value(komoditas),
      jumlahPohon: jumlahPohon == null && nullToAbsent
          ? const Value.absent()
          : Value(jumlahPohon),
      aktif: Value(aktif),
    );
  }

  factory BarisLahan.fromJson(
    Map<String, dynamic> json, {
    ValueSerializer? serializer,
  }) {
    serializer ??= driftRuntimeOptions.defaultSerializer;
    return BarisLahan(
      kecamatan: serializer.fromJson<String>(json['kecamatan']),
      diubahPada: serializer.fromJson<DateTime>(json['diubahPada']),
      diubahOleh: serializer.fromJson<String>(json['diubahOleh']),
      seqServer: serializer.fromJson<int?>(json['seqServer']),
      id: serializer.fromJson<String>(json['id']),
      petaniId: serializer.fromJson<String>(json['petaniId']),
      nama: serializer.fromJson<String>(json['nama']),
      desa: serializer.fromJson<String>(json['desa']),
      luasHa: serializer.fromJson<double>(json['luasHa']),
      komoditas: serializer.fromJson<String>(json['komoditas']),
      jumlahPohon: serializer.fromJson<int?>(json['jumlahPohon']),
      aktif: serializer.fromJson<bool>(json['aktif']),
    );
  }
  @override
  Map<String, dynamic> toJson({ValueSerializer? serializer}) {
    serializer ??= driftRuntimeOptions.defaultSerializer;
    return <String, dynamic>{
      'kecamatan': serializer.toJson<String>(kecamatan),
      'diubahPada': serializer.toJson<DateTime>(diubahPada),
      'diubahOleh': serializer.toJson<String>(diubahOleh),
      'seqServer': serializer.toJson<int?>(seqServer),
      'id': serializer.toJson<String>(id),
      'petaniId': serializer.toJson<String>(petaniId),
      'nama': serializer.toJson<String>(nama),
      'desa': serializer.toJson<String>(desa),
      'luasHa': serializer.toJson<double>(luasHa),
      'komoditas': serializer.toJson<String>(komoditas),
      'jumlahPohon': serializer.toJson<int?>(jumlahPohon),
      'aktif': serializer.toJson<bool>(aktif),
    };
  }

  BarisLahan copyWith({
    String? kecamatan,
    DateTime? diubahPada,
    String? diubahOleh,
    Value<int?> seqServer = const Value.absent(),
    String? id,
    String? petaniId,
    String? nama,
    String? desa,
    double? luasHa,
    String? komoditas,
    Value<int?> jumlahPohon = const Value.absent(),
    bool? aktif,
  }) => BarisLahan(
    kecamatan: kecamatan ?? this.kecamatan,
    diubahPada: diubahPada ?? this.diubahPada,
    diubahOleh: diubahOleh ?? this.diubahOleh,
    seqServer: seqServer.present ? seqServer.value : this.seqServer,
    id: id ?? this.id,
    petaniId: petaniId ?? this.petaniId,
    nama: nama ?? this.nama,
    desa: desa ?? this.desa,
    luasHa: luasHa ?? this.luasHa,
    komoditas: komoditas ?? this.komoditas,
    jumlahPohon: jumlahPohon.present ? jumlahPohon.value : this.jumlahPohon,
    aktif: aktif ?? this.aktif,
  );
  BarisLahan copyWithCompanion(TabelLahanCompanion data) {
    return BarisLahan(
      kecamatan: data.kecamatan.present ? data.kecamatan.value : this.kecamatan,
      diubahPada: data.diubahPada.present
          ? data.diubahPada.value
          : this.diubahPada,
      diubahOleh: data.diubahOleh.present
          ? data.diubahOleh.value
          : this.diubahOleh,
      seqServer: data.seqServer.present ? data.seqServer.value : this.seqServer,
      id: data.id.present ? data.id.value : this.id,
      petaniId: data.petaniId.present ? data.petaniId.value : this.petaniId,
      nama: data.nama.present ? data.nama.value : this.nama,
      desa: data.desa.present ? data.desa.value : this.desa,
      luasHa: data.luasHa.present ? data.luasHa.value : this.luasHa,
      komoditas: data.komoditas.present ? data.komoditas.value : this.komoditas,
      jumlahPohon: data.jumlahPohon.present
          ? data.jumlahPohon.value
          : this.jumlahPohon,
      aktif: data.aktif.present ? data.aktif.value : this.aktif,
    );
  }

  @override
  String toString() {
    return (StringBuffer('BarisLahan(')
          ..write('kecamatan: $kecamatan, ')
          ..write('diubahPada: $diubahPada, ')
          ..write('diubahOleh: $diubahOleh, ')
          ..write('seqServer: $seqServer, ')
          ..write('id: $id, ')
          ..write('petaniId: $petaniId, ')
          ..write('nama: $nama, ')
          ..write('desa: $desa, ')
          ..write('luasHa: $luasHa, ')
          ..write('komoditas: $komoditas, ')
          ..write('jumlahPohon: $jumlahPohon, ')
          ..write('aktif: $aktif')
          ..write(')'))
        .toString();
  }

  @override
  int get hashCode => Object.hash(
    kecamatan,
    diubahPada,
    diubahOleh,
    seqServer,
    id,
    petaniId,
    nama,
    desa,
    luasHa,
    komoditas,
    jumlahPohon,
    aktif,
  );
  @override
  bool operator ==(Object other) =>
      identical(this, other) ||
      (other is BarisLahan &&
          other.kecamatan == this.kecamatan &&
          other.diubahPada == this.diubahPada &&
          other.diubahOleh == this.diubahOleh &&
          other.seqServer == this.seqServer &&
          other.id == this.id &&
          other.petaniId == this.petaniId &&
          other.nama == this.nama &&
          other.desa == this.desa &&
          other.luasHa == this.luasHa &&
          other.komoditas == this.komoditas &&
          other.jumlahPohon == this.jumlahPohon &&
          other.aktif == this.aktif);
}

class TabelLahanCompanion extends UpdateCompanion<BarisLahan> {
  final Value<String> kecamatan;
  final Value<DateTime> diubahPada;
  final Value<String> diubahOleh;
  final Value<int?> seqServer;
  final Value<String> id;
  final Value<String> petaniId;
  final Value<String> nama;
  final Value<String> desa;
  final Value<double> luasHa;
  final Value<String> komoditas;
  final Value<int?> jumlahPohon;
  final Value<bool> aktif;
  final Value<int> rowid;
  const TabelLahanCompanion({
    this.kecamatan = const Value.absent(),
    this.diubahPada = const Value.absent(),
    this.diubahOleh = const Value.absent(),
    this.seqServer = const Value.absent(),
    this.id = const Value.absent(),
    this.petaniId = const Value.absent(),
    this.nama = const Value.absent(),
    this.desa = const Value.absent(),
    this.luasHa = const Value.absent(),
    this.komoditas = const Value.absent(),
    this.jumlahPohon = const Value.absent(),
    this.aktif = const Value.absent(),
    this.rowid = const Value.absent(),
  });
  TabelLahanCompanion.insert({
    required String kecamatan,
    required DateTime diubahPada,
    required String diubahOleh,
    this.seqServer = const Value.absent(),
    required String id,
    required String petaniId,
    required String nama,
    required String desa,
    required double luasHa,
    required String komoditas,
    this.jumlahPohon = const Value.absent(),
    this.aktif = const Value.absent(),
    this.rowid = const Value.absent(),
  }) : kecamatan = Value(kecamatan),
       diubahPada = Value(diubahPada),
       diubahOleh = Value(diubahOleh),
       id = Value(id),
       petaniId = Value(petaniId),
       nama = Value(nama),
       desa = Value(desa),
       luasHa = Value(luasHa),
       komoditas = Value(komoditas);
  static Insertable<BarisLahan> custom({
    Expression<String>? kecamatan,
    Expression<DateTime>? diubahPada,
    Expression<String>? diubahOleh,
    Expression<int>? seqServer,
    Expression<String>? id,
    Expression<String>? petaniId,
    Expression<String>? nama,
    Expression<String>? desa,
    Expression<double>? luasHa,
    Expression<String>? komoditas,
    Expression<int>? jumlahPohon,
    Expression<bool>? aktif,
    Expression<int>? rowid,
  }) {
    return RawValuesInsertable({
      if (kecamatan != null) 'kecamatan': kecamatan,
      if (diubahPada != null) 'diubah_pada': diubahPada,
      if (diubahOleh != null) 'diubah_oleh': diubahOleh,
      if (seqServer != null) 'seq_server': seqServer,
      if (id != null) 'id': id,
      if (petaniId != null) 'petani_id': petaniId,
      if (nama != null) 'nama': nama,
      if (desa != null) 'desa': desa,
      if (luasHa != null) 'luas_ha': luasHa,
      if (komoditas != null) 'komoditas': komoditas,
      if (jumlahPohon != null) 'jumlah_pohon': jumlahPohon,
      if (aktif != null) 'aktif': aktif,
      if (rowid != null) 'rowid': rowid,
    });
  }

  TabelLahanCompanion copyWith({
    Value<String>? kecamatan,
    Value<DateTime>? diubahPada,
    Value<String>? diubahOleh,
    Value<int?>? seqServer,
    Value<String>? id,
    Value<String>? petaniId,
    Value<String>? nama,
    Value<String>? desa,
    Value<double>? luasHa,
    Value<String>? komoditas,
    Value<int?>? jumlahPohon,
    Value<bool>? aktif,
    Value<int>? rowid,
  }) {
    return TabelLahanCompanion(
      kecamatan: kecamatan ?? this.kecamatan,
      diubahPada: diubahPada ?? this.diubahPada,
      diubahOleh: diubahOleh ?? this.diubahOleh,
      seqServer: seqServer ?? this.seqServer,
      id: id ?? this.id,
      petaniId: petaniId ?? this.petaniId,
      nama: nama ?? this.nama,
      desa: desa ?? this.desa,
      luasHa: luasHa ?? this.luasHa,
      komoditas: komoditas ?? this.komoditas,
      jumlahPohon: jumlahPohon ?? this.jumlahPohon,
      aktif: aktif ?? this.aktif,
      rowid: rowid ?? this.rowid,
    );
  }

  @override
  Map<String, Expression> toColumns(bool nullToAbsent) {
    final map = <String, Expression>{};
    if (kecamatan.present) {
      map['kecamatan'] = Variable<String>(kecamatan.value);
    }
    if (diubahPada.present) {
      map['diubah_pada'] = Variable<DateTime>(diubahPada.value);
    }
    if (diubahOleh.present) {
      map['diubah_oleh'] = Variable<String>(diubahOleh.value);
    }
    if (seqServer.present) {
      map['seq_server'] = Variable<int>(seqServer.value);
    }
    if (id.present) {
      map['id'] = Variable<String>(id.value);
    }
    if (petaniId.present) {
      map['petani_id'] = Variable<String>(petaniId.value);
    }
    if (nama.present) {
      map['nama'] = Variable<String>(nama.value);
    }
    if (desa.present) {
      map['desa'] = Variable<String>(desa.value);
    }
    if (luasHa.present) {
      map['luas_ha'] = Variable<double>(luasHa.value);
    }
    if (komoditas.present) {
      map['komoditas'] = Variable<String>(komoditas.value);
    }
    if (jumlahPohon.present) {
      map['jumlah_pohon'] = Variable<int>(jumlahPohon.value);
    }
    if (aktif.present) {
      map['aktif'] = Variable<bool>(aktif.value);
    }
    if (rowid.present) {
      map['rowid'] = Variable<int>(rowid.value);
    }
    return map;
  }

  @override
  String toString() {
    return (StringBuffer('TabelLahanCompanion(')
          ..write('kecamatan: $kecamatan, ')
          ..write('diubahPada: $diubahPada, ')
          ..write('diubahOleh: $diubahOleh, ')
          ..write('seqServer: $seqServer, ')
          ..write('id: $id, ')
          ..write('petaniId: $petaniId, ')
          ..write('nama: $nama, ')
          ..write('desa: $desa, ')
          ..write('luasHa: $luasHa, ')
          ..write('komoditas: $komoditas, ')
          ..write('jumlahPohon: $jumlahPohon, ')
          ..write('aktif: $aktif, ')
          ..write('rowid: $rowid')
          ..write(')'))
        .toString();
  }
}

class $TabelPembelianTable extends TabelPembelian
    with TableInfo<$TabelPembelianTable, BarisPembelian> {
  @override
  final GeneratedDatabase attachedDatabase;
  final String? _alias;
  $TabelPembelianTable(this.attachedDatabase, [this._alias]);
  static const VerificationMeta _kecamatanMeta = const VerificationMeta(
    'kecamatan',
  );
  @override
  late final GeneratedColumn<String> kecamatan = GeneratedColumn<String>(
    'kecamatan',
    aliasedName,
    false,
    type: DriftSqlType.string,
    requiredDuringInsert: true,
  );
  static const VerificationMeta _diubahPadaMeta = const VerificationMeta(
    'diubahPada',
  );
  @override
  late final GeneratedColumn<DateTime> diubahPada = GeneratedColumn<DateTime>(
    'diubah_pada',
    aliasedName,
    false,
    type: DriftSqlType.dateTime,
    requiredDuringInsert: true,
  );
  static const VerificationMeta _diubahOlehMeta = const VerificationMeta(
    'diubahOleh',
  );
  @override
  late final GeneratedColumn<String> diubahOleh = GeneratedColumn<String>(
    'diubah_oleh',
    aliasedName,
    false,
    type: DriftSqlType.string,
    requiredDuringInsert: true,
  );
  static const VerificationMeta _seqServerMeta = const VerificationMeta(
    'seqServer',
  );
  @override
  late final GeneratedColumn<int> seqServer = GeneratedColumn<int>(
    'seq_server',
    aliasedName,
    true,
    type: DriftSqlType.int,
    requiredDuringInsert: false,
  );
  static const VerificationMeta _idMeta = const VerificationMeta('id');
  @override
  late final GeneratedColumn<String> id = GeneratedColumn<String>(
    'id',
    aliasedName,
    false,
    type: DriftSqlType.string,
    requiredDuringInsert: true,
  );
  static const VerificationMeta _noNotaMeta = const VerificationMeta('noNota');
  @override
  late final GeneratedColumn<String> noNota = GeneratedColumn<String>(
    'no_nota',
    aliasedName,
    false,
    type: DriftSqlType.string,
    requiredDuringInsert: true,
  );
  static const VerificationMeta _noNotaKertasMeta = const VerificationMeta(
    'noNotaKertas',
  );
  @override
  late final GeneratedColumn<String> noNotaKertas = GeneratedColumn<String>(
    'no_nota_kertas',
    aliasedName,
    true,
    type: DriftSqlType.string,
    requiredDuringInsert: false,
  );
  static const VerificationMeta _petaniIdMeta = const VerificationMeta(
    'petaniId',
  );
  @override
  late final GeneratedColumn<String> petaniId = GeneratedColumn<String>(
    'petani_id',
    aliasedName,
    false,
    type: DriftSqlType.string,
    requiredDuringInsert: true,
  );
  static const VerificationMeta _petaniKodeMeta = const VerificationMeta(
    'petaniKode',
  );
  @override
  late final GeneratedColumn<String> petaniKode = GeneratedColumn<String>(
    'petani_kode',
    aliasedName,
    false,
    type: DriftSqlType.string,
    requiredDuringInsert: true,
  );
  static const VerificationMeta _petaniNamaMeta = const VerificationMeta(
    'petaniNama',
  );
  @override
  late final GeneratedColumn<String> petaniNama = GeneratedColumn<String>(
    'petani_nama',
    aliasedName,
    false,
    type: DriftSqlType.string,
    requiredDuringInsert: true,
  );
  static const VerificationMeta _lahanIdMeta = const VerificationMeta(
    'lahanId',
  );
  @override
  late final GeneratedColumn<String> lahanId = GeneratedColumn<String>(
    'lahan_id',
    aliasedName,
    true,
    type: DriftSqlType.string,
    requiredDuringInsert: false,
  );
  static const VerificationMeta _desaMeta = const VerificationMeta('desa');
  @override
  late final GeneratedColumn<String> desa = GeneratedColumn<String>(
    'desa',
    aliasedName,
    false,
    type: DriftSqlType.string,
    requiredDuringInsert: true,
  );
  static const VerificationMeta _komoditasMeta = const VerificationMeta(
    'komoditas',
  );
  @override
  late final GeneratedColumn<String> komoditas = GeneratedColumn<String>(
    'komoditas',
    aliasedName,
    false,
    type: DriftSqlType.string,
    requiredDuringInsert: true,
  );
  static const VerificationMeta _gudangIdMeta = const VerificationMeta(
    'gudangId',
  );
  @override
  late final GeneratedColumn<String> gudangId = GeneratedColumn<String>(
    'gudang_id',
    aliasedName,
    false,
    type: DriftSqlType.string,
    requiredDuringInsert: true,
  );
  static const VerificationMeta _beratKotorKgMeta = const VerificationMeta(
    'beratKotorKg',
  );
  @override
  late final GeneratedColumn<double> beratKotorKg = GeneratedColumn<double>(
    'berat_kotor_kg',
    aliasedName,
    false,
    type: DriftSqlType.double,
    requiredDuringInsert: true,
  );
  static const VerificationMeta _potonganKgMeta = const VerificationMeta(
    'potonganKg',
  );
  @override
  late final GeneratedColumn<double> potonganKg = GeneratedColumn<double>(
    'potongan_kg',
    aliasedName,
    false,
    type: DriftSqlType.double,
    requiredDuringInsert: true,
  );
  static const VerificationMeta _beratBersihKgMeta = const VerificationMeta(
    'beratBersihKg',
  );
  @override
  late final GeneratedColumn<double> beratBersihKg = GeneratedColumn<double>(
    'berat_bersih_kg',
    aliasedName,
    false,
    type: DriftSqlType.double,
    requiredDuringInsert: true,
  );
  static const VerificationMeta _hargaPerKgMeta = const VerificationMeta(
    'hargaPerKg',
  );
  @override
  late final GeneratedColumn<int> hargaPerKg = GeneratedColumn<int>(
    'harga_per_kg',
    aliasedName,
    false,
    type: DriftSqlType.int,
    requiredDuringInsert: true,
  );
  static const VerificationMeta _totalRpMeta = const VerificationMeta(
    'totalRp',
  );
  @override
  late final GeneratedColumn<int> totalRp = GeneratedColumn<int>(
    'total_rp',
    aliasedName,
    false,
    type: DriftSqlType.int,
    requiredDuringInsert: true,
  );
  static const VerificationMeta _gradeMeta = const VerificationMeta('grade');
  @override
  late final GeneratedColumn<String> grade = GeneratedColumn<String>(
    'grade',
    aliasedName,
    true,
    type: DriftSqlType.string,
    requiredDuringInsert: false,
  );
  static const VerificationMeta _hargaIdMeta = const VerificationMeta(
    'hargaId',
  );
  @override
  late final GeneratedColumn<String> hargaId = GeneratedColumn<String>(
    'harga_id',
    aliasedName,
    true,
    type: DriftSqlType.string,
    requiredDuringInsert: false,
  );
  static const VerificationMeta _fotoSampelIdMeta = const VerificationMeta(
    'fotoSampelId',
  );
  @override
  late final GeneratedColumn<String> fotoSampelId = GeneratedColumn<String>(
    'foto_sampel_id',
    aliasedName,
    true,
    type: DriftSqlType.string,
    requiredDuringInsert: false,
  );
  static const VerificationMeta _durasiCatatDetikMeta = const VerificationMeta(
    'durasiCatatDetik',
  );
  @override
  late final GeneratedColumn<int> durasiCatatDetik = GeneratedColumn<int>(
    'durasi_catat_detik',
    aliasedName,
    false,
    type: DriftSqlType.int,
    requiredDuringInsert: true,
  );
  static const VerificationMeta _dicatatOlehKodeMeta = const VerificationMeta(
    'dicatatOlehKode',
  );
  @override
  late final GeneratedColumn<String> dicatatOlehKode = GeneratedColumn<String>(
    'dicatat_oleh_kode',
    aliasedName,
    false,
    type: DriftSqlType.string,
    requiredDuringInsert: true,
  );
  @override
  List<GeneratedColumn> get $columns => [
    kecamatan,
    diubahPada,
    diubahOleh,
    seqServer,
    id,
    noNota,
    noNotaKertas,
    petaniId,
    petaniKode,
    petaniNama,
    lahanId,
    desa,
    komoditas,
    gudangId,
    beratKotorKg,
    potonganKg,
    beratBersihKg,
    hargaPerKg,
    totalRp,
    grade,
    hargaId,
    fotoSampelId,
    durasiCatatDetik,
    dicatatOlehKode,
  ];
  @override
  String get aliasedName => _alias ?? actualTableName;
  @override
  String get actualTableName => $name;
  static const String $name = 'pembelian';
  @override
  VerificationContext validateIntegrity(
    Insertable<BarisPembelian> instance, {
    bool isInserting = false,
  }) {
    final context = VerificationContext();
    final data = instance.toColumns(true);
    if (data.containsKey('kecamatan')) {
      context.handle(
        _kecamatanMeta,
        kecamatan.isAcceptableOrUnknown(data['kecamatan']!, _kecamatanMeta),
      );
    } else if (isInserting) {
      context.missing(_kecamatanMeta);
    }
    if (data.containsKey('diubah_pada')) {
      context.handle(
        _diubahPadaMeta,
        diubahPada.isAcceptableOrUnknown(data['diubah_pada']!, _diubahPadaMeta),
      );
    } else if (isInserting) {
      context.missing(_diubahPadaMeta);
    }
    if (data.containsKey('diubah_oleh')) {
      context.handle(
        _diubahOlehMeta,
        diubahOleh.isAcceptableOrUnknown(data['diubah_oleh']!, _diubahOlehMeta),
      );
    } else if (isInserting) {
      context.missing(_diubahOlehMeta);
    }
    if (data.containsKey('seq_server')) {
      context.handle(
        _seqServerMeta,
        seqServer.isAcceptableOrUnknown(data['seq_server']!, _seqServerMeta),
      );
    }
    if (data.containsKey('id')) {
      context.handle(_idMeta, id.isAcceptableOrUnknown(data['id']!, _idMeta));
    } else if (isInserting) {
      context.missing(_idMeta);
    }
    if (data.containsKey('no_nota')) {
      context.handle(
        _noNotaMeta,
        noNota.isAcceptableOrUnknown(data['no_nota']!, _noNotaMeta),
      );
    } else if (isInserting) {
      context.missing(_noNotaMeta);
    }
    if (data.containsKey('no_nota_kertas')) {
      context.handle(
        _noNotaKertasMeta,
        noNotaKertas.isAcceptableOrUnknown(
          data['no_nota_kertas']!,
          _noNotaKertasMeta,
        ),
      );
    }
    if (data.containsKey('petani_id')) {
      context.handle(
        _petaniIdMeta,
        petaniId.isAcceptableOrUnknown(data['petani_id']!, _petaniIdMeta),
      );
    } else if (isInserting) {
      context.missing(_petaniIdMeta);
    }
    if (data.containsKey('petani_kode')) {
      context.handle(
        _petaniKodeMeta,
        petaniKode.isAcceptableOrUnknown(data['petani_kode']!, _petaniKodeMeta),
      );
    } else if (isInserting) {
      context.missing(_petaniKodeMeta);
    }
    if (data.containsKey('petani_nama')) {
      context.handle(
        _petaniNamaMeta,
        petaniNama.isAcceptableOrUnknown(data['petani_nama']!, _petaniNamaMeta),
      );
    } else if (isInserting) {
      context.missing(_petaniNamaMeta);
    }
    if (data.containsKey('lahan_id')) {
      context.handle(
        _lahanIdMeta,
        lahanId.isAcceptableOrUnknown(data['lahan_id']!, _lahanIdMeta),
      );
    }
    if (data.containsKey('desa')) {
      context.handle(
        _desaMeta,
        desa.isAcceptableOrUnknown(data['desa']!, _desaMeta),
      );
    } else if (isInserting) {
      context.missing(_desaMeta);
    }
    if (data.containsKey('komoditas')) {
      context.handle(
        _komoditasMeta,
        komoditas.isAcceptableOrUnknown(data['komoditas']!, _komoditasMeta),
      );
    } else if (isInserting) {
      context.missing(_komoditasMeta);
    }
    if (data.containsKey('gudang_id')) {
      context.handle(
        _gudangIdMeta,
        gudangId.isAcceptableOrUnknown(data['gudang_id']!, _gudangIdMeta),
      );
    } else if (isInserting) {
      context.missing(_gudangIdMeta);
    }
    if (data.containsKey('berat_kotor_kg')) {
      context.handle(
        _beratKotorKgMeta,
        beratKotorKg.isAcceptableOrUnknown(
          data['berat_kotor_kg']!,
          _beratKotorKgMeta,
        ),
      );
    } else if (isInserting) {
      context.missing(_beratKotorKgMeta);
    }
    if (data.containsKey('potongan_kg')) {
      context.handle(
        _potonganKgMeta,
        potonganKg.isAcceptableOrUnknown(data['potongan_kg']!, _potonganKgMeta),
      );
    } else if (isInserting) {
      context.missing(_potonganKgMeta);
    }
    if (data.containsKey('berat_bersih_kg')) {
      context.handle(
        _beratBersihKgMeta,
        beratBersihKg.isAcceptableOrUnknown(
          data['berat_bersih_kg']!,
          _beratBersihKgMeta,
        ),
      );
    } else if (isInserting) {
      context.missing(_beratBersihKgMeta);
    }
    if (data.containsKey('harga_per_kg')) {
      context.handle(
        _hargaPerKgMeta,
        hargaPerKg.isAcceptableOrUnknown(
          data['harga_per_kg']!,
          _hargaPerKgMeta,
        ),
      );
    } else if (isInserting) {
      context.missing(_hargaPerKgMeta);
    }
    if (data.containsKey('total_rp')) {
      context.handle(
        _totalRpMeta,
        totalRp.isAcceptableOrUnknown(data['total_rp']!, _totalRpMeta),
      );
    } else if (isInserting) {
      context.missing(_totalRpMeta);
    }
    if (data.containsKey('grade')) {
      context.handle(
        _gradeMeta,
        grade.isAcceptableOrUnknown(data['grade']!, _gradeMeta),
      );
    }
    if (data.containsKey('harga_id')) {
      context.handle(
        _hargaIdMeta,
        hargaId.isAcceptableOrUnknown(data['harga_id']!, _hargaIdMeta),
      );
    }
    if (data.containsKey('foto_sampel_id')) {
      context.handle(
        _fotoSampelIdMeta,
        fotoSampelId.isAcceptableOrUnknown(
          data['foto_sampel_id']!,
          _fotoSampelIdMeta,
        ),
      );
    }
    if (data.containsKey('durasi_catat_detik')) {
      context.handle(
        _durasiCatatDetikMeta,
        durasiCatatDetik.isAcceptableOrUnknown(
          data['durasi_catat_detik']!,
          _durasiCatatDetikMeta,
        ),
      );
    } else if (isInserting) {
      context.missing(_durasiCatatDetikMeta);
    }
    if (data.containsKey('dicatat_oleh_kode')) {
      context.handle(
        _dicatatOlehKodeMeta,
        dicatatOlehKode.isAcceptableOrUnknown(
          data['dicatat_oleh_kode']!,
          _dicatatOlehKodeMeta,
        ),
      );
    } else if (isInserting) {
      context.missing(_dicatatOlehKodeMeta);
    }
    return context;
  }

  @override
  Set<GeneratedColumn> get $primaryKey => {id};
  @override
  BarisPembelian map(Map<String, dynamic> data, {String? tablePrefix}) {
    final effectivePrefix = tablePrefix != null ? '$tablePrefix.' : '';
    return BarisPembelian(
      kecamatan: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}kecamatan'],
      )!,
      diubahPada: attachedDatabase.typeMapping.read(
        DriftSqlType.dateTime,
        data['${effectivePrefix}diubah_pada'],
      )!,
      diubahOleh: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}diubah_oleh'],
      )!,
      seqServer: attachedDatabase.typeMapping.read(
        DriftSqlType.int,
        data['${effectivePrefix}seq_server'],
      ),
      id: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}id'],
      )!,
      noNota: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}no_nota'],
      )!,
      noNotaKertas: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}no_nota_kertas'],
      ),
      petaniId: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}petani_id'],
      )!,
      petaniKode: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}petani_kode'],
      )!,
      petaniNama: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}petani_nama'],
      )!,
      lahanId: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}lahan_id'],
      ),
      desa: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}desa'],
      )!,
      komoditas: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}komoditas'],
      )!,
      gudangId: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}gudang_id'],
      )!,
      beratKotorKg: attachedDatabase.typeMapping.read(
        DriftSqlType.double,
        data['${effectivePrefix}berat_kotor_kg'],
      )!,
      potonganKg: attachedDatabase.typeMapping.read(
        DriftSqlType.double,
        data['${effectivePrefix}potongan_kg'],
      )!,
      beratBersihKg: attachedDatabase.typeMapping.read(
        DriftSqlType.double,
        data['${effectivePrefix}berat_bersih_kg'],
      )!,
      hargaPerKg: attachedDatabase.typeMapping.read(
        DriftSqlType.int,
        data['${effectivePrefix}harga_per_kg'],
      )!,
      totalRp: attachedDatabase.typeMapping.read(
        DriftSqlType.int,
        data['${effectivePrefix}total_rp'],
      )!,
      grade: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}grade'],
      ),
      hargaId: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}harga_id'],
      ),
      fotoSampelId: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}foto_sampel_id'],
      ),
      durasiCatatDetik: attachedDatabase.typeMapping.read(
        DriftSqlType.int,
        data['${effectivePrefix}durasi_catat_detik'],
      )!,
      dicatatOlehKode: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}dicatat_oleh_kode'],
      )!,
    );
  }

  @override
  $TabelPembelianTable createAlias(String alias) {
    return $TabelPembelianTable(attachedDatabase, alias);
  }
}

class BarisPembelian extends DataClass implements Insertable<BarisPembelian> {
  final String kecamatan;
  final DateTime diubahPada;
  final String diubahOleh;

  /// Nomor urut server terakhir yang diketahui (null = belum pernah sampai
  /// server). Dipakai sebagai `seqDasar` saat mengubah data master.
  final int? seqServer;
  final String id;
  final String noNota;

  /// Nomor nota kertas selama uji paralel (AC iterasi 1: ≥ 98% cocok).
  final String? noNotaKertas;
  final String petaniId;
  final String petaniKode;
  final String petaniNama;
  final String? lahanId;
  final String desa;
  final String komoditas;
  final String gudangId;
  final double beratKotorKg;
  final double potonganKg;
  final double beratBersihKg;
  final int hargaPerKg;
  final int totalRp;

  /// Grade sesuai standar grading (F7) dan harga yang dirujuk dari tabel
  /// harga (F13). Null untuk pembelian iterasi 1.
  final String? grade;
  final String? hargaId;
  final String? fotoSampelId;

  /// Lama pengisian formulir (N5 ≤ 3 menit), untuk pengukuran lapangan.
  final int durasiCatatDetik;
  final String dicatatOlehKode;
  const BarisPembelian({
    required this.kecamatan,
    required this.diubahPada,
    required this.diubahOleh,
    this.seqServer,
    required this.id,
    required this.noNota,
    this.noNotaKertas,
    required this.petaniId,
    required this.petaniKode,
    required this.petaniNama,
    this.lahanId,
    required this.desa,
    required this.komoditas,
    required this.gudangId,
    required this.beratKotorKg,
    required this.potonganKg,
    required this.beratBersihKg,
    required this.hargaPerKg,
    required this.totalRp,
    this.grade,
    this.hargaId,
    this.fotoSampelId,
    required this.durasiCatatDetik,
    required this.dicatatOlehKode,
  });
  @override
  Map<String, Expression> toColumns(bool nullToAbsent) {
    final map = <String, Expression>{};
    map['kecamatan'] = Variable<String>(kecamatan);
    map['diubah_pada'] = Variable<DateTime>(diubahPada);
    map['diubah_oleh'] = Variable<String>(diubahOleh);
    if (!nullToAbsent || seqServer != null) {
      map['seq_server'] = Variable<int>(seqServer);
    }
    map['id'] = Variable<String>(id);
    map['no_nota'] = Variable<String>(noNota);
    if (!nullToAbsent || noNotaKertas != null) {
      map['no_nota_kertas'] = Variable<String>(noNotaKertas);
    }
    map['petani_id'] = Variable<String>(petaniId);
    map['petani_kode'] = Variable<String>(petaniKode);
    map['petani_nama'] = Variable<String>(petaniNama);
    if (!nullToAbsent || lahanId != null) {
      map['lahan_id'] = Variable<String>(lahanId);
    }
    map['desa'] = Variable<String>(desa);
    map['komoditas'] = Variable<String>(komoditas);
    map['gudang_id'] = Variable<String>(gudangId);
    map['berat_kotor_kg'] = Variable<double>(beratKotorKg);
    map['potongan_kg'] = Variable<double>(potonganKg);
    map['berat_bersih_kg'] = Variable<double>(beratBersihKg);
    map['harga_per_kg'] = Variable<int>(hargaPerKg);
    map['total_rp'] = Variable<int>(totalRp);
    if (!nullToAbsent || grade != null) {
      map['grade'] = Variable<String>(grade);
    }
    if (!nullToAbsent || hargaId != null) {
      map['harga_id'] = Variable<String>(hargaId);
    }
    if (!nullToAbsent || fotoSampelId != null) {
      map['foto_sampel_id'] = Variable<String>(fotoSampelId);
    }
    map['durasi_catat_detik'] = Variable<int>(durasiCatatDetik);
    map['dicatat_oleh_kode'] = Variable<String>(dicatatOlehKode);
    return map;
  }

  TabelPembelianCompanion toCompanion(bool nullToAbsent) {
    return TabelPembelianCompanion(
      kecamatan: Value(kecamatan),
      diubahPada: Value(diubahPada),
      diubahOleh: Value(diubahOleh),
      seqServer: seqServer == null && nullToAbsent
          ? const Value.absent()
          : Value(seqServer),
      id: Value(id),
      noNota: Value(noNota),
      noNotaKertas: noNotaKertas == null && nullToAbsent
          ? const Value.absent()
          : Value(noNotaKertas),
      petaniId: Value(petaniId),
      petaniKode: Value(petaniKode),
      petaniNama: Value(petaniNama),
      lahanId: lahanId == null && nullToAbsent
          ? const Value.absent()
          : Value(lahanId),
      desa: Value(desa),
      komoditas: Value(komoditas),
      gudangId: Value(gudangId),
      beratKotorKg: Value(beratKotorKg),
      potonganKg: Value(potonganKg),
      beratBersihKg: Value(beratBersihKg),
      hargaPerKg: Value(hargaPerKg),
      totalRp: Value(totalRp),
      grade: grade == null && nullToAbsent
          ? const Value.absent()
          : Value(grade),
      hargaId: hargaId == null && nullToAbsent
          ? const Value.absent()
          : Value(hargaId),
      fotoSampelId: fotoSampelId == null && nullToAbsent
          ? const Value.absent()
          : Value(fotoSampelId),
      durasiCatatDetik: Value(durasiCatatDetik),
      dicatatOlehKode: Value(dicatatOlehKode),
    );
  }

  factory BarisPembelian.fromJson(
    Map<String, dynamic> json, {
    ValueSerializer? serializer,
  }) {
    serializer ??= driftRuntimeOptions.defaultSerializer;
    return BarisPembelian(
      kecamatan: serializer.fromJson<String>(json['kecamatan']),
      diubahPada: serializer.fromJson<DateTime>(json['diubahPada']),
      diubahOleh: serializer.fromJson<String>(json['diubahOleh']),
      seqServer: serializer.fromJson<int?>(json['seqServer']),
      id: serializer.fromJson<String>(json['id']),
      noNota: serializer.fromJson<String>(json['noNota']),
      noNotaKertas: serializer.fromJson<String?>(json['noNotaKertas']),
      petaniId: serializer.fromJson<String>(json['petaniId']),
      petaniKode: serializer.fromJson<String>(json['petaniKode']),
      petaniNama: serializer.fromJson<String>(json['petaniNama']),
      lahanId: serializer.fromJson<String?>(json['lahanId']),
      desa: serializer.fromJson<String>(json['desa']),
      komoditas: serializer.fromJson<String>(json['komoditas']),
      gudangId: serializer.fromJson<String>(json['gudangId']),
      beratKotorKg: serializer.fromJson<double>(json['beratKotorKg']),
      potonganKg: serializer.fromJson<double>(json['potonganKg']),
      beratBersihKg: serializer.fromJson<double>(json['beratBersihKg']),
      hargaPerKg: serializer.fromJson<int>(json['hargaPerKg']),
      totalRp: serializer.fromJson<int>(json['totalRp']),
      grade: serializer.fromJson<String?>(json['grade']),
      hargaId: serializer.fromJson<String?>(json['hargaId']),
      fotoSampelId: serializer.fromJson<String?>(json['fotoSampelId']),
      durasiCatatDetik: serializer.fromJson<int>(json['durasiCatatDetik']),
      dicatatOlehKode: serializer.fromJson<String>(json['dicatatOlehKode']),
    );
  }
  @override
  Map<String, dynamic> toJson({ValueSerializer? serializer}) {
    serializer ??= driftRuntimeOptions.defaultSerializer;
    return <String, dynamic>{
      'kecamatan': serializer.toJson<String>(kecamatan),
      'diubahPada': serializer.toJson<DateTime>(diubahPada),
      'diubahOleh': serializer.toJson<String>(diubahOleh),
      'seqServer': serializer.toJson<int?>(seqServer),
      'id': serializer.toJson<String>(id),
      'noNota': serializer.toJson<String>(noNota),
      'noNotaKertas': serializer.toJson<String?>(noNotaKertas),
      'petaniId': serializer.toJson<String>(petaniId),
      'petaniKode': serializer.toJson<String>(petaniKode),
      'petaniNama': serializer.toJson<String>(petaniNama),
      'lahanId': serializer.toJson<String?>(lahanId),
      'desa': serializer.toJson<String>(desa),
      'komoditas': serializer.toJson<String>(komoditas),
      'gudangId': serializer.toJson<String>(gudangId),
      'beratKotorKg': serializer.toJson<double>(beratKotorKg),
      'potonganKg': serializer.toJson<double>(potonganKg),
      'beratBersihKg': serializer.toJson<double>(beratBersihKg),
      'hargaPerKg': serializer.toJson<int>(hargaPerKg),
      'totalRp': serializer.toJson<int>(totalRp),
      'grade': serializer.toJson<String?>(grade),
      'hargaId': serializer.toJson<String?>(hargaId),
      'fotoSampelId': serializer.toJson<String?>(fotoSampelId),
      'durasiCatatDetik': serializer.toJson<int>(durasiCatatDetik),
      'dicatatOlehKode': serializer.toJson<String>(dicatatOlehKode),
    };
  }

  BarisPembelian copyWith({
    String? kecamatan,
    DateTime? diubahPada,
    String? diubahOleh,
    Value<int?> seqServer = const Value.absent(),
    String? id,
    String? noNota,
    Value<String?> noNotaKertas = const Value.absent(),
    String? petaniId,
    String? petaniKode,
    String? petaniNama,
    Value<String?> lahanId = const Value.absent(),
    String? desa,
    String? komoditas,
    String? gudangId,
    double? beratKotorKg,
    double? potonganKg,
    double? beratBersihKg,
    int? hargaPerKg,
    int? totalRp,
    Value<String?> grade = const Value.absent(),
    Value<String?> hargaId = const Value.absent(),
    Value<String?> fotoSampelId = const Value.absent(),
    int? durasiCatatDetik,
    String? dicatatOlehKode,
  }) => BarisPembelian(
    kecamatan: kecamatan ?? this.kecamatan,
    diubahPada: diubahPada ?? this.diubahPada,
    diubahOleh: diubahOleh ?? this.diubahOleh,
    seqServer: seqServer.present ? seqServer.value : this.seqServer,
    id: id ?? this.id,
    noNota: noNota ?? this.noNota,
    noNotaKertas: noNotaKertas.present ? noNotaKertas.value : this.noNotaKertas,
    petaniId: petaniId ?? this.petaniId,
    petaniKode: petaniKode ?? this.petaniKode,
    petaniNama: petaniNama ?? this.petaniNama,
    lahanId: lahanId.present ? lahanId.value : this.lahanId,
    desa: desa ?? this.desa,
    komoditas: komoditas ?? this.komoditas,
    gudangId: gudangId ?? this.gudangId,
    beratKotorKg: beratKotorKg ?? this.beratKotorKg,
    potonganKg: potonganKg ?? this.potonganKg,
    beratBersihKg: beratBersihKg ?? this.beratBersihKg,
    hargaPerKg: hargaPerKg ?? this.hargaPerKg,
    totalRp: totalRp ?? this.totalRp,
    grade: grade.present ? grade.value : this.grade,
    hargaId: hargaId.present ? hargaId.value : this.hargaId,
    fotoSampelId: fotoSampelId.present ? fotoSampelId.value : this.fotoSampelId,
    durasiCatatDetik: durasiCatatDetik ?? this.durasiCatatDetik,
    dicatatOlehKode: dicatatOlehKode ?? this.dicatatOlehKode,
  );
  BarisPembelian copyWithCompanion(TabelPembelianCompanion data) {
    return BarisPembelian(
      kecamatan: data.kecamatan.present ? data.kecamatan.value : this.kecamatan,
      diubahPada: data.diubahPada.present
          ? data.diubahPada.value
          : this.diubahPada,
      diubahOleh: data.diubahOleh.present
          ? data.diubahOleh.value
          : this.diubahOleh,
      seqServer: data.seqServer.present ? data.seqServer.value : this.seqServer,
      id: data.id.present ? data.id.value : this.id,
      noNota: data.noNota.present ? data.noNota.value : this.noNota,
      noNotaKertas: data.noNotaKertas.present
          ? data.noNotaKertas.value
          : this.noNotaKertas,
      petaniId: data.petaniId.present ? data.petaniId.value : this.petaniId,
      petaniKode: data.petaniKode.present
          ? data.petaniKode.value
          : this.petaniKode,
      petaniNama: data.petaniNama.present
          ? data.petaniNama.value
          : this.petaniNama,
      lahanId: data.lahanId.present ? data.lahanId.value : this.lahanId,
      desa: data.desa.present ? data.desa.value : this.desa,
      komoditas: data.komoditas.present ? data.komoditas.value : this.komoditas,
      gudangId: data.gudangId.present ? data.gudangId.value : this.gudangId,
      beratKotorKg: data.beratKotorKg.present
          ? data.beratKotorKg.value
          : this.beratKotorKg,
      potonganKg: data.potonganKg.present
          ? data.potonganKg.value
          : this.potonganKg,
      beratBersihKg: data.beratBersihKg.present
          ? data.beratBersihKg.value
          : this.beratBersihKg,
      hargaPerKg: data.hargaPerKg.present
          ? data.hargaPerKg.value
          : this.hargaPerKg,
      totalRp: data.totalRp.present ? data.totalRp.value : this.totalRp,
      grade: data.grade.present ? data.grade.value : this.grade,
      hargaId: data.hargaId.present ? data.hargaId.value : this.hargaId,
      fotoSampelId: data.fotoSampelId.present
          ? data.fotoSampelId.value
          : this.fotoSampelId,
      durasiCatatDetik: data.durasiCatatDetik.present
          ? data.durasiCatatDetik.value
          : this.durasiCatatDetik,
      dicatatOlehKode: data.dicatatOlehKode.present
          ? data.dicatatOlehKode.value
          : this.dicatatOlehKode,
    );
  }

  @override
  String toString() {
    return (StringBuffer('BarisPembelian(')
          ..write('kecamatan: $kecamatan, ')
          ..write('diubahPada: $diubahPada, ')
          ..write('diubahOleh: $diubahOleh, ')
          ..write('seqServer: $seqServer, ')
          ..write('id: $id, ')
          ..write('noNota: $noNota, ')
          ..write('noNotaKertas: $noNotaKertas, ')
          ..write('petaniId: $petaniId, ')
          ..write('petaniKode: $petaniKode, ')
          ..write('petaniNama: $petaniNama, ')
          ..write('lahanId: $lahanId, ')
          ..write('desa: $desa, ')
          ..write('komoditas: $komoditas, ')
          ..write('gudangId: $gudangId, ')
          ..write('beratKotorKg: $beratKotorKg, ')
          ..write('potonganKg: $potonganKg, ')
          ..write('beratBersihKg: $beratBersihKg, ')
          ..write('hargaPerKg: $hargaPerKg, ')
          ..write('totalRp: $totalRp, ')
          ..write('grade: $grade, ')
          ..write('hargaId: $hargaId, ')
          ..write('fotoSampelId: $fotoSampelId, ')
          ..write('durasiCatatDetik: $durasiCatatDetik, ')
          ..write('dicatatOlehKode: $dicatatOlehKode')
          ..write(')'))
        .toString();
  }

  @override
  int get hashCode => Object.hashAll([
    kecamatan,
    diubahPada,
    diubahOleh,
    seqServer,
    id,
    noNota,
    noNotaKertas,
    petaniId,
    petaniKode,
    petaniNama,
    lahanId,
    desa,
    komoditas,
    gudangId,
    beratKotorKg,
    potonganKg,
    beratBersihKg,
    hargaPerKg,
    totalRp,
    grade,
    hargaId,
    fotoSampelId,
    durasiCatatDetik,
    dicatatOlehKode,
  ]);
  @override
  bool operator ==(Object other) =>
      identical(this, other) ||
      (other is BarisPembelian &&
          other.kecamatan == this.kecamatan &&
          other.diubahPada == this.diubahPada &&
          other.diubahOleh == this.diubahOleh &&
          other.seqServer == this.seqServer &&
          other.id == this.id &&
          other.noNota == this.noNota &&
          other.noNotaKertas == this.noNotaKertas &&
          other.petaniId == this.petaniId &&
          other.petaniKode == this.petaniKode &&
          other.petaniNama == this.petaniNama &&
          other.lahanId == this.lahanId &&
          other.desa == this.desa &&
          other.komoditas == this.komoditas &&
          other.gudangId == this.gudangId &&
          other.beratKotorKg == this.beratKotorKg &&
          other.potonganKg == this.potonganKg &&
          other.beratBersihKg == this.beratBersihKg &&
          other.hargaPerKg == this.hargaPerKg &&
          other.totalRp == this.totalRp &&
          other.grade == this.grade &&
          other.hargaId == this.hargaId &&
          other.fotoSampelId == this.fotoSampelId &&
          other.durasiCatatDetik == this.durasiCatatDetik &&
          other.dicatatOlehKode == this.dicatatOlehKode);
}

class TabelPembelianCompanion extends UpdateCompanion<BarisPembelian> {
  final Value<String> kecamatan;
  final Value<DateTime> diubahPada;
  final Value<String> diubahOleh;
  final Value<int?> seqServer;
  final Value<String> id;
  final Value<String> noNota;
  final Value<String?> noNotaKertas;
  final Value<String> petaniId;
  final Value<String> petaniKode;
  final Value<String> petaniNama;
  final Value<String?> lahanId;
  final Value<String> desa;
  final Value<String> komoditas;
  final Value<String> gudangId;
  final Value<double> beratKotorKg;
  final Value<double> potonganKg;
  final Value<double> beratBersihKg;
  final Value<int> hargaPerKg;
  final Value<int> totalRp;
  final Value<String?> grade;
  final Value<String?> hargaId;
  final Value<String?> fotoSampelId;
  final Value<int> durasiCatatDetik;
  final Value<String> dicatatOlehKode;
  final Value<int> rowid;
  const TabelPembelianCompanion({
    this.kecamatan = const Value.absent(),
    this.diubahPada = const Value.absent(),
    this.diubahOleh = const Value.absent(),
    this.seqServer = const Value.absent(),
    this.id = const Value.absent(),
    this.noNota = const Value.absent(),
    this.noNotaKertas = const Value.absent(),
    this.petaniId = const Value.absent(),
    this.petaniKode = const Value.absent(),
    this.petaniNama = const Value.absent(),
    this.lahanId = const Value.absent(),
    this.desa = const Value.absent(),
    this.komoditas = const Value.absent(),
    this.gudangId = const Value.absent(),
    this.beratKotorKg = const Value.absent(),
    this.potonganKg = const Value.absent(),
    this.beratBersihKg = const Value.absent(),
    this.hargaPerKg = const Value.absent(),
    this.totalRp = const Value.absent(),
    this.grade = const Value.absent(),
    this.hargaId = const Value.absent(),
    this.fotoSampelId = const Value.absent(),
    this.durasiCatatDetik = const Value.absent(),
    this.dicatatOlehKode = const Value.absent(),
    this.rowid = const Value.absent(),
  });
  TabelPembelianCompanion.insert({
    required String kecamatan,
    required DateTime diubahPada,
    required String diubahOleh,
    this.seqServer = const Value.absent(),
    required String id,
    required String noNota,
    this.noNotaKertas = const Value.absent(),
    required String petaniId,
    required String petaniKode,
    required String petaniNama,
    this.lahanId = const Value.absent(),
    required String desa,
    required String komoditas,
    required String gudangId,
    required double beratKotorKg,
    required double potonganKg,
    required double beratBersihKg,
    required int hargaPerKg,
    required int totalRp,
    this.grade = const Value.absent(),
    this.hargaId = const Value.absent(),
    this.fotoSampelId = const Value.absent(),
    required int durasiCatatDetik,
    required String dicatatOlehKode,
    this.rowid = const Value.absent(),
  }) : kecamatan = Value(kecamatan),
       diubahPada = Value(diubahPada),
       diubahOleh = Value(diubahOleh),
       id = Value(id),
       noNota = Value(noNota),
       petaniId = Value(petaniId),
       petaniKode = Value(petaniKode),
       petaniNama = Value(petaniNama),
       desa = Value(desa),
       komoditas = Value(komoditas),
       gudangId = Value(gudangId),
       beratKotorKg = Value(beratKotorKg),
       potonganKg = Value(potonganKg),
       beratBersihKg = Value(beratBersihKg),
       hargaPerKg = Value(hargaPerKg),
       totalRp = Value(totalRp),
       durasiCatatDetik = Value(durasiCatatDetik),
       dicatatOlehKode = Value(dicatatOlehKode);
  static Insertable<BarisPembelian> custom({
    Expression<String>? kecamatan,
    Expression<DateTime>? diubahPada,
    Expression<String>? diubahOleh,
    Expression<int>? seqServer,
    Expression<String>? id,
    Expression<String>? noNota,
    Expression<String>? noNotaKertas,
    Expression<String>? petaniId,
    Expression<String>? petaniKode,
    Expression<String>? petaniNama,
    Expression<String>? lahanId,
    Expression<String>? desa,
    Expression<String>? komoditas,
    Expression<String>? gudangId,
    Expression<double>? beratKotorKg,
    Expression<double>? potonganKg,
    Expression<double>? beratBersihKg,
    Expression<int>? hargaPerKg,
    Expression<int>? totalRp,
    Expression<String>? grade,
    Expression<String>? hargaId,
    Expression<String>? fotoSampelId,
    Expression<int>? durasiCatatDetik,
    Expression<String>? dicatatOlehKode,
    Expression<int>? rowid,
  }) {
    return RawValuesInsertable({
      if (kecamatan != null) 'kecamatan': kecamatan,
      if (diubahPada != null) 'diubah_pada': diubahPada,
      if (diubahOleh != null) 'diubah_oleh': diubahOleh,
      if (seqServer != null) 'seq_server': seqServer,
      if (id != null) 'id': id,
      if (noNota != null) 'no_nota': noNota,
      if (noNotaKertas != null) 'no_nota_kertas': noNotaKertas,
      if (petaniId != null) 'petani_id': petaniId,
      if (petaniKode != null) 'petani_kode': petaniKode,
      if (petaniNama != null) 'petani_nama': petaniNama,
      if (lahanId != null) 'lahan_id': lahanId,
      if (desa != null) 'desa': desa,
      if (komoditas != null) 'komoditas': komoditas,
      if (gudangId != null) 'gudang_id': gudangId,
      if (beratKotorKg != null) 'berat_kotor_kg': beratKotorKg,
      if (potonganKg != null) 'potongan_kg': potonganKg,
      if (beratBersihKg != null) 'berat_bersih_kg': beratBersihKg,
      if (hargaPerKg != null) 'harga_per_kg': hargaPerKg,
      if (totalRp != null) 'total_rp': totalRp,
      if (grade != null) 'grade': grade,
      if (hargaId != null) 'harga_id': hargaId,
      if (fotoSampelId != null) 'foto_sampel_id': fotoSampelId,
      if (durasiCatatDetik != null) 'durasi_catat_detik': durasiCatatDetik,
      if (dicatatOlehKode != null) 'dicatat_oleh_kode': dicatatOlehKode,
      if (rowid != null) 'rowid': rowid,
    });
  }

  TabelPembelianCompanion copyWith({
    Value<String>? kecamatan,
    Value<DateTime>? diubahPada,
    Value<String>? diubahOleh,
    Value<int?>? seqServer,
    Value<String>? id,
    Value<String>? noNota,
    Value<String?>? noNotaKertas,
    Value<String>? petaniId,
    Value<String>? petaniKode,
    Value<String>? petaniNama,
    Value<String?>? lahanId,
    Value<String>? desa,
    Value<String>? komoditas,
    Value<String>? gudangId,
    Value<double>? beratKotorKg,
    Value<double>? potonganKg,
    Value<double>? beratBersihKg,
    Value<int>? hargaPerKg,
    Value<int>? totalRp,
    Value<String?>? grade,
    Value<String?>? hargaId,
    Value<String?>? fotoSampelId,
    Value<int>? durasiCatatDetik,
    Value<String>? dicatatOlehKode,
    Value<int>? rowid,
  }) {
    return TabelPembelianCompanion(
      kecamatan: kecamatan ?? this.kecamatan,
      diubahPada: diubahPada ?? this.diubahPada,
      diubahOleh: diubahOleh ?? this.diubahOleh,
      seqServer: seqServer ?? this.seqServer,
      id: id ?? this.id,
      noNota: noNota ?? this.noNota,
      noNotaKertas: noNotaKertas ?? this.noNotaKertas,
      petaniId: petaniId ?? this.petaniId,
      petaniKode: petaniKode ?? this.petaniKode,
      petaniNama: petaniNama ?? this.petaniNama,
      lahanId: lahanId ?? this.lahanId,
      desa: desa ?? this.desa,
      komoditas: komoditas ?? this.komoditas,
      gudangId: gudangId ?? this.gudangId,
      beratKotorKg: beratKotorKg ?? this.beratKotorKg,
      potonganKg: potonganKg ?? this.potonganKg,
      beratBersihKg: beratBersihKg ?? this.beratBersihKg,
      hargaPerKg: hargaPerKg ?? this.hargaPerKg,
      totalRp: totalRp ?? this.totalRp,
      grade: grade ?? this.grade,
      hargaId: hargaId ?? this.hargaId,
      fotoSampelId: fotoSampelId ?? this.fotoSampelId,
      durasiCatatDetik: durasiCatatDetik ?? this.durasiCatatDetik,
      dicatatOlehKode: dicatatOlehKode ?? this.dicatatOlehKode,
      rowid: rowid ?? this.rowid,
    );
  }

  @override
  Map<String, Expression> toColumns(bool nullToAbsent) {
    final map = <String, Expression>{};
    if (kecamatan.present) {
      map['kecamatan'] = Variable<String>(kecamatan.value);
    }
    if (diubahPada.present) {
      map['diubah_pada'] = Variable<DateTime>(diubahPada.value);
    }
    if (diubahOleh.present) {
      map['diubah_oleh'] = Variable<String>(diubahOleh.value);
    }
    if (seqServer.present) {
      map['seq_server'] = Variable<int>(seqServer.value);
    }
    if (id.present) {
      map['id'] = Variable<String>(id.value);
    }
    if (noNota.present) {
      map['no_nota'] = Variable<String>(noNota.value);
    }
    if (noNotaKertas.present) {
      map['no_nota_kertas'] = Variable<String>(noNotaKertas.value);
    }
    if (petaniId.present) {
      map['petani_id'] = Variable<String>(petaniId.value);
    }
    if (petaniKode.present) {
      map['petani_kode'] = Variable<String>(petaniKode.value);
    }
    if (petaniNama.present) {
      map['petani_nama'] = Variable<String>(petaniNama.value);
    }
    if (lahanId.present) {
      map['lahan_id'] = Variable<String>(lahanId.value);
    }
    if (desa.present) {
      map['desa'] = Variable<String>(desa.value);
    }
    if (komoditas.present) {
      map['komoditas'] = Variable<String>(komoditas.value);
    }
    if (gudangId.present) {
      map['gudang_id'] = Variable<String>(gudangId.value);
    }
    if (beratKotorKg.present) {
      map['berat_kotor_kg'] = Variable<double>(beratKotorKg.value);
    }
    if (potonganKg.present) {
      map['potongan_kg'] = Variable<double>(potonganKg.value);
    }
    if (beratBersihKg.present) {
      map['berat_bersih_kg'] = Variable<double>(beratBersihKg.value);
    }
    if (hargaPerKg.present) {
      map['harga_per_kg'] = Variable<int>(hargaPerKg.value);
    }
    if (totalRp.present) {
      map['total_rp'] = Variable<int>(totalRp.value);
    }
    if (grade.present) {
      map['grade'] = Variable<String>(grade.value);
    }
    if (hargaId.present) {
      map['harga_id'] = Variable<String>(hargaId.value);
    }
    if (fotoSampelId.present) {
      map['foto_sampel_id'] = Variable<String>(fotoSampelId.value);
    }
    if (durasiCatatDetik.present) {
      map['durasi_catat_detik'] = Variable<int>(durasiCatatDetik.value);
    }
    if (dicatatOlehKode.present) {
      map['dicatat_oleh_kode'] = Variable<String>(dicatatOlehKode.value);
    }
    if (rowid.present) {
      map['rowid'] = Variable<int>(rowid.value);
    }
    return map;
  }

  @override
  String toString() {
    return (StringBuffer('TabelPembelianCompanion(')
          ..write('kecamatan: $kecamatan, ')
          ..write('diubahPada: $diubahPada, ')
          ..write('diubahOleh: $diubahOleh, ')
          ..write('seqServer: $seqServer, ')
          ..write('id: $id, ')
          ..write('noNota: $noNota, ')
          ..write('noNotaKertas: $noNotaKertas, ')
          ..write('petaniId: $petaniId, ')
          ..write('petaniKode: $petaniKode, ')
          ..write('petaniNama: $petaniNama, ')
          ..write('lahanId: $lahanId, ')
          ..write('desa: $desa, ')
          ..write('komoditas: $komoditas, ')
          ..write('gudangId: $gudangId, ')
          ..write('beratKotorKg: $beratKotorKg, ')
          ..write('potonganKg: $potonganKg, ')
          ..write('beratBersihKg: $beratBersihKg, ')
          ..write('hargaPerKg: $hargaPerKg, ')
          ..write('totalRp: $totalRp, ')
          ..write('grade: $grade, ')
          ..write('hargaId: $hargaId, ')
          ..write('fotoSampelId: $fotoSampelId, ')
          ..write('durasiCatatDetik: $durasiCatatDetik, ')
          ..write('dicatatOlehKode: $dicatatOlehKode, ')
          ..write('rowid: $rowid')
          ..write(')'))
        .toString();
  }
}

class $TabelPembatalanTable extends TabelPembatalan
    with TableInfo<$TabelPembatalanTable, BarisPembatalan> {
  @override
  final GeneratedDatabase attachedDatabase;
  final String? _alias;
  $TabelPembatalanTable(this.attachedDatabase, [this._alias]);
  static const VerificationMeta _kecamatanMeta = const VerificationMeta(
    'kecamatan',
  );
  @override
  late final GeneratedColumn<String> kecamatan = GeneratedColumn<String>(
    'kecamatan',
    aliasedName,
    false,
    type: DriftSqlType.string,
    requiredDuringInsert: true,
  );
  static const VerificationMeta _diubahPadaMeta = const VerificationMeta(
    'diubahPada',
  );
  @override
  late final GeneratedColumn<DateTime> diubahPada = GeneratedColumn<DateTime>(
    'diubah_pada',
    aliasedName,
    false,
    type: DriftSqlType.dateTime,
    requiredDuringInsert: true,
  );
  static const VerificationMeta _diubahOlehMeta = const VerificationMeta(
    'diubahOleh',
  );
  @override
  late final GeneratedColumn<String> diubahOleh = GeneratedColumn<String>(
    'diubah_oleh',
    aliasedName,
    false,
    type: DriftSqlType.string,
    requiredDuringInsert: true,
  );
  static const VerificationMeta _seqServerMeta = const VerificationMeta(
    'seqServer',
  );
  @override
  late final GeneratedColumn<int> seqServer = GeneratedColumn<int>(
    'seq_server',
    aliasedName,
    true,
    type: DriftSqlType.int,
    requiredDuringInsert: false,
  );
  static const VerificationMeta _idMeta = const VerificationMeta('id');
  @override
  late final GeneratedColumn<String> id = GeneratedColumn<String>(
    'id',
    aliasedName,
    false,
    type: DriftSqlType.string,
    requiredDuringInsert: true,
  );
  static const VerificationMeta _alasanMeta = const VerificationMeta('alasan');
  @override
  late final GeneratedColumn<String> alasan = GeneratedColumn<String>(
    'alasan',
    aliasedName,
    false,
    type: DriftSqlType.string,
    requiredDuringInsert: true,
  );
  @override
  List<GeneratedColumn> get $columns => [
    kecamatan,
    diubahPada,
    diubahOleh,
    seqServer,
    id,
    alasan,
  ];
  @override
  String get aliasedName => _alias ?? actualTableName;
  @override
  String get actualTableName => $name;
  static const String $name = 'pembatalan';
  @override
  VerificationContext validateIntegrity(
    Insertable<BarisPembatalan> instance, {
    bool isInserting = false,
  }) {
    final context = VerificationContext();
    final data = instance.toColumns(true);
    if (data.containsKey('kecamatan')) {
      context.handle(
        _kecamatanMeta,
        kecamatan.isAcceptableOrUnknown(data['kecamatan']!, _kecamatanMeta),
      );
    } else if (isInserting) {
      context.missing(_kecamatanMeta);
    }
    if (data.containsKey('diubah_pada')) {
      context.handle(
        _diubahPadaMeta,
        diubahPada.isAcceptableOrUnknown(data['diubah_pada']!, _diubahPadaMeta),
      );
    } else if (isInserting) {
      context.missing(_diubahPadaMeta);
    }
    if (data.containsKey('diubah_oleh')) {
      context.handle(
        _diubahOlehMeta,
        diubahOleh.isAcceptableOrUnknown(data['diubah_oleh']!, _diubahOlehMeta),
      );
    } else if (isInserting) {
      context.missing(_diubahOlehMeta);
    }
    if (data.containsKey('seq_server')) {
      context.handle(
        _seqServerMeta,
        seqServer.isAcceptableOrUnknown(data['seq_server']!, _seqServerMeta),
      );
    }
    if (data.containsKey('id')) {
      context.handle(_idMeta, id.isAcceptableOrUnknown(data['id']!, _idMeta));
    } else if (isInserting) {
      context.missing(_idMeta);
    }
    if (data.containsKey('alasan')) {
      context.handle(
        _alasanMeta,
        alasan.isAcceptableOrUnknown(data['alasan']!, _alasanMeta),
      );
    } else if (isInserting) {
      context.missing(_alasanMeta);
    }
    return context;
  }

  @override
  Set<GeneratedColumn> get $primaryKey => {id};
  @override
  BarisPembatalan map(Map<String, dynamic> data, {String? tablePrefix}) {
    final effectivePrefix = tablePrefix != null ? '$tablePrefix.' : '';
    return BarisPembatalan(
      kecamatan: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}kecamatan'],
      )!,
      diubahPada: attachedDatabase.typeMapping.read(
        DriftSqlType.dateTime,
        data['${effectivePrefix}diubah_pada'],
      )!,
      diubahOleh: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}diubah_oleh'],
      )!,
      seqServer: attachedDatabase.typeMapping.read(
        DriftSqlType.int,
        data['${effectivePrefix}seq_server'],
      ),
      id: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}id'],
      )!,
      alasan: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}alasan'],
      )!,
    );
  }

  @override
  $TabelPembatalanTable createAlias(String alias) {
    return $TabelPembatalanTable(attachedDatabase, alias);
  }
}

class BarisPembatalan extends DataClass implements Insertable<BarisPembatalan> {
  final String kecamatan;
  final DateTime diubahPada;
  final String diubahOleh;

  /// Nomor urut server terakhir yang diketahui (null = belum pernah sampai
  /// server). Dipakai sebagai `seqDasar` saat mengubah data master.
  final int? seqServer;

  /// Sama dengan id pembelian: satu pembelian paling banyak satu pembatalan.
  final String id;
  final String alasan;
  const BarisPembatalan({
    required this.kecamatan,
    required this.diubahPada,
    required this.diubahOleh,
    this.seqServer,
    required this.id,
    required this.alasan,
  });
  @override
  Map<String, Expression> toColumns(bool nullToAbsent) {
    final map = <String, Expression>{};
    map['kecamatan'] = Variable<String>(kecamatan);
    map['diubah_pada'] = Variable<DateTime>(diubahPada);
    map['diubah_oleh'] = Variable<String>(diubahOleh);
    if (!nullToAbsent || seqServer != null) {
      map['seq_server'] = Variable<int>(seqServer);
    }
    map['id'] = Variable<String>(id);
    map['alasan'] = Variable<String>(alasan);
    return map;
  }

  TabelPembatalanCompanion toCompanion(bool nullToAbsent) {
    return TabelPembatalanCompanion(
      kecamatan: Value(kecamatan),
      diubahPada: Value(diubahPada),
      diubahOleh: Value(diubahOleh),
      seqServer: seqServer == null && nullToAbsent
          ? const Value.absent()
          : Value(seqServer),
      id: Value(id),
      alasan: Value(alasan),
    );
  }

  factory BarisPembatalan.fromJson(
    Map<String, dynamic> json, {
    ValueSerializer? serializer,
  }) {
    serializer ??= driftRuntimeOptions.defaultSerializer;
    return BarisPembatalan(
      kecamatan: serializer.fromJson<String>(json['kecamatan']),
      diubahPada: serializer.fromJson<DateTime>(json['diubahPada']),
      diubahOleh: serializer.fromJson<String>(json['diubahOleh']),
      seqServer: serializer.fromJson<int?>(json['seqServer']),
      id: serializer.fromJson<String>(json['id']),
      alasan: serializer.fromJson<String>(json['alasan']),
    );
  }
  @override
  Map<String, dynamic> toJson({ValueSerializer? serializer}) {
    serializer ??= driftRuntimeOptions.defaultSerializer;
    return <String, dynamic>{
      'kecamatan': serializer.toJson<String>(kecamatan),
      'diubahPada': serializer.toJson<DateTime>(diubahPada),
      'diubahOleh': serializer.toJson<String>(diubahOleh),
      'seqServer': serializer.toJson<int?>(seqServer),
      'id': serializer.toJson<String>(id),
      'alasan': serializer.toJson<String>(alasan),
    };
  }

  BarisPembatalan copyWith({
    String? kecamatan,
    DateTime? diubahPada,
    String? diubahOleh,
    Value<int?> seqServer = const Value.absent(),
    String? id,
    String? alasan,
  }) => BarisPembatalan(
    kecamatan: kecamatan ?? this.kecamatan,
    diubahPada: diubahPada ?? this.diubahPada,
    diubahOleh: diubahOleh ?? this.diubahOleh,
    seqServer: seqServer.present ? seqServer.value : this.seqServer,
    id: id ?? this.id,
    alasan: alasan ?? this.alasan,
  );
  BarisPembatalan copyWithCompanion(TabelPembatalanCompanion data) {
    return BarisPembatalan(
      kecamatan: data.kecamatan.present ? data.kecamatan.value : this.kecamatan,
      diubahPada: data.diubahPada.present
          ? data.diubahPada.value
          : this.diubahPada,
      diubahOleh: data.diubahOleh.present
          ? data.diubahOleh.value
          : this.diubahOleh,
      seqServer: data.seqServer.present ? data.seqServer.value : this.seqServer,
      id: data.id.present ? data.id.value : this.id,
      alasan: data.alasan.present ? data.alasan.value : this.alasan,
    );
  }

  @override
  String toString() {
    return (StringBuffer('BarisPembatalan(')
          ..write('kecamatan: $kecamatan, ')
          ..write('diubahPada: $diubahPada, ')
          ..write('diubahOleh: $diubahOleh, ')
          ..write('seqServer: $seqServer, ')
          ..write('id: $id, ')
          ..write('alasan: $alasan')
          ..write(')'))
        .toString();
  }

  @override
  int get hashCode =>
      Object.hash(kecamatan, diubahPada, diubahOleh, seqServer, id, alasan);
  @override
  bool operator ==(Object other) =>
      identical(this, other) ||
      (other is BarisPembatalan &&
          other.kecamatan == this.kecamatan &&
          other.diubahPada == this.diubahPada &&
          other.diubahOleh == this.diubahOleh &&
          other.seqServer == this.seqServer &&
          other.id == this.id &&
          other.alasan == this.alasan);
}

class TabelPembatalanCompanion extends UpdateCompanion<BarisPembatalan> {
  final Value<String> kecamatan;
  final Value<DateTime> diubahPada;
  final Value<String> diubahOleh;
  final Value<int?> seqServer;
  final Value<String> id;
  final Value<String> alasan;
  final Value<int> rowid;
  const TabelPembatalanCompanion({
    this.kecamatan = const Value.absent(),
    this.diubahPada = const Value.absent(),
    this.diubahOleh = const Value.absent(),
    this.seqServer = const Value.absent(),
    this.id = const Value.absent(),
    this.alasan = const Value.absent(),
    this.rowid = const Value.absent(),
  });
  TabelPembatalanCompanion.insert({
    required String kecamatan,
    required DateTime diubahPada,
    required String diubahOleh,
    this.seqServer = const Value.absent(),
    required String id,
    required String alasan,
    this.rowid = const Value.absent(),
  }) : kecamatan = Value(kecamatan),
       diubahPada = Value(diubahPada),
       diubahOleh = Value(diubahOleh),
       id = Value(id),
       alasan = Value(alasan);
  static Insertable<BarisPembatalan> custom({
    Expression<String>? kecamatan,
    Expression<DateTime>? diubahPada,
    Expression<String>? diubahOleh,
    Expression<int>? seqServer,
    Expression<String>? id,
    Expression<String>? alasan,
    Expression<int>? rowid,
  }) {
    return RawValuesInsertable({
      if (kecamatan != null) 'kecamatan': kecamatan,
      if (diubahPada != null) 'diubah_pada': diubahPada,
      if (diubahOleh != null) 'diubah_oleh': diubahOleh,
      if (seqServer != null) 'seq_server': seqServer,
      if (id != null) 'id': id,
      if (alasan != null) 'alasan': alasan,
      if (rowid != null) 'rowid': rowid,
    });
  }

  TabelPembatalanCompanion copyWith({
    Value<String>? kecamatan,
    Value<DateTime>? diubahPada,
    Value<String>? diubahOleh,
    Value<int?>? seqServer,
    Value<String>? id,
    Value<String>? alasan,
    Value<int>? rowid,
  }) {
    return TabelPembatalanCompanion(
      kecamatan: kecamatan ?? this.kecamatan,
      diubahPada: diubahPada ?? this.diubahPada,
      diubahOleh: diubahOleh ?? this.diubahOleh,
      seqServer: seqServer ?? this.seqServer,
      id: id ?? this.id,
      alasan: alasan ?? this.alasan,
      rowid: rowid ?? this.rowid,
    );
  }

  @override
  Map<String, Expression> toColumns(bool nullToAbsent) {
    final map = <String, Expression>{};
    if (kecamatan.present) {
      map['kecamatan'] = Variable<String>(kecamatan.value);
    }
    if (diubahPada.present) {
      map['diubah_pada'] = Variable<DateTime>(diubahPada.value);
    }
    if (diubahOleh.present) {
      map['diubah_oleh'] = Variable<String>(diubahOleh.value);
    }
    if (seqServer.present) {
      map['seq_server'] = Variable<int>(seqServer.value);
    }
    if (id.present) {
      map['id'] = Variable<String>(id.value);
    }
    if (alasan.present) {
      map['alasan'] = Variable<String>(alasan.value);
    }
    if (rowid.present) {
      map['rowid'] = Variable<int>(rowid.value);
    }
    return map;
  }

  @override
  String toString() {
    return (StringBuffer('TabelPembatalanCompanion(')
          ..write('kecamatan: $kecamatan, ')
          ..write('diubahPada: $diubahPada, ')
          ..write('diubahOleh: $diubahOleh, ')
          ..write('seqServer: $seqServer, ')
          ..write('id: $id, ')
          ..write('alasan: $alasan, ')
          ..write('rowid: $rowid')
          ..write(')'))
        .toString();
  }
}

class $TabelPenerimaanTable extends TabelPenerimaan
    with TableInfo<$TabelPenerimaanTable, BarisPenerimaan> {
  @override
  final GeneratedDatabase attachedDatabase;
  final String? _alias;
  $TabelPenerimaanTable(this.attachedDatabase, [this._alias]);
  static const VerificationMeta _kecamatanMeta = const VerificationMeta(
    'kecamatan',
  );
  @override
  late final GeneratedColumn<String> kecamatan = GeneratedColumn<String>(
    'kecamatan',
    aliasedName,
    false,
    type: DriftSqlType.string,
    requiredDuringInsert: true,
  );
  static const VerificationMeta _diubahPadaMeta = const VerificationMeta(
    'diubahPada',
  );
  @override
  late final GeneratedColumn<DateTime> diubahPada = GeneratedColumn<DateTime>(
    'diubah_pada',
    aliasedName,
    false,
    type: DriftSqlType.dateTime,
    requiredDuringInsert: true,
  );
  static const VerificationMeta _diubahOlehMeta = const VerificationMeta(
    'diubahOleh',
  );
  @override
  late final GeneratedColumn<String> diubahOleh = GeneratedColumn<String>(
    'diubah_oleh',
    aliasedName,
    false,
    type: DriftSqlType.string,
    requiredDuringInsert: true,
  );
  static const VerificationMeta _seqServerMeta = const VerificationMeta(
    'seqServer',
  );
  @override
  late final GeneratedColumn<int> seqServer = GeneratedColumn<int>(
    'seq_server',
    aliasedName,
    true,
    type: DriftSqlType.int,
    requiredDuringInsert: false,
  );
  static const VerificationMeta _idMeta = const VerificationMeta('id');
  @override
  late final GeneratedColumn<String> id = GeneratedColumn<String>(
    'id',
    aliasedName,
    false,
    type: DriftSqlType.string,
    requiredDuringInsert: true,
  );
  static const VerificationMeta _gudangIdMeta = const VerificationMeta(
    'gudangId',
  );
  @override
  late final GeneratedColumn<String> gudangId = GeneratedColumn<String>(
    'gudang_id',
    aliasedName,
    false,
    type: DriftSqlType.string,
    requiredDuringInsert: true,
  );
  static const VerificationMeta _komoditasMeta = const VerificationMeta(
    'komoditas',
  );
  @override
  late final GeneratedColumn<String> komoditas = GeneratedColumn<String>(
    'komoditas',
    aliasedName,
    false,
    type: DriftSqlType.string,
    requiredDuringInsert: true,
  );
  static const VerificationMeta _beratTerimaKgMeta = const VerificationMeta(
    'beratTerimaKg',
  );
  @override
  late final GeneratedColumn<double> beratTerimaKg = GeneratedColumn<double>(
    'berat_terima_kg',
    aliasedName,
    false,
    type: DriftSqlType.double,
    requiredDuringInsert: true,
  );
  static const VerificationMeta _selisihPersenMeta = const VerificationMeta(
    'selisihPersen',
  );
  @override
  late final GeneratedColumn<double> selisihPersen = GeneratedColumn<double>(
    'selisih_persen',
    aliasedName,
    false,
    type: DriftSqlType.double,
    requiredDuringInsert: true,
  );
  static const VerificationMeta _gradeGudangMeta = const VerificationMeta(
    'gradeGudang',
  );
  @override
  late final GeneratedColumn<String> gradeGudang = GeneratedColumn<String>(
    'grade_gudang',
    aliasedName,
    true,
    type: DriftSqlType.string,
    requiredDuringInsert: false,
  );
  @override
  List<GeneratedColumn> get $columns => [
    kecamatan,
    diubahPada,
    diubahOleh,
    seqServer,
    id,
    gudangId,
    komoditas,
    beratTerimaKg,
    selisihPersen,
    gradeGudang,
  ];
  @override
  String get aliasedName => _alias ?? actualTableName;
  @override
  String get actualTableName => $name;
  static const String $name = 'penerimaan';
  @override
  VerificationContext validateIntegrity(
    Insertable<BarisPenerimaan> instance, {
    bool isInserting = false,
  }) {
    final context = VerificationContext();
    final data = instance.toColumns(true);
    if (data.containsKey('kecamatan')) {
      context.handle(
        _kecamatanMeta,
        kecamatan.isAcceptableOrUnknown(data['kecamatan']!, _kecamatanMeta),
      );
    } else if (isInserting) {
      context.missing(_kecamatanMeta);
    }
    if (data.containsKey('diubah_pada')) {
      context.handle(
        _diubahPadaMeta,
        diubahPada.isAcceptableOrUnknown(data['diubah_pada']!, _diubahPadaMeta),
      );
    } else if (isInserting) {
      context.missing(_diubahPadaMeta);
    }
    if (data.containsKey('diubah_oleh')) {
      context.handle(
        _diubahOlehMeta,
        diubahOleh.isAcceptableOrUnknown(data['diubah_oleh']!, _diubahOlehMeta),
      );
    } else if (isInserting) {
      context.missing(_diubahOlehMeta);
    }
    if (data.containsKey('seq_server')) {
      context.handle(
        _seqServerMeta,
        seqServer.isAcceptableOrUnknown(data['seq_server']!, _seqServerMeta),
      );
    }
    if (data.containsKey('id')) {
      context.handle(_idMeta, id.isAcceptableOrUnknown(data['id']!, _idMeta));
    } else if (isInserting) {
      context.missing(_idMeta);
    }
    if (data.containsKey('gudang_id')) {
      context.handle(
        _gudangIdMeta,
        gudangId.isAcceptableOrUnknown(data['gudang_id']!, _gudangIdMeta),
      );
    } else if (isInserting) {
      context.missing(_gudangIdMeta);
    }
    if (data.containsKey('komoditas')) {
      context.handle(
        _komoditasMeta,
        komoditas.isAcceptableOrUnknown(data['komoditas']!, _komoditasMeta),
      );
    } else if (isInserting) {
      context.missing(_komoditasMeta);
    }
    if (data.containsKey('berat_terima_kg')) {
      context.handle(
        _beratTerimaKgMeta,
        beratTerimaKg.isAcceptableOrUnknown(
          data['berat_terima_kg']!,
          _beratTerimaKgMeta,
        ),
      );
    } else if (isInserting) {
      context.missing(_beratTerimaKgMeta);
    }
    if (data.containsKey('selisih_persen')) {
      context.handle(
        _selisihPersenMeta,
        selisihPersen.isAcceptableOrUnknown(
          data['selisih_persen']!,
          _selisihPersenMeta,
        ),
      );
    } else if (isInserting) {
      context.missing(_selisihPersenMeta);
    }
    if (data.containsKey('grade_gudang')) {
      context.handle(
        _gradeGudangMeta,
        gradeGudang.isAcceptableOrUnknown(
          data['grade_gudang']!,
          _gradeGudangMeta,
        ),
      );
    }
    return context;
  }

  @override
  Set<GeneratedColumn> get $primaryKey => {id};
  @override
  BarisPenerimaan map(Map<String, dynamic> data, {String? tablePrefix}) {
    final effectivePrefix = tablePrefix != null ? '$tablePrefix.' : '';
    return BarisPenerimaan(
      kecamatan: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}kecamatan'],
      )!,
      diubahPada: attachedDatabase.typeMapping.read(
        DriftSqlType.dateTime,
        data['${effectivePrefix}diubah_pada'],
      )!,
      diubahOleh: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}diubah_oleh'],
      )!,
      seqServer: attachedDatabase.typeMapping.read(
        DriftSqlType.int,
        data['${effectivePrefix}seq_server'],
      ),
      id: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}id'],
      )!,
      gudangId: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}gudang_id'],
      )!,
      komoditas: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}komoditas'],
      )!,
      beratTerimaKg: attachedDatabase.typeMapping.read(
        DriftSqlType.double,
        data['${effectivePrefix}berat_terima_kg'],
      )!,
      selisihPersen: attachedDatabase.typeMapping.read(
        DriftSqlType.double,
        data['${effectivePrefix}selisih_persen'],
      )!,
      gradeGudang: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}grade_gudang'],
      ),
    );
  }

  @override
  $TabelPenerimaanTable createAlias(String alias) {
    return $TabelPenerimaanTable(attachedDatabase, alias);
  }
}

class BarisPenerimaan extends DataClass implements Insertable<BarisPenerimaan> {
  final String kecamatan;
  final DateTime diubahPada;
  final String diubahOleh;

  /// Nomor urut server terakhir yang diketahui (null = belum pernah sampai
  /// server). Dipakai sebagai `seqDasar` saat mengubah data master.
  final int? seqServer;

  /// Sama dengan id pembelian yang diterima.
  final String id;
  final String gudangId;
  final String komoditas;
  final double beratTerimaKg;
  final double selisihPersen;

  /// Grade hasil cek ulang di gudang (F7, mitigasi R5).
  final String? gradeGudang;
  const BarisPenerimaan({
    required this.kecamatan,
    required this.diubahPada,
    required this.diubahOleh,
    this.seqServer,
    required this.id,
    required this.gudangId,
    required this.komoditas,
    required this.beratTerimaKg,
    required this.selisihPersen,
    this.gradeGudang,
  });
  @override
  Map<String, Expression> toColumns(bool nullToAbsent) {
    final map = <String, Expression>{};
    map['kecamatan'] = Variable<String>(kecamatan);
    map['diubah_pada'] = Variable<DateTime>(diubahPada);
    map['diubah_oleh'] = Variable<String>(diubahOleh);
    if (!nullToAbsent || seqServer != null) {
      map['seq_server'] = Variable<int>(seqServer);
    }
    map['id'] = Variable<String>(id);
    map['gudang_id'] = Variable<String>(gudangId);
    map['komoditas'] = Variable<String>(komoditas);
    map['berat_terima_kg'] = Variable<double>(beratTerimaKg);
    map['selisih_persen'] = Variable<double>(selisihPersen);
    if (!nullToAbsent || gradeGudang != null) {
      map['grade_gudang'] = Variable<String>(gradeGudang);
    }
    return map;
  }

  TabelPenerimaanCompanion toCompanion(bool nullToAbsent) {
    return TabelPenerimaanCompanion(
      kecamatan: Value(kecamatan),
      diubahPada: Value(diubahPada),
      diubahOleh: Value(diubahOleh),
      seqServer: seqServer == null && nullToAbsent
          ? const Value.absent()
          : Value(seqServer),
      id: Value(id),
      gudangId: Value(gudangId),
      komoditas: Value(komoditas),
      beratTerimaKg: Value(beratTerimaKg),
      selisihPersen: Value(selisihPersen),
      gradeGudang: gradeGudang == null && nullToAbsent
          ? const Value.absent()
          : Value(gradeGudang),
    );
  }

  factory BarisPenerimaan.fromJson(
    Map<String, dynamic> json, {
    ValueSerializer? serializer,
  }) {
    serializer ??= driftRuntimeOptions.defaultSerializer;
    return BarisPenerimaan(
      kecamatan: serializer.fromJson<String>(json['kecamatan']),
      diubahPada: serializer.fromJson<DateTime>(json['diubahPada']),
      diubahOleh: serializer.fromJson<String>(json['diubahOleh']),
      seqServer: serializer.fromJson<int?>(json['seqServer']),
      id: serializer.fromJson<String>(json['id']),
      gudangId: serializer.fromJson<String>(json['gudangId']),
      komoditas: serializer.fromJson<String>(json['komoditas']),
      beratTerimaKg: serializer.fromJson<double>(json['beratTerimaKg']),
      selisihPersen: serializer.fromJson<double>(json['selisihPersen']),
      gradeGudang: serializer.fromJson<String?>(json['gradeGudang']),
    );
  }
  @override
  Map<String, dynamic> toJson({ValueSerializer? serializer}) {
    serializer ??= driftRuntimeOptions.defaultSerializer;
    return <String, dynamic>{
      'kecamatan': serializer.toJson<String>(kecamatan),
      'diubahPada': serializer.toJson<DateTime>(diubahPada),
      'diubahOleh': serializer.toJson<String>(diubahOleh),
      'seqServer': serializer.toJson<int?>(seqServer),
      'id': serializer.toJson<String>(id),
      'gudangId': serializer.toJson<String>(gudangId),
      'komoditas': serializer.toJson<String>(komoditas),
      'beratTerimaKg': serializer.toJson<double>(beratTerimaKg),
      'selisihPersen': serializer.toJson<double>(selisihPersen),
      'gradeGudang': serializer.toJson<String?>(gradeGudang),
    };
  }

  BarisPenerimaan copyWith({
    String? kecamatan,
    DateTime? diubahPada,
    String? diubahOleh,
    Value<int?> seqServer = const Value.absent(),
    String? id,
    String? gudangId,
    String? komoditas,
    double? beratTerimaKg,
    double? selisihPersen,
    Value<String?> gradeGudang = const Value.absent(),
  }) => BarisPenerimaan(
    kecamatan: kecamatan ?? this.kecamatan,
    diubahPada: diubahPada ?? this.diubahPada,
    diubahOleh: diubahOleh ?? this.diubahOleh,
    seqServer: seqServer.present ? seqServer.value : this.seqServer,
    id: id ?? this.id,
    gudangId: gudangId ?? this.gudangId,
    komoditas: komoditas ?? this.komoditas,
    beratTerimaKg: beratTerimaKg ?? this.beratTerimaKg,
    selisihPersen: selisihPersen ?? this.selisihPersen,
    gradeGudang: gradeGudang.present ? gradeGudang.value : this.gradeGudang,
  );
  BarisPenerimaan copyWithCompanion(TabelPenerimaanCompanion data) {
    return BarisPenerimaan(
      kecamatan: data.kecamatan.present ? data.kecamatan.value : this.kecamatan,
      diubahPada: data.diubahPada.present
          ? data.diubahPada.value
          : this.diubahPada,
      diubahOleh: data.diubahOleh.present
          ? data.diubahOleh.value
          : this.diubahOleh,
      seqServer: data.seqServer.present ? data.seqServer.value : this.seqServer,
      id: data.id.present ? data.id.value : this.id,
      gudangId: data.gudangId.present ? data.gudangId.value : this.gudangId,
      komoditas: data.komoditas.present ? data.komoditas.value : this.komoditas,
      beratTerimaKg: data.beratTerimaKg.present
          ? data.beratTerimaKg.value
          : this.beratTerimaKg,
      selisihPersen: data.selisihPersen.present
          ? data.selisihPersen.value
          : this.selisihPersen,
      gradeGudang: data.gradeGudang.present
          ? data.gradeGudang.value
          : this.gradeGudang,
    );
  }

  @override
  String toString() {
    return (StringBuffer('BarisPenerimaan(')
          ..write('kecamatan: $kecamatan, ')
          ..write('diubahPada: $diubahPada, ')
          ..write('diubahOleh: $diubahOleh, ')
          ..write('seqServer: $seqServer, ')
          ..write('id: $id, ')
          ..write('gudangId: $gudangId, ')
          ..write('komoditas: $komoditas, ')
          ..write('beratTerimaKg: $beratTerimaKg, ')
          ..write('selisihPersen: $selisihPersen, ')
          ..write('gradeGudang: $gradeGudang')
          ..write(')'))
        .toString();
  }

  @override
  int get hashCode => Object.hash(
    kecamatan,
    diubahPada,
    diubahOleh,
    seqServer,
    id,
    gudangId,
    komoditas,
    beratTerimaKg,
    selisihPersen,
    gradeGudang,
  );
  @override
  bool operator ==(Object other) =>
      identical(this, other) ||
      (other is BarisPenerimaan &&
          other.kecamatan == this.kecamatan &&
          other.diubahPada == this.diubahPada &&
          other.diubahOleh == this.diubahOleh &&
          other.seqServer == this.seqServer &&
          other.id == this.id &&
          other.gudangId == this.gudangId &&
          other.komoditas == this.komoditas &&
          other.beratTerimaKg == this.beratTerimaKg &&
          other.selisihPersen == this.selisihPersen &&
          other.gradeGudang == this.gradeGudang);
}

class TabelPenerimaanCompanion extends UpdateCompanion<BarisPenerimaan> {
  final Value<String> kecamatan;
  final Value<DateTime> diubahPada;
  final Value<String> diubahOleh;
  final Value<int?> seqServer;
  final Value<String> id;
  final Value<String> gudangId;
  final Value<String> komoditas;
  final Value<double> beratTerimaKg;
  final Value<double> selisihPersen;
  final Value<String?> gradeGudang;
  final Value<int> rowid;
  const TabelPenerimaanCompanion({
    this.kecamatan = const Value.absent(),
    this.diubahPada = const Value.absent(),
    this.diubahOleh = const Value.absent(),
    this.seqServer = const Value.absent(),
    this.id = const Value.absent(),
    this.gudangId = const Value.absent(),
    this.komoditas = const Value.absent(),
    this.beratTerimaKg = const Value.absent(),
    this.selisihPersen = const Value.absent(),
    this.gradeGudang = const Value.absent(),
    this.rowid = const Value.absent(),
  });
  TabelPenerimaanCompanion.insert({
    required String kecamatan,
    required DateTime diubahPada,
    required String diubahOleh,
    this.seqServer = const Value.absent(),
    required String id,
    required String gudangId,
    required String komoditas,
    required double beratTerimaKg,
    required double selisihPersen,
    this.gradeGudang = const Value.absent(),
    this.rowid = const Value.absent(),
  }) : kecamatan = Value(kecamatan),
       diubahPada = Value(diubahPada),
       diubahOleh = Value(diubahOleh),
       id = Value(id),
       gudangId = Value(gudangId),
       komoditas = Value(komoditas),
       beratTerimaKg = Value(beratTerimaKg),
       selisihPersen = Value(selisihPersen);
  static Insertable<BarisPenerimaan> custom({
    Expression<String>? kecamatan,
    Expression<DateTime>? diubahPada,
    Expression<String>? diubahOleh,
    Expression<int>? seqServer,
    Expression<String>? id,
    Expression<String>? gudangId,
    Expression<String>? komoditas,
    Expression<double>? beratTerimaKg,
    Expression<double>? selisihPersen,
    Expression<String>? gradeGudang,
    Expression<int>? rowid,
  }) {
    return RawValuesInsertable({
      if (kecamatan != null) 'kecamatan': kecamatan,
      if (diubahPada != null) 'diubah_pada': diubahPada,
      if (diubahOleh != null) 'diubah_oleh': diubahOleh,
      if (seqServer != null) 'seq_server': seqServer,
      if (id != null) 'id': id,
      if (gudangId != null) 'gudang_id': gudangId,
      if (komoditas != null) 'komoditas': komoditas,
      if (beratTerimaKg != null) 'berat_terima_kg': beratTerimaKg,
      if (selisihPersen != null) 'selisih_persen': selisihPersen,
      if (gradeGudang != null) 'grade_gudang': gradeGudang,
      if (rowid != null) 'rowid': rowid,
    });
  }

  TabelPenerimaanCompanion copyWith({
    Value<String>? kecamatan,
    Value<DateTime>? diubahPada,
    Value<String>? diubahOleh,
    Value<int?>? seqServer,
    Value<String>? id,
    Value<String>? gudangId,
    Value<String>? komoditas,
    Value<double>? beratTerimaKg,
    Value<double>? selisihPersen,
    Value<String?>? gradeGudang,
    Value<int>? rowid,
  }) {
    return TabelPenerimaanCompanion(
      kecamatan: kecamatan ?? this.kecamatan,
      diubahPada: diubahPada ?? this.diubahPada,
      diubahOleh: diubahOleh ?? this.diubahOleh,
      seqServer: seqServer ?? this.seqServer,
      id: id ?? this.id,
      gudangId: gudangId ?? this.gudangId,
      komoditas: komoditas ?? this.komoditas,
      beratTerimaKg: beratTerimaKg ?? this.beratTerimaKg,
      selisihPersen: selisihPersen ?? this.selisihPersen,
      gradeGudang: gradeGudang ?? this.gradeGudang,
      rowid: rowid ?? this.rowid,
    );
  }

  @override
  Map<String, Expression> toColumns(bool nullToAbsent) {
    final map = <String, Expression>{};
    if (kecamatan.present) {
      map['kecamatan'] = Variable<String>(kecamatan.value);
    }
    if (diubahPada.present) {
      map['diubah_pada'] = Variable<DateTime>(diubahPada.value);
    }
    if (diubahOleh.present) {
      map['diubah_oleh'] = Variable<String>(diubahOleh.value);
    }
    if (seqServer.present) {
      map['seq_server'] = Variable<int>(seqServer.value);
    }
    if (id.present) {
      map['id'] = Variable<String>(id.value);
    }
    if (gudangId.present) {
      map['gudang_id'] = Variable<String>(gudangId.value);
    }
    if (komoditas.present) {
      map['komoditas'] = Variable<String>(komoditas.value);
    }
    if (beratTerimaKg.present) {
      map['berat_terima_kg'] = Variable<double>(beratTerimaKg.value);
    }
    if (selisihPersen.present) {
      map['selisih_persen'] = Variable<double>(selisihPersen.value);
    }
    if (gradeGudang.present) {
      map['grade_gudang'] = Variable<String>(gradeGudang.value);
    }
    if (rowid.present) {
      map['rowid'] = Variable<int>(rowid.value);
    }
    return map;
  }

  @override
  String toString() {
    return (StringBuffer('TabelPenerimaanCompanion(')
          ..write('kecamatan: $kecamatan, ')
          ..write('diubahPada: $diubahPada, ')
          ..write('diubahOleh: $diubahOleh, ')
          ..write('seqServer: $seqServer, ')
          ..write('id: $id, ')
          ..write('gudangId: $gudangId, ')
          ..write('komoditas: $komoditas, ')
          ..write('beratTerimaKg: $beratTerimaKg, ')
          ..write('selisihPersen: $selisihPersen, ')
          ..write('gradeGudang: $gradeGudang, ')
          ..write('rowid: $rowid')
          ..write(')'))
        .toString();
  }
}

class $TabelMutasiStokTable extends TabelMutasiStok
    with TableInfo<$TabelMutasiStokTable, BarisMutasiStok> {
  @override
  final GeneratedDatabase attachedDatabase;
  final String? _alias;
  $TabelMutasiStokTable(this.attachedDatabase, [this._alias]);
  static const VerificationMeta _kecamatanMeta = const VerificationMeta(
    'kecamatan',
  );
  @override
  late final GeneratedColumn<String> kecamatan = GeneratedColumn<String>(
    'kecamatan',
    aliasedName,
    false,
    type: DriftSqlType.string,
    requiredDuringInsert: true,
  );
  static const VerificationMeta _diubahPadaMeta = const VerificationMeta(
    'diubahPada',
  );
  @override
  late final GeneratedColumn<DateTime> diubahPada = GeneratedColumn<DateTime>(
    'diubah_pada',
    aliasedName,
    false,
    type: DriftSqlType.dateTime,
    requiredDuringInsert: true,
  );
  static const VerificationMeta _diubahOlehMeta = const VerificationMeta(
    'diubahOleh',
  );
  @override
  late final GeneratedColumn<String> diubahOleh = GeneratedColumn<String>(
    'diubah_oleh',
    aliasedName,
    false,
    type: DriftSqlType.string,
    requiredDuringInsert: true,
  );
  static const VerificationMeta _seqServerMeta = const VerificationMeta(
    'seqServer',
  );
  @override
  late final GeneratedColumn<int> seqServer = GeneratedColumn<int>(
    'seq_server',
    aliasedName,
    true,
    type: DriftSqlType.int,
    requiredDuringInsert: false,
  );
  static const VerificationMeta _idMeta = const VerificationMeta('id');
  @override
  late final GeneratedColumn<String> id = GeneratedColumn<String>(
    'id',
    aliasedName,
    false,
    type: DriftSqlType.string,
    requiredDuringInsert: true,
  );
  static const VerificationMeta _gudangIdMeta = const VerificationMeta(
    'gudangId',
  );
  @override
  late final GeneratedColumn<String> gudangId = GeneratedColumn<String>(
    'gudang_id',
    aliasedName,
    false,
    type: DriftSqlType.string,
    requiredDuringInsert: true,
  );
  static const VerificationMeta _komoditasMeta = const VerificationMeta(
    'komoditas',
  );
  @override
  late final GeneratedColumn<String> komoditas = GeneratedColumn<String>(
    'komoditas',
    aliasedName,
    false,
    type: DriftSqlType.string,
    requiredDuringInsert: true,
  );
  static const VerificationMeta _jenisMeta = const VerificationMeta('jenis');
  @override
  late final GeneratedColumn<String> jenis = GeneratedColumn<String>(
    'jenis',
    aliasedName,
    false,
    type: DriftSqlType.string,
    requiredDuringInsert: true,
  );
  static const VerificationMeta _beratKgMeta = const VerificationMeta(
    'beratKg',
  );
  @override
  late final GeneratedColumn<double> beratKg = GeneratedColumn<double>(
    'berat_kg',
    aliasedName,
    false,
    type: DriftSqlType.double,
    requiredDuringInsert: true,
  );
  static const VerificationMeta _refIdMeta = const VerificationMeta('refId');
  @override
  late final GeneratedColumn<String> refId = GeneratedColumn<String>(
    'ref_id',
    aliasedName,
    true,
    type: DriftSqlType.string,
    requiredDuringInsert: false,
  );
  static const VerificationMeta _catatanMeta = const VerificationMeta(
    'catatan',
  );
  @override
  late final GeneratedColumn<String> catatan = GeneratedColumn<String>(
    'catatan',
    aliasedName,
    false,
    type: DriftSqlType.string,
    requiredDuringInsert: true,
  );
  @override
  List<GeneratedColumn> get $columns => [
    kecamatan,
    diubahPada,
    diubahOleh,
    seqServer,
    id,
    gudangId,
    komoditas,
    jenis,
    beratKg,
    refId,
    catatan,
  ];
  @override
  String get aliasedName => _alias ?? actualTableName;
  @override
  String get actualTableName => $name;
  static const String $name = 'mutasi_stok';
  @override
  VerificationContext validateIntegrity(
    Insertable<BarisMutasiStok> instance, {
    bool isInserting = false,
  }) {
    final context = VerificationContext();
    final data = instance.toColumns(true);
    if (data.containsKey('kecamatan')) {
      context.handle(
        _kecamatanMeta,
        kecamatan.isAcceptableOrUnknown(data['kecamatan']!, _kecamatanMeta),
      );
    } else if (isInserting) {
      context.missing(_kecamatanMeta);
    }
    if (data.containsKey('diubah_pada')) {
      context.handle(
        _diubahPadaMeta,
        diubahPada.isAcceptableOrUnknown(data['diubah_pada']!, _diubahPadaMeta),
      );
    } else if (isInserting) {
      context.missing(_diubahPadaMeta);
    }
    if (data.containsKey('diubah_oleh')) {
      context.handle(
        _diubahOlehMeta,
        diubahOleh.isAcceptableOrUnknown(data['diubah_oleh']!, _diubahOlehMeta),
      );
    } else if (isInserting) {
      context.missing(_diubahOlehMeta);
    }
    if (data.containsKey('seq_server')) {
      context.handle(
        _seqServerMeta,
        seqServer.isAcceptableOrUnknown(data['seq_server']!, _seqServerMeta),
      );
    }
    if (data.containsKey('id')) {
      context.handle(_idMeta, id.isAcceptableOrUnknown(data['id']!, _idMeta));
    } else if (isInserting) {
      context.missing(_idMeta);
    }
    if (data.containsKey('gudang_id')) {
      context.handle(
        _gudangIdMeta,
        gudangId.isAcceptableOrUnknown(data['gudang_id']!, _gudangIdMeta),
      );
    } else if (isInserting) {
      context.missing(_gudangIdMeta);
    }
    if (data.containsKey('komoditas')) {
      context.handle(
        _komoditasMeta,
        komoditas.isAcceptableOrUnknown(data['komoditas']!, _komoditasMeta),
      );
    } else if (isInserting) {
      context.missing(_komoditasMeta);
    }
    if (data.containsKey('jenis')) {
      context.handle(
        _jenisMeta,
        jenis.isAcceptableOrUnknown(data['jenis']!, _jenisMeta),
      );
    } else if (isInserting) {
      context.missing(_jenisMeta);
    }
    if (data.containsKey('berat_kg')) {
      context.handle(
        _beratKgMeta,
        beratKg.isAcceptableOrUnknown(data['berat_kg']!, _beratKgMeta),
      );
    } else if (isInserting) {
      context.missing(_beratKgMeta);
    }
    if (data.containsKey('ref_id')) {
      context.handle(
        _refIdMeta,
        refId.isAcceptableOrUnknown(data['ref_id']!, _refIdMeta),
      );
    }
    if (data.containsKey('catatan')) {
      context.handle(
        _catatanMeta,
        catatan.isAcceptableOrUnknown(data['catatan']!, _catatanMeta),
      );
    } else if (isInserting) {
      context.missing(_catatanMeta);
    }
    return context;
  }

  @override
  Set<GeneratedColumn> get $primaryKey => {id};
  @override
  BarisMutasiStok map(Map<String, dynamic> data, {String? tablePrefix}) {
    final effectivePrefix = tablePrefix != null ? '$tablePrefix.' : '';
    return BarisMutasiStok(
      kecamatan: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}kecamatan'],
      )!,
      diubahPada: attachedDatabase.typeMapping.read(
        DriftSqlType.dateTime,
        data['${effectivePrefix}diubah_pada'],
      )!,
      diubahOleh: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}diubah_oleh'],
      )!,
      seqServer: attachedDatabase.typeMapping.read(
        DriftSqlType.int,
        data['${effectivePrefix}seq_server'],
      ),
      id: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}id'],
      )!,
      gudangId: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}gudang_id'],
      )!,
      komoditas: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}komoditas'],
      )!,
      jenis: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}jenis'],
      )!,
      beratKg: attachedDatabase.typeMapping.read(
        DriftSqlType.double,
        data['${effectivePrefix}berat_kg'],
      )!,
      refId: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}ref_id'],
      ),
      catatan: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}catatan'],
      )!,
    );
  }

  @override
  $TabelMutasiStokTable createAlias(String alias) {
    return $TabelMutasiStokTable(attachedDatabase, alias);
  }
}

class BarisMutasiStok extends DataClass implements Insertable<BarisMutasiStok> {
  final String kecamatan;
  final DateTime diubahPada;
  final String diubahOleh;

  /// Nomor urut server terakhir yang diketahui (null = belum pernah sampai
  /// server). Dipakai sebagai `seqDasar` saat mengubah data master.
  final int? seqServer;
  final String id;
  final String gudangId;
  final String komoditas;

  /// `keluar`, `masuk_lain`, atau `penyesuaian` (hasil stock opname).
  final String jenis;

  /// Bertanda: masuk positif, keluar negatif.
  final double beratKg;
  final String? refId;
  final String catatan;
  const BarisMutasiStok({
    required this.kecamatan,
    required this.diubahPada,
    required this.diubahOleh,
    this.seqServer,
    required this.id,
    required this.gudangId,
    required this.komoditas,
    required this.jenis,
    required this.beratKg,
    this.refId,
    required this.catatan,
  });
  @override
  Map<String, Expression> toColumns(bool nullToAbsent) {
    final map = <String, Expression>{};
    map['kecamatan'] = Variable<String>(kecamatan);
    map['diubah_pada'] = Variable<DateTime>(diubahPada);
    map['diubah_oleh'] = Variable<String>(diubahOleh);
    if (!nullToAbsent || seqServer != null) {
      map['seq_server'] = Variable<int>(seqServer);
    }
    map['id'] = Variable<String>(id);
    map['gudang_id'] = Variable<String>(gudangId);
    map['komoditas'] = Variable<String>(komoditas);
    map['jenis'] = Variable<String>(jenis);
    map['berat_kg'] = Variable<double>(beratKg);
    if (!nullToAbsent || refId != null) {
      map['ref_id'] = Variable<String>(refId);
    }
    map['catatan'] = Variable<String>(catatan);
    return map;
  }

  TabelMutasiStokCompanion toCompanion(bool nullToAbsent) {
    return TabelMutasiStokCompanion(
      kecamatan: Value(kecamatan),
      diubahPada: Value(diubahPada),
      diubahOleh: Value(diubahOleh),
      seqServer: seqServer == null && nullToAbsent
          ? const Value.absent()
          : Value(seqServer),
      id: Value(id),
      gudangId: Value(gudangId),
      komoditas: Value(komoditas),
      jenis: Value(jenis),
      beratKg: Value(beratKg),
      refId: refId == null && nullToAbsent
          ? const Value.absent()
          : Value(refId),
      catatan: Value(catatan),
    );
  }

  factory BarisMutasiStok.fromJson(
    Map<String, dynamic> json, {
    ValueSerializer? serializer,
  }) {
    serializer ??= driftRuntimeOptions.defaultSerializer;
    return BarisMutasiStok(
      kecamatan: serializer.fromJson<String>(json['kecamatan']),
      diubahPada: serializer.fromJson<DateTime>(json['diubahPada']),
      diubahOleh: serializer.fromJson<String>(json['diubahOleh']),
      seqServer: serializer.fromJson<int?>(json['seqServer']),
      id: serializer.fromJson<String>(json['id']),
      gudangId: serializer.fromJson<String>(json['gudangId']),
      komoditas: serializer.fromJson<String>(json['komoditas']),
      jenis: serializer.fromJson<String>(json['jenis']),
      beratKg: serializer.fromJson<double>(json['beratKg']),
      refId: serializer.fromJson<String?>(json['refId']),
      catatan: serializer.fromJson<String>(json['catatan']),
    );
  }
  @override
  Map<String, dynamic> toJson({ValueSerializer? serializer}) {
    serializer ??= driftRuntimeOptions.defaultSerializer;
    return <String, dynamic>{
      'kecamatan': serializer.toJson<String>(kecamatan),
      'diubahPada': serializer.toJson<DateTime>(diubahPada),
      'diubahOleh': serializer.toJson<String>(diubahOleh),
      'seqServer': serializer.toJson<int?>(seqServer),
      'id': serializer.toJson<String>(id),
      'gudangId': serializer.toJson<String>(gudangId),
      'komoditas': serializer.toJson<String>(komoditas),
      'jenis': serializer.toJson<String>(jenis),
      'beratKg': serializer.toJson<double>(beratKg),
      'refId': serializer.toJson<String?>(refId),
      'catatan': serializer.toJson<String>(catatan),
    };
  }

  BarisMutasiStok copyWith({
    String? kecamatan,
    DateTime? diubahPada,
    String? diubahOleh,
    Value<int?> seqServer = const Value.absent(),
    String? id,
    String? gudangId,
    String? komoditas,
    String? jenis,
    double? beratKg,
    Value<String?> refId = const Value.absent(),
    String? catatan,
  }) => BarisMutasiStok(
    kecamatan: kecamatan ?? this.kecamatan,
    diubahPada: diubahPada ?? this.diubahPada,
    diubahOleh: diubahOleh ?? this.diubahOleh,
    seqServer: seqServer.present ? seqServer.value : this.seqServer,
    id: id ?? this.id,
    gudangId: gudangId ?? this.gudangId,
    komoditas: komoditas ?? this.komoditas,
    jenis: jenis ?? this.jenis,
    beratKg: beratKg ?? this.beratKg,
    refId: refId.present ? refId.value : this.refId,
    catatan: catatan ?? this.catatan,
  );
  BarisMutasiStok copyWithCompanion(TabelMutasiStokCompanion data) {
    return BarisMutasiStok(
      kecamatan: data.kecamatan.present ? data.kecamatan.value : this.kecamatan,
      diubahPada: data.diubahPada.present
          ? data.diubahPada.value
          : this.diubahPada,
      diubahOleh: data.diubahOleh.present
          ? data.diubahOleh.value
          : this.diubahOleh,
      seqServer: data.seqServer.present ? data.seqServer.value : this.seqServer,
      id: data.id.present ? data.id.value : this.id,
      gudangId: data.gudangId.present ? data.gudangId.value : this.gudangId,
      komoditas: data.komoditas.present ? data.komoditas.value : this.komoditas,
      jenis: data.jenis.present ? data.jenis.value : this.jenis,
      beratKg: data.beratKg.present ? data.beratKg.value : this.beratKg,
      refId: data.refId.present ? data.refId.value : this.refId,
      catatan: data.catatan.present ? data.catatan.value : this.catatan,
    );
  }

  @override
  String toString() {
    return (StringBuffer('BarisMutasiStok(')
          ..write('kecamatan: $kecamatan, ')
          ..write('diubahPada: $diubahPada, ')
          ..write('diubahOleh: $diubahOleh, ')
          ..write('seqServer: $seqServer, ')
          ..write('id: $id, ')
          ..write('gudangId: $gudangId, ')
          ..write('komoditas: $komoditas, ')
          ..write('jenis: $jenis, ')
          ..write('beratKg: $beratKg, ')
          ..write('refId: $refId, ')
          ..write('catatan: $catatan')
          ..write(')'))
        .toString();
  }

  @override
  int get hashCode => Object.hash(
    kecamatan,
    diubahPada,
    diubahOleh,
    seqServer,
    id,
    gudangId,
    komoditas,
    jenis,
    beratKg,
    refId,
    catatan,
  );
  @override
  bool operator ==(Object other) =>
      identical(this, other) ||
      (other is BarisMutasiStok &&
          other.kecamatan == this.kecamatan &&
          other.diubahPada == this.diubahPada &&
          other.diubahOleh == this.diubahOleh &&
          other.seqServer == this.seqServer &&
          other.id == this.id &&
          other.gudangId == this.gudangId &&
          other.komoditas == this.komoditas &&
          other.jenis == this.jenis &&
          other.beratKg == this.beratKg &&
          other.refId == this.refId &&
          other.catatan == this.catatan);
}

class TabelMutasiStokCompanion extends UpdateCompanion<BarisMutasiStok> {
  final Value<String> kecamatan;
  final Value<DateTime> diubahPada;
  final Value<String> diubahOleh;
  final Value<int?> seqServer;
  final Value<String> id;
  final Value<String> gudangId;
  final Value<String> komoditas;
  final Value<String> jenis;
  final Value<double> beratKg;
  final Value<String?> refId;
  final Value<String> catatan;
  final Value<int> rowid;
  const TabelMutasiStokCompanion({
    this.kecamatan = const Value.absent(),
    this.diubahPada = const Value.absent(),
    this.diubahOleh = const Value.absent(),
    this.seqServer = const Value.absent(),
    this.id = const Value.absent(),
    this.gudangId = const Value.absent(),
    this.komoditas = const Value.absent(),
    this.jenis = const Value.absent(),
    this.beratKg = const Value.absent(),
    this.refId = const Value.absent(),
    this.catatan = const Value.absent(),
    this.rowid = const Value.absent(),
  });
  TabelMutasiStokCompanion.insert({
    required String kecamatan,
    required DateTime diubahPada,
    required String diubahOleh,
    this.seqServer = const Value.absent(),
    required String id,
    required String gudangId,
    required String komoditas,
    required String jenis,
    required double beratKg,
    this.refId = const Value.absent(),
    required String catatan,
    this.rowid = const Value.absent(),
  }) : kecamatan = Value(kecamatan),
       diubahPada = Value(diubahPada),
       diubahOleh = Value(diubahOleh),
       id = Value(id),
       gudangId = Value(gudangId),
       komoditas = Value(komoditas),
       jenis = Value(jenis),
       beratKg = Value(beratKg),
       catatan = Value(catatan);
  static Insertable<BarisMutasiStok> custom({
    Expression<String>? kecamatan,
    Expression<DateTime>? diubahPada,
    Expression<String>? diubahOleh,
    Expression<int>? seqServer,
    Expression<String>? id,
    Expression<String>? gudangId,
    Expression<String>? komoditas,
    Expression<String>? jenis,
    Expression<double>? beratKg,
    Expression<String>? refId,
    Expression<String>? catatan,
    Expression<int>? rowid,
  }) {
    return RawValuesInsertable({
      if (kecamatan != null) 'kecamatan': kecamatan,
      if (diubahPada != null) 'diubah_pada': diubahPada,
      if (diubahOleh != null) 'diubah_oleh': diubahOleh,
      if (seqServer != null) 'seq_server': seqServer,
      if (id != null) 'id': id,
      if (gudangId != null) 'gudang_id': gudangId,
      if (komoditas != null) 'komoditas': komoditas,
      if (jenis != null) 'jenis': jenis,
      if (beratKg != null) 'berat_kg': beratKg,
      if (refId != null) 'ref_id': refId,
      if (catatan != null) 'catatan': catatan,
      if (rowid != null) 'rowid': rowid,
    });
  }

  TabelMutasiStokCompanion copyWith({
    Value<String>? kecamatan,
    Value<DateTime>? diubahPada,
    Value<String>? diubahOleh,
    Value<int?>? seqServer,
    Value<String>? id,
    Value<String>? gudangId,
    Value<String>? komoditas,
    Value<String>? jenis,
    Value<double>? beratKg,
    Value<String?>? refId,
    Value<String>? catatan,
    Value<int>? rowid,
  }) {
    return TabelMutasiStokCompanion(
      kecamatan: kecamatan ?? this.kecamatan,
      diubahPada: diubahPada ?? this.diubahPada,
      diubahOleh: diubahOleh ?? this.diubahOleh,
      seqServer: seqServer ?? this.seqServer,
      id: id ?? this.id,
      gudangId: gudangId ?? this.gudangId,
      komoditas: komoditas ?? this.komoditas,
      jenis: jenis ?? this.jenis,
      beratKg: beratKg ?? this.beratKg,
      refId: refId ?? this.refId,
      catatan: catatan ?? this.catatan,
      rowid: rowid ?? this.rowid,
    );
  }

  @override
  Map<String, Expression> toColumns(bool nullToAbsent) {
    final map = <String, Expression>{};
    if (kecamatan.present) {
      map['kecamatan'] = Variable<String>(kecamatan.value);
    }
    if (diubahPada.present) {
      map['diubah_pada'] = Variable<DateTime>(diubahPada.value);
    }
    if (diubahOleh.present) {
      map['diubah_oleh'] = Variable<String>(diubahOleh.value);
    }
    if (seqServer.present) {
      map['seq_server'] = Variable<int>(seqServer.value);
    }
    if (id.present) {
      map['id'] = Variable<String>(id.value);
    }
    if (gudangId.present) {
      map['gudang_id'] = Variable<String>(gudangId.value);
    }
    if (komoditas.present) {
      map['komoditas'] = Variable<String>(komoditas.value);
    }
    if (jenis.present) {
      map['jenis'] = Variable<String>(jenis.value);
    }
    if (beratKg.present) {
      map['berat_kg'] = Variable<double>(beratKg.value);
    }
    if (refId.present) {
      map['ref_id'] = Variable<String>(refId.value);
    }
    if (catatan.present) {
      map['catatan'] = Variable<String>(catatan.value);
    }
    if (rowid.present) {
      map['rowid'] = Variable<int>(rowid.value);
    }
    return map;
  }

  @override
  String toString() {
    return (StringBuffer('TabelMutasiStokCompanion(')
          ..write('kecamatan: $kecamatan, ')
          ..write('diubahPada: $diubahPada, ')
          ..write('diubahOleh: $diubahOleh, ')
          ..write('seqServer: $seqServer, ')
          ..write('id: $id, ')
          ..write('gudangId: $gudangId, ')
          ..write('komoditas: $komoditas, ')
          ..write('jenis: $jenis, ')
          ..write('beratKg: $beratKg, ')
          ..write('refId: $refId, ')
          ..write('catatan: $catatan, ')
          ..write('rowid: $rowid')
          ..write(')'))
        .toString();
  }
}

class $TabelOpnameTable extends TabelOpname
    with TableInfo<$TabelOpnameTable, BarisOpname> {
  @override
  final GeneratedDatabase attachedDatabase;
  final String? _alias;
  $TabelOpnameTable(this.attachedDatabase, [this._alias]);
  static const VerificationMeta _kecamatanMeta = const VerificationMeta(
    'kecamatan',
  );
  @override
  late final GeneratedColumn<String> kecamatan = GeneratedColumn<String>(
    'kecamatan',
    aliasedName,
    false,
    type: DriftSqlType.string,
    requiredDuringInsert: true,
  );
  static const VerificationMeta _diubahPadaMeta = const VerificationMeta(
    'diubahPada',
  );
  @override
  late final GeneratedColumn<DateTime> diubahPada = GeneratedColumn<DateTime>(
    'diubah_pada',
    aliasedName,
    false,
    type: DriftSqlType.dateTime,
    requiredDuringInsert: true,
  );
  static const VerificationMeta _diubahOlehMeta = const VerificationMeta(
    'diubahOleh',
  );
  @override
  late final GeneratedColumn<String> diubahOleh = GeneratedColumn<String>(
    'diubah_oleh',
    aliasedName,
    false,
    type: DriftSqlType.string,
    requiredDuringInsert: true,
  );
  static const VerificationMeta _seqServerMeta = const VerificationMeta(
    'seqServer',
  );
  @override
  late final GeneratedColumn<int> seqServer = GeneratedColumn<int>(
    'seq_server',
    aliasedName,
    true,
    type: DriftSqlType.int,
    requiredDuringInsert: false,
  );
  static const VerificationMeta _idMeta = const VerificationMeta('id');
  @override
  late final GeneratedColumn<String> id = GeneratedColumn<String>(
    'id',
    aliasedName,
    false,
    type: DriftSqlType.string,
    requiredDuringInsert: true,
  );
  static const VerificationMeta _gudangIdMeta = const VerificationMeta(
    'gudangId',
  );
  @override
  late final GeneratedColumn<String> gudangId = GeneratedColumn<String>(
    'gudang_id',
    aliasedName,
    false,
    type: DriftSqlType.string,
    requiredDuringInsert: true,
  );
  static const VerificationMeta _komoditasMeta = const VerificationMeta(
    'komoditas',
  );
  @override
  late final GeneratedColumn<String> komoditas = GeneratedColumn<String>(
    'komoditas',
    aliasedName,
    false,
    type: DriftSqlType.string,
    requiredDuringInsert: true,
  );
  static const VerificationMeta _beratSistemKgMeta = const VerificationMeta(
    'beratSistemKg',
  );
  @override
  late final GeneratedColumn<double> beratSistemKg = GeneratedColumn<double>(
    'berat_sistem_kg',
    aliasedName,
    false,
    type: DriftSqlType.double,
    requiredDuringInsert: true,
  );
  static const VerificationMeta _beratFisikKgMeta = const VerificationMeta(
    'beratFisikKg',
  );
  @override
  late final GeneratedColumn<double> beratFisikKg = GeneratedColumn<double>(
    'berat_fisik_kg',
    aliasedName,
    false,
    type: DriftSqlType.double,
    requiredDuringInsert: true,
  );
  static const VerificationMeta _selisihKgMeta = const VerificationMeta(
    'selisihKg',
  );
  @override
  late final GeneratedColumn<double> selisihKg = GeneratedColumn<double>(
    'selisih_kg',
    aliasedName,
    false,
    type: DriftSqlType.double,
    requiredDuringInsert: true,
  );
  static const VerificationMeta _selisihPersenMeta = const VerificationMeta(
    'selisihPersen',
  );
  @override
  late final GeneratedColumn<double> selisihPersen = GeneratedColumn<double>(
    'selisih_persen',
    aliasedName,
    false,
    type: DriftSqlType.double,
    requiredDuringInsert: true,
  );
  static const VerificationMeta _disesuaikanMeta = const VerificationMeta(
    'disesuaikan',
  );
  @override
  late final GeneratedColumn<bool> disesuaikan = GeneratedColumn<bool>(
    'disesuaikan',
    aliasedName,
    false,
    type: DriftSqlType.bool,
    requiredDuringInsert: true,
    defaultConstraints: GeneratedColumn.constraintIsAlways(
      'CHECK ("disesuaikan" IN (0, 1))',
    ),
  );
  static const VerificationMeta _catatanMeta = const VerificationMeta(
    'catatan',
  );
  @override
  late final GeneratedColumn<String> catatan = GeneratedColumn<String>(
    'catatan',
    aliasedName,
    false,
    type: DriftSqlType.string,
    requiredDuringInsert: true,
  );
  @override
  List<GeneratedColumn> get $columns => [
    kecamatan,
    diubahPada,
    diubahOleh,
    seqServer,
    id,
    gudangId,
    komoditas,
    beratSistemKg,
    beratFisikKg,
    selisihKg,
    selisihPersen,
    disesuaikan,
    catatan,
  ];
  @override
  String get aliasedName => _alias ?? actualTableName;
  @override
  String get actualTableName => $name;
  static const String $name = 'opname';
  @override
  VerificationContext validateIntegrity(
    Insertable<BarisOpname> instance, {
    bool isInserting = false,
  }) {
    final context = VerificationContext();
    final data = instance.toColumns(true);
    if (data.containsKey('kecamatan')) {
      context.handle(
        _kecamatanMeta,
        kecamatan.isAcceptableOrUnknown(data['kecamatan']!, _kecamatanMeta),
      );
    } else if (isInserting) {
      context.missing(_kecamatanMeta);
    }
    if (data.containsKey('diubah_pada')) {
      context.handle(
        _diubahPadaMeta,
        diubahPada.isAcceptableOrUnknown(data['diubah_pada']!, _diubahPadaMeta),
      );
    } else if (isInserting) {
      context.missing(_diubahPadaMeta);
    }
    if (data.containsKey('diubah_oleh')) {
      context.handle(
        _diubahOlehMeta,
        diubahOleh.isAcceptableOrUnknown(data['diubah_oleh']!, _diubahOlehMeta),
      );
    } else if (isInserting) {
      context.missing(_diubahOlehMeta);
    }
    if (data.containsKey('seq_server')) {
      context.handle(
        _seqServerMeta,
        seqServer.isAcceptableOrUnknown(data['seq_server']!, _seqServerMeta),
      );
    }
    if (data.containsKey('id')) {
      context.handle(_idMeta, id.isAcceptableOrUnknown(data['id']!, _idMeta));
    } else if (isInserting) {
      context.missing(_idMeta);
    }
    if (data.containsKey('gudang_id')) {
      context.handle(
        _gudangIdMeta,
        gudangId.isAcceptableOrUnknown(data['gudang_id']!, _gudangIdMeta),
      );
    } else if (isInserting) {
      context.missing(_gudangIdMeta);
    }
    if (data.containsKey('komoditas')) {
      context.handle(
        _komoditasMeta,
        komoditas.isAcceptableOrUnknown(data['komoditas']!, _komoditasMeta),
      );
    } else if (isInserting) {
      context.missing(_komoditasMeta);
    }
    if (data.containsKey('berat_sistem_kg')) {
      context.handle(
        _beratSistemKgMeta,
        beratSistemKg.isAcceptableOrUnknown(
          data['berat_sistem_kg']!,
          _beratSistemKgMeta,
        ),
      );
    } else if (isInserting) {
      context.missing(_beratSistemKgMeta);
    }
    if (data.containsKey('berat_fisik_kg')) {
      context.handle(
        _beratFisikKgMeta,
        beratFisikKg.isAcceptableOrUnknown(
          data['berat_fisik_kg']!,
          _beratFisikKgMeta,
        ),
      );
    } else if (isInserting) {
      context.missing(_beratFisikKgMeta);
    }
    if (data.containsKey('selisih_kg')) {
      context.handle(
        _selisihKgMeta,
        selisihKg.isAcceptableOrUnknown(data['selisih_kg']!, _selisihKgMeta),
      );
    } else if (isInserting) {
      context.missing(_selisihKgMeta);
    }
    if (data.containsKey('selisih_persen')) {
      context.handle(
        _selisihPersenMeta,
        selisihPersen.isAcceptableOrUnknown(
          data['selisih_persen']!,
          _selisihPersenMeta,
        ),
      );
    } else if (isInserting) {
      context.missing(_selisihPersenMeta);
    }
    if (data.containsKey('disesuaikan')) {
      context.handle(
        _disesuaikanMeta,
        disesuaikan.isAcceptableOrUnknown(
          data['disesuaikan']!,
          _disesuaikanMeta,
        ),
      );
    } else if (isInserting) {
      context.missing(_disesuaikanMeta);
    }
    if (data.containsKey('catatan')) {
      context.handle(
        _catatanMeta,
        catatan.isAcceptableOrUnknown(data['catatan']!, _catatanMeta),
      );
    } else if (isInserting) {
      context.missing(_catatanMeta);
    }
    return context;
  }

  @override
  Set<GeneratedColumn> get $primaryKey => {id};
  @override
  BarisOpname map(Map<String, dynamic> data, {String? tablePrefix}) {
    final effectivePrefix = tablePrefix != null ? '$tablePrefix.' : '';
    return BarisOpname(
      kecamatan: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}kecamatan'],
      )!,
      diubahPada: attachedDatabase.typeMapping.read(
        DriftSqlType.dateTime,
        data['${effectivePrefix}diubah_pada'],
      )!,
      diubahOleh: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}diubah_oleh'],
      )!,
      seqServer: attachedDatabase.typeMapping.read(
        DriftSqlType.int,
        data['${effectivePrefix}seq_server'],
      ),
      id: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}id'],
      )!,
      gudangId: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}gudang_id'],
      )!,
      komoditas: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}komoditas'],
      )!,
      beratSistemKg: attachedDatabase.typeMapping.read(
        DriftSqlType.double,
        data['${effectivePrefix}berat_sistem_kg'],
      )!,
      beratFisikKg: attachedDatabase.typeMapping.read(
        DriftSqlType.double,
        data['${effectivePrefix}berat_fisik_kg'],
      )!,
      selisihKg: attachedDatabase.typeMapping.read(
        DriftSqlType.double,
        data['${effectivePrefix}selisih_kg'],
      )!,
      selisihPersen: attachedDatabase.typeMapping.read(
        DriftSqlType.double,
        data['${effectivePrefix}selisih_persen'],
      )!,
      disesuaikan: attachedDatabase.typeMapping.read(
        DriftSqlType.bool,
        data['${effectivePrefix}disesuaikan'],
      )!,
      catatan: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}catatan'],
      )!,
    );
  }

  @override
  $TabelOpnameTable createAlias(String alias) {
    return $TabelOpnameTable(attachedDatabase, alias);
  }
}

class BarisOpname extends DataClass implements Insertable<BarisOpname> {
  final String kecamatan;
  final DateTime diubahPada;
  final String diubahOleh;

  /// Nomor urut server terakhir yang diketahui (null = belum pernah sampai
  /// server). Dipakai sebagai `seqDasar` saat mengubah data master.
  final int? seqServer;
  final String id;
  final String gudangId;
  final String komoditas;
  final double beratSistemKg;
  final double beratFisikKg;
  final double selisihKg;
  final double selisihPersen;
  final bool disesuaikan;
  final String catatan;
  const BarisOpname({
    required this.kecamatan,
    required this.diubahPada,
    required this.diubahOleh,
    this.seqServer,
    required this.id,
    required this.gudangId,
    required this.komoditas,
    required this.beratSistemKg,
    required this.beratFisikKg,
    required this.selisihKg,
    required this.selisihPersen,
    required this.disesuaikan,
    required this.catatan,
  });
  @override
  Map<String, Expression> toColumns(bool nullToAbsent) {
    final map = <String, Expression>{};
    map['kecamatan'] = Variable<String>(kecamatan);
    map['diubah_pada'] = Variable<DateTime>(diubahPada);
    map['diubah_oleh'] = Variable<String>(diubahOleh);
    if (!nullToAbsent || seqServer != null) {
      map['seq_server'] = Variable<int>(seqServer);
    }
    map['id'] = Variable<String>(id);
    map['gudang_id'] = Variable<String>(gudangId);
    map['komoditas'] = Variable<String>(komoditas);
    map['berat_sistem_kg'] = Variable<double>(beratSistemKg);
    map['berat_fisik_kg'] = Variable<double>(beratFisikKg);
    map['selisih_kg'] = Variable<double>(selisihKg);
    map['selisih_persen'] = Variable<double>(selisihPersen);
    map['disesuaikan'] = Variable<bool>(disesuaikan);
    map['catatan'] = Variable<String>(catatan);
    return map;
  }

  TabelOpnameCompanion toCompanion(bool nullToAbsent) {
    return TabelOpnameCompanion(
      kecamatan: Value(kecamatan),
      diubahPada: Value(diubahPada),
      diubahOleh: Value(diubahOleh),
      seqServer: seqServer == null && nullToAbsent
          ? const Value.absent()
          : Value(seqServer),
      id: Value(id),
      gudangId: Value(gudangId),
      komoditas: Value(komoditas),
      beratSistemKg: Value(beratSistemKg),
      beratFisikKg: Value(beratFisikKg),
      selisihKg: Value(selisihKg),
      selisihPersen: Value(selisihPersen),
      disesuaikan: Value(disesuaikan),
      catatan: Value(catatan),
    );
  }

  factory BarisOpname.fromJson(
    Map<String, dynamic> json, {
    ValueSerializer? serializer,
  }) {
    serializer ??= driftRuntimeOptions.defaultSerializer;
    return BarisOpname(
      kecamatan: serializer.fromJson<String>(json['kecamatan']),
      diubahPada: serializer.fromJson<DateTime>(json['diubahPada']),
      diubahOleh: serializer.fromJson<String>(json['diubahOleh']),
      seqServer: serializer.fromJson<int?>(json['seqServer']),
      id: serializer.fromJson<String>(json['id']),
      gudangId: serializer.fromJson<String>(json['gudangId']),
      komoditas: serializer.fromJson<String>(json['komoditas']),
      beratSistemKg: serializer.fromJson<double>(json['beratSistemKg']),
      beratFisikKg: serializer.fromJson<double>(json['beratFisikKg']),
      selisihKg: serializer.fromJson<double>(json['selisihKg']),
      selisihPersen: serializer.fromJson<double>(json['selisihPersen']),
      disesuaikan: serializer.fromJson<bool>(json['disesuaikan']),
      catatan: serializer.fromJson<String>(json['catatan']),
    );
  }
  @override
  Map<String, dynamic> toJson({ValueSerializer? serializer}) {
    serializer ??= driftRuntimeOptions.defaultSerializer;
    return <String, dynamic>{
      'kecamatan': serializer.toJson<String>(kecamatan),
      'diubahPada': serializer.toJson<DateTime>(diubahPada),
      'diubahOleh': serializer.toJson<String>(diubahOleh),
      'seqServer': serializer.toJson<int?>(seqServer),
      'id': serializer.toJson<String>(id),
      'gudangId': serializer.toJson<String>(gudangId),
      'komoditas': serializer.toJson<String>(komoditas),
      'beratSistemKg': serializer.toJson<double>(beratSistemKg),
      'beratFisikKg': serializer.toJson<double>(beratFisikKg),
      'selisihKg': serializer.toJson<double>(selisihKg),
      'selisihPersen': serializer.toJson<double>(selisihPersen),
      'disesuaikan': serializer.toJson<bool>(disesuaikan),
      'catatan': serializer.toJson<String>(catatan),
    };
  }

  BarisOpname copyWith({
    String? kecamatan,
    DateTime? diubahPada,
    String? diubahOleh,
    Value<int?> seqServer = const Value.absent(),
    String? id,
    String? gudangId,
    String? komoditas,
    double? beratSistemKg,
    double? beratFisikKg,
    double? selisihKg,
    double? selisihPersen,
    bool? disesuaikan,
    String? catatan,
  }) => BarisOpname(
    kecamatan: kecamatan ?? this.kecamatan,
    diubahPada: diubahPada ?? this.diubahPada,
    diubahOleh: diubahOleh ?? this.diubahOleh,
    seqServer: seqServer.present ? seqServer.value : this.seqServer,
    id: id ?? this.id,
    gudangId: gudangId ?? this.gudangId,
    komoditas: komoditas ?? this.komoditas,
    beratSistemKg: beratSistemKg ?? this.beratSistemKg,
    beratFisikKg: beratFisikKg ?? this.beratFisikKg,
    selisihKg: selisihKg ?? this.selisihKg,
    selisihPersen: selisihPersen ?? this.selisihPersen,
    disesuaikan: disesuaikan ?? this.disesuaikan,
    catatan: catatan ?? this.catatan,
  );
  BarisOpname copyWithCompanion(TabelOpnameCompanion data) {
    return BarisOpname(
      kecamatan: data.kecamatan.present ? data.kecamatan.value : this.kecamatan,
      diubahPada: data.diubahPada.present
          ? data.diubahPada.value
          : this.diubahPada,
      diubahOleh: data.diubahOleh.present
          ? data.diubahOleh.value
          : this.diubahOleh,
      seqServer: data.seqServer.present ? data.seqServer.value : this.seqServer,
      id: data.id.present ? data.id.value : this.id,
      gudangId: data.gudangId.present ? data.gudangId.value : this.gudangId,
      komoditas: data.komoditas.present ? data.komoditas.value : this.komoditas,
      beratSistemKg: data.beratSistemKg.present
          ? data.beratSistemKg.value
          : this.beratSistemKg,
      beratFisikKg: data.beratFisikKg.present
          ? data.beratFisikKg.value
          : this.beratFisikKg,
      selisihKg: data.selisihKg.present ? data.selisihKg.value : this.selisihKg,
      selisihPersen: data.selisihPersen.present
          ? data.selisihPersen.value
          : this.selisihPersen,
      disesuaikan: data.disesuaikan.present
          ? data.disesuaikan.value
          : this.disesuaikan,
      catatan: data.catatan.present ? data.catatan.value : this.catatan,
    );
  }

  @override
  String toString() {
    return (StringBuffer('BarisOpname(')
          ..write('kecamatan: $kecamatan, ')
          ..write('diubahPada: $diubahPada, ')
          ..write('diubahOleh: $diubahOleh, ')
          ..write('seqServer: $seqServer, ')
          ..write('id: $id, ')
          ..write('gudangId: $gudangId, ')
          ..write('komoditas: $komoditas, ')
          ..write('beratSistemKg: $beratSistemKg, ')
          ..write('beratFisikKg: $beratFisikKg, ')
          ..write('selisihKg: $selisihKg, ')
          ..write('selisihPersen: $selisihPersen, ')
          ..write('disesuaikan: $disesuaikan, ')
          ..write('catatan: $catatan')
          ..write(')'))
        .toString();
  }

  @override
  int get hashCode => Object.hash(
    kecamatan,
    diubahPada,
    diubahOleh,
    seqServer,
    id,
    gudangId,
    komoditas,
    beratSistemKg,
    beratFisikKg,
    selisihKg,
    selisihPersen,
    disesuaikan,
    catatan,
  );
  @override
  bool operator ==(Object other) =>
      identical(this, other) ||
      (other is BarisOpname &&
          other.kecamatan == this.kecamatan &&
          other.diubahPada == this.diubahPada &&
          other.diubahOleh == this.diubahOleh &&
          other.seqServer == this.seqServer &&
          other.id == this.id &&
          other.gudangId == this.gudangId &&
          other.komoditas == this.komoditas &&
          other.beratSistemKg == this.beratSistemKg &&
          other.beratFisikKg == this.beratFisikKg &&
          other.selisihKg == this.selisihKg &&
          other.selisihPersen == this.selisihPersen &&
          other.disesuaikan == this.disesuaikan &&
          other.catatan == this.catatan);
}

class TabelOpnameCompanion extends UpdateCompanion<BarisOpname> {
  final Value<String> kecamatan;
  final Value<DateTime> diubahPada;
  final Value<String> diubahOleh;
  final Value<int?> seqServer;
  final Value<String> id;
  final Value<String> gudangId;
  final Value<String> komoditas;
  final Value<double> beratSistemKg;
  final Value<double> beratFisikKg;
  final Value<double> selisihKg;
  final Value<double> selisihPersen;
  final Value<bool> disesuaikan;
  final Value<String> catatan;
  final Value<int> rowid;
  const TabelOpnameCompanion({
    this.kecamatan = const Value.absent(),
    this.diubahPada = const Value.absent(),
    this.diubahOleh = const Value.absent(),
    this.seqServer = const Value.absent(),
    this.id = const Value.absent(),
    this.gudangId = const Value.absent(),
    this.komoditas = const Value.absent(),
    this.beratSistemKg = const Value.absent(),
    this.beratFisikKg = const Value.absent(),
    this.selisihKg = const Value.absent(),
    this.selisihPersen = const Value.absent(),
    this.disesuaikan = const Value.absent(),
    this.catatan = const Value.absent(),
    this.rowid = const Value.absent(),
  });
  TabelOpnameCompanion.insert({
    required String kecamatan,
    required DateTime diubahPada,
    required String diubahOleh,
    this.seqServer = const Value.absent(),
    required String id,
    required String gudangId,
    required String komoditas,
    required double beratSistemKg,
    required double beratFisikKg,
    required double selisihKg,
    required double selisihPersen,
    required bool disesuaikan,
    required String catatan,
    this.rowid = const Value.absent(),
  }) : kecamatan = Value(kecamatan),
       diubahPada = Value(diubahPada),
       diubahOleh = Value(diubahOleh),
       id = Value(id),
       gudangId = Value(gudangId),
       komoditas = Value(komoditas),
       beratSistemKg = Value(beratSistemKg),
       beratFisikKg = Value(beratFisikKg),
       selisihKg = Value(selisihKg),
       selisihPersen = Value(selisihPersen),
       disesuaikan = Value(disesuaikan),
       catatan = Value(catatan);
  static Insertable<BarisOpname> custom({
    Expression<String>? kecamatan,
    Expression<DateTime>? diubahPada,
    Expression<String>? diubahOleh,
    Expression<int>? seqServer,
    Expression<String>? id,
    Expression<String>? gudangId,
    Expression<String>? komoditas,
    Expression<double>? beratSistemKg,
    Expression<double>? beratFisikKg,
    Expression<double>? selisihKg,
    Expression<double>? selisihPersen,
    Expression<bool>? disesuaikan,
    Expression<String>? catatan,
    Expression<int>? rowid,
  }) {
    return RawValuesInsertable({
      if (kecamatan != null) 'kecamatan': kecamatan,
      if (diubahPada != null) 'diubah_pada': diubahPada,
      if (diubahOleh != null) 'diubah_oleh': diubahOleh,
      if (seqServer != null) 'seq_server': seqServer,
      if (id != null) 'id': id,
      if (gudangId != null) 'gudang_id': gudangId,
      if (komoditas != null) 'komoditas': komoditas,
      if (beratSistemKg != null) 'berat_sistem_kg': beratSistemKg,
      if (beratFisikKg != null) 'berat_fisik_kg': beratFisikKg,
      if (selisihKg != null) 'selisih_kg': selisihKg,
      if (selisihPersen != null) 'selisih_persen': selisihPersen,
      if (disesuaikan != null) 'disesuaikan': disesuaikan,
      if (catatan != null) 'catatan': catatan,
      if (rowid != null) 'rowid': rowid,
    });
  }

  TabelOpnameCompanion copyWith({
    Value<String>? kecamatan,
    Value<DateTime>? diubahPada,
    Value<String>? diubahOleh,
    Value<int?>? seqServer,
    Value<String>? id,
    Value<String>? gudangId,
    Value<String>? komoditas,
    Value<double>? beratSistemKg,
    Value<double>? beratFisikKg,
    Value<double>? selisihKg,
    Value<double>? selisihPersen,
    Value<bool>? disesuaikan,
    Value<String>? catatan,
    Value<int>? rowid,
  }) {
    return TabelOpnameCompanion(
      kecamatan: kecamatan ?? this.kecamatan,
      diubahPada: diubahPada ?? this.diubahPada,
      diubahOleh: diubahOleh ?? this.diubahOleh,
      seqServer: seqServer ?? this.seqServer,
      id: id ?? this.id,
      gudangId: gudangId ?? this.gudangId,
      komoditas: komoditas ?? this.komoditas,
      beratSistemKg: beratSistemKg ?? this.beratSistemKg,
      beratFisikKg: beratFisikKg ?? this.beratFisikKg,
      selisihKg: selisihKg ?? this.selisihKg,
      selisihPersen: selisihPersen ?? this.selisihPersen,
      disesuaikan: disesuaikan ?? this.disesuaikan,
      catatan: catatan ?? this.catatan,
      rowid: rowid ?? this.rowid,
    );
  }

  @override
  Map<String, Expression> toColumns(bool nullToAbsent) {
    final map = <String, Expression>{};
    if (kecamatan.present) {
      map['kecamatan'] = Variable<String>(kecamatan.value);
    }
    if (diubahPada.present) {
      map['diubah_pada'] = Variable<DateTime>(diubahPada.value);
    }
    if (diubahOleh.present) {
      map['diubah_oleh'] = Variable<String>(diubahOleh.value);
    }
    if (seqServer.present) {
      map['seq_server'] = Variable<int>(seqServer.value);
    }
    if (id.present) {
      map['id'] = Variable<String>(id.value);
    }
    if (gudangId.present) {
      map['gudang_id'] = Variable<String>(gudangId.value);
    }
    if (komoditas.present) {
      map['komoditas'] = Variable<String>(komoditas.value);
    }
    if (beratSistemKg.present) {
      map['berat_sistem_kg'] = Variable<double>(beratSistemKg.value);
    }
    if (beratFisikKg.present) {
      map['berat_fisik_kg'] = Variable<double>(beratFisikKg.value);
    }
    if (selisihKg.present) {
      map['selisih_kg'] = Variable<double>(selisihKg.value);
    }
    if (selisihPersen.present) {
      map['selisih_persen'] = Variable<double>(selisihPersen.value);
    }
    if (disesuaikan.present) {
      map['disesuaikan'] = Variable<bool>(disesuaikan.value);
    }
    if (catatan.present) {
      map['catatan'] = Variable<String>(catatan.value);
    }
    if (rowid.present) {
      map['rowid'] = Variable<int>(rowid.value);
    }
    return map;
  }

  @override
  String toString() {
    return (StringBuffer('TabelOpnameCompanion(')
          ..write('kecamatan: $kecamatan, ')
          ..write('diubahPada: $diubahPada, ')
          ..write('diubahOleh: $diubahOleh, ')
          ..write('seqServer: $seqServer, ')
          ..write('id: $id, ')
          ..write('gudangId: $gudangId, ')
          ..write('komoditas: $komoditas, ')
          ..write('beratSistemKg: $beratSistemKg, ')
          ..write('beratFisikKg: $beratFisikKg, ')
          ..write('selisihKg: $selisihKg, ')
          ..write('selisihPersen: $selisihPersen, ')
          ..write('disesuaikan: $disesuaikan, ')
          ..write('catatan: $catatan, ')
          ..write('rowid: $rowid')
          ..write(')'))
        .toString();
  }
}

class $TabelStandarGradeTable extends TabelStandarGrade
    with TableInfo<$TabelStandarGradeTable, BarisStandarGrade> {
  @override
  final GeneratedDatabase attachedDatabase;
  final String? _alias;
  $TabelStandarGradeTable(this.attachedDatabase, [this._alias]);
  static const VerificationMeta _kecamatanMeta = const VerificationMeta(
    'kecamatan',
  );
  @override
  late final GeneratedColumn<String> kecamatan = GeneratedColumn<String>(
    'kecamatan',
    aliasedName,
    false,
    type: DriftSqlType.string,
    requiredDuringInsert: true,
  );
  static const VerificationMeta _diubahPadaMeta = const VerificationMeta(
    'diubahPada',
  );
  @override
  late final GeneratedColumn<DateTime> diubahPada = GeneratedColumn<DateTime>(
    'diubah_pada',
    aliasedName,
    false,
    type: DriftSqlType.dateTime,
    requiredDuringInsert: true,
  );
  static const VerificationMeta _diubahOlehMeta = const VerificationMeta(
    'diubahOleh',
  );
  @override
  late final GeneratedColumn<String> diubahOleh = GeneratedColumn<String>(
    'diubah_oleh',
    aliasedName,
    false,
    type: DriftSqlType.string,
    requiredDuringInsert: true,
  );
  static const VerificationMeta _seqServerMeta = const VerificationMeta(
    'seqServer',
  );
  @override
  late final GeneratedColumn<int> seqServer = GeneratedColumn<int>(
    'seq_server',
    aliasedName,
    true,
    type: DriftSqlType.int,
    requiredDuringInsert: false,
  );
  static const VerificationMeta _idMeta = const VerificationMeta('id');
  @override
  late final GeneratedColumn<String> id = GeneratedColumn<String>(
    'id',
    aliasedName,
    false,
    type: DriftSqlType.string,
    requiredDuringInsert: true,
  );
  static const VerificationMeta _komoditasMeta = const VerificationMeta(
    'komoditas',
  );
  @override
  late final GeneratedColumn<String> komoditas = GeneratedColumn<String>(
    'komoditas',
    aliasedName,
    false,
    type: DriftSqlType.string,
    requiredDuringInsert: true,
  );
  static const VerificationMeta _gradeMeta = const VerificationMeta('grade');
  @override
  late final GeneratedColumn<String> grade = GeneratedColumn<String>(
    'grade',
    aliasedName,
    false,
    type: DriftSqlType.string,
    requiredDuringInsert: true,
  );
  static const VerificationMeta _namaMeta = const VerificationMeta('nama');
  @override
  late final GeneratedColumn<String> nama = GeneratedColumn<String>(
    'nama',
    aliasedName,
    false,
    type: DriftSqlType.string,
    requiredDuringInsert: true,
  );
  static const VerificationMeta _kriteriaMeta = const VerificationMeta(
    'kriteria',
  );
  @override
  late final GeneratedColumn<String> kriteria = GeneratedColumn<String>(
    'kriteria',
    aliasedName,
    false,
    type: DriftSqlType.string,
    requiredDuringInsert: true,
  );
  static const VerificationMeta _fotoPanduanIdMeta = const VerificationMeta(
    'fotoPanduanId',
  );
  @override
  late final GeneratedColumn<String> fotoPanduanId = GeneratedColumn<String>(
    'foto_panduan_id',
    aliasedName,
    true,
    type: DriftSqlType.string,
    requiredDuringInsert: false,
  );
  static const VerificationMeta _urutanMeta = const VerificationMeta('urutan');
  @override
  late final GeneratedColumn<int> urutan = GeneratedColumn<int>(
    'urutan',
    aliasedName,
    false,
    type: DriftSqlType.int,
    requiredDuringInsert: false,
    defaultValue: const Constant(0),
  );
  static const VerificationMeta _aktifMeta = const VerificationMeta('aktif');
  @override
  late final GeneratedColumn<bool> aktif = GeneratedColumn<bool>(
    'aktif',
    aliasedName,
    false,
    type: DriftSqlType.bool,
    requiredDuringInsert: false,
    defaultConstraints: GeneratedColumn.constraintIsAlways(
      'CHECK ("aktif" IN (0, 1))',
    ),
    defaultValue: const Constant(true),
  );
  @override
  List<GeneratedColumn> get $columns => [
    kecamatan,
    diubahPada,
    diubahOleh,
    seqServer,
    id,
    komoditas,
    grade,
    nama,
    kriteria,
    fotoPanduanId,
    urutan,
    aktif,
  ];
  @override
  String get aliasedName => _alias ?? actualTableName;
  @override
  String get actualTableName => $name;
  static const String $name = 'standar_grade';
  @override
  VerificationContext validateIntegrity(
    Insertable<BarisStandarGrade> instance, {
    bool isInserting = false,
  }) {
    final context = VerificationContext();
    final data = instance.toColumns(true);
    if (data.containsKey('kecamatan')) {
      context.handle(
        _kecamatanMeta,
        kecamatan.isAcceptableOrUnknown(data['kecamatan']!, _kecamatanMeta),
      );
    } else if (isInserting) {
      context.missing(_kecamatanMeta);
    }
    if (data.containsKey('diubah_pada')) {
      context.handle(
        _diubahPadaMeta,
        diubahPada.isAcceptableOrUnknown(data['diubah_pada']!, _diubahPadaMeta),
      );
    } else if (isInserting) {
      context.missing(_diubahPadaMeta);
    }
    if (data.containsKey('diubah_oleh')) {
      context.handle(
        _diubahOlehMeta,
        diubahOleh.isAcceptableOrUnknown(data['diubah_oleh']!, _diubahOlehMeta),
      );
    } else if (isInserting) {
      context.missing(_diubahOlehMeta);
    }
    if (data.containsKey('seq_server')) {
      context.handle(
        _seqServerMeta,
        seqServer.isAcceptableOrUnknown(data['seq_server']!, _seqServerMeta),
      );
    }
    if (data.containsKey('id')) {
      context.handle(_idMeta, id.isAcceptableOrUnknown(data['id']!, _idMeta));
    } else if (isInserting) {
      context.missing(_idMeta);
    }
    if (data.containsKey('komoditas')) {
      context.handle(
        _komoditasMeta,
        komoditas.isAcceptableOrUnknown(data['komoditas']!, _komoditasMeta),
      );
    } else if (isInserting) {
      context.missing(_komoditasMeta);
    }
    if (data.containsKey('grade')) {
      context.handle(
        _gradeMeta,
        grade.isAcceptableOrUnknown(data['grade']!, _gradeMeta),
      );
    } else if (isInserting) {
      context.missing(_gradeMeta);
    }
    if (data.containsKey('nama')) {
      context.handle(
        _namaMeta,
        nama.isAcceptableOrUnknown(data['nama']!, _namaMeta),
      );
    } else if (isInserting) {
      context.missing(_namaMeta);
    }
    if (data.containsKey('kriteria')) {
      context.handle(
        _kriteriaMeta,
        kriteria.isAcceptableOrUnknown(data['kriteria']!, _kriteriaMeta),
      );
    } else if (isInserting) {
      context.missing(_kriteriaMeta);
    }
    if (data.containsKey('foto_panduan_id')) {
      context.handle(
        _fotoPanduanIdMeta,
        fotoPanduanId.isAcceptableOrUnknown(
          data['foto_panduan_id']!,
          _fotoPanduanIdMeta,
        ),
      );
    }
    if (data.containsKey('urutan')) {
      context.handle(
        _urutanMeta,
        urutan.isAcceptableOrUnknown(data['urutan']!, _urutanMeta),
      );
    }
    if (data.containsKey('aktif')) {
      context.handle(
        _aktifMeta,
        aktif.isAcceptableOrUnknown(data['aktif']!, _aktifMeta),
      );
    }
    return context;
  }

  @override
  Set<GeneratedColumn> get $primaryKey => {id};
  @override
  BarisStandarGrade map(Map<String, dynamic> data, {String? tablePrefix}) {
    final effectivePrefix = tablePrefix != null ? '$tablePrefix.' : '';
    return BarisStandarGrade(
      kecamatan: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}kecamatan'],
      )!,
      diubahPada: attachedDatabase.typeMapping.read(
        DriftSqlType.dateTime,
        data['${effectivePrefix}diubah_pada'],
      )!,
      diubahOleh: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}diubah_oleh'],
      )!,
      seqServer: attachedDatabase.typeMapping.read(
        DriftSqlType.int,
        data['${effectivePrefix}seq_server'],
      ),
      id: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}id'],
      )!,
      komoditas: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}komoditas'],
      )!,
      grade: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}grade'],
      )!,
      nama: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}nama'],
      )!,
      kriteria: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}kriteria'],
      )!,
      fotoPanduanId: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}foto_panduan_id'],
      ),
      urutan: attachedDatabase.typeMapping.read(
        DriftSqlType.int,
        data['${effectivePrefix}urutan'],
      )!,
      aktif: attachedDatabase.typeMapping.read(
        DriftSqlType.bool,
        data['${effectivePrefix}aktif'],
      )!,
    );
  }

  @override
  $TabelStandarGradeTable createAlias(String alias) {
    return $TabelStandarGradeTable(attachedDatabase, alias);
  }
}

class BarisStandarGrade extends DataClass
    implements Insertable<BarisStandarGrade> {
  final String kecamatan;
  final DateTime diubahPada;
  final String diubahOleh;

  /// Nomor urut server terakhir yang diketahui (null = belum pernah sampai
  /// server). Dipakai sebagai `seqDasar` saat mengubah data master.
  final int? seqServer;

  /// `<komoditas>-<grade>`.
  final String id;
  final String komoditas;
  final String grade;
  final String nama;
  final String kriteria;
  final String? fotoPanduanId;
  final int urutan;
  final bool aktif;
  const BarisStandarGrade({
    required this.kecamatan,
    required this.diubahPada,
    required this.diubahOleh,
    this.seqServer,
    required this.id,
    required this.komoditas,
    required this.grade,
    required this.nama,
    required this.kriteria,
    this.fotoPanduanId,
    required this.urutan,
    required this.aktif,
  });
  @override
  Map<String, Expression> toColumns(bool nullToAbsent) {
    final map = <String, Expression>{};
    map['kecamatan'] = Variable<String>(kecamatan);
    map['diubah_pada'] = Variable<DateTime>(diubahPada);
    map['diubah_oleh'] = Variable<String>(diubahOleh);
    if (!nullToAbsent || seqServer != null) {
      map['seq_server'] = Variable<int>(seqServer);
    }
    map['id'] = Variable<String>(id);
    map['komoditas'] = Variable<String>(komoditas);
    map['grade'] = Variable<String>(grade);
    map['nama'] = Variable<String>(nama);
    map['kriteria'] = Variable<String>(kriteria);
    if (!nullToAbsent || fotoPanduanId != null) {
      map['foto_panduan_id'] = Variable<String>(fotoPanduanId);
    }
    map['urutan'] = Variable<int>(urutan);
    map['aktif'] = Variable<bool>(aktif);
    return map;
  }

  TabelStandarGradeCompanion toCompanion(bool nullToAbsent) {
    return TabelStandarGradeCompanion(
      kecamatan: Value(kecamatan),
      diubahPada: Value(diubahPada),
      diubahOleh: Value(diubahOleh),
      seqServer: seqServer == null && nullToAbsent
          ? const Value.absent()
          : Value(seqServer),
      id: Value(id),
      komoditas: Value(komoditas),
      grade: Value(grade),
      nama: Value(nama),
      kriteria: Value(kriteria),
      fotoPanduanId: fotoPanduanId == null && nullToAbsent
          ? const Value.absent()
          : Value(fotoPanduanId),
      urutan: Value(urutan),
      aktif: Value(aktif),
    );
  }

  factory BarisStandarGrade.fromJson(
    Map<String, dynamic> json, {
    ValueSerializer? serializer,
  }) {
    serializer ??= driftRuntimeOptions.defaultSerializer;
    return BarisStandarGrade(
      kecamatan: serializer.fromJson<String>(json['kecamatan']),
      diubahPada: serializer.fromJson<DateTime>(json['diubahPada']),
      diubahOleh: serializer.fromJson<String>(json['diubahOleh']),
      seqServer: serializer.fromJson<int?>(json['seqServer']),
      id: serializer.fromJson<String>(json['id']),
      komoditas: serializer.fromJson<String>(json['komoditas']),
      grade: serializer.fromJson<String>(json['grade']),
      nama: serializer.fromJson<String>(json['nama']),
      kriteria: serializer.fromJson<String>(json['kriteria']),
      fotoPanduanId: serializer.fromJson<String?>(json['fotoPanduanId']),
      urutan: serializer.fromJson<int>(json['urutan']),
      aktif: serializer.fromJson<bool>(json['aktif']),
    );
  }
  @override
  Map<String, dynamic> toJson({ValueSerializer? serializer}) {
    serializer ??= driftRuntimeOptions.defaultSerializer;
    return <String, dynamic>{
      'kecamatan': serializer.toJson<String>(kecamatan),
      'diubahPada': serializer.toJson<DateTime>(diubahPada),
      'diubahOleh': serializer.toJson<String>(diubahOleh),
      'seqServer': serializer.toJson<int?>(seqServer),
      'id': serializer.toJson<String>(id),
      'komoditas': serializer.toJson<String>(komoditas),
      'grade': serializer.toJson<String>(grade),
      'nama': serializer.toJson<String>(nama),
      'kriteria': serializer.toJson<String>(kriteria),
      'fotoPanduanId': serializer.toJson<String?>(fotoPanduanId),
      'urutan': serializer.toJson<int>(urutan),
      'aktif': serializer.toJson<bool>(aktif),
    };
  }

  BarisStandarGrade copyWith({
    String? kecamatan,
    DateTime? diubahPada,
    String? diubahOleh,
    Value<int?> seqServer = const Value.absent(),
    String? id,
    String? komoditas,
    String? grade,
    String? nama,
    String? kriteria,
    Value<String?> fotoPanduanId = const Value.absent(),
    int? urutan,
    bool? aktif,
  }) => BarisStandarGrade(
    kecamatan: kecamatan ?? this.kecamatan,
    diubahPada: diubahPada ?? this.diubahPada,
    diubahOleh: diubahOleh ?? this.diubahOleh,
    seqServer: seqServer.present ? seqServer.value : this.seqServer,
    id: id ?? this.id,
    komoditas: komoditas ?? this.komoditas,
    grade: grade ?? this.grade,
    nama: nama ?? this.nama,
    kriteria: kriteria ?? this.kriteria,
    fotoPanduanId: fotoPanduanId.present
        ? fotoPanduanId.value
        : this.fotoPanduanId,
    urutan: urutan ?? this.urutan,
    aktif: aktif ?? this.aktif,
  );
  BarisStandarGrade copyWithCompanion(TabelStandarGradeCompanion data) {
    return BarisStandarGrade(
      kecamatan: data.kecamatan.present ? data.kecamatan.value : this.kecamatan,
      diubahPada: data.diubahPada.present
          ? data.diubahPada.value
          : this.diubahPada,
      diubahOleh: data.diubahOleh.present
          ? data.diubahOleh.value
          : this.diubahOleh,
      seqServer: data.seqServer.present ? data.seqServer.value : this.seqServer,
      id: data.id.present ? data.id.value : this.id,
      komoditas: data.komoditas.present ? data.komoditas.value : this.komoditas,
      grade: data.grade.present ? data.grade.value : this.grade,
      nama: data.nama.present ? data.nama.value : this.nama,
      kriteria: data.kriteria.present ? data.kriteria.value : this.kriteria,
      fotoPanduanId: data.fotoPanduanId.present
          ? data.fotoPanduanId.value
          : this.fotoPanduanId,
      urutan: data.urutan.present ? data.urutan.value : this.urutan,
      aktif: data.aktif.present ? data.aktif.value : this.aktif,
    );
  }

  @override
  String toString() {
    return (StringBuffer('BarisStandarGrade(')
          ..write('kecamatan: $kecamatan, ')
          ..write('diubahPada: $diubahPada, ')
          ..write('diubahOleh: $diubahOleh, ')
          ..write('seqServer: $seqServer, ')
          ..write('id: $id, ')
          ..write('komoditas: $komoditas, ')
          ..write('grade: $grade, ')
          ..write('nama: $nama, ')
          ..write('kriteria: $kriteria, ')
          ..write('fotoPanduanId: $fotoPanduanId, ')
          ..write('urutan: $urutan, ')
          ..write('aktif: $aktif')
          ..write(')'))
        .toString();
  }

  @override
  int get hashCode => Object.hash(
    kecamatan,
    diubahPada,
    diubahOleh,
    seqServer,
    id,
    komoditas,
    grade,
    nama,
    kriteria,
    fotoPanduanId,
    urutan,
    aktif,
  );
  @override
  bool operator ==(Object other) =>
      identical(this, other) ||
      (other is BarisStandarGrade &&
          other.kecamatan == this.kecamatan &&
          other.diubahPada == this.diubahPada &&
          other.diubahOleh == this.diubahOleh &&
          other.seqServer == this.seqServer &&
          other.id == this.id &&
          other.komoditas == this.komoditas &&
          other.grade == this.grade &&
          other.nama == this.nama &&
          other.kriteria == this.kriteria &&
          other.fotoPanduanId == this.fotoPanduanId &&
          other.urutan == this.urutan &&
          other.aktif == this.aktif);
}

class TabelStandarGradeCompanion extends UpdateCompanion<BarisStandarGrade> {
  final Value<String> kecamatan;
  final Value<DateTime> diubahPada;
  final Value<String> diubahOleh;
  final Value<int?> seqServer;
  final Value<String> id;
  final Value<String> komoditas;
  final Value<String> grade;
  final Value<String> nama;
  final Value<String> kriteria;
  final Value<String?> fotoPanduanId;
  final Value<int> urutan;
  final Value<bool> aktif;
  final Value<int> rowid;
  const TabelStandarGradeCompanion({
    this.kecamatan = const Value.absent(),
    this.diubahPada = const Value.absent(),
    this.diubahOleh = const Value.absent(),
    this.seqServer = const Value.absent(),
    this.id = const Value.absent(),
    this.komoditas = const Value.absent(),
    this.grade = const Value.absent(),
    this.nama = const Value.absent(),
    this.kriteria = const Value.absent(),
    this.fotoPanduanId = const Value.absent(),
    this.urutan = const Value.absent(),
    this.aktif = const Value.absent(),
    this.rowid = const Value.absent(),
  });
  TabelStandarGradeCompanion.insert({
    required String kecamatan,
    required DateTime diubahPada,
    required String diubahOleh,
    this.seqServer = const Value.absent(),
    required String id,
    required String komoditas,
    required String grade,
    required String nama,
    required String kriteria,
    this.fotoPanduanId = const Value.absent(),
    this.urutan = const Value.absent(),
    this.aktif = const Value.absent(),
    this.rowid = const Value.absent(),
  }) : kecamatan = Value(kecamatan),
       diubahPada = Value(diubahPada),
       diubahOleh = Value(diubahOleh),
       id = Value(id),
       komoditas = Value(komoditas),
       grade = Value(grade),
       nama = Value(nama),
       kriteria = Value(kriteria);
  static Insertable<BarisStandarGrade> custom({
    Expression<String>? kecamatan,
    Expression<DateTime>? diubahPada,
    Expression<String>? diubahOleh,
    Expression<int>? seqServer,
    Expression<String>? id,
    Expression<String>? komoditas,
    Expression<String>? grade,
    Expression<String>? nama,
    Expression<String>? kriteria,
    Expression<String>? fotoPanduanId,
    Expression<int>? urutan,
    Expression<bool>? aktif,
    Expression<int>? rowid,
  }) {
    return RawValuesInsertable({
      if (kecamatan != null) 'kecamatan': kecamatan,
      if (diubahPada != null) 'diubah_pada': diubahPada,
      if (diubahOleh != null) 'diubah_oleh': diubahOleh,
      if (seqServer != null) 'seq_server': seqServer,
      if (id != null) 'id': id,
      if (komoditas != null) 'komoditas': komoditas,
      if (grade != null) 'grade': grade,
      if (nama != null) 'nama': nama,
      if (kriteria != null) 'kriteria': kriteria,
      if (fotoPanduanId != null) 'foto_panduan_id': fotoPanduanId,
      if (urutan != null) 'urutan': urutan,
      if (aktif != null) 'aktif': aktif,
      if (rowid != null) 'rowid': rowid,
    });
  }

  TabelStandarGradeCompanion copyWith({
    Value<String>? kecamatan,
    Value<DateTime>? diubahPada,
    Value<String>? diubahOleh,
    Value<int?>? seqServer,
    Value<String>? id,
    Value<String>? komoditas,
    Value<String>? grade,
    Value<String>? nama,
    Value<String>? kriteria,
    Value<String?>? fotoPanduanId,
    Value<int>? urutan,
    Value<bool>? aktif,
    Value<int>? rowid,
  }) {
    return TabelStandarGradeCompanion(
      kecamatan: kecamatan ?? this.kecamatan,
      diubahPada: diubahPada ?? this.diubahPada,
      diubahOleh: diubahOleh ?? this.diubahOleh,
      seqServer: seqServer ?? this.seqServer,
      id: id ?? this.id,
      komoditas: komoditas ?? this.komoditas,
      grade: grade ?? this.grade,
      nama: nama ?? this.nama,
      kriteria: kriteria ?? this.kriteria,
      fotoPanduanId: fotoPanduanId ?? this.fotoPanduanId,
      urutan: urutan ?? this.urutan,
      aktif: aktif ?? this.aktif,
      rowid: rowid ?? this.rowid,
    );
  }

  @override
  Map<String, Expression> toColumns(bool nullToAbsent) {
    final map = <String, Expression>{};
    if (kecamatan.present) {
      map['kecamatan'] = Variable<String>(kecamatan.value);
    }
    if (diubahPada.present) {
      map['diubah_pada'] = Variable<DateTime>(diubahPada.value);
    }
    if (diubahOleh.present) {
      map['diubah_oleh'] = Variable<String>(diubahOleh.value);
    }
    if (seqServer.present) {
      map['seq_server'] = Variable<int>(seqServer.value);
    }
    if (id.present) {
      map['id'] = Variable<String>(id.value);
    }
    if (komoditas.present) {
      map['komoditas'] = Variable<String>(komoditas.value);
    }
    if (grade.present) {
      map['grade'] = Variable<String>(grade.value);
    }
    if (nama.present) {
      map['nama'] = Variable<String>(nama.value);
    }
    if (kriteria.present) {
      map['kriteria'] = Variable<String>(kriteria.value);
    }
    if (fotoPanduanId.present) {
      map['foto_panduan_id'] = Variable<String>(fotoPanduanId.value);
    }
    if (urutan.present) {
      map['urutan'] = Variable<int>(urutan.value);
    }
    if (aktif.present) {
      map['aktif'] = Variable<bool>(aktif.value);
    }
    if (rowid.present) {
      map['rowid'] = Variable<int>(rowid.value);
    }
    return map;
  }

  @override
  String toString() {
    return (StringBuffer('TabelStandarGradeCompanion(')
          ..write('kecamatan: $kecamatan, ')
          ..write('diubahPada: $diubahPada, ')
          ..write('diubahOleh: $diubahOleh, ')
          ..write('seqServer: $seqServer, ')
          ..write('id: $id, ')
          ..write('komoditas: $komoditas, ')
          ..write('grade: $grade, ')
          ..write('nama: $nama, ')
          ..write('kriteria: $kriteria, ')
          ..write('fotoPanduanId: $fotoPanduanId, ')
          ..write('urutan: $urutan, ')
          ..write('aktif: $aktif, ')
          ..write('rowid: $rowid')
          ..write(')'))
        .toString();
  }
}

class $TabelHargaTable extends TabelHarga
    with TableInfo<$TabelHargaTable, BarisHarga> {
  @override
  final GeneratedDatabase attachedDatabase;
  final String? _alias;
  $TabelHargaTable(this.attachedDatabase, [this._alias]);
  static const VerificationMeta _kecamatanMeta = const VerificationMeta(
    'kecamatan',
  );
  @override
  late final GeneratedColumn<String> kecamatan = GeneratedColumn<String>(
    'kecamatan',
    aliasedName,
    false,
    type: DriftSqlType.string,
    requiredDuringInsert: true,
  );
  static const VerificationMeta _diubahPadaMeta = const VerificationMeta(
    'diubahPada',
  );
  @override
  late final GeneratedColumn<DateTime> diubahPada = GeneratedColumn<DateTime>(
    'diubah_pada',
    aliasedName,
    false,
    type: DriftSqlType.dateTime,
    requiredDuringInsert: true,
  );
  static const VerificationMeta _diubahOlehMeta = const VerificationMeta(
    'diubahOleh',
  );
  @override
  late final GeneratedColumn<String> diubahOleh = GeneratedColumn<String>(
    'diubah_oleh',
    aliasedName,
    false,
    type: DriftSqlType.string,
    requiredDuringInsert: true,
  );
  static const VerificationMeta _seqServerMeta = const VerificationMeta(
    'seqServer',
  );
  @override
  late final GeneratedColumn<int> seqServer = GeneratedColumn<int>(
    'seq_server',
    aliasedName,
    true,
    type: DriftSqlType.int,
    requiredDuringInsert: false,
  );
  static const VerificationMeta _idMeta = const VerificationMeta('id');
  @override
  late final GeneratedColumn<String> id = GeneratedColumn<String>(
    'id',
    aliasedName,
    false,
    type: DriftSqlType.string,
    requiredDuringInsert: true,
  );
  static const VerificationMeta _komoditasMeta = const VerificationMeta(
    'komoditas',
  );
  @override
  late final GeneratedColumn<String> komoditas = GeneratedColumn<String>(
    'komoditas',
    aliasedName,
    false,
    type: DriftSqlType.string,
    requiredDuringInsert: true,
  );
  static const VerificationMeta _gradeMeta = const VerificationMeta('grade');
  @override
  late final GeneratedColumn<String> grade = GeneratedColumn<String>(
    'grade',
    aliasedName,
    false,
    type: DriftSqlType.string,
    requiredDuringInsert: true,
  );
  static const VerificationMeta _hargaPerKgMeta = const VerificationMeta(
    'hargaPerKg',
  );
  @override
  late final GeneratedColumn<int> hargaPerKg = GeneratedColumn<int>(
    'harga_per_kg',
    aliasedName,
    false,
    type: DriftSqlType.int,
    requiredDuringInsert: true,
  );
  static const VerificationMeta _berlakuMulaiMeta = const VerificationMeta(
    'berlakuMulai',
  );
  @override
  late final GeneratedColumn<DateTime> berlakuMulai = GeneratedColumn<DateTime>(
    'berlaku_mulai',
    aliasedName,
    false,
    type: DriftSqlType.dateTime,
    requiredDuringInsert: true,
  );
  static const VerificationMeta _catatanMeta = const VerificationMeta(
    'catatan',
  );
  @override
  late final GeneratedColumn<String> catatan = GeneratedColumn<String>(
    'catatan',
    aliasedName,
    true,
    type: DriftSqlType.string,
    requiredDuringInsert: false,
  );
  @override
  List<GeneratedColumn> get $columns => [
    kecamatan,
    diubahPada,
    diubahOleh,
    seqServer,
    id,
    komoditas,
    grade,
    hargaPerKg,
    berlakuMulai,
    catatan,
  ];
  @override
  String get aliasedName => _alias ?? actualTableName;
  @override
  String get actualTableName => $name;
  static const String $name = 'harga';
  @override
  VerificationContext validateIntegrity(
    Insertable<BarisHarga> instance, {
    bool isInserting = false,
  }) {
    final context = VerificationContext();
    final data = instance.toColumns(true);
    if (data.containsKey('kecamatan')) {
      context.handle(
        _kecamatanMeta,
        kecamatan.isAcceptableOrUnknown(data['kecamatan']!, _kecamatanMeta),
      );
    } else if (isInserting) {
      context.missing(_kecamatanMeta);
    }
    if (data.containsKey('diubah_pada')) {
      context.handle(
        _diubahPadaMeta,
        diubahPada.isAcceptableOrUnknown(data['diubah_pada']!, _diubahPadaMeta),
      );
    } else if (isInserting) {
      context.missing(_diubahPadaMeta);
    }
    if (data.containsKey('diubah_oleh')) {
      context.handle(
        _diubahOlehMeta,
        diubahOleh.isAcceptableOrUnknown(data['diubah_oleh']!, _diubahOlehMeta),
      );
    } else if (isInserting) {
      context.missing(_diubahOlehMeta);
    }
    if (data.containsKey('seq_server')) {
      context.handle(
        _seqServerMeta,
        seqServer.isAcceptableOrUnknown(data['seq_server']!, _seqServerMeta),
      );
    }
    if (data.containsKey('id')) {
      context.handle(_idMeta, id.isAcceptableOrUnknown(data['id']!, _idMeta));
    } else if (isInserting) {
      context.missing(_idMeta);
    }
    if (data.containsKey('komoditas')) {
      context.handle(
        _komoditasMeta,
        komoditas.isAcceptableOrUnknown(data['komoditas']!, _komoditasMeta),
      );
    } else if (isInserting) {
      context.missing(_komoditasMeta);
    }
    if (data.containsKey('grade')) {
      context.handle(
        _gradeMeta,
        grade.isAcceptableOrUnknown(data['grade']!, _gradeMeta),
      );
    } else if (isInserting) {
      context.missing(_gradeMeta);
    }
    if (data.containsKey('harga_per_kg')) {
      context.handle(
        _hargaPerKgMeta,
        hargaPerKg.isAcceptableOrUnknown(
          data['harga_per_kg']!,
          _hargaPerKgMeta,
        ),
      );
    } else if (isInserting) {
      context.missing(_hargaPerKgMeta);
    }
    if (data.containsKey('berlaku_mulai')) {
      context.handle(
        _berlakuMulaiMeta,
        berlakuMulai.isAcceptableOrUnknown(
          data['berlaku_mulai']!,
          _berlakuMulaiMeta,
        ),
      );
    } else if (isInserting) {
      context.missing(_berlakuMulaiMeta);
    }
    if (data.containsKey('catatan')) {
      context.handle(
        _catatanMeta,
        catatan.isAcceptableOrUnknown(data['catatan']!, _catatanMeta),
      );
    }
    return context;
  }

  @override
  Set<GeneratedColumn> get $primaryKey => {id};
  @override
  BarisHarga map(Map<String, dynamic> data, {String? tablePrefix}) {
    final effectivePrefix = tablePrefix != null ? '$tablePrefix.' : '';
    return BarisHarga(
      kecamatan: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}kecamatan'],
      )!,
      diubahPada: attachedDatabase.typeMapping.read(
        DriftSqlType.dateTime,
        data['${effectivePrefix}diubah_pada'],
      )!,
      diubahOleh: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}diubah_oleh'],
      )!,
      seqServer: attachedDatabase.typeMapping.read(
        DriftSqlType.int,
        data['${effectivePrefix}seq_server'],
      ),
      id: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}id'],
      )!,
      komoditas: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}komoditas'],
      )!,
      grade: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}grade'],
      )!,
      hargaPerKg: attachedDatabase.typeMapping.read(
        DriftSqlType.int,
        data['${effectivePrefix}harga_per_kg'],
      )!,
      berlakuMulai: attachedDatabase.typeMapping.read(
        DriftSqlType.dateTime,
        data['${effectivePrefix}berlaku_mulai'],
      )!,
      catatan: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}catatan'],
      ),
    );
  }

  @override
  $TabelHargaTable createAlias(String alias) {
    return $TabelHargaTable(attachedDatabase, alias);
  }
}

class BarisHarga extends DataClass implements Insertable<BarisHarga> {
  final String kecamatan;
  final DateTime diubahPada;
  final String diubahOleh;

  /// Nomor urut server terakhir yang diketahui (null = belum pernah sampai
  /// server). Dipakai sebagai `seqDasar` saat mengubah data master.
  final int? seqServer;
  final String id;
  final String komoditas;
  final String grade;
  final int hargaPerKg;
  final DateTime berlakuMulai;
  final String? catatan;
  const BarisHarga({
    required this.kecamatan,
    required this.diubahPada,
    required this.diubahOleh,
    this.seqServer,
    required this.id,
    required this.komoditas,
    required this.grade,
    required this.hargaPerKg,
    required this.berlakuMulai,
    this.catatan,
  });
  @override
  Map<String, Expression> toColumns(bool nullToAbsent) {
    final map = <String, Expression>{};
    map['kecamatan'] = Variable<String>(kecamatan);
    map['diubah_pada'] = Variable<DateTime>(diubahPada);
    map['diubah_oleh'] = Variable<String>(diubahOleh);
    if (!nullToAbsent || seqServer != null) {
      map['seq_server'] = Variable<int>(seqServer);
    }
    map['id'] = Variable<String>(id);
    map['komoditas'] = Variable<String>(komoditas);
    map['grade'] = Variable<String>(grade);
    map['harga_per_kg'] = Variable<int>(hargaPerKg);
    map['berlaku_mulai'] = Variable<DateTime>(berlakuMulai);
    if (!nullToAbsent || catatan != null) {
      map['catatan'] = Variable<String>(catatan);
    }
    return map;
  }

  TabelHargaCompanion toCompanion(bool nullToAbsent) {
    return TabelHargaCompanion(
      kecamatan: Value(kecamatan),
      diubahPada: Value(diubahPada),
      diubahOleh: Value(diubahOleh),
      seqServer: seqServer == null && nullToAbsent
          ? const Value.absent()
          : Value(seqServer),
      id: Value(id),
      komoditas: Value(komoditas),
      grade: Value(grade),
      hargaPerKg: Value(hargaPerKg),
      berlakuMulai: Value(berlakuMulai),
      catatan: catatan == null && nullToAbsent
          ? const Value.absent()
          : Value(catatan),
    );
  }

  factory BarisHarga.fromJson(
    Map<String, dynamic> json, {
    ValueSerializer? serializer,
  }) {
    serializer ??= driftRuntimeOptions.defaultSerializer;
    return BarisHarga(
      kecamatan: serializer.fromJson<String>(json['kecamatan']),
      diubahPada: serializer.fromJson<DateTime>(json['diubahPada']),
      diubahOleh: serializer.fromJson<String>(json['diubahOleh']),
      seqServer: serializer.fromJson<int?>(json['seqServer']),
      id: serializer.fromJson<String>(json['id']),
      komoditas: serializer.fromJson<String>(json['komoditas']),
      grade: serializer.fromJson<String>(json['grade']),
      hargaPerKg: serializer.fromJson<int>(json['hargaPerKg']),
      berlakuMulai: serializer.fromJson<DateTime>(json['berlakuMulai']),
      catatan: serializer.fromJson<String?>(json['catatan']),
    );
  }
  @override
  Map<String, dynamic> toJson({ValueSerializer? serializer}) {
    serializer ??= driftRuntimeOptions.defaultSerializer;
    return <String, dynamic>{
      'kecamatan': serializer.toJson<String>(kecamatan),
      'diubahPada': serializer.toJson<DateTime>(diubahPada),
      'diubahOleh': serializer.toJson<String>(diubahOleh),
      'seqServer': serializer.toJson<int?>(seqServer),
      'id': serializer.toJson<String>(id),
      'komoditas': serializer.toJson<String>(komoditas),
      'grade': serializer.toJson<String>(grade),
      'hargaPerKg': serializer.toJson<int>(hargaPerKg),
      'berlakuMulai': serializer.toJson<DateTime>(berlakuMulai),
      'catatan': serializer.toJson<String?>(catatan),
    };
  }

  BarisHarga copyWith({
    String? kecamatan,
    DateTime? diubahPada,
    String? diubahOleh,
    Value<int?> seqServer = const Value.absent(),
    String? id,
    String? komoditas,
    String? grade,
    int? hargaPerKg,
    DateTime? berlakuMulai,
    Value<String?> catatan = const Value.absent(),
  }) => BarisHarga(
    kecamatan: kecamatan ?? this.kecamatan,
    diubahPada: diubahPada ?? this.diubahPada,
    diubahOleh: diubahOleh ?? this.diubahOleh,
    seqServer: seqServer.present ? seqServer.value : this.seqServer,
    id: id ?? this.id,
    komoditas: komoditas ?? this.komoditas,
    grade: grade ?? this.grade,
    hargaPerKg: hargaPerKg ?? this.hargaPerKg,
    berlakuMulai: berlakuMulai ?? this.berlakuMulai,
    catatan: catatan.present ? catatan.value : this.catatan,
  );
  BarisHarga copyWithCompanion(TabelHargaCompanion data) {
    return BarisHarga(
      kecamatan: data.kecamatan.present ? data.kecamatan.value : this.kecamatan,
      diubahPada: data.diubahPada.present
          ? data.diubahPada.value
          : this.diubahPada,
      diubahOleh: data.diubahOleh.present
          ? data.diubahOleh.value
          : this.diubahOleh,
      seqServer: data.seqServer.present ? data.seqServer.value : this.seqServer,
      id: data.id.present ? data.id.value : this.id,
      komoditas: data.komoditas.present ? data.komoditas.value : this.komoditas,
      grade: data.grade.present ? data.grade.value : this.grade,
      hargaPerKg: data.hargaPerKg.present
          ? data.hargaPerKg.value
          : this.hargaPerKg,
      berlakuMulai: data.berlakuMulai.present
          ? data.berlakuMulai.value
          : this.berlakuMulai,
      catatan: data.catatan.present ? data.catatan.value : this.catatan,
    );
  }

  @override
  String toString() {
    return (StringBuffer('BarisHarga(')
          ..write('kecamatan: $kecamatan, ')
          ..write('diubahPada: $diubahPada, ')
          ..write('diubahOleh: $diubahOleh, ')
          ..write('seqServer: $seqServer, ')
          ..write('id: $id, ')
          ..write('komoditas: $komoditas, ')
          ..write('grade: $grade, ')
          ..write('hargaPerKg: $hargaPerKg, ')
          ..write('berlakuMulai: $berlakuMulai, ')
          ..write('catatan: $catatan')
          ..write(')'))
        .toString();
  }

  @override
  int get hashCode => Object.hash(
    kecamatan,
    diubahPada,
    diubahOleh,
    seqServer,
    id,
    komoditas,
    grade,
    hargaPerKg,
    berlakuMulai,
    catatan,
  );
  @override
  bool operator ==(Object other) =>
      identical(this, other) ||
      (other is BarisHarga &&
          other.kecamatan == this.kecamatan &&
          other.diubahPada == this.diubahPada &&
          other.diubahOleh == this.diubahOleh &&
          other.seqServer == this.seqServer &&
          other.id == this.id &&
          other.komoditas == this.komoditas &&
          other.grade == this.grade &&
          other.hargaPerKg == this.hargaPerKg &&
          other.berlakuMulai == this.berlakuMulai &&
          other.catatan == this.catatan);
}

class TabelHargaCompanion extends UpdateCompanion<BarisHarga> {
  final Value<String> kecamatan;
  final Value<DateTime> diubahPada;
  final Value<String> diubahOleh;
  final Value<int?> seqServer;
  final Value<String> id;
  final Value<String> komoditas;
  final Value<String> grade;
  final Value<int> hargaPerKg;
  final Value<DateTime> berlakuMulai;
  final Value<String?> catatan;
  final Value<int> rowid;
  const TabelHargaCompanion({
    this.kecamatan = const Value.absent(),
    this.diubahPada = const Value.absent(),
    this.diubahOleh = const Value.absent(),
    this.seqServer = const Value.absent(),
    this.id = const Value.absent(),
    this.komoditas = const Value.absent(),
    this.grade = const Value.absent(),
    this.hargaPerKg = const Value.absent(),
    this.berlakuMulai = const Value.absent(),
    this.catatan = const Value.absent(),
    this.rowid = const Value.absent(),
  });
  TabelHargaCompanion.insert({
    required String kecamatan,
    required DateTime diubahPada,
    required String diubahOleh,
    this.seqServer = const Value.absent(),
    required String id,
    required String komoditas,
    required String grade,
    required int hargaPerKg,
    required DateTime berlakuMulai,
    this.catatan = const Value.absent(),
    this.rowid = const Value.absent(),
  }) : kecamatan = Value(kecamatan),
       diubahPada = Value(diubahPada),
       diubahOleh = Value(diubahOleh),
       id = Value(id),
       komoditas = Value(komoditas),
       grade = Value(grade),
       hargaPerKg = Value(hargaPerKg),
       berlakuMulai = Value(berlakuMulai);
  static Insertable<BarisHarga> custom({
    Expression<String>? kecamatan,
    Expression<DateTime>? diubahPada,
    Expression<String>? diubahOleh,
    Expression<int>? seqServer,
    Expression<String>? id,
    Expression<String>? komoditas,
    Expression<String>? grade,
    Expression<int>? hargaPerKg,
    Expression<DateTime>? berlakuMulai,
    Expression<String>? catatan,
    Expression<int>? rowid,
  }) {
    return RawValuesInsertable({
      if (kecamatan != null) 'kecamatan': kecamatan,
      if (diubahPada != null) 'diubah_pada': diubahPada,
      if (diubahOleh != null) 'diubah_oleh': diubahOleh,
      if (seqServer != null) 'seq_server': seqServer,
      if (id != null) 'id': id,
      if (komoditas != null) 'komoditas': komoditas,
      if (grade != null) 'grade': grade,
      if (hargaPerKg != null) 'harga_per_kg': hargaPerKg,
      if (berlakuMulai != null) 'berlaku_mulai': berlakuMulai,
      if (catatan != null) 'catatan': catatan,
      if (rowid != null) 'rowid': rowid,
    });
  }

  TabelHargaCompanion copyWith({
    Value<String>? kecamatan,
    Value<DateTime>? diubahPada,
    Value<String>? diubahOleh,
    Value<int?>? seqServer,
    Value<String>? id,
    Value<String>? komoditas,
    Value<String>? grade,
    Value<int>? hargaPerKg,
    Value<DateTime>? berlakuMulai,
    Value<String?>? catatan,
    Value<int>? rowid,
  }) {
    return TabelHargaCompanion(
      kecamatan: kecamatan ?? this.kecamatan,
      diubahPada: diubahPada ?? this.diubahPada,
      diubahOleh: diubahOleh ?? this.diubahOleh,
      seqServer: seqServer ?? this.seqServer,
      id: id ?? this.id,
      komoditas: komoditas ?? this.komoditas,
      grade: grade ?? this.grade,
      hargaPerKg: hargaPerKg ?? this.hargaPerKg,
      berlakuMulai: berlakuMulai ?? this.berlakuMulai,
      catatan: catatan ?? this.catatan,
      rowid: rowid ?? this.rowid,
    );
  }

  @override
  Map<String, Expression> toColumns(bool nullToAbsent) {
    final map = <String, Expression>{};
    if (kecamatan.present) {
      map['kecamatan'] = Variable<String>(kecamatan.value);
    }
    if (diubahPada.present) {
      map['diubah_pada'] = Variable<DateTime>(diubahPada.value);
    }
    if (diubahOleh.present) {
      map['diubah_oleh'] = Variable<String>(diubahOleh.value);
    }
    if (seqServer.present) {
      map['seq_server'] = Variable<int>(seqServer.value);
    }
    if (id.present) {
      map['id'] = Variable<String>(id.value);
    }
    if (komoditas.present) {
      map['komoditas'] = Variable<String>(komoditas.value);
    }
    if (grade.present) {
      map['grade'] = Variable<String>(grade.value);
    }
    if (hargaPerKg.present) {
      map['harga_per_kg'] = Variable<int>(hargaPerKg.value);
    }
    if (berlakuMulai.present) {
      map['berlaku_mulai'] = Variable<DateTime>(berlakuMulai.value);
    }
    if (catatan.present) {
      map['catatan'] = Variable<String>(catatan.value);
    }
    if (rowid.present) {
      map['rowid'] = Variable<int>(rowid.value);
    }
    return map;
  }

  @override
  String toString() {
    return (StringBuffer('TabelHargaCompanion(')
          ..write('kecamatan: $kecamatan, ')
          ..write('diubahPada: $diubahPada, ')
          ..write('diubahOleh: $diubahOleh, ')
          ..write('seqServer: $seqServer, ')
          ..write('id: $id, ')
          ..write('komoditas: $komoditas, ')
          ..write('grade: $grade, ')
          ..write('hargaPerKg: $hargaPerKg, ')
          ..write('berlakuMulai: $berlakuMulai, ')
          ..write('catatan: $catatan, ')
          ..write('rowid: $rowid')
          ..write(')'))
        .toString();
  }
}

class $TabelFotoTable extends TabelFoto
    with TableInfo<$TabelFotoTable, BarisFoto> {
  @override
  final GeneratedDatabase attachedDatabase;
  final String? _alias;
  $TabelFotoTable(this.attachedDatabase, [this._alias]);
  static const VerificationMeta _kecamatanMeta = const VerificationMeta(
    'kecamatan',
  );
  @override
  late final GeneratedColumn<String> kecamatan = GeneratedColumn<String>(
    'kecamatan',
    aliasedName,
    false,
    type: DriftSqlType.string,
    requiredDuringInsert: true,
  );
  static const VerificationMeta _diubahPadaMeta = const VerificationMeta(
    'diubahPada',
  );
  @override
  late final GeneratedColumn<DateTime> diubahPada = GeneratedColumn<DateTime>(
    'diubah_pada',
    aliasedName,
    false,
    type: DriftSqlType.dateTime,
    requiredDuringInsert: true,
  );
  static const VerificationMeta _diubahOlehMeta = const VerificationMeta(
    'diubahOleh',
  );
  @override
  late final GeneratedColumn<String> diubahOleh = GeneratedColumn<String>(
    'diubah_oleh',
    aliasedName,
    false,
    type: DriftSqlType.string,
    requiredDuringInsert: true,
  );
  static const VerificationMeta _seqServerMeta = const VerificationMeta(
    'seqServer',
  );
  @override
  late final GeneratedColumn<int> seqServer = GeneratedColumn<int>(
    'seq_server',
    aliasedName,
    true,
    type: DriftSqlType.int,
    requiredDuringInsert: false,
  );
  static const VerificationMeta _idMeta = const VerificationMeta('id');
  @override
  late final GeneratedColumn<String> id = GeneratedColumn<String>(
    'id',
    aliasedName,
    false,
    type: DriftSqlType.string,
    requiredDuringInsert: true,
  );
  static const VerificationMeta _jenisMeta = const VerificationMeta('jenis');
  @override
  late final GeneratedColumn<String> jenis = GeneratedColumn<String>(
    'jenis',
    aliasedName,
    false,
    type: DriftSqlType.string,
    requiredDuringInsert: true,
  );
  static const VerificationMeta _jalurLokalMeta = const VerificationMeta(
    'jalurLokal',
  );
  @override
  late final GeneratedColumn<String> jalurLokal = GeneratedColumn<String>(
    'jalur_lokal',
    aliasedName,
    true,
    type: DriftSqlType.string,
    requiredDuringInsert: false,
  );
  static const VerificationMeta _terunggahMeta = const VerificationMeta(
    'terunggah',
  );
  @override
  late final GeneratedColumn<bool> terunggah = GeneratedColumn<bool>(
    'terunggah',
    aliasedName,
    false,
    type: DriftSqlType.bool,
    requiredDuringInsert: false,
    defaultConstraints: GeneratedColumn.constraintIsAlways(
      'CHECK ("terunggah" IN (0, 1))',
    ),
    defaultValue: const Constant(false),
  );
  @override
  List<GeneratedColumn> get $columns => [
    kecamatan,
    diubahPada,
    diubahOleh,
    seqServer,
    id,
    jenis,
    jalurLokal,
    terunggah,
  ];
  @override
  String get aliasedName => _alias ?? actualTableName;
  @override
  String get actualTableName => $name;
  static const String $name = 'foto';
  @override
  VerificationContext validateIntegrity(
    Insertable<BarisFoto> instance, {
    bool isInserting = false,
  }) {
    final context = VerificationContext();
    final data = instance.toColumns(true);
    if (data.containsKey('kecamatan')) {
      context.handle(
        _kecamatanMeta,
        kecamatan.isAcceptableOrUnknown(data['kecamatan']!, _kecamatanMeta),
      );
    } else if (isInserting) {
      context.missing(_kecamatanMeta);
    }
    if (data.containsKey('diubah_pada')) {
      context.handle(
        _diubahPadaMeta,
        diubahPada.isAcceptableOrUnknown(data['diubah_pada']!, _diubahPadaMeta),
      );
    } else if (isInserting) {
      context.missing(_diubahPadaMeta);
    }
    if (data.containsKey('diubah_oleh')) {
      context.handle(
        _diubahOlehMeta,
        diubahOleh.isAcceptableOrUnknown(data['diubah_oleh']!, _diubahOlehMeta),
      );
    } else if (isInserting) {
      context.missing(_diubahOlehMeta);
    }
    if (data.containsKey('seq_server')) {
      context.handle(
        _seqServerMeta,
        seqServer.isAcceptableOrUnknown(data['seq_server']!, _seqServerMeta),
      );
    }
    if (data.containsKey('id')) {
      context.handle(_idMeta, id.isAcceptableOrUnknown(data['id']!, _idMeta));
    } else if (isInserting) {
      context.missing(_idMeta);
    }
    if (data.containsKey('jenis')) {
      context.handle(
        _jenisMeta,
        jenis.isAcceptableOrUnknown(data['jenis']!, _jenisMeta),
      );
    } else if (isInserting) {
      context.missing(_jenisMeta);
    }
    if (data.containsKey('jalur_lokal')) {
      context.handle(
        _jalurLokalMeta,
        jalurLokal.isAcceptableOrUnknown(data['jalur_lokal']!, _jalurLokalMeta),
      );
    }
    if (data.containsKey('terunggah')) {
      context.handle(
        _terunggahMeta,
        terunggah.isAcceptableOrUnknown(data['terunggah']!, _terunggahMeta),
      );
    }
    return context;
  }

  @override
  Set<GeneratedColumn> get $primaryKey => {id};
  @override
  BarisFoto map(Map<String, dynamic> data, {String? tablePrefix}) {
    final effectivePrefix = tablePrefix != null ? '$tablePrefix.' : '';
    return BarisFoto(
      kecamatan: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}kecamatan'],
      )!,
      diubahPada: attachedDatabase.typeMapping.read(
        DriftSqlType.dateTime,
        data['${effectivePrefix}diubah_pada'],
      )!,
      diubahOleh: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}diubah_oleh'],
      )!,
      seqServer: attachedDatabase.typeMapping.read(
        DriftSqlType.int,
        data['${effectivePrefix}seq_server'],
      ),
      id: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}id'],
      )!,
      jenis: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}jenis'],
      )!,
      jalurLokal: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}jalur_lokal'],
      ),
      terunggah: attachedDatabase.typeMapping.read(
        DriftSqlType.bool,
        data['${effectivePrefix}terunggah'],
      )!,
    );
  }

  @override
  $TabelFotoTable createAlias(String alias) {
    return $TabelFotoTable(attachedDatabase, alias);
  }
}

class BarisFoto extends DataClass implements Insertable<BarisFoto> {
  final String kecamatan;
  final DateTime diubahPada;
  final String diubahOleh;

  /// Nomor urut server terakhir yang diketahui (null = belum pernah sampai
  /// server). Dipakai sebagai `seqDasar` saat mengubah data master.
  final int? seqServer;
  final String id;

  /// `sampel` atau `panduan`.
  final String jenis;
  final String? jalurLokal;
  final bool terunggah;
  const BarisFoto({
    required this.kecamatan,
    required this.diubahPada,
    required this.diubahOleh,
    this.seqServer,
    required this.id,
    required this.jenis,
    this.jalurLokal,
    required this.terunggah,
  });
  @override
  Map<String, Expression> toColumns(bool nullToAbsent) {
    final map = <String, Expression>{};
    map['kecamatan'] = Variable<String>(kecamatan);
    map['diubah_pada'] = Variable<DateTime>(diubahPada);
    map['diubah_oleh'] = Variable<String>(diubahOleh);
    if (!nullToAbsent || seqServer != null) {
      map['seq_server'] = Variable<int>(seqServer);
    }
    map['id'] = Variable<String>(id);
    map['jenis'] = Variable<String>(jenis);
    if (!nullToAbsent || jalurLokal != null) {
      map['jalur_lokal'] = Variable<String>(jalurLokal);
    }
    map['terunggah'] = Variable<bool>(terunggah);
    return map;
  }

  TabelFotoCompanion toCompanion(bool nullToAbsent) {
    return TabelFotoCompanion(
      kecamatan: Value(kecamatan),
      diubahPada: Value(diubahPada),
      diubahOleh: Value(diubahOleh),
      seqServer: seqServer == null && nullToAbsent
          ? const Value.absent()
          : Value(seqServer),
      id: Value(id),
      jenis: Value(jenis),
      jalurLokal: jalurLokal == null && nullToAbsent
          ? const Value.absent()
          : Value(jalurLokal),
      terunggah: Value(terunggah),
    );
  }

  factory BarisFoto.fromJson(
    Map<String, dynamic> json, {
    ValueSerializer? serializer,
  }) {
    serializer ??= driftRuntimeOptions.defaultSerializer;
    return BarisFoto(
      kecamatan: serializer.fromJson<String>(json['kecamatan']),
      diubahPada: serializer.fromJson<DateTime>(json['diubahPada']),
      diubahOleh: serializer.fromJson<String>(json['diubahOleh']),
      seqServer: serializer.fromJson<int?>(json['seqServer']),
      id: serializer.fromJson<String>(json['id']),
      jenis: serializer.fromJson<String>(json['jenis']),
      jalurLokal: serializer.fromJson<String?>(json['jalurLokal']),
      terunggah: serializer.fromJson<bool>(json['terunggah']),
    );
  }
  @override
  Map<String, dynamic> toJson({ValueSerializer? serializer}) {
    serializer ??= driftRuntimeOptions.defaultSerializer;
    return <String, dynamic>{
      'kecamatan': serializer.toJson<String>(kecamatan),
      'diubahPada': serializer.toJson<DateTime>(diubahPada),
      'diubahOleh': serializer.toJson<String>(diubahOleh),
      'seqServer': serializer.toJson<int?>(seqServer),
      'id': serializer.toJson<String>(id),
      'jenis': serializer.toJson<String>(jenis),
      'jalurLokal': serializer.toJson<String?>(jalurLokal),
      'terunggah': serializer.toJson<bool>(terunggah),
    };
  }

  BarisFoto copyWith({
    String? kecamatan,
    DateTime? diubahPada,
    String? diubahOleh,
    Value<int?> seqServer = const Value.absent(),
    String? id,
    String? jenis,
    Value<String?> jalurLokal = const Value.absent(),
    bool? terunggah,
  }) => BarisFoto(
    kecamatan: kecamatan ?? this.kecamatan,
    diubahPada: diubahPada ?? this.diubahPada,
    diubahOleh: diubahOleh ?? this.diubahOleh,
    seqServer: seqServer.present ? seqServer.value : this.seqServer,
    id: id ?? this.id,
    jenis: jenis ?? this.jenis,
    jalurLokal: jalurLokal.present ? jalurLokal.value : this.jalurLokal,
    terunggah: terunggah ?? this.terunggah,
  );
  BarisFoto copyWithCompanion(TabelFotoCompanion data) {
    return BarisFoto(
      kecamatan: data.kecamatan.present ? data.kecamatan.value : this.kecamatan,
      diubahPada: data.diubahPada.present
          ? data.diubahPada.value
          : this.diubahPada,
      diubahOleh: data.diubahOleh.present
          ? data.diubahOleh.value
          : this.diubahOleh,
      seqServer: data.seqServer.present ? data.seqServer.value : this.seqServer,
      id: data.id.present ? data.id.value : this.id,
      jenis: data.jenis.present ? data.jenis.value : this.jenis,
      jalurLokal: data.jalurLokal.present
          ? data.jalurLokal.value
          : this.jalurLokal,
      terunggah: data.terunggah.present ? data.terunggah.value : this.terunggah,
    );
  }

  @override
  String toString() {
    return (StringBuffer('BarisFoto(')
          ..write('kecamatan: $kecamatan, ')
          ..write('diubahPada: $diubahPada, ')
          ..write('diubahOleh: $diubahOleh, ')
          ..write('seqServer: $seqServer, ')
          ..write('id: $id, ')
          ..write('jenis: $jenis, ')
          ..write('jalurLokal: $jalurLokal, ')
          ..write('terunggah: $terunggah')
          ..write(')'))
        .toString();
  }

  @override
  int get hashCode => Object.hash(
    kecamatan,
    diubahPada,
    diubahOleh,
    seqServer,
    id,
    jenis,
    jalurLokal,
    terunggah,
  );
  @override
  bool operator ==(Object other) =>
      identical(this, other) ||
      (other is BarisFoto &&
          other.kecamatan == this.kecamatan &&
          other.diubahPada == this.diubahPada &&
          other.diubahOleh == this.diubahOleh &&
          other.seqServer == this.seqServer &&
          other.id == this.id &&
          other.jenis == this.jenis &&
          other.jalurLokal == this.jalurLokal &&
          other.terunggah == this.terunggah);
}

class TabelFotoCompanion extends UpdateCompanion<BarisFoto> {
  final Value<String> kecamatan;
  final Value<DateTime> diubahPada;
  final Value<String> diubahOleh;
  final Value<int?> seqServer;
  final Value<String> id;
  final Value<String> jenis;
  final Value<String?> jalurLokal;
  final Value<bool> terunggah;
  final Value<int> rowid;
  const TabelFotoCompanion({
    this.kecamatan = const Value.absent(),
    this.diubahPada = const Value.absent(),
    this.diubahOleh = const Value.absent(),
    this.seqServer = const Value.absent(),
    this.id = const Value.absent(),
    this.jenis = const Value.absent(),
    this.jalurLokal = const Value.absent(),
    this.terunggah = const Value.absent(),
    this.rowid = const Value.absent(),
  });
  TabelFotoCompanion.insert({
    required String kecamatan,
    required DateTime diubahPada,
    required String diubahOleh,
    this.seqServer = const Value.absent(),
    required String id,
    required String jenis,
    this.jalurLokal = const Value.absent(),
    this.terunggah = const Value.absent(),
    this.rowid = const Value.absent(),
  }) : kecamatan = Value(kecamatan),
       diubahPada = Value(diubahPada),
       diubahOleh = Value(diubahOleh),
       id = Value(id),
       jenis = Value(jenis);
  static Insertable<BarisFoto> custom({
    Expression<String>? kecamatan,
    Expression<DateTime>? diubahPada,
    Expression<String>? diubahOleh,
    Expression<int>? seqServer,
    Expression<String>? id,
    Expression<String>? jenis,
    Expression<String>? jalurLokal,
    Expression<bool>? terunggah,
    Expression<int>? rowid,
  }) {
    return RawValuesInsertable({
      if (kecamatan != null) 'kecamatan': kecamatan,
      if (diubahPada != null) 'diubah_pada': diubahPada,
      if (diubahOleh != null) 'diubah_oleh': diubahOleh,
      if (seqServer != null) 'seq_server': seqServer,
      if (id != null) 'id': id,
      if (jenis != null) 'jenis': jenis,
      if (jalurLokal != null) 'jalur_lokal': jalurLokal,
      if (terunggah != null) 'terunggah': terunggah,
      if (rowid != null) 'rowid': rowid,
    });
  }

  TabelFotoCompanion copyWith({
    Value<String>? kecamatan,
    Value<DateTime>? diubahPada,
    Value<String>? diubahOleh,
    Value<int?>? seqServer,
    Value<String>? id,
    Value<String>? jenis,
    Value<String?>? jalurLokal,
    Value<bool>? terunggah,
    Value<int>? rowid,
  }) {
    return TabelFotoCompanion(
      kecamatan: kecamatan ?? this.kecamatan,
      diubahPada: diubahPada ?? this.diubahPada,
      diubahOleh: diubahOleh ?? this.diubahOleh,
      seqServer: seqServer ?? this.seqServer,
      id: id ?? this.id,
      jenis: jenis ?? this.jenis,
      jalurLokal: jalurLokal ?? this.jalurLokal,
      terunggah: terunggah ?? this.terunggah,
      rowid: rowid ?? this.rowid,
    );
  }

  @override
  Map<String, Expression> toColumns(bool nullToAbsent) {
    final map = <String, Expression>{};
    if (kecamatan.present) {
      map['kecamatan'] = Variable<String>(kecamatan.value);
    }
    if (diubahPada.present) {
      map['diubah_pada'] = Variable<DateTime>(diubahPada.value);
    }
    if (diubahOleh.present) {
      map['diubah_oleh'] = Variable<String>(diubahOleh.value);
    }
    if (seqServer.present) {
      map['seq_server'] = Variable<int>(seqServer.value);
    }
    if (id.present) {
      map['id'] = Variable<String>(id.value);
    }
    if (jenis.present) {
      map['jenis'] = Variable<String>(jenis.value);
    }
    if (jalurLokal.present) {
      map['jalur_lokal'] = Variable<String>(jalurLokal.value);
    }
    if (terunggah.present) {
      map['terunggah'] = Variable<bool>(terunggah.value);
    }
    if (rowid.present) {
      map['rowid'] = Variable<int>(rowid.value);
    }
    return map;
  }

  @override
  String toString() {
    return (StringBuffer('TabelFotoCompanion(')
          ..write('kecamatan: $kecamatan, ')
          ..write('diubahPada: $diubahPada, ')
          ..write('diubahOleh: $diubahOleh, ')
          ..write('seqServer: $seqServer, ')
          ..write('id: $id, ')
          ..write('jenis: $jenis, ')
          ..write('jalurLokal: $jalurLokal, ')
          ..write('terunggah: $terunggah, ')
          ..write('rowid: $rowid')
          ..write(')'))
        .toString();
  }
}

class $TabelUjiSilangTable extends TabelUjiSilang
    with TableInfo<$TabelUjiSilangTable, BarisUjiSilang> {
  @override
  final GeneratedDatabase attachedDatabase;
  final String? _alias;
  $TabelUjiSilangTable(this.attachedDatabase, [this._alias]);
  static const VerificationMeta _kecamatanMeta = const VerificationMeta(
    'kecamatan',
  );
  @override
  late final GeneratedColumn<String> kecamatan = GeneratedColumn<String>(
    'kecamatan',
    aliasedName,
    false,
    type: DriftSqlType.string,
    requiredDuringInsert: true,
  );
  static const VerificationMeta _diubahPadaMeta = const VerificationMeta(
    'diubahPada',
  );
  @override
  late final GeneratedColumn<DateTime> diubahPada = GeneratedColumn<DateTime>(
    'diubah_pada',
    aliasedName,
    false,
    type: DriftSqlType.dateTime,
    requiredDuringInsert: true,
  );
  static const VerificationMeta _diubahOlehMeta = const VerificationMeta(
    'diubahOleh',
  );
  @override
  late final GeneratedColumn<String> diubahOleh = GeneratedColumn<String>(
    'diubah_oleh',
    aliasedName,
    false,
    type: DriftSqlType.string,
    requiredDuringInsert: true,
  );
  static const VerificationMeta _seqServerMeta = const VerificationMeta(
    'seqServer',
  );
  @override
  late final GeneratedColumn<int> seqServer = GeneratedColumn<int>(
    'seq_server',
    aliasedName,
    true,
    type: DriftSqlType.int,
    requiredDuringInsert: false,
  );
  static const VerificationMeta _idMeta = const VerificationMeta('id');
  @override
  late final GeneratedColumn<String> id = GeneratedColumn<String>(
    'id',
    aliasedName,
    false,
    type: DriftSqlType.string,
    requiredDuringInsert: true,
  );
  static const VerificationMeta _pembelianIdMeta = const VerificationMeta(
    'pembelianId',
  );
  @override
  late final GeneratedColumn<String> pembelianId = GeneratedColumn<String>(
    'pembelian_id',
    aliasedName,
    false,
    type: DriftSqlType.string,
    requiredDuringInsert: true,
  );
  static const VerificationMeta _gradePetugasMeta = const VerificationMeta(
    'gradePetugas',
  );
  @override
  late final GeneratedColumn<String> gradePetugas = GeneratedColumn<String>(
    'grade_petugas',
    aliasedName,
    false,
    type: DriftSqlType.string,
    requiredDuringInsert: true,
  );
  static const VerificationMeta _gradePembeliMeta = const VerificationMeta(
    'gradePembeli',
  );
  @override
  late final GeneratedColumn<String> gradePembeli = GeneratedColumn<String>(
    'grade_pembeli',
    aliasedName,
    false,
    type: DriftSqlType.string,
    requiredDuringInsert: true,
  );
  static const VerificationMeta _pembeliMeta = const VerificationMeta(
    'pembeli',
  );
  @override
  late final GeneratedColumn<String> pembeli = GeneratedColumn<String>(
    'pembeli',
    aliasedName,
    false,
    type: DriftSqlType.string,
    requiredDuringInsert: true,
  );
  static const VerificationMeta _catatanMeta = const VerificationMeta(
    'catatan',
  );
  @override
  late final GeneratedColumn<String> catatan = GeneratedColumn<String>(
    'catatan',
    aliasedName,
    true,
    type: DriftSqlType.string,
    requiredDuringInsert: false,
  );
  @override
  List<GeneratedColumn> get $columns => [
    kecamatan,
    diubahPada,
    diubahOleh,
    seqServer,
    id,
    pembelianId,
    gradePetugas,
    gradePembeli,
    pembeli,
    catatan,
  ];
  @override
  String get aliasedName => _alias ?? actualTableName;
  @override
  String get actualTableName => $name;
  static const String $name = 'uji_silang';
  @override
  VerificationContext validateIntegrity(
    Insertable<BarisUjiSilang> instance, {
    bool isInserting = false,
  }) {
    final context = VerificationContext();
    final data = instance.toColumns(true);
    if (data.containsKey('kecamatan')) {
      context.handle(
        _kecamatanMeta,
        kecamatan.isAcceptableOrUnknown(data['kecamatan']!, _kecamatanMeta),
      );
    } else if (isInserting) {
      context.missing(_kecamatanMeta);
    }
    if (data.containsKey('diubah_pada')) {
      context.handle(
        _diubahPadaMeta,
        diubahPada.isAcceptableOrUnknown(data['diubah_pada']!, _diubahPadaMeta),
      );
    } else if (isInserting) {
      context.missing(_diubahPadaMeta);
    }
    if (data.containsKey('diubah_oleh')) {
      context.handle(
        _diubahOlehMeta,
        diubahOleh.isAcceptableOrUnknown(data['diubah_oleh']!, _diubahOlehMeta),
      );
    } else if (isInserting) {
      context.missing(_diubahOlehMeta);
    }
    if (data.containsKey('seq_server')) {
      context.handle(
        _seqServerMeta,
        seqServer.isAcceptableOrUnknown(data['seq_server']!, _seqServerMeta),
      );
    }
    if (data.containsKey('id')) {
      context.handle(_idMeta, id.isAcceptableOrUnknown(data['id']!, _idMeta));
    } else if (isInserting) {
      context.missing(_idMeta);
    }
    if (data.containsKey('pembelian_id')) {
      context.handle(
        _pembelianIdMeta,
        pembelianId.isAcceptableOrUnknown(
          data['pembelian_id']!,
          _pembelianIdMeta,
        ),
      );
    } else if (isInserting) {
      context.missing(_pembelianIdMeta);
    }
    if (data.containsKey('grade_petugas')) {
      context.handle(
        _gradePetugasMeta,
        gradePetugas.isAcceptableOrUnknown(
          data['grade_petugas']!,
          _gradePetugasMeta,
        ),
      );
    } else if (isInserting) {
      context.missing(_gradePetugasMeta);
    }
    if (data.containsKey('grade_pembeli')) {
      context.handle(
        _gradePembeliMeta,
        gradePembeli.isAcceptableOrUnknown(
          data['grade_pembeli']!,
          _gradePembeliMeta,
        ),
      );
    } else if (isInserting) {
      context.missing(_gradePembeliMeta);
    }
    if (data.containsKey('pembeli')) {
      context.handle(
        _pembeliMeta,
        pembeli.isAcceptableOrUnknown(data['pembeli']!, _pembeliMeta),
      );
    } else if (isInserting) {
      context.missing(_pembeliMeta);
    }
    if (data.containsKey('catatan')) {
      context.handle(
        _catatanMeta,
        catatan.isAcceptableOrUnknown(data['catatan']!, _catatanMeta),
      );
    }
    return context;
  }

  @override
  Set<GeneratedColumn> get $primaryKey => {id};
  @override
  BarisUjiSilang map(Map<String, dynamic> data, {String? tablePrefix}) {
    final effectivePrefix = tablePrefix != null ? '$tablePrefix.' : '';
    return BarisUjiSilang(
      kecamatan: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}kecamatan'],
      )!,
      diubahPada: attachedDatabase.typeMapping.read(
        DriftSqlType.dateTime,
        data['${effectivePrefix}diubah_pada'],
      )!,
      diubahOleh: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}diubah_oleh'],
      )!,
      seqServer: attachedDatabase.typeMapping.read(
        DriftSqlType.int,
        data['${effectivePrefix}seq_server'],
      ),
      id: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}id'],
      )!,
      pembelianId: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}pembelian_id'],
      )!,
      gradePetugas: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}grade_petugas'],
      )!,
      gradePembeli: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}grade_pembeli'],
      )!,
      pembeli: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}pembeli'],
      )!,
      catatan: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}catatan'],
      ),
    );
  }

  @override
  $TabelUjiSilangTable createAlias(String alias) {
    return $TabelUjiSilangTable(attachedDatabase, alias);
  }
}

class BarisUjiSilang extends DataClass implements Insertable<BarisUjiSilang> {
  final String kecamatan;
  final DateTime diubahPada;
  final String diubahOleh;

  /// Nomor urut server terakhir yang diketahui (null = belum pernah sampai
  /// server). Dipakai sebagai `seqDasar` saat mengubah data master.
  final int? seqServer;
  final String id;
  final String pembelianId;
  final String gradePetugas;
  final String gradePembeli;
  final String pembeli;
  final String? catatan;
  const BarisUjiSilang({
    required this.kecamatan,
    required this.diubahPada,
    required this.diubahOleh,
    this.seqServer,
    required this.id,
    required this.pembelianId,
    required this.gradePetugas,
    required this.gradePembeli,
    required this.pembeli,
    this.catatan,
  });
  @override
  Map<String, Expression> toColumns(bool nullToAbsent) {
    final map = <String, Expression>{};
    map['kecamatan'] = Variable<String>(kecamatan);
    map['diubah_pada'] = Variable<DateTime>(diubahPada);
    map['diubah_oleh'] = Variable<String>(diubahOleh);
    if (!nullToAbsent || seqServer != null) {
      map['seq_server'] = Variable<int>(seqServer);
    }
    map['id'] = Variable<String>(id);
    map['pembelian_id'] = Variable<String>(pembelianId);
    map['grade_petugas'] = Variable<String>(gradePetugas);
    map['grade_pembeli'] = Variable<String>(gradePembeli);
    map['pembeli'] = Variable<String>(pembeli);
    if (!nullToAbsent || catatan != null) {
      map['catatan'] = Variable<String>(catatan);
    }
    return map;
  }

  TabelUjiSilangCompanion toCompanion(bool nullToAbsent) {
    return TabelUjiSilangCompanion(
      kecamatan: Value(kecamatan),
      diubahPada: Value(diubahPada),
      diubahOleh: Value(diubahOleh),
      seqServer: seqServer == null && nullToAbsent
          ? const Value.absent()
          : Value(seqServer),
      id: Value(id),
      pembelianId: Value(pembelianId),
      gradePetugas: Value(gradePetugas),
      gradePembeli: Value(gradePembeli),
      pembeli: Value(pembeli),
      catatan: catatan == null && nullToAbsent
          ? const Value.absent()
          : Value(catatan),
    );
  }

  factory BarisUjiSilang.fromJson(
    Map<String, dynamic> json, {
    ValueSerializer? serializer,
  }) {
    serializer ??= driftRuntimeOptions.defaultSerializer;
    return BarisUjiSilang(
      kecamatan: serializer.fromJson<String>(json['kecamatan']),
      diubahPada: serializer.fromJson<DateTime>(json['diubahPada']),
      diubahOleh: serializer.fromJson<String>(json['diubahOleh']),
      seqServer: serializer.fromJson<int?>(json['seqServer']),
      id: serializer.fromJson<String>(json['id']),
      pembelianId: serializer.fromJson<String>(json['pembelianId']),
      gradePetugas: serializer.fromJson<String>(json['gradePetugas']),
      gradePembeli: serializer.fromJson<String>(json['gradePembeli']),
      pembeli: serializer.fromJson<String>(json['pembeli']),
      catatan: serializer.fromJson<String?>(json['catatan']),
    );
  }
  @override
  Map<String, dynamic> toJson({ValueSerializer? serializer}) {
    serializer ??= driftRuntimeOptions.defaultSerializer;
    return <String, dynamic>{
      'kecamatan': serializer.toJson<String>(kecamatan),
      'diubahPada': serializer.toJson<DateTime>(diubahPada),
      'diubahOleh': serializer.toJson<String>(diubahOleh),
      'seqServer': serializer.toJson<int?>(seqServer),
      'id': serializer.toJson<String>(id),
      'pembelianId': serializer.toJson<String>(pembelianId),
      'gradePetugas': serializer.toJson<String>(gradePetugas),
      'gradePembeli': serializer.toJson<String>(gradePembeli),
      'pembeli': serializer.toJson<String>(pembeli),
      'catatan': serializer.toJson<String?>(catatan),
    };
  }

  BarisUjiSilang copyWith({
    String? kecamatan,
    DateTime? diubahPada,
    String? diubahOleh,
    Value<int?> seqServer = const Value.absent(),
    String? id,
    String? pembelianId,
    String? gradePetugas,
    String? gradePembeli,
    String? pembeli,
    Value<String?> catatan = const Value.absent(),
  }) => BarisUjiSilang(
    kecamatan: kecamatan ?? this.kecamatan,
    diubahPada: diubahPada ?? this.diubahPada,
    diubahOleh: diubahOleh ?? this.diubahOleh,
    seqServer: seqServer.present ? seqServer.value : this.seqServer,
    id: id ?? this.id,
    pembelianId: pembelianId ?? this.pembelianId,
    gradePetugas: gradePetugas ?? this.gradePetugas,
    gradePembeli: gradePembeli ?? this.gradePembeli,
    pembeli: pembeli ?? this.pembeli,
    catatan: catatan.present ? catatan.value : this.catatan,
  );
  BarisUjiSilang copyWithCompanion(TabelUjiSilangCompanion data) {
    return BarisUjiSilang(
      kecamatan: data.kecamatan.present ? data.kecamatan.value : this.kecamatan,
      diubahPada: data.diubahPada.present
          ? data.diubahPada.value
          : this.diubahPada,
      diubahOleh: data.diubahOleh.present
          ? data.diubahOleh.value
          : this.diubahOleh,
      seqServer: data.seqServer.present ? data.seqServer.value : this.seqServer,
      id: data.id.present ? data.id.value : this.id,
      pembelianId: data.pembelianId.present
          ? data.pembelianId.value
          : this.pembelianId,
      gradePetugas: data.gradePetugas.present
          ? data.gradePetugas.value
          : this.gradePetugas,
      gradePembeli: data.gradePembeli.present
          ? data.gradePembeli.value
          : this.gradePembeli,
      pembeli: data.pembeli.present ? data.pembeli.value : this.pembeli,
      catatan: data.catatan.present ? data.catatan.value : this.catatan,
    );
  }

  @override
  String toString() {
    return (StringBuffer('BarisUjiSilang(')
          ..write('kecamatan: $kecamatan, ')
          ..write('diubahPada: $diubahPada, ')
          ..write('diubahOleh: $diubahOleh, ')
          ..write('seqServer: $seqServer, ')
          ..write('id: $id, ')
          ..write('pembelianId: $pembelianId, ')
          ..write('gradePetugas: $gradePetugas, ')
          ..write('gradePembeli: $gradePembeli, ')
          ..write('pembeli: $pembeli, ')
          ..write('catatan: $catatan')
          ..write(')'))
        .toString();
  }

  @override
  int get hashCode => Object.hash(
    kecamatan,
    diubahPada,
    diubahOleh,
    seqServer,
    id,
    pembelianId,
    gradePetugas,
    gradePembeli,
    pembeli,
    catatan,
  );
  @override
  bool operator ==(Object other) =>
      identical(this, other) ||
      (other is BarisUjiSilang &&
          other.kecamatan == this.kecamatan &&
          other.diubahPada == this.diubahPada &&
          other.diubahOleh == this.diubahOleh &&
          other.seqServer == this.seqServer &&
          other.id == this.id &&
          other.pembelianId == this.pembelianId &&
          other.gradePetugas == this.gradePetugas &&
          other.gradePembeli == this.gradePembeli &&
          other.pembeli == this.pembeli &&
          other.catatan == this.catatan);
}

class TabelUjiSilangCompanion extends UpdateCompanion<BarisUjiSilang> {
  final Value<String> kecamatan;
  final Value<DateTime> diubahPada;
  final Value<String> diubahOleh;
  final Value<int?> seqServer;
  final Value<String> id;
  final Value<String> pembelianId;
  final Value<String> gradePetugas;
  final Value<String> gradePembeli;
  final Value<String> pembeli;
  final Value<String?> catatan;
  final Value<int> rowid;
  const TabelUjiSilangCompanion({
    this.kecamatan = const Value.absent(),
    this.diubahPada = const Value.absent(),
    this.diubahOleh = const Value.absent(),
    this.seqServer = const Value.absent(),
    this.id = const Value.absent(),
    this.pembelianId = const Value.absent(),
    this.gradePetugas = const Value.absent(),
    this.gradePembeli = const Value.absent(),
    this.pembeli = const Value.absent(),
    this.catatan = const Value.absent(),
    this.rowid = const Value.absent(),
  });
  TabelUjiSilangCompanion.insert({
    required String kecamatan,
    required DateTime diubahPada,
    required String diubahOleh,
    this.seqServer = const Value.absent(),
    required String id,
    required String pembelianId,
    required String gradePetugas,
    required String gradePembeli,
    required String pembeli,
    this.catatan = const Value.absent(),
    this.rowid = const Value.absent(),
  }) : kecamatan = Value(kecamatan),
       diubahPada = Value(diubahPada),
       diubahOleh = Value(diubahOleh),
       id = Value(id),
       pembelianId = Value(pembelianId),
       gradePetugas = Value(gradePetugas),
       gradePembeli = Value(gradePembeli),
       pembeli = Value(pembeli);
  static Insertable<BarisUjiSilang> custom({
    Expression<String>? kecamatan,
    Expression<DateTime>? diubahPada,
    Expression<String>? diubahOleh,
    Expression<int>? seqServer,
    Expression<String>? id,
    Expression<String>? pembelianId,
    Expression<String>? gradePetugas,
    Expression<String>? gradePembeli,
    Expression<String>? pembeli,
    Expression<String>? catatan,
    Expression<int>? rowid,
  }) {
    return RawValuesInsertable({
      if (kecamatan != null) 'kecamatan': kecamatan,
      if (diubahPada != null) 'diubah_pada': diubahPada,
      if (diubahOleh != null) 'diubah_oleh': diubahOleh,
      if (seqServer != null) 'seq_server': seqServer,
      if (id != null) 'id': id,
      if (pembelianId != null) 'pembelian_id': pembelianId,
      if (gradePetugas != null) 'grade_petugas': gradePetugas,
      if (gradePembeli != null) 'grade_pembeli': gradePembeli,
      if (pembeli != null) 'pembeli': pembeli,
      if (catatan != null) 'catatan': catatan,
      if (rowid != null) 'rowid': rowid,
    });
  }

  TabelUjiSilangCompanion copyWith({
    Value<String>? kecamatan,
    Value<DateTime>? diubahPada,
    Value<String>? diubahOleh,
    Value<int?>? seqServer,
    Value<String>? id,
    Value<String>? pembelianId,
    Value<String>? gradePetugas,
    Value<String>? gradePembeli,
    Value<String>? pembeli,
    Value<String?>? catatan,
    Value<int>? rowid,
  }) {
    return TabelUjiSilangCompanion(
      kecamatan: kecamatan ?? this.kecamatan,
      diubahPada: diubahPada ?? this.diubahPada,
      diubahOleh: diubahOleh ?? this.diubahOleh,
      seqServer: seqServer ?? this.seqServer,
      id: id ?? this.id,
      pembelianId: pembelianId ?? this.pembelianId,
      gradePetugas: gradePetugas ?? this.gradePetugas,
      gradePembeli: gradePembeli ?? this.gradePembeli,
      pembeli: pembeli ?? this.pembeli,
      catatan: catatan ?? this.catatan,
      rowid: rowid ?? this.rowid,
    );
  }

  @override
  Map<String, Expression> toColumns(bool nullToAbsent) {
    final map = <String, Expression>{};
    if (kecamatan.present) {
      map['kecamatan'] = Variable<String>(kecamatan.value);
    }
    if (diubahPada.present) {
      map['diubah_pada'] = Variable<DateTime>(diubahPada.value);
    }
    if (diubahOleh.present) {
      map['diubah_oleh'] = Variable<String>(diubahOleh.value);
    }
    if (seqServer.present) {
      map['seq_server'] = Variable<int>(seqServer.value);
    }
    if (id.present) {
      map['id'] = Variable<String>(id.value);
    }
    if (pembelianId.present) {
      map['pembelian_id'] = Variable<String>(pembelianId.value);
    }
    if (gradePetugas.present) {
      map['grade_petugas'] = Variable<String>(gradePetugas.value);
    }
    if (gradePembeli.present) {
      map['grade_pembeli'] = Variable<String>(gradePembeli.value);
    }
    if (pembeli.present) {
      map['pembeli'] = Variable<String>(pembeli.value);
    }
    if (catatan.present) {
      map['catatan'] = Variable<String>(catatan.value);
    }
    if (rowid.present) {
      map['rowid'] = Variable<int>(rowid.value);
    }
    return map;
  }

  @override
  String toString() {
    return (StringBuffer('TabelUjiSilangCompanion(')
          ..write('kecamatan: $kecamatan, ')
          ..write('diubahPada: $diubahPada, ')
          ..write('diubahOleh: $diubahOleh, ')
          ..write('seqServer: $seqServer, ')
          ..write('id: $id, ')
          ..write('pembelianId: $pembelianId, ')
          ..write('gradePetugas: $gradePetugas, ')
          ..write('gradePembeli: $gradePembeli, ')
          ..write('pembeli: $pembeli, ')
          ..write('catatan: $catatan, ')
          ..write('rowid: $rowid')
          ..write(')'))
        .toString();
  }
}

class $TabelSlipTable extends TabelSlip
    with TableInfo<$TabelSlipTable, BarisSlip> {
  @override
  final GeneratedDatabase attachedDatabase;
  final String? _alias;
  $TabelSlipTable(this.attachedDatabase, [this._alias]);
  static const VerificationMeta _kecamatanMeta = const VerificationMeta(
    'kecamatan',
  );
  @override
  late final GeneratedColumn<String> kecamatan = GeneratedColumn<String>(
    'kecamatan',
    aliasedName,
    false,
    type: DriftSqlType.string,
    requiredDuringInsert: true,
  );
  static const VerificationMeta _diubahPadaMeta = const VerificationMeta(
    'diubahPada',
  );
  @override
  late final GeneratedColumn<DateTime> diubahPada = GeneratedColumn<DateTime>(
    'diubah_pada',
    aliasedName,
    false,
    type: DriftSqlType.dateTime,
    requiredDuringInsert: true,
  );
  static const VerificationMeta _diubahOlehMeta = const VerificationMeta(
    'diubahOleh',
  );
  @override
  late final GeneratedColumn<String> diubahOleh = GeneratedColumn<String>(
    'diubah_oleh',
    aliasedName,
    false,
    type: DriftSqlType.string,
    requiredDuringInsert: true,
  );
  static const VerificationMeta _seqServerMeta = const VerificationMeta(
    'seqServer',
  );
  @override
  late final GeneratedColumn<int> seqServer = GeneratedColumn<int>(
    'seq_server',
    aliasedName,
    true,
    type: DriftSqlType.int,
    requiredDuringInsert: false,
  );
  static const VerificationMeta _idMeta = const VerificationMeta('id');
  @override
  late final GeneratedColumn<String> id = GeneratedColumn<String>(
    'id',
    aliasedName,
    false,
    type: DriftSqlType.string,
    requiredDuringInsert: true,
  );
  static const VerificationMeta _jenisMeta = const VerificationMeta('jenis');
  @override
  late final GeneratedColumn<String> jenis = GeneratedColumn<String>(
    'jenis',
    aliasedName,
    false,
    type: DriftSqlType.string,
    requiredDuringInsert: true,
  );
  static const VerificationMeta _refIdMeta = const VerificationMeta('refId');
  @override
  late final GeneratedColumn<String> refId = GeneratedColumn<String>(
    'ref_id',
    aliasedName,
    false,
    type: DriftSqlType.string,
    requiredDuringInsert: true,
  );
  static const VerificationMeta _noNotaMeta = const VerificationMeta('noNota');
  @override
  late final GeneratedColumn<String> noNota = GeneratedColumn<String>(
    'no_nota',
    aliasedName,
    true,
    type: DriftSqlType.string,
    requiredDuringInsert: false,
  );
  static const VerificationMeta _petaniNamaMeta = const VerificationMeta(
    'petaniNama',
  );
  @override
  late final GeneratedColumn<String> petaniNama = GeneratedColumn<String>(
    'petani_nama',
    aliasedName,
    true,
    type: DriftSqlType.string,
    requiredDuringInsert: false,
  );
  static const VerificationMeta _tujuanMeta = const VerificationMeta('tujuan');
  @override
  late final GeneratedColumn<String> tujuan = GeneratedColumn<String>(
    'tujuan',
    aliasedName,
    true,
    type: DriftSqlType.string,
    requiredDuringInsert: false,
  );
  static const VerificationMeta _kanalMeta = const VerificationMeta('kanal');
  @override
  late final GeneratedColumn<String> kanal = GeneratedColumn<String>(
    'kanal',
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
  static const VerificationMeta _keteranganMeta = const VerificationMeta(
    'keterangan',
  );
  @override
  late final GeneratedColumn<String> keterangan = GeneratedColumn<String>(
    'keterangan',
    aliasedName,
    true,
    type: DriftSqlType.string,
    requiredDuringInsert: false,
  );
  static const VerificationMeta _isiMeta = const VerificationMeta('isi');
  @override
  late final GeneratedColumn<String> isi = GeneratedColumn<String>(
    'isi',
    aliasedName,
    false,
    type: DriftSqlType.string,
    requiredDuringInsert: true,
  );
  @override
  List<GeneratedColumn> get $columns => [
    kecamatan,
    diubahPada,
    diubahOleh,
    seqServer,
    id,
    jenis,
    refId,
    noNota,
    petaniNama,
    tujuan,
    kanal,
    status,
    keterangan,
    isi,
  ];
  @override
  String get aliasedName => _alias ?? actualTableName;
  @override
  String get actualTableName => $name;
  static const String $name = 'slip';
  @override
  VerificationContext validateIntegrity(
    Insertable<BarisSlip> instance, {
    bool isInserting = false,
  }) {
    final context = VerificationContext();
    final data = instance.toColumns(true);
    if (data.containsKey('kecamatan')) {
      context.handle(
        _kecamatanMeta,
        kecamatan.isAcceptableOrUnknown(data['kecamatan']!, _kecamatanMeta),
      );
    } else if (isInserting) {
      context.missing(_kecamatanMeta);
    }
    if (data.containsKey('diubah_pada')) {
      context.handle(
        _diubahPadaMeta,
        diubahPada.isAcceptableOrUnknown(data['diubah_pada']!, _diubahPadaMeta),
      );
    } else if (isInserting) {
      context.missing(_diubahPadaMeta);
    }
    if (data.containsKey('diubah_oleh')) {
      context.handle(
        _diubahOlehMeta,
        diubahOleh.isAcceptableOrUnknown(data['diubah_oleh']!, _diubahOlehMeta),
      );
    } else if (isInserting) {
      context.missing(_diubahOlehMeta);
    }
    if (data.containsKey('seq_server')) {
      context.handle(
        _seqServerMeta,
        seqServer.isAcceptableOrUnknown(data['seq_server']!, _seqServerMeta),
      );
    }
    if (data.containsKey('id')) {
      context.handle(_idMeta, id.isAcceptableOrUnknown(data['id']!, _idMeta));
    } else if (isInserting) {
      context.missing(_idMeta);
    }
    if (data.containsKey('jenis')) {
      context.handle(
        _jenisMeta,
        jenis.isAcceptableOrUnknown(data['jenis']!, _jenisMeta),
      );
    } else if (isInserting) {
      context.missing(_jenisMeta);
    }
    if (data.containsKey('ref_id')) {
      context.handle(
        _refIdMeta,
        refId.isAcceptableOrUnknown(data['ref_id']!, _refIdMeta),
      );
    } else if (isInserting) {
      context.missing(_refIdMeta);
    }
    if (data.containsKey('no_nota')) {
      context.handle(
        _noNotaMeta,
        noNota.isAcceptableOrUnknown(data['no_nota']!, _noNotaMeta),
      );
    }
    if (data.containsKey('petani_nama')) {
      context.handle(
        _petaniNamaMeta,
        petaniNama.isAcceptableOrUnknown(data['petani_nama']!, _petaniNamaMeta),
      );
    }
    if (data.containsKey('tujuan')) {
      context.handle(
        _tujuanMeta,
        tujuan.isAcceptableOrUnknown(data['tujuan']!, _tujuanMeta),
      );
    }
    if (data.containsKey('kanal')) {
      context.handle(
        _kanalMeta,
        kanal.isAcceptableOrUnknown(data['kanal']!, _kanalMeta),
      );
    } else if (isInserting) {
      context.missing(_kanalMeta);
    }
    if (data.containsKey('status')) {
      context.handle(
        _statusMeta,
        status.isAcceptableOrUnknown(data['status']!, _statusMeta),
      );
    } else if (isInserting) {
      context.missing(_statusMeta);
    }
    if (data.containsKey('keterangan')) {
      context.handle(
        _keteranganMeta,
        keterangan.isAcceptableOrUnknown(data['keterangan']!, _keteranganMeta),
      );
    }
    if (data.containsKey('isi')) {
      context.handle(
        _isiMeta,
        isi.isAcceptableOrUnknown(data['isi']!, _isiMeta),
      );
    } else if (isInserting) {
      context.missing(_isiMeta);
    }
    return context;
  }

  @override
  Set<GeneratedColumn> get $primaryKey => {id};
  @override
  BarisSlip map(Map<String, dynamic> data, {String? tablePrefix}) {
    final effectivePrefix = tablePrefix != null ? '$tablePrefix.' : '';
    return BarisSlip(
      kecamatan: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}kecamatan'],
      )!,
      diubahPada: attachedDatabase.typeMapping.read(
        DriftSqlType.dateTime,
        data['${effectivePrefix}diubah_pada'],
      )!,
      diubahOleh: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}diubah_oleh'],
      )!,
      seqServer: attachedDatabase.typeMapping.read(
        DriftSqlType.int,
        data['${effectivePrefix}seq_server'],
      ),
      id: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}id'],
      )!,
      jenis: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}jenis'],
      )!,
      refId: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}ref_id'],
      )!,
      noNota: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}no_nota'],
      ),
      petaniNama: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}petani_nama'],
      ),
      tujuan: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}tujuan'],
      ),
      kanal: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}kanal'],
      )!,
      status: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}status'],
      )!,
      keterangan: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}keterangan'],
      ),
      isi: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}isi'],
      )!,
    );
  }

  @override
  $TabelSlipTable createAlias(String alias) {
    return $TabelSlipTable(attachedDatabase, alias);
  }
}

class BarisSlip extends DataClass implements Insertable<BarisSlip> {
  final String kecamatan;
  final DateTime diubahPada;
  final String diubahOleh;

  /// Nomor urut server terakhir yang diketahui (null = belum pernah sampai
  /// server). Dipakai sebagai `seqDasar` saat mengubah data master.
  final int? seqServer;
  final String id;

  /// `pembelian`, `pembatalan`, atau `pembayaran`.
  final String jenis;
  final String refId;
  final String? noNota;
  final String? petaniNama;
  final String? tujuan;
  final String kanal;
  final String status;
  final String? keterangan;
  final String isi;
  const BarisSlip({
    required this.kecamatan,
    required this.diubahPada,
    required this.diubahOleh,
    this.seqServer,
    required this.id,
    required this.jenis,
    required this.refId,
    this.noNota,
    this.petaniNama,
    this.tujuan,
    required this.kanal,
    required this.status,
    this.keterangan,
    required this.isi,
  });
  @override
  Map<String, Expression> toColumns(bool nullToAbsent) {
    final map = <String, Expression>{};
    map['kecamatan'] = Variable<String>(kecamatan);
    map['diubah_pada'] = Variable<DateTime>(diubahPada);
    map['diubah_oleh'] = Variable<String>(diubahOleh);
    if (!nullToAbsent || seqServer != null) {
      map['seq_server'] = Variable<int>(seqServer);
    }
    map['id'] = Variable<String>(id);
    map['jenis'] = Variable<String>(jenis);
    map['ref_id'] = Variable<String>(refId);
    if (!nullToAbsent || noNota != null) {
      map['no_nota'] = Variable<String>(noNota);
    }
    if (!nullToAbsent || petaniNama != null) {
      map['petani_nama'] = Variable<String>(petaniNama);
    }
    if (!nullToAbsent || tujuan != null) {
      map['tujuan'] = Variable<String>(tujuan);
    }
    map['kanal'] = Variable<String>(kanal);
    map['status'] = Variable<String>(status);
    if (!nullToAbsent || keterangan != null) {
      map['keterangan'] = Variable<String>(keterangan);
    }
    map['isi'] = Variable<String>(isi);
    return map;
  }

  TabelSlipCompanion toCompanion(bool nullToAbsent) {
    return TabelSlipCompanion(
      kecamatan: Value(kecamatan),
      diubahPada: Value(diubahPada),
      diubahOleh: Value(diubahOleh),
      seqServer: seqServer == null && nullToAbsent
          ? const Value.absent()
          : Value(seqServer),
      id: Value(id),
      jenis: Value(jenis),
      refId: Value(refId),
      noNota: noNota == null && nullToAbsent
          ? const Value.absent()
          : Value(noNota),
      petaniNama: petaniNama == null && nullToAbsent
          ? const Value.absent()
          : Value(petaniNama),
      tujuan: tujuan == null && nullToAbsent
          ? const Value.absent()
          : Value(tujuan),
      kanal: Value(kanal),
      status: Value(status),
      keterangan: keterangan == null && nullToAbsent
          ? const Value.absent()
          : Value(keterangan),
      isi: Value(isi),
    );
  }

  factory BarisSlip.fromJson(
    Map<String, dynamic> json, {
    ValueSerializer? serializer,
  }) {
    serializer ??= driftRuntimeOptions.defaultSerializer;
    return BarisSlip(
      kecamatan: serializer.fromJson<String>(json['kecamatan']),
      diubahPada: serializer.fromJson<DateTime>(json['diubahPada']),
      diubahOleh: serializer.fromJson<String>(json['diubahOleh']),
      seqServer: serializer.fromJson<int?>(json['seqServer']),
      id: serializer.fromJson<String>(json['id']),
      jenis: serializer.fromJson<String>(json['jenis']),
      refId: serializer.fromJson<String>(json['refId']),
      noNota: serializer.fromJson<String?>(json['noNota']),
      petaniNama: serializer.fromJson<String?>(json['petaniNama']),
      tujuan: serializer.fromJson<String?>(json['tujuan']),
      kanal: serializer.fromJson<String>(json['kanal']),
      status: serializer.fromJson<String>(json['status']),
      keterangan: serializer.fromJson<String?>(json['keterangan']),
      isi: serializer.fromJson<String>(json['isi']),
    );
  }
  @override
  Map<String, dynamic> toJson({ValueSerializer? serializer}) {
    serializer ??= driftRuntimeOptions.defaultSerializer;
    return <String, dynamic>{
      'kecamatan': serializer.toJson<String>(kecamatan),
      'diubahPada': serializer.toJson<DateTime>(diubahPada),
      'diubahOleh': serializer.toJson<String>(diubahOleh),
      'seqServer': serializer.toJson<int?>(seqServer),
      'id': serializer.toJson<String>(id),
      'jenis': serializer.toJson<String>(jenis),
      'refId': serializer.toJson<String>(refId),
      'noNota': serializer.toJson<String?>(noNota),
      'petaniNama': serializer.toJson<String?>(petaniNama),
      'tujuan': serializer.toJson<String?>(tujuan),
      'kanal': serializer.toJson<String>(kanal),
      'status': serializer.toJson<String>(status),
      'keterangan': serializer.toJson<String?>(keterangan),
      'isi': serializer.toJson<String>(isi),
    };
  }

  BarisSlip copyWith({
    String? kecamatan,
    DateTime? diubahPada,
    String? diubahOleh,
    Value<int?> seqServer = const Value.absent(),
    String? id,
    String? jenis,
    String? refId,
    Value<String?> noNota = const Value.absent(),
    Value<String?> petaniNama = const Value.absent(),
    Value<String?> tujuan = const Value.absent(),
    String? kanal,
    String? status,
    Value<String?> keterangan = const Value.absent(),
    String? isi,
  }) => BarisSlip(
    kecamatan: kecamatan ?? this.kecamatan,
    diubahPada: diubahPada ?? this.diubahPada,
    diubahOleh: diubahOleh ?? this.diubahOleh,
    seqServer: seqServer.present ? seqServer.value : this.seqServer,
    id: id ?? this.id,
    jenis: jenis ?? this.jenis,
    refId: refId ?? this.refId,
    noNota: noNota.present ? noNota.value : this.noNota,
    petaniNama: petaniNama.present ? petaniNama.value : this.petaniNama,
    tujuan: tujuan.present ? tujuan.value : this.tujuan,
    kanal: kanal ?? this.kanal,
    status: status ?? this.status,
    keterangan: keterangan.present ? keterangan.value : this.keterangan,
    isi: isi ?? this.isi,
  );
  BarisSlip copyWithCompanion(TabelSlipCompanion data) {
    return BarisSlip(
      kecamatan: data.kecamatan.present ? data.kecamatan.value : this.kecamatan,
      diubahPada: data.diubahPada.present
          ? data.diubahPada.value
          : this.diubahPada,
      diubahOleh: data.diubahOleh.present
          ? data.diubahOleh.value
          : this.diubahOleh,
      seqServer: data.seqServer.present ? data.seqServer.value : this.seqServer,
      id: data.id.present ? data.id.value : this.id,
      jenis: data.jenis.present ? data.jenis.value : this.jenis,
      refId: data.refId.present ? data.refId.value : this.refId,
      noNota: data.noNota.present ? data.noNota.value : this.noNota,
      petaniNama: data.petaniNama.present
          ? data.petaniNama.value
          : this.petaniNama,
      tujuan: data.tujuan.present ? data.tujuan.value : this.tujuan,
      kanal: data.kanal.present ? data.kanal.value : this.kanal,
      status: data.status.present ? data.status.value : this.status,
      keterangan: data.keterangan.present
          ? data.keterangan.value
          : this.keterangan,
      isi: data.isi.present ? data.isi.value : this.isi,
    );
  }

  @override
  String toString() {
    return (StringBuffer('BarisSlip(')
          ..write('kecamatan: $kecamatan, ')
          ..write('diubahPada: $diubahPada, ')
          ..write('diubahOleh: $diubahOleh, ')
          ..write('seqServer: $seqServer, ')
          ..write('id: $id, ')
          ..write('jenis: $jenis, ')
          ..write('refId: $refId, ')
          ..write('noNota: $noNota, ')
          ..write('petaniNama: $petaniNama, ')
          ..write('tujuan: $tujuan, ')
          ..write('kanal: $kanal, ')
          ..write('status: $status, ')
          ..write('keterangan: $keterangan, ')
          ..write('isi: $isi')
          ..write(')'))
        .toString();
  }

  @override
  int get hashCode => Object.hash(
    kecamatan,
    diubahPada,
    diubahOleh,
    seqServer,
    id,
    jenis,
    refId,
    noNota,
    petaniNama,
    tujuan,
    kanal,
    status,
    keterangan,
    isi,
  );
  @override
  bool operator ==(Object other) =>
      identical(this, other) ||
      (other is BarisSlip &&
          other.kecamatan == this.kecamatan &&
          other.diubahPada == this.diubahPada &&
          other.diubahOleh == this.diubahOleh &&
          other.seqServer == this.seqServer &&
          other.id == this.id &&
          other.jenis == this.jenis &&
          other.refId == this.refId &&
          other.noNota == this.noNota &&
          other.petaniNama == this.petaniNama &&
          other.tujuan == this.tujuan &&
          other.kanal == this.kanal &&
          other.status == this.status &&
          other.keterangan == this.keterangan &&
          other.isi == this.isi);
}

class TabelSlipCompanion extends UpdateCompanion<BarisSlip> {
  final Value<String> kecamatan;
  final Value<DateTime> diubahPada;
  final Value<String> diubahOleh;
  final Value<int?> seqServer;
  final Value<String> id;
  final Value<String> jenis;
  final Value<String> refId;
  final Value<String?> noNota;
  final Value<String?> petaniNama;
  final Value<String?> tujuan;
  final Value<String> kanal;
  final Value<String> status;
  final Value<String?> keterangan;
  final Value<String> isi;
  final Value<int> rowid;
  const TabelSlipCompanion({
    this.kecamatan = const Value.absent(),
    this.diubahPada = const Value.absent(),
    this.diubahOleh = const Value.absent(),
    this.seqServer = const Value.absent(),
    this.id = const Value.absent(),
    this.jenis = const Value.absent(),
    this.refId = const Value.absent(),
    this.noNota = const Value.absent(),
    this.petaniNama = const Value.absent(),
    this.tujuan = const Value.absent(),
    this.kanal = const Value.absent(),
    this.status = const Value.absent(),
    this.keterangan = const Value.absent(),
    this.isi = const Value.absent(),
    this.rowid = const Value.absent(),
  });
  TabelSlipCompanion.insert({
    required String kecamatan,
    required DateTime diubahPada,
    required String diubahOleh,
    this.seqServer = const Value.absent(),
    required String id,
    required String jenis,
    required String refId,
    this.noNota = const Value.absent(),
    this.petaniNama = const Value.absent(),
    this.tujuan = const Value.absent(),
    required String kanal,
    required String status,
    this.keterangan = const Value.absent(),
    required String isi,
    this.rowid = const Value.absent(),
  }) : kecamatan = Value(kecamatan),
       diubahPada = Value(diubahPada),
       diubahOleh = Value(diubahOleh),
       id = Value(id),
       jenis = Value(jenis),
       refId = Value(refId),
       kanal = Value(kanal),
       status = Value(status),
       isi = Value(isi);
  static Insertable<BarisSlip> custom({
    Expression<String>? kecamatan,
    Expression<DateTime>? diubahPada,
    Expression<String>? diubahOleh,
    Expression<int>? seqServer,
    Expression<String>? id,
    Expression<String>? jenis,
    Expression<String>? refId,
    Expression<String>? noNota,
    Expression<String>? petaniNama,
    Expression<String>? tujuan,
    Expression<String>? kanal,
    Expression<String>? status,
    Expression<String>? keterangan,
    Expression<String>? isi,
    Expression<int>? rowid,
  }) {
    return RawValuesInsertable({
      if (kecamatan != null) 'kecamatan': kecamatan,
      if (diubahPada != null) 'diubah_pada': diubahPada,
      if (diubahOleh != null) 'diubah_oleh': diubahOleh,
      if (seqServer != null) 'seq_server': seqServer,
      if (id != null) 'id': id,
      if (jenis != null) 'jenis': jenis,
      if (refId != null) 'ref_id': refId,
      if (noNota != null) 'no_nota': noNota,
      if (petaniNama != null) 'petani_nama': petaniNama,
      if (tujuan != null) 'tujuan': tujuan,
      if (kanal != null) 'kanal': kanal,
      if (status != null) 'status': status,
      if (keterangan != null) 'keterangan': keterangan,
      if (isi != null) 'isi': isi,
      if (rowid != null) 'rowid': rowid,
    });
  }

  TabelSlipCompanion copyWith({
    Value<String>? kecamatan,
    Value<DateTime>? diubahPada,
    Value<String>? diubahOleh,
    Value<int?>? seqServer,
    Value<String>? id,
    Value<String>? jenis,
    Value<String>? refId,
    Value<String?>? noNota,
    Value<String?>? petaniNama,
    Value<String?>? tujuan,
    Value<String>? kanal,
    Value<String>? status,
    Value<String?>? keterangan,
    Value<String>? isi,
    Value<int>? rowid,
  }) {
    return TabelSlipCompanion(
      kecamatan: kecamatan ?? this.kecamatan,
      diubahPada: diubahPada ?? this.diubahPada,
      diubahOleh: diubahOleh ?? this.diubahOleh,
      seqServer: seqServer ?? this.seqServer,
      id: id ?? this.id,
      jenis: jenis ?? this.jenis,
      refId: refId ?? this.refId,
      noNota: noNota ?? this.noNota,
      petaniNama: petaniNama ?? this.petaniNama,
      tujuan: tujuan ?? this.tujuan,
      kanal: kanal ?? this.kanal,
      status: status ?? this.status,
      keterangan: keterangan ?? this.keterangan,
      isi: isi ?? this.isi,
      rowid: rowid ?? this.rowid,
    );
  }

  @override
  Map<String, Expression> toColumns(bool nullToAbsent) {
    final map = <String, Expression>{};
    if (kecamatan.present) {
      map['kecamatan'] = Variable<String>(kecamatan.value);
    }
    if (diubahPada.present) {
      map['diubah_pada'] = Variable<DateTime>(diubahPada.value);
    }
    if (diubahOleh.present) {
      map['diubah_oleh'] = Variable<String>(diubahOleh.value);
    }
    if (seqServer.present) {
      map['seq_server'] = Variable<int>(seqServer.value);
    }
    if (id.present) {
      map['id'] = Variable<String>(id.value);
    }
    if (jenis.present) {
      map['jenis'] = Variable<String>(jenis.value);
    }
    if (refId.present) {
      map['ref_id'] = Variable<String>(refId.value);
    }
    if (noNota.present) {
      map['no_nota'] = Variable<String>(noNota.value);
    }
    if (petaniNama.present) {
      map['petani_nama'] = Variable<String>(petaniNama.value);
    }
    if (tujuan.present) {
      map['tujuan'] = Variable<String>(tujuan.value);
    }
    if (kanal.present) {
      map['kanal'] = Variable<String>(kanal.value);
    }
    if (status.present) {
      map['status'] = Variable<String>(status.value);
    }
    if (keterangan.present) {
      map['keterangan'] = Variable<String>(keterangan.value);
    }
    if (isi.present) {
      map['isi'] = Variable<String>(isi.value);
    }
    if (rowid.present) {
      map['rowid'] = Variable<int>(rowid.value);
    }
    return map;
  }

  @override
  String toString() {
    return (StringBuffer('TabelSlipCompanion(')
          ..write('kecamatan: $kecamatan, ')
          ..write('diubahPada: $diubahPada, ')
          ..write('diubahOleh: $diubahOleh, ')
          ..write('seqServer: $seqServer, ')
          ..write('id: $id, ')
          ..write('jenis: $jenis, ')
          ..write('refId: $refId, ')
          ..write('noNota: $noNota, ')
          ..write('petaniNama: $petaniNama, ')
          ..write('tujuan: $tujuan, ')
          ..write('kanal: $kanal, ')
          ..write('status: $status, ')
          ..write('keterangan: $keterangan, ')
          ..write('isi: $isi, ')
          ..write('rowid: $rowid')
          ..write(')'))
        .toString();
  }
}

class $TabelStatusBayarTable extends TabelStatusBayar
    with TableInfo<$TabelStatusBayarTable, BarisStatusBayar> {
  @override
  final GeneratedDatabase attachedDatabase;
  final String? _alias;
  $TabelStatusBayarTable(this.attachedDatabase, [this._alias]);
  static const VerificationMeta _kecamatanMeta = const VerificationMeta(
    'kecamatan',
  );
  @override
  late final GeneratedColumn<String> kecamatan = GeneratedColumn<String>(
    'kecamatan',
    aliasedName,
    false,
    type: DriftSqlType.string,
    requiredDuringInsert: true,
  );
  static const VerificationMeta _diubahPadaMeta = const VerificationMeta(
    'diubahPada',
  );
  @override
  late final GeneratedColumn<DateTime> diubahPada = GeneratedColumn<DateTime>(
    'diubah_pada',
    aliasedName,
    false,
    type: DriftSqlType.dateTime,
    requiredDuringInsert: true,
  );
  static const VerificationMeta _diubahOlehMeta = const VerificationMeta(
    'diubahOleh',
  );
  @override
  late final GeneratedColumn<String> diubahOleh = GeneratedColumn<String>(
    'diubah_oleh',
    aliasedName,
    false,
    type: DriftSqlType.string,
    requiredDuringInsert: true,
  );
  static const VerificationMeta _seqServerMeta = const VerificationMeta(
    'seqServer',
  );
  @override
  late final GeneratedColumn<int> seqServer = GeneratedColumn<int>(
    'seq_server',
    aliasedName,
    true,
    type: DriftSqlType.int,
    requiredDuringInsert: false,
  );
  static const VerificationMeta _idMeta = const VerificationMeta('id');
  @override
  late final GeneratedColumn<String> id = GeneratedColumn<String>(
    'id',
    aliasedName,
    false,
    type: DriftSqlType.string,
    requiredDuringInsert: true,
  );
  static const VerificationMeta _pembelianIdMeta = const VerificationMeta(
    'pembelianId',
  );
  @override
  late final GeneratedColumn<String> pembelianId = GeneratedColumn<String>(
    'pembelian_id',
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
  static const VerificationMeta _urutanMeta = const VerificationMeta('urutan');
  @override
  late final GeneratedColumn<int> urutan = GeneratedColumn<int>(
    'urutan',
    aliasedName,
    false,
    type: DriftSqlType.int,
    requiredDuringInsert: true,
  );
  static const VerificationMeta _batchMeta = const VerificationMeta('batch');
  @override
  late final GeneratedColumn<String> batch = GeneratedColumn<String>(
    'batch',
    aliasedName,
    true,
    type: DriftSqlType.string,
    requiredDuringInsert: false,
  );
  static const VerificationMeta _tanggalBankMeta = const VerificationMeta(
    'tanggalBank',
  );
  @override
  late final GeneratedColumn<DateTime> tanggalBank = GeneratedColumn<DateTime>(
    'tanggal_bank',
    aliasedName,
    true,
    type: DriftSqlType.dateTime,
    requiredDuringInsert: false,
  );
  static const VerificationMeta _keteranganMeta = const VerificationMeta(
    'keterangan',
  );
  @override
  late final GeneratedColumn<String> keterangan = GeneratedColumn<String>(
    'keterangan',
    aliasedName,
    true,
    type: DriftSqlType.string,
    requiredDuringInsert: false,
  );
  @override
  List<GeneratedColumn> get $columns => [
    kecamatan,
    diubahPada,
    diubahOleh,
    seqServer,
    id,
    pembelianId,
    status,
    urutan,
    batch,
    tanggalBank,
    keterangan,
  ];
  @override
  String get aliasedName => _alias ?? actualTableName;
  @override
  String get actualTableName => $name;
  static const String $name = 'status_bayar';
  @override
  VerificationContext validateIntegrity(
    Insertable<BarisStatusBayar> instance, {
    bool isInserting = false,
  }) {
    final context = VerificationContext();
    final data = instance.toColumns(true);
    if (data.containsKey('kecamatan')) {
      context.handle(
        _kecamatanMeta,
        kecamatan.isAcceptableOrUnknown(data['kecamatan']!, _kecamatanMeta),
      );
    } else if (isInserting) {
      context.missing(_kecamatanMeta);
    }
    if (data.containsKey('diubah_pada')) {
      context.handle(
        _diubahPadaMeta,
        diubahPada.isAcceptableOrUnknown(data['diubah_pada']!, _diubahPadaMeta),
      );
    } else if (isInserting) {
      context.missing(_diubahPadaMeta);
    }
    if (data.containsKey('diubah_oleh')) {
      context.handle(
        _diubahOlehMeta,
        diubahOleh.isAcceptableOrUnknown(data['diubah_oleh']!, _diubahOlehMeta),
      );
    } else if (isInserting) {
      context.missing(_diubahOlehMeta);
    }
    if (data.containsKey('seq_server')) {
      context.handle(
        _seqServerMeta,
        seqServer.isAcceptableOrUnknown(data['seq_server']!, _seqServerMeta),
      );
    }
    if (data.containsKey('id')) {
      context.handle(_idMeta, id.isAcceptableOrUnknown(data['id']!, _idMeta));
    } else if (isInserting) {
      context.missing(_idMeta);
    }
    if (data.containsKey('pembelian_id')) {
      context.handle(
        _pembelianIdMeta,
        pembelianId.isAcceptableOrUnknown(
          data['pembelian_id']!,
          _pembelianIdMeta,
        ),
      );
    } else if (isInserting) {
      context.missing(_pembelianIdMeta);
    }
    if (data.containsKey('status')) {
      context.handle(
        _statusMeta,
        status.isAcceptableOrUnknown(data['status']!, _statusMeta),
      );
    } else if (isInserting) {
      context.missing(_statusMeta);
    }
    if (data.containsKey('urutan')) {
      context.handle(
        _urutanMeta,
        urutan.isAcceptableOrUnknown(data['urutan']!, _urutanMeta),
      );
    } else if (isInserting) {
      context.missing(_urutanMeta);
    }
    if (data.containsKey('batch')) {
      context.handle(
        _batchMeta,
        batch.isAcceptableOrUnknown(data['batch']!, _batchMeta),
      );
    }
    if (data.containsKey('tanggal_bank')) {
      context.handle(
        _tanggalBankMeta,
        tanggalBank.isAcceptableOrUnknown(
          data['tanggal_bank']!,
          _tanggalBankMeta,
        ),
      );
    }
    if (data.containsKey('keterangan')) {
      context.handle(
        _keteranganMeta,
        keterangan.isAcceptableOrUnknown(data['keterangan']!, _keteranganMeta),
      );
    }
    return context;
  }

  @override
  Set<GeneratedColumn> get $primaryKey => {id};
  @override
  BarisStatusBayar map(Map<String, dynamic> data, {String? tablePrefix}) {
    final effectivePrefix = tablePrefix != null ? '$tablePrefix.' : '';
    return BarisStatusBayar(
      kecamatan: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}kecamatan'],
      )!,
      diubahPada: attachedDatabase.typeMapping.read(
        DriftSqlType.dateTime,
        data['${effectivePrefix}diubah_pada'],
      )!,
      diubahOleh: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}diubah_oleh'],
      )!,
      seqServer: attachedDatabase.typeMapping.read(
        DriftSqlType.int,
        data['${effectivePrefix}seq_server'],
      ),
      id: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}id'],
      )!,
      pembelianId: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}pembelian_id'],
      )!,
      status: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}status'],
      )!,
      urutan: attachedDatabase.typeMapping.read(
        DriftSqlType.int,
        data['${effectivePrefix}urutan'],
      )!,
      batch: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}batch'],
      ),
      tanggalBank: attachedDatabase.typeMapping.read(
        DriftSqlType.dateTime,
        data['${effectivePrefix}tanggal_bank'],
      ),
      keterangan: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}keterangan'],
      ),
    );
  }

  @override
  $TabelStatusBayarTable createAlias(String alias) {
    return $TabelStatusBayarTable(attachedDatabase, alias);
  }
}

class BarisStatusBayar extends DataClass
    implements Insertable<BarisStatusBayar> {
  final String kecamatan;
  final DateTime diubahPada;
  final String diubahOleh;

  /// Nomor urut server terakhir yang diketahui (null = belum pernah sampai
  /// server). Dipakai sebagai `seqDasar` saat mengubah data master.
  final int? seqServer;
  final String id;
  final String pembelianId;
  final String status;
  final int urutan;
  final String? batch;
  final DateTime? tanggalBank;
  final String? keterangan;
  const BarisStatusBayar({
    required this.kecamatan,
    required this.diubahPada,
    required this.diubahOleh,
    this.seqServer,
    required this.id,
    required this.pembelianId,
    required this.status,
    required this.urutan,
    this.batch,
    this.tanggalBank,
    this.keterangan,
  });
  @override
  Map<String, Expression> toColumns(bool nullToAbsent) {
    final map = <String, Expression>{};
    map['kecamatan'] = Variable<String>(kecamatan);
    map['diubah_pada'] = Variable<DateTime>(diubahPada);
    map['diubah_oleh'] = Variable<String>(diubahOleh);
    if (!nullToAbsent || seqServer != null) {
      map['seq_server'] = Variable<int>(seqServer);
    }
    map['id'] = Variable<String>(id);
    map['pembelian_id'] = Variable<String>(pembelianId);
    map['status'] = Variable<String>(status);
    map['urutan'] = Variable<int>(urutan);
    if (!nullToAbsent || batch != null) {
      map['batch'] = Variable<String>(batch);
    }
    if (!nullToAbsent || tanggalBank != null) {
      map['tanggal_bank'] = Variable<DateTime>(tanggalBank);
    }
    if (!nullToAbsent || keterangan != null) {
      map['keterangan'] = Variable<String>(keterangan);
    }
    return map;
  }

  TabelStatusBayarCompanion toCompanion(bool nullToAbsent) {
    return TabelStatusBayarCompanion(
      kecamatan: Value(kecamatan),
      diubahPada: Value(diubahPada),
      diubahOleh: Value(diubahOleh),
      seqServer: seqServer == null && nullToAbsent
          ? const Value.absent()
          : Value(seqServer),
      id: Value(id),
      pembelianId: Value(pembelianId),
      status: Value(status),
      urutan: Value(urutan),
      batch: batch == null && nullToAbsent
          ? const Value.absent()
          : Value(batch),
      tanggalBank: tanggalBank == null && nullToAbsent
          ? const Value.absent()
          : Value(tanggalBank),
      keterangan: keterangan == null && nullToAbsent
          ? const Value.absent()
          : Value(keterangan),
    );
  }

  factory BarisStatusBayar.fromJson(
    Map<String, dynamic> json, {
    ValueSerializer? serializer,
  }) {
    serializer ??= driftRuntimeOptions.defaultSerializer;
    return BarisStatusBayar(
      kecamatan: serializer.fromJson<String>(json['kecamatan']),
      diubahPada: serializer.fromJson<DateTime>(json['diubahPada']),
      diubahOleh: serializer.fromJson<String>(json['diubahOleh']),
      seqServer: serializer.fromJson<int?>(json['seqServer']),
      id: serializer.fromJson<String>(json['id']),
      pembelianId: serializer.fromJson<String>(json['pembelianId']),
      status: serializer.fromJson<String>(json['status']),
      urutan: serializer.fromJson<int>(json['urutan']),
      batch: serializer.fromJson<String?>(json['batch']),
      tanggalBank: serializer.fromJson<DateTime?>(json['tanggalBank']),
      keterangan: serializer.fromJson<String?>(json['keterangan']),
    );
  }
  @override
  Map<String, dynamic> toJson({ValueSerializer? serializer}) {
    serializer ??= driftRuntimeOptions.defaultSerializer;
    return <String, dynamic>{
      'kecamatan': serializer.toJson<String>(kecamatan),
      'diubahPada': serializer.toJson<DateTime>(diubahPada),
      'diubahOleh': serializer.toJson<String>(diubahOleh),
      'seqServer': serializer.toJson<int?>(seqServer),
      'id': serializer.toJson<String>(id),
      'pembelianId': serializer.toJson<String>(pembelianId),
      'status': serializer.toJson<String>(status),
      'urutan': serializer.toJson<int>(urutan),
      'batch': serializer.toJson<String?>(batch),
      'tanggalBank': serializer.toJson<DateTime?>(tanggalBank),
      'keterangan': serializer.toJson<String?>(keterangan),
    };
  }

  BarisStatusBayar copyWith({
    String? kecamatan,
    DateTime? diubahPada,
    String? diubahOleh,
    Value<int?> seqServer = const Value.absent(),
    String? id,
    String? pembelianId,
    String? status,
    int? urutan,
    Value<String?> batch = const Value.absent(),
    Value<DateTime?> tanggalBank = const Value.absent(),
    Value<String?> keterangan = const Value.absent(),
  }) => BarisStatusBayar(
    kecamatan: kecamatan ?? this.kecamatan,
    diubahPada: diubahPada ?? this.diubahPada,
    diubahOleh: diubahOleh ?? this.diubahOleh,
    seqServer: seqServer.present ? seqServer.value : this.seqServer,
    id: id ?? this.id,
    pembelianId: pembelianId ?? this.pembelianId,
    status: status ?? this.status,
    urutan: urutan ?? this.urutan,
    batch: batch.present ? batch.value : this.batch,
    tanggalBank: tanggalBank.present ? tanggalBank.value : this.tanggalBank,
    keterangan: keterangan.present ? keterangan.value : this.keterangan,
  );
  BarisStatusBayar copyWithCompanion(TabelStatusBayarCompanion data) {
    return BarisStatusBayar(
      kecamatan: data.kecamatan.present ? data.kecamatan.value : this.kecamatan,
      diubahPada: data.diubahPada.present
          ? data.diubahPada.value
          : this.diubahPada,
      diubahOleh: data.diubahOleh.present
          ? data.diubahOleh.value
          : this.diubahOleh,
      seqServer: data.seqServer.present ? data.seqServer.value : this.seqServer,
      id: data.id.present ? data.id.value : this.id,
      pembelianId: data.pembelianId.present
          ? data.pembelianId.value
          : this.pembelianId,
      status: data.status.present ? data.status.value : this.status,
      urutan: data.urutan.present ? data.urutan.value : this.urutan,
      batch: data.batch.present ? data.batch.value : this.batch,
      tanggalBank: data.tanggalBank.present
          ? data.tanggalBank.value
          : this.tanggalBank,
      keterangan: data.keterangan.present
          ? data.keterangan.value
          : this.keterangan,
    );
  }

  @override
  String toString() {
    return (StringBuffer('BarisStatusBayar(')
          ..write('kecamatan: $kecamatan, ')
          ..write('diubahPada: $diubahPada, ')
          ..write('diubahOleh: $diubahOleh, ')
          ..write('seqServer: $seqServer, ')
          ..write('id: $id, ')
          ..write('pembelianId: $pembelianId, ')
          ..write('status: $status, ')
          ..write('urutan: $urutan, ')
          ..write('batch: $batch, ')
          ..write('tanggalBank: $tanggalBank, ')
          ..write('keterangan: $keterangan')
          ..write(')'))
        .toString();
  }

  @override
  int get hashCode => Object.hash(
    kecamatan,
    diubahPada,
    diubahOleh,
    seqServer,
    id,
    pembelianId,
    status,
    urutan,
    batch,
    tanggalBank,
    keterangan,
  );
  @override
  bool operator ==(Object other) =>
      identical(this, other) ||
      (other is BarisStatusBayar &&
          other.kecamatan == this.kecamatan &&
          other.diubahPada == this.diubahPada &&
          other.diubahOleh == this.diubahOleh &&
          other.seqServer == this.seqServer &&
          other.id == this.id &&
          other.pembelianId == this.pembelianId &&
          other.status == this.status &&
          other.urutan == this.urutan &&
          other.batch == this.batch &&
          other.tanggalBank == this.tanggalBank &&
          other.keterangan == this.keterangan);
}

class TabelStatusBayarCompanion extends UpdateCompanion<BarisStatusBayar> {
  final Value<String> kecamatan;
  final Value<DateTime> diubahPada;
  final Value<String> diubahOleh;
  final Value<int?> seqServer;
  final Value<String> id;
  final Value<String> pembelianId;
  final Value<String> status;
  final Value<int> urutan;
  final Value<String?> batch;
  final Value<DateTime?> tanggalBank;
  final Value<String?> keterangan;
  final Value<int> rowid;
  const TabelStatusBayarCompanion({
    this.kecamatan = const Value.absent(),
    this.diubahPada = const Value.absent(),
    this.diubahOleh = const Value.absent(),
    this.seqServer = const Value.absent(),
    this.id = const Value.absent(),
    this.pembelianId = const Value.absent(),
    this.status = const Value.absent(),
    this.urutan = const Value.absent(),
    this.batch = const Value.absent(),
    this.tanggalBank = const Value.absent(),
    this.keterangan = const Value.absent(),
    this.rowid = const Value.absent(),
  });
  TabelStatusBayarCompanion.insert({
    required String kecamatan,
    required DateTime diubahPada,
    required String diubahOleh,
    this.seqServer = const Value.absent(),
    required String id,
    required String pembelianId,
    required String status,
    required int urutan,
    this.batch = const Value.absent(),
    this.tanggalBank = const Value.absent(),
    this.keterangan = const Value.absent(),
    this.rowid = const Value.absent(),
  }) : kecamatan = Value(kecamatan),
       diubahPada = Value(diubahPada),
       diubahOleh = Value(diubahOleh),
       id = Value(id),
       pembelianId = Value(pembelianId),
       status = Value(status),
       urutan = Value(urutan);
  static Insertable<BarisStatusBayar> custom({
    Expression<String>? kecamatan,
    Expression<DateTime>? diubahPada,
    Expression<String>? diubahOleh,
    Expression<int>? seqServer,
    Expression<String>? id,
    Expression<String>? pembelianId,
    Expression<String>? status,
    Expression<int>? urutan,
    Expression<String>? batch,
    Expression<DateTime>? tanggalBank,
    Expression<String>? keterangan,
    Expression<int>? rowid,
  }) {
    return RawValuesInsertable({
      if (kecamatan != null) 'kecamatan': kecamatan,
      if (diubahPada != null) 'diubah_pada': diubahPada,
      if (diubahOleh != null) 'diubah_oleh': diubahOleh,
      if (seqServer != null) 'seq_server': seqServer,
      if (id != null) 'id': id,
      if (pembelianId != null) 'pembelian_id': pembelianId,
      if (status != null) 'status': status,
      if (urutan != null) 'urutan': urutan,
      if (batch != null) 'batch': batch,
      if (tanggalBank != null) 'tanggal_bank': tanggalBank,
      if (keterangan != null) 'keterangan': keterangan,
      if (rowid != null) 'rowid': rowid,
    });
  }

  TabelStatusBayarCompanion copyWith({
    Value<String>? kecamatan,
    Value<DateTime>? diubahPada,
    Value<String>? diubahOleh,
    Value<int?>? seqServer,
    Value<String>? id,
    Value<String>? pembelianId,
    Value<String>? status,
    Value<int>? urutan,
    Value<String?>? batch,
    Value<DateTime?>? tanggalBank,
    Value<String?>? keterangan,
    Value<int>? rowid,
  }) {
    return TabelStatusBayarCompanion(
      kecamatan: kecamatan ?? this.kecamatan,
      diubahPada: diubahPada ?? this.diubahPada,
      diubahOleh: diubahOleh ?? this.diubahOleh,
      seqServer: seqServer ?? this.seqServer,
      id: id ?? this.id,
      pembelianId: pembelianId ?? this.pembelianId,
      status: status ?? this.status,
      urutan: urutan ?? this.urutan,
      batch: batch ?? this.batch,
      tanggalBank: tanggalBank ?? this.tanggalBank,
      keterangan: keterangan ?? this.keterangan,
      rowid: rowid ?? this.rowid,
    );
  }

  @override
  Map<String, Expression> toColumns(bool nullToAbsent) {
    final map = <String, Expression>{};
    if (kecamatan.present) {
      map['kecamatan'] = Variable<String>(kecamatan.value);
    }
    if (diubahPada.present) {
      map['diubah_pada'] = Variable<DateTime>(diubahPada.value);
    }
    if (diubahOleh.present) {
      map['diubah_oleh'] = Variable<String>(diubahOleh.value);
    }
    if (seqServer.present) {
      map['seq_server'] = Variable<int>(seqServer.value);
    }
    if (id.present) {
      map['id'] = Variable<String>(id.value);
    }
    if (pembelianId.present) {
      map['pembelian_id'] = Variable<String>(pembelianId.value);
    }
    if (status.present) {
      map['status'] = Variable<String>(status.value);
    }
    if (urutan.present) {
      map['urutan'] = Variable<int>(urutan.value);
    }
    if (batch.present) {
      map['batch'] = Variable<String>(batch.value);
    }
    if (tanggalBank.present) {
      map['tanggal_bank'] = Variable<DateTime>(tanggalBank.value);
    }
    if (keterangan.present) {
      map['keterangan'] = Variable<String>(keterangan.value);
    }
    if (rowid.present) {
      map['rowid'] = Variable<int>(rowid.value);
    }
    return map;
  }

  @override
  String toString() {
    return (StringBuffer('TabelStatusBayarCompanion(')
          ..write('kecamatan: $kecamatan, ')
          ..write('diubahPada: $diubahPada, ')
          ..write('diubahOleh: $diubahOleh, ')
          ..write('seqServer: $seqServer, ')
          ..write('id: $id, ')
          ..write('pembelianId: $pembelianId, ')
          ..write('status: $status, ')
          ..write('urutan: $urutan, ')
          ..write('batch: $batch, ')
          ..write('tanggalBank: $tanggalBank, ')
          ..write('keterangan: $keterangan, ')
          ..write('rowid: $rowid')
          ..write(')'))
        .toString();
  }
}

class $TabelBatchTable extends TabelBatch
    with TableInfo<$TabelBatchTable, BarisBatch> {
  @override
  final GeneratedDatabase attachedDatabase;
  final String? _alias;
  $TabelBatchTable(this.attachedDatabase, [this._alias]);
  static const VerificationMeta _kecamatanMeta = const VerificationMeta(
    'kecamatan',
  );
  @override
  late final GeneratedColumn<String> kecamatan = GeneratedColumn<String>(
    'kecamatan',
    aliasedName,
    false,
    type: DriftSqlType.string,
    requiredDuringInsert: true,
  );
  static const VerificationMeta _diubahPadaMeta = const VerificationMeta(
    'diubahPada',
  );
  @override
  late final GeneratedColumn<DateTime> diubahPada = GeneratedColumn<DateTime>(
    'diubah_pada',
    aliasedName,
    false,
    type: DriftSqlType.dateTime,
    requiredDuringInsert: true,
  );
  static const VerificationMeta _diubahOlehMeta = const VerificationMeta(
    'diubahOleh',
  );
  @override
  late final GeneratedColumn<String> diubahOleh = GeneratedColumn<String>(
    'diubah_oleh',
    aliasedName,
    false,
    type: DriftSqlType.string,
    requiredDuringInsert: true,
  );
  static const VerificationMeta _seqServerMeta = const VerificationMeta(
    'seqServer',
  );
  @override
  late final GeneratedColumn<int> seqServer = GeneratedColumn<int>(
    'seq_server',
    aliasedName,
    true,
    type: DriftSqlType.int,
    requiredDuringInsert: false,
  );
  static const VerificationMeta _idMeta = const VerificationMeta('id');
  @override
  late final GeneratedColumn<String> id = GeneratedColumn<String>(
    'id',
    aliasedName,
    false,
    type: DriftSqlType.string,
    requiredDuringInsert: true,
  );
  static const VerificationMeta _kodeMeta = const VerificationMeta('kode');
  @override
  late final GeneratedColumn<String> kode = GeneratedColumn<String>(
    'kode',
    aliasedName,
    false,
    type: DriftSqlType.string,
    requiredDuringInsert: true,
  );
  static const VerificationMeta _gudangIdMeta = const VerificationMeta(
    'gudangId',
  );
  @override
  late final GeneratedColumn<String> gudangId = GeneratedColumn<String>(
    'gudang_id',
    aliasedName,
    false,
    type: DriftSqlType.string,
    requiredDuringInsert: true,
  );
  static const VerificationMeta _komoditasMeta = const VerificationMeta(
    'komoditas',
  );
  @override
  late final GeneratedColumn<String> komoditas = GeneratedColumn<String>(
    'komoditas',
    aliasedName,
    false,
    type: DriftSqlType.string,
    requiredDuringInsert: true,
  );
  static const VerificationMeta _gradeMeta = const VerificationMeta('grade');
  @override
  late final GeneratedColumn<String> grade = GeneratedColumn<String>(
    'grade',
    aliasedName,
    false,
    type: DriftSqlType.string,
    requiredDuringInsert: true,
  );
  static const VerificationMeta _pembelianIdsMeta = const VerificationMeta(
    'pembelianIds',
  );
  @override
  late final GeneratedColumn<String> pembelianIds = GeneratedColumn<String>(
    'pembelian_ids',
    aliasedName,
    false,
    type: DriftSqlType.string,
    requiredDuringInsert: true,
  );
  static const VerificationMeta _beratKgMeta = const VerificationMeta(
    'beratKg',
  );
  @override
  late final GeneratedColumn<double> beratKg = GeneratedColumn<double>(
    'berat_kg',
    aliasedName,
    false,
    type: DriftSqlType.double,
    requiredDuringInsert: true,
  );
  static const VerificationMeta _catatanMeta = const VerificationMeta(
    'catatan',
  );
  @override
  late final GeneratedColumn<String> catatan = GeneratedColumn<String>(
    'catatan',
    aliasedName,
    true,
    type: DriftSqlType.string,
    requiredDuringInsert: false,
  );
  @override
  List<GeneratedColumn> get $columns => [
    kecamatan,
    diubahPada,
    diubahOleh,
    seqServer,
    id,
    kode,
    gudangId,
    komoditas,
    grade,
    pembelianIds,
    beratKg,
    catatan,
  ];
  @override
  String get aliasedName => _alias ?? actualTableName;
  @override
  String get actualTableName => $name;
  static const String $name = 'batch';
  @override
  VerificationContext validateIntegrity(
    Insertable<BarisBatch> instance, {
    bool isInserting = false,
  }) {
    final context = VerificationContext();
    final data = instance.toColumns(true);
    if (data.containsKey('kecamatan')) {
      context.handle(
        _kecamatanMeta,
        kecamatan.isAcceptableOrUnknown(data['kecamatan']!, _kecamatanMeta),
      );
    } else if (isInserting) {
      context.missing(_kecamatanMeta);
    }
    if (data.containsKey('diubah_pada')) {
      context.handle(
        _diubahPadaMeta,
        diubahPada.isAcceptableOrUnknown(data['diubah_pada']!, _diubahPadaMeta),
      );
    } else if (isInserting) {
      context.missing(_diubahPadaMeta);
    }
    if (data.containsKey('diubah_oleh')) {
      context.handle(
        _diubahOlehMeta,
        diubahOleh.isAcceptableOrUnknown(data['diubah_oleh']!, _diubahOlehMeta),
      );
    } else if (isInserting) {
      context.missing(_diubahOlehMeta);
    }
    if (data.containsKey('seq_server')) {
      context.handle(
        _seqServerMeta,
        seqServer.isAcceptableOrUnknown(data['seq_server']!, _seqServerMeta),
      );
    }
    if (data.containsKey('id')) {
      context.handle(_idMeta, id.isAcceptableOrUnknown(data['id']!, _idMeta));
    } else if (isInserting) {
      context.missing(_idMeta);
    }
    if (data.containsKey('kode')) {
      context.handle(
        _kodeMeta,
        kode.isAcceptableOrUnknown(data['kode']!, _kodeMeta),
      );
    } else if (isInserting) {
      context.missing(_kodeMeta);
    }
    if (data.containsKey('gudang_id')) {
      context.handle(
        _gudangIdMeta,
        gudangId.isAcceptableOrUnknown(data['gudang_id']!, _gudangIdMeta),
      );
    } else if (isInserting) {
      context.missing(_gudangIdMeta);
    }
    if (data.containsKey('komoditas')) {
      context.handle(
        _komoditasMeta,
        komoditas.isAcceptableOrUnknown(data['komoditas']!, _komoditasMeta),
      );
    } else if (isInserting) {
      context.missing(_komoditasMeta);
    }
    if (data.containsKey('grade')) {
      context.handle(
        _gradeMeta,
        grade.isAcceptableOrUnknown(data['grade']!, _gradeMeta),
      );
    } else if (isInserting) {
      context.missing(_gradeMeta);
    }
    if (data.containsKey('pembelian_ids')) {
      context.handle(
        _pembelianIdsMeta,
        pembelianIds.isAcceptableOrUnknown(
          data['pembelian_ids']!,
          _pembelianIdsMeta,
        ),
      );
    } else if (isInserting) {
      context.missing(_pembelianIdsMeta);
    }
    if (data.containsKey('berat_kg')) {
      context.handle(
        _beratKgMeta,
        beratKg.isAcceptableOrUnknown(data['berat_kg']!, _beratKgMeta),
      );
    } else if (isInserting) {
      context.missing(_beratKgMeta);
    }
    if (data.containsKey('catatan')) {
      context.handle(
        _catatanMeta,
        catatan.isAcceptableOrUnknown(data['catatan']!, _catatanMeta),
      );
    }
    return context;
  }

  @override
  Set<GeneratedColumn> get $primaryKey => {id};
  @override
  BarisBatch map(Map<String, dynamic> data, {String? tablePrefix}) {
    final effectivePrefix = tablePrefix != null ? '$tablePrefix.' : '';
    return BarisBatch(
      kecamatan: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}kecamatan'],
      )!,
      diubahPada: attachedDatabase.typeMapping.read(
        DriftSqlType.dateTime,
        data['${effectivePrefix}diubah_pada'],
      )!,
      diubahOleh: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}diubah_oleh'],
      )!,
      seqServer: attachedDatabase.typeMapping.read(
        DriftSqlType.int,
        data['${effectivePrefix}seq_server'],
      ),
      id: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}id'],
      )!,
      kode: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}kode'],
      )!,
      gudangId: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}gudang_id'],
      )!,
      komoditas: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}komoditas'],
      )!,
      grade: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}grade'],
      )!,
      pembelianIds: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}pembelian_ids'],
      )!,
      beratKg: attachedDatabase.typeMapping.read(
        DriftSqlType.double,
        data['${effectivePrefix}berat_kg'],
      )!,
      catatan: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}catatan'],
      ),
    );
  }

  @override
  $TabelBatchTable createAlias(String alias) {
    return $TabelBatchTable(attachedDatabase, alias);
  }
}

class BarisBatch extends DataClass implements Insertable<BarisBatch> {
  final String kecamatan;
  final DateTime diubahPada;
  final String diubahOleh;

  /// Nomor urut server terakhir yang diketahui (null = belum pernah sampai
  /// server). Dipakai sebagai `seqDasar` saat mengubah data master.
  final int? seqServer;
  final String id;
  final String kode;
  final String gudangId;
  final String komoditas;
  final String grade;

  /// JSON daftar ID pembelian, urut seperti saat dibentuk.
  final String pembelianIds;
  final double beratKg;
  final String? catatan;
  const BarisBatch({
    required this.kecamatan,
    required this.diubahPada,
    required this.diubahOleh,
    this.seqServer,
    required this.id,
    required this.kode,
    required this.gudangId,
    required this.komoditas,
    required this.grade,
    required this.pembelianIds,
    required this.beratKg,
    this.catatan,
  });
  @override
  Map<String, Expression> toColumns(bool nullToAbsent) {
    final map = <String, Expression>{};
    map['kecamatan'] = Variable<String>(kecamatan);
    map['diubah_pada'] = Variable<DateTime>(diubahPada);
    map['diubah_oleh'] = Variable<String>(diubahOleh);
    if (!nullToAbsent || seqServer != null) {
      map['seq_server'] = Variable<int>(seqServer);
    }
    map['id'] = Variable<String>(id);
    map['kode'] = Variable<String>(kode);
    map['gudang_id'] = Variable<String>(gudangId);
    map['komoditas'] = Variable<String>(komoditas);
    map['grade'] = Variable<String>(grade);
    map['pembelian_ids'] = Variable<String>(pembelianIds);
    map['berat_kg'] = Variable<double>(beratKg);
    if (!nullToAbsent || catatan != null) {
      map['catatan'] = Variable<String>(catatan);
    }
    return map;
  }

  TabelBatchCompanion toCompanion(bool nullToAbsent) {
    return TabelBatchCompanion(
      kecamatan: Value(kecamatan),
      diubahPada: Value(diubahPada),
      diubahOleh: Value(diubahOleh),
      seqServer: seqServer == null && nullToAbsent
          ? const Value.absent()
          : Value(seqServer),
      id: Value(id),
      kode: Value(kode),
      gudangId: Value(gudangId),
      komoditas: Value(komoditas),
      grade: Value(grade),
      pembelianIds: Value(pembelianIds),
      beratKg: Value(beratKg),
      catatan: catatan == null && nullToAbsent
          ? const Value.absent()
          : Value(catatan),
    );
  }

  factory BarisBatch.fromJson(
    Map<String, dynamic> json, {
    ValueSerializer? serializer,
  }) {
    serializer ??= driftRuntimeOptions.defaultSerializer;
    return BarisBatch(
      kecamatan: serializer.fromJson<String>(json['kecamatan']),
      diubahPada: serializer.fromJson<DateTime>(json['diubahPada']),
      diubahOleh: serializer.fromJson<String>(json['diubahOleh']),
      seqServer: serializer.fromJson<int?>(json['seqServer']),
      id: serializer.fromJson<String>(json['id']),
      kode: serializer.fromJson<String>(json['kode']),
      gudangId: serializer.fromJson<String>(json['gudangId']),
      komoditas: serializer.fromJson<String>(json['komoditas']),
      grade: serializer.fromJson<String>(json['grade']),
      pembelianIds: serializer.fromJson<String>(json['pembelianIds']),
      beratKg: serializer.fromJson<double>(json['beratKg']),
      catatan: serializer.fromJson<String?>(json['catatan']),
    );
  }
  @override
  Map<String, dynamic> toJson({ValueSerializer? serializer}) {
    serializer ??= driftRuntimeOptions.defaultSerializer;
    return <String, dynamic>{
      'kecamatan': serializer.toJson<String>(kecamatan),
      'diubahPada': serializer.toJson<DateTime>(diubahPada),
      'diubahOleh': serializer.toJson<String>(diubahOleh),
      'seqServer': serializer.toJson<int?>(seqServer),
      'id': serializer.toJson<String>(id),
      'kode': serializer.toJson<String>(kode),
      'gudangId': serializer.toJson<String>(gudangId),
      'komoditas': serializer.toJson<String>(komoditas),
      'grade': serializer.toJson<String>(grade),
      'pembelianIds': serializer.toJson<String>(pembelianIds),
      'beratKg': serializer.toJson<double>(beratKg),
      'catatan': serializer.toJson<String?>(catatan),
    };
  }

  BarisBatch copyWith({
    String? kecamatan,
    DateTime? diubahPada,
    String? diubahOleh,
    Value<int?> seqServer = const Value.absent(),
    String? id,
    String? kode,
    String? gudangId,
    String? komoditas,
    String? grade,
    String? pembelianIds,
    double? beratKg,
    Value<String?> catatan = const Value.absent(),
  }) => BarisBatch(
    kecamatan: kecamatan ?? this.kecamatan,
    diubahPada: diubahPada ?? this.diubahPada,
    diubahOleh: diubahOleh ?? this.diubahOleh,
    seqServer: seqServer.present ? seqServer.value : this.seqServer,
    id: id ?? this.id,
    kode: kode ?? this.kode,
    gudangId: gudangId ?? this.gudangId,
    komoditas: komoditas ?? this.komoditas,
    grade: grade ?? this.grade,
    pembelianIds: pembelianIds ?? this.pembelianIds,
    beratKg: beratKg ?? this.beratKg,
    catatan: catatan.present ? catatan.value : this.catatan,
  );
  BarisBatch copyWithCompanion(TabelBatchCompanion data) {
    return BarisBatch(
      kecamatan: data.kecamatan.present ? data.kecamatan.value : this.kecamatan,
      diubahPada: data.diubahPada.present
          ? data.diubahPada.value
          : this.diubahPada,
      diubahOleh: data.diubahOleh.present
          ? data.diubahOleh.value
          : this.diubahOleh,
      seqServer: data.seqServer.present ? data.seqServer.value : this.seqServer,
      id: data.id.present ? data.id.value : this.id,
      kode: data.kode.present ? data.kode.value : this.kode,
      gudangId: data.gudangId.present ? data.gudangId.value : this.gudangId,
      komoditas: data.komoditas.present ? data.komoditas.value : this.komoditas,
      grade: data.grade.present ? data.grade.value : this.grade,
      pembelianIds: data.pembelianIds.present
          ? data.pembelianIds.value
          : this.pembelianIds,
      beratKg: data.beratKg.present ? data.beratKg.value : this.beratKg,
      catatan: data.catatan.present ? data.catatan.value : this.catatan,
    );
  }

  @override
  String toString() {
    return (StringBuffer('BarisBatch(')
          ..write('kecamatan: $kecamatan, ')
          ..write('diubahPada: $diubahPada, ')
          ..write('diubahOleh: $diubahOleh, ')
          ..write('seqServer: $seqServer, ')
          ..write('id: $id, ')
          ..write('kode: $kode, ')
          ..write('gudangId: $gudangId, ')
          ..write('komoditas: $komoditas, ')
          ..write('grade: $grade, ')
          ..write('pembelianIds: $pembelianIds, ')
          ..write('beratKg: $beratKg, ')
          ..write('catatan: $catatan')
          ..write(')'))
        .toString();
  }

  @override
  int get hashCode => Object.hash(
    kecamatan,
    diubahPada,
    diubahOleh,
    seqServer,
    id,
    kode,
    gudangId,
    komoditas,
    grade,
    pembelianIds,
    beratKg,
    catatan,
  );
  @override
  bool operator ==(Object other) =>
      identical(this, other) ||
      (other is BarisBatch &&
          other.kecamatan == this.kecamatan &&
          other.diubahPada == this.diubahPada &&
          other.diubahOleh == this.diubahOleh &&
          other.seqServer == this.seqServer &&
          other.id == this.id &&
          other.kode == this.kode &&
          other.gudangId == this.gudangId &&
          other.komoditas == this.komoditas &&
          other.grade == this.grade &&
          other.pembelianIds == this.pembelianIds &&
          other.beratKg == this.beratKg &&
          other.catatan == this.catatan);
}

class TabelBatchCompanion extends UpdateCompanion<BarisBatch> {
  final Value<String> kecamatan;
  final Value<DateTime> diubahPada;
  final Value<String> diubahOleh;
  final Value<int?> seqServer;
  final Value<String> id;
  final Value<String> kode;
  final Value<String> gudangId;
  final Value<String> komoditas;
  final Value<String> grade;
  final Value<String> pembelianIds;
  final Value<double> beratKg;
  final Value<String?> catatan;
  final Value<int> rowid;
  const TabelBatchCompanion({
    this.kecamatan = const Value.absent(),
    this.diubahPada = const Value.absent(),
    this.diubahOleh = const Value.absent(),
    this.seqServer = const Value.absent(),
    this.id = const Value.absent(),
    this.kode = const Value.absent(),
    this.gudangId = const Value.absent(),
    this.komoditas = const Value.absent(),
    this.grade = const Value.absent(),
    this.pembelianIds = const Value.absent(),
    this.beratKg = const Value.absent(),
    this.catatan = const Value.absent(),
    this.rowid = const Value.absent(),
  });
  TabelBatchCompanion.insert({
    required String kecamatan,
    required DateTime diubahPada,
    required String diubahOleh,
    this.seqServer = const Value.absent(),
    required String id,
    required String kode,
    required String gudangId,
    required String komoditas,
    required String grade,
    required String pembelianIds,
    required double beratKg,
    this.catatan = const Value.absent(),
    this.rowid = const Value.absent(),
  }) : kecamatan = Value(kecamatan),
       diubahPada = Value(diubahPada),
       diubahOleh = Value(diubahOleh),
       id = Value(id),
       kode = Value(kode),
       gudangId = Value(gudangId),
       komoditas = Value(komoditas),
       grade = Value(grade),
       pembelianIds = Value(pembelianIds),
       beratKg = Value(beratKg);
  static Insertable<BarisBatch> custom({
    Expression<String>? kecamatan,
    Expression<DateTime>? diubahPada,
    Expression<String>? diubahOleh,
    Expression<int>? seqServer,
    Expression<String>? id,
    Expression<String>? kode,
    Expression<String>? gudangId,
    Expression<String>? komoditas,
    Expression<String>? grade,
    Expression<String>? pembelianIds,
    Expression<double>? beratKg,
    Expression<String>? catatan,
    Expression<int>? rowid,
  }) {
    return RawValuesInsertable({
      if (kecamatan != null) 'kecamatan': kecamatan,
      if (diubahPada != null) 'diubah_pada': diubahPada,
      if (diubahOleh != null) 'diubah_oleh': diubahOleh,
      if (seqServer != null) 'seq_server': seqServer,
      if (id != null) 'id': id,
      if (kode != null) 'kode': kode,
      if (gudangId != null) 'gudang_id': gudangId,
      if (komoditas != null) 'komoditas': komoditas,
      if (grade != null) 'grade': grade,
      if (pembelianIds != null) 'pembelian_ids': pembelianIds,
      if (beratKg != null) 'berat_kg': beratKg,
      if (catatan != null) 'catatan': catatan,
      if (rowid != null) 'rowid': rowid,
    });
  }

  TabelBatchCompanion copyWith({
    Value<String>? kecamatan,
    Value<DateTime>? diubahPada,
    Value<String>? diubahOleh,
    Value<int?>? seqServer,
    Value<String>? id,
    Value<String>? kode,
    Value<String>? gudangId,
    Value<String>? komoditas,
    Value<String>? grade,
    Value<String>? pembelianIds,
    Value<double>? beratKg,
    Value<String?>? catatan,
    Value<int>? rowid,
  }) {
    return TabelBatchCompanion(
      kecamatan: kecamatan ?? this.kecamatan,
      diubahPada: diubahPada ?? this.diubahPada,
      diubahOleh: diubahOleh ?? this.diubahOleh,
      seqServer: seqServer ?? this.seqServer,
      id: id ?? this.id,
      kode: kode ?? this.kode,
      gudangId: gudangId ?? this.gudangId,
      komoditas: komoditas ?? this.komoditas,
      grade: grade ?? this.grade,
      pembelianIds: pembelianIds ?? this.pembelianIds,
      beratKg: beratKg ?? this.beratKg,
      catatan: catatan ?? this.catatan,
      rowid: rowid ?? this.rowid,
    );
  }

  @override
  Map<String, Expression> toColumns(bool nullToAbsent) {
    final map = <String, Expression>{};
    if (kecamatan.present) {
      map['kecamatan'] = Variable<String>(kecamatan.value);
    }
    if (diubahPada.present) {
      map['diubah_pada'] = Variable<DateTime>(diubahPada.value);
    }
    if (diubahOleh.present) {
      map['diubah_oleh'] = Variable<String>(diubahOleh.value);
    }
    if (seqServer.present) {
      map['seq_server'] = Variable<int>(seqServer.value);
    }
    if (id.present) {
      map['id'] = Variable<String>(id.value);
    }
    if (kode.present) {
      map['kode'] = Variable<String>(kode.value);
    }
    if (gudangId.present) {
      map['gudang_id'] = Variable<String>(gudangId.value);
    }
    if (komoditas.present) {
      map['komoditas'] = Variable<String>(komoditas.value);
    }
    if (grade.present) {
      map['grade'] = Variable<String>(grade.value);
    }
    if (pembelianIds.present) {
      map['pembelian_ids'] = Variable<String>(pembelianIds.value);
    }
    if (beratKg.present) {
      map['berat_kg'] = Variable<double>(beratKg.value);
    }
    if (catatan.present) {
      map['catatan'] = Variable<String>(catatan.value);
    }
    if (rowid.present) {
      map['rowid'] = Variable<int>(rowid.value);
    }
    return map;
  }

  @override
  String toString() {
    return (StringBuffer('TabelBatchCompanion(')
          ..write('kecamatan: $kecamatan, ')
          ..write('diubahPada: $diubahPada, ')
          ..write('diubahOleh: $diubahOleh, ')
          ..write('seqServer: $seqServer, ')
          ..write('id: $id, ')
          ..write('kode: $kode, ')
          ..write('gudangId: $gudangId, ')
          ..write('komoditas: $komoditas, ')
          ..write('grade: $grade, ')
          ..write('pembelianIds: $pembelianIds, ')
          ..write('beratKg: $beratKg, ')
          ..write('catatan: $catatan, ')
          ..write('rowid: $rowid')
          ..write(')'))
        .toString();
  }
}

class $TabelAnggotaBatchTable extends TabelAnggotaBatch
    with TableInfo<$TabelAnggotaBatchTable, BarisAnggotaBatch> {
  @override
  final GeneratedDatabase attachedDatabase;
  final String? _alias;
  $TabelAnggotaBatchTable(this.attachedDatabase, [this._alias]);
  static const VerificationMeta _batchIdMeta = const VerificationMeta(
    'batchId',
  );
  @override
  late final GeneratedColumn<String> batchId = GeneratedColumn<String>(
    'batch_id',
    aliasedName,
    false,
    type: DriftSqlType.string,
    requiredDuringInsert: true,
  );
  static const VerificationMeta _pembelianIdMeta = const VerificationMeta(
    'pembelianId',
  );
  @override
  late final GeneratedColumn<String> pembelianId = GeneratedColumn<String>(
    'pembelian_id',
    aliasedName,
    false,
    type: DriftSqlType.string,
    requiredDuringInsert: true,
  );
  @override
  List<GeneratedColumn> get $columns => [batchId, pembelianId];
  @override
  String get aliasedName => _alias ?? actualTableName;
  @override
  String get actualTableName => $name;
  static const String $name = 'anggota_batch';
  @override
  VerificationContext validateIntegrity(
    Insertable<BarisAnggotaBatch> instance, {
    bool isInserting = false,
  }) {
    final context = VerificationContext();
    final data = instance.toColumns(true);
    if (data.containsKey('batch_id')) {
      context.handle(
        _batchIdMeta,
        batchId.isAcceptableOrUnknown(data['batch_id']!, _batchIdMeta),
      );
    } else if (isInserting) {
      context.missing(_batchIdMeta);
    }
    if (data.containsKey('pembelian_id')) {
      context.handle(
        _pembelianIdMeta,
        pembelianId.isAcceptableOrUnknown(
          data['pembelian_id']!,
          _pembelianIdMeta,
        ),
      );
    } else if (isInserting) {
      context.missing(_pembelianIdMeta);
    }
    return context;
  }

  @override
  Set<GeneratedColumn> get $primaryKey => {batchId, pembelianId};
  @override
  BarisAnggotaBatch map(Map<String, dynamic> data, {String? tablePrefix}) {
    final effectivePrefix = tablePrefix != null ? '$tablePrefix.' : '';
    return BarisAnggotaBatch(
      batchId: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}batch_id'],
      )!,
      pembelianId: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}pembelian_id'],
      )!,
    );
  }

  @override
  $TabelAnggotaBatchTable createAlias(String alias) {
    return $TabelAnggotaBatchTable(attachedDatabase, alias);
  }
}

class BarisAnggotaBatch extends DataClass
    implements Insertable<BarisAnggotaBatch> {
  final String batchId;
  final String pembelianId;
  const BarisAnggotaBatch({required this.batchId, required this.pembelianId});
  @override
  Map<String, Expression> toColumns(bool nullToAbsent) {
    final map = <String, Expression>{};
    map['batch_id'] = Variable<String>(batchId);
    map['pembelian_id'] = Variable<String>(pembelianId);
    return map;
  }

  TabelAnggotaBatchCompanion toCompanion(bool nullToAbsent) {
    return TabelAnggotaBatchCompanion(
      batchId: Value(batchId),
      pembelianId: Value(pembelianId),
    );
  }

  factory BarisAnggotaBatch.fromJson(
    Map<String, dynamic> json, {
    ValueSerializer? serializer,
  }) {
    serializer ??= driftRuntimeOptions.defaultSerializer;
    return BarisAnggotaBatch(
      batchId: serializer.fromJson<String>(json['batchId']),
      pembelianId: serializer.fromJson<String>(json['pembelianId']),
    );
  }
  @override
  Map<String, dynamic> toJson({ValueSerializer? serializer}) {
    serializer ??= driftRuntimeOptions.defaultSerializer;
    return <String, dynamic>{
      'batchId': serializer.toJson<String>(batchId),
      'pembelianId': serializer.toJson<String>(pembelianId),
    };
  }

  BarisAnggotaBatch copyWith({String? batchId, String? pembelianId}) =>
      BarisAnggotaBatch(
        batchId: batchId ?? this.batchId,
        pembelianId: pembelianId ?? this.pembelianId,
      );
  BarisAnggotaBatch copyWithCompanion(TabelAnggotaBatchCompanion data) {
    return BarisAnggotaBatch(
      batchId: data.batchId.present ? data.batchId.value : this.batchId,
      pembelianId: data.pembelianId.present
          ? data.pembelianId.value
          : this.pembelianId,
    );
  }

  @override
  String toString() {
    return (StringBuffer('BarisAnggotaBatch(')
          ..write('batchId: $batchId, ')
          ..write('pembelianId: $pembelianId')
          ..write(')'))
        .toString();
  }

  @override
  int get hashCode => Object.hash(batchId, pembelianId);
  @override
  bool operator ==(Object other) =>
      identical(this, other) ||
      (other is BarisAnggotaBatch &&
          other.batchId == this.batchId &&
          other.pembelianId == this.pembelianId);
}

class TabelAnggotaBatchCompanion extends UpdateCompanion<BarisAnggotaBatch> {
  final Value<String> batchId;
  final Value<String> pembelianId;
  final Value<int> rowid;
  const TabelAnggotaBatchCompanion({
    this.batchId = const Value.absent(),
    this.pembelianId = const Value.absent(),
    this.rowid = const Value.absent(),
  });
  TabelAnggotaBatchCompanion.insert({
    required String batchId,
    required String pembelianId,
    this.rowid = const Value.absent(),
  }) : batchId = Value(batchId),
       pembelianId = Value(pembelianId);
  static Insertable<BarisAnggotaBatch> custom({
    Expression<String>? batchId,
    Expression<String>? pembelianId,
    Expression<int>? rowid,
  }) {
    return RawValuesInsertable({
      if (batchId != null) 'batch_id': batchId,
      if (pembelianId != null) 'pembelian_id': pembelianId,
      if (rowid != null) 'rowid': rowid,
    });
  }

  TabelAnggotaBatchCompanion copyWith({
    Value<String>? batchId,
    Value<String>? pembelianId,
    Value<int>? rowid,
  }) {
    return TabelAnggotaBatchCompanion(
      batchId: batchId ?? this.batchId,
      pembelianId: pembelianId ?? this.pembelianId,
      rowid: rowid ?? this.rowid,
    );
  }

  @override
  Map<String, Expression> toColumns(bool nullToAbsent) {
    final map = <String, Expression>{};
    if (batchId.present) {
      map['batch_id'] = Variable<String>(batchId.value);
    }
    if (pembelianId.present) {
      map['pembelian_id'] = Variable<String>(pembelianId.value);
    }
    if (rowid.present) {
      map['rowid'] = Variable<int>(rowid.value);
    }
    return map;
  }

  @override
  String toString() {
    return (StringBuffer('TabelAnggotaBatchCompanion(')
          ..write('batchId: $batchId, ')
          ..write('pembelianId: $pembelianId, ')
          ..write('rowid: $rowid')
          ..write(')'))
        .toString();
  }
}

class $TabelPengirimanTable extends TabelPengiriman
    with TableInfo<$TabelPengirimanTable, BarisPengiriman> {
  @override
  final GeneratedDatabase attachedDatabase;
  final String? _alias;
  $TabelPengirimanTable(this.attachedDatabase, [this._alias]);
  static const VerificationMeta _kecamatanMeta = const VerificationMeta(
    'kecamatan',
  );
  @override
  late final GeneratedColumn<String> kecamatan = GeneratedColumn<String>(
    'kecamatan',
    aliasedName,
    false,
    type: DriftSqlType.string,
    requiredDuringInsert: true,
  );
  static const VerificationMeta _diubahPadaMeta = const VerificationMeta(
    'diubahPada',
  );
  @override
  late final GeneratedColumn<DateTime> diubahPada = GeneratedColumn<DateTime>(
    'diubah_pada',
    aliasedName,
    false,
    type: DriftSqlType.dateTime,
    requiredDuringInsert: true,
  );
  static const VerificationMeta _diubahOlehMeta = const VerificationMeta(
    'diubahOleh',
  );
  @override
  late final GeneratedColumn<String> diubahOleh = GeneratedColumn<String>(
    'diubah_oleh',
    aliasedName,
    false,
    type: DriftSqlType.string,
    requiredDuringInsert: true,
  );
  static const VerificationMeta _seqServerMeta = const VerificationMeta(
    'seqServer',
  );
  @override
  late final GeneratedColumn<int> seqServer = GeneratedColumn<int>(
    'seq_server',
    aliasedName,
    true,
    type: DriftSqlType.int,
    requiredDuringInsert: false,
  );
  static const VerificationMeta _idMeta = const VerificationMeta('id');
  @override
  late final GeneratedColumn<String> id = GeneratedColumn<String>(
    'id',
    aliasedName,
    false,
    type: DriftSqlType.string,
    requiredDuringInsert: true,
  );
  static const VerificationMeta _noSuratJalanMeta = const VerificationMeta(
    'noSuratJalan',
  );
  @override
  late final GeneratedColumn<String> noSuratJalan = GeneratedColumn<String>(
    'no_surat_jalan',
    aliasedName,
    false,
    type: DriftSqlType.string,
    requiredDuringInsert: true,
  );
  static const VerificationMeta _gudangIdMeta = const VerificationMeta(
    'gudangId',
  );
  @override
  late final GeneratedColumn<String> gudangId = GeneratedColumn<String>(
    'gudang_id',
    aliasedName,
    false,
    type: DriftSqlType.string,
    requiredDuringInsert: true,
  );
  static const VerificationMeta _pembeliMeta = const VerificationMeta(
    'pembeli',
  );
  @override
  late final GeneratedColumn<String> pembeli = GeneratedColumn<String>(
    'pembeli',
    aliasedName,
    false,
    type: DriftSqlType.string,
    requiredDuringInsert: true,
  );
  static const VerificationMeta _tujuanMeta = const VerificationMeta('tujuan');
  @override
  late final GeneratedColumn<String> tujuan = GeneratedColumn<String>(
    'tujuan',
    aliasedName,
    true,
    type: DriftSqlType.string,
    requiredDuringInsert: false,
  );
  static const VerificationMeta _batchIdsMeta = const VerificationMeta(
    'batchIds',
  );
  @override
  late final GeneratedColumn<String> batchIds = GeneratedColumn<String>(
    'batch_ids',
    aliasedName,
    false,
    type: DriftSqlType.string,
    requiredDuringInsert: true,
  );
  static const VerificationMeta _beratKgMeta = const VerificationMeta(
    'beratKg',
  );
  @override
  late final GeneratedColumn<double> beratKg = GeneratedColumn<double>(
    'berat_kg',
    aliasedName,
    false,
    type: DriftSqlType.double,
    requiredDuringInsert: true,
  );
  static const VerificationMeta _catatanMeta = const VerificationMeta(
    'catatan',
  );
  @override
  late final GeneratedColumn<String> catatan = GeneratedColumn<String>(
    'catatan',
    aliasedName,
    true,
    type: DriftSqlType.string,
    requiredDuringInsert: false,
  );
  @override
  List<GeneratedColumn> get $columns => [
    kecamatan,
    diubahPada,
    diubahOleh,
    seqServer,
    id,
    noSuratJalan,
    gudangId,
    pembeli,
    tujuan,
    batchIds,
    beratKg,
    catatan,
  ];
  @override
  String get aliasedName => _alias ?? actualTableName;
  @override
  String get actualTableName => $name;
  static const String $name = 'pengiriman';
  @override
  VerificationContext validateIntegrity(
    Insertable<BarisPengiriman> instance, {
    bool isInserting = false,
  }) {
    final context = VerificationContext();
    final data = instance.toColumns(true);
    if (data.containsKey('kecamatan')) {
      context.handle(
        _kecamatanMeta,
        kecamatan.isAcceptableOrUnknown(data['kecamatan']!, _kecamatanMeta),
      );
    } else if (isInserting) {
      context.missing(_kecamatanMeta);
    }
    if (data.containsKey('diubah_pada')) {
      context.handle(
        _diubahPadaMeta,
        diubahPada.isAcceptableOrUnknown(data['diubah_pada']!, _diubahPadaMeta),
      );
    } else if (isInserting) {
      context.missing(_diubahPadaMeta);
    }
    if (data.containsKey('diubah_oleh')) {
      context.handle(
        _diubahOlehMeta,
        diubahOleh.isAcceptableOrUnknown(data['diubah_oleh']!, _diubahOlehMeta),
      );
    } else if (isInserting) {
      context.missing(_diubahOlehMeta);
    }
    if (data.containsKey('seq_server')) {
      context.handle(
        _seqServerMeta,
        seqServer.isAcceptableOrUnknown(data['seq_server']!, _seqServerMeta),
      );
    }
    if (data.containsKey('id')) {
      context.handle(_idMeta, id.isAcceptableOrUnknown(data['id']!, _idMeta));
    } else if (isInserting) {
      context.missing(_idMeta);
    }
    if (data.containsKey('no_surat_jalan')) {
      context.handle(
        _noSuratJalanMeta,
        noSuratJalan.isAcceptableOrUnknown(
          data['no_surat_jalan']!,
          _noSuratJalanMeta,
        ),
      );
    } else if (isInserting) {
      context.missing(_noSuratJalanMeta);
    }
    if (data.containsKey('gudang_id')) {
      context.handle(
        _gudangIdMeta,
        gudangId.isAcceptableOrUnknown(data['gudang_id']!, _gudangIdMeta),
      );
    } else if (isInserting) {
      context.missing(_gudangIdMeta);
    }
    if (data.containsKey('pembeli')) {
      context.handle(
        _pembeliMeta,
        pembeli.isAcceptableOrUnknown(data['pembeli']!, _pembeliMeta),
      );
    } else if (isInserting) {
      context.missing(_pembeliMeta);
    }
    if (data.containsKey('tujuan')) {
      context.handle(
        _tujuanMeta,
        tujuan.isAcceptableOrUnknown(data['tujuan']!, _tujuanMeta),
      );
    }
    if (data.containsKey('batch_ids')) {
      context.handle(
        _batchIdsMeta,
        batchIds.isAcceptableOrUnknown(data['batch_ids']!, _batchIdsMeta),
      );
    } else if (isInserting) {
      context.missing(_batchIdsMeta);
    }
    if (data.containsKey('berat_kg')) {
      context.handle(
        _beratKgMeta,
        beratKg.isAcceptableOrUnknown(data['berat_kg']!, _beratKgMeta),
      );
    } else if (isInserting) {
      context.missing(_beratKgMeta);
    }
    if (data.containsKey('catatan')) {
      context.handle(
        _catatanMeta,
        catatan.isAcceptableOrUnknown(data['catatan']!, _catatanMeta),
      );
    }
    return context;
  }

  @override
  Set<GeneratedColumn> get $primaryKey => {id};
  @override
  BarisPengiriman map(Map<String, dynamic> data, {String? tablePrefix}) {
    final effectivePrefix = tablePrefix != null ? '$tablePrefix.' : '';
    return BarisPengiriman(
      kecamatan: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}kecamatan'],
      )!,
      diubahPada: attachedDatabase.typeMapping.read(
        DriftSqlType.dateTime,
        data['${effectivePrefix}diubah_pada'],
      )!,
      diubahOleh: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}diubah_oleh'],
      )!,
      seqServer: attachedDatabase.typeMapping.read(
        DriftSqlType.int,
        data['${effectivePrefix}seq_server'],
      ),
      id: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}id'],
      )!,
      noSuratJalan: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}no_surat_jalan'],
      )!,
      gudangId: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}gudang_id'],
      )!,
      pembeli: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}pembeli'],
      )!,
      tujuan: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}tujuan'],
      ),
      batchIds: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}batch_ids'],
      )!,
      beratKg: attachedDatabase.typeMapping.read(
        DriftSqlType.double,
        data['${effectivePrefix}berat_kg'],
      )!,
      catatan: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}catatan'],
      ),
    );
  }

  @override
  $TabelPengirimanTable createAlias(String alias) {
    return $TabelPengirimanTable(attachedDatabase, alias);
  }
}

class BarisPengiriman extends DataClass implements Insertable<BarisPengiriman> {
  final String kecamatan;
  final DateTime diubahPada;
  final String diubahOleh;

  /// Nomor urut server terakhir yang diketahui (null = belum pernah sampai
  /// server). Dipakai sebagai `seqDasar` saat mengubah data master.
  final int? seqServer;
  final String id;
  final String noSuratJalan;
  final String gudangId;
  final String pembeli;
  final String? tujuan;
  final String batchIds;
  final double beratKg;
  final String? catatan;
  const BarisPengiriman({
    required this.kecamatan,
    required this.diubahPada,
    required this.diubahOleh,
    this.seqServer,
    required this.id,
    required this.noSuratJalan,
    required this.gudangId,
    required this.pembeli,
    this.tujuan,
    required this.batchIds,
    required this.beratKg,
    this.catatan,
  });
  @override
  Map<String, Expression> toColumns(bool nullToAbsent) {
    final map = <String, Expression>{};
    map['kecamatan'] = Variable<String>(kecamatan);
    map['diubah_pada'] = Variable<DateTime>(diubahPada);
    map['diubah_oleh'] = Variable<String>(diubahOleh);
    if (!nullToAbsent || seqServer != null) {
      map['seq_server'] = Variable<int>(seqServer);
    }
    map['id'] = Variable<String>(id);
    map['no_surat_jalan'] = Variable<String>(noSuratJalan);
    map['gudang_id'] = Variable<String>(gudangId);
    map['pembeli'] = Variable<String>(pembeli);
    if (!nullToAbsent || tujuan != null) {
      map['tujuan'] = Variable<String>(tujuan);
    }
    map['batch_ids'] = Variable<String>(batchIds);
    map['berat_kg'] = Variable<double>(beratKg);
    if (!nullToAbsent || catatan != null) {
      map['catatan'] = Variable<String>(catatan);
    }
    return map;
  }

  TabelPengirimanCompanion toCompanion(bool nullToAbsent) {
    return TabelPengirimanCompanion(
      kecamatan: Value(kecamatan),
      diubahPada: Value(diubahPada),
      diubahOleh: Value(diubahOleh),
      seqServer: seqServer == null && nullToAbsent
          ? const Value.absent()
          : Value(seqServer),
      id: Value(id),
      noSuratJalan: Value(noSuratJalan),
      gudangId: Value(gudangId),
      pembeli: Value(pembeli),
      tujuan: tujuan == null && nullToAbsent
          ? const Value.absent()
          : Value(tujuan),
      batchIds: Value(batchIds),
      beratKg: Value(beratKg),
      catatan: catatan == null && nullToAbsent
          ? const Value.absent()
          : Value(catatan),
    );
  }

  factory BarisPengiriman.fromJson(
    Map<String, dynamic> json, {
    ValueSerializer? serializer,
  }) {
    serializer ??= driftRuntimeOptions.defaultSerializer;
    return BarisPengiriman(
      kecamatan: serializer.fromJson<String>(json['kecamatan']),
      diubahPada: serializer.fromJson<DateTime>(json['diubahPada']),
      diubahOleh: serializer.fromJson<String>(json['diubahOleh']),
      seqServer: serializer.fromJson<int?>(json['seqServer']),
      id: serializer.fromJson<String>(json['id']),
      noSuratJalan: serializer.fromJson<String>(json['noSuratJalan']),
      gudangId: serializer.fromJson<String>(json['gudangId']),
      pembeli: serializer.fromJson<String>(json['pembeli']),
      tujuan: serializer.fromJson<String?>(json['tujuan']),
      batchIds: serializer.fromJson<String>(json['batchIds']),
      beratKg: serializer.fromJson<double>(json['beratKg']),
      catatan: serializer.fromJson<String?>(json['catatan']),
    );
  }
  @override
  Map<String, dynamic> toJson({ValueSerializer? serializer}) {
    serializer ??= driftRuntimeOptions.defaultSerializer;
    return <String, dynamic>{
      'kecamatan': serializer.toJson<String>(kecamatan),
      'diubahPada': serializer.toJson<DateTime>(diubahPada),
      'diubahOleh': serializer.toJson<String>(diubahOleh),
      'seqServer': serializer.toJson<int?>(seqServer),
      'id': serializer.toJson<String>(id),
      'noSuratJalan': serializer.toJson<String>(noSuratJalan),
      'gudangId': serializer.toJson<String>(gudangId),
      'pembeli': serializer.toJson<String>(pembeli),
      'tujuan': serializer.toJson<String?>(tujuan),
      'batchIds': serializer.toJson<String>(batchIds),
      'beratKg': serializer.toJson<double>(beratKg),
      'catatan': serializer.toJson<String?>(catatan),
    };
  }

  BarisPengiriman copyWith({
    String? kecamatan,
    DateTime? diubahPada,
    String? diubahOleh,
    Value<int?> seqServer = const Value.absent(),
    String? id,
    String? noSuratJalan,
    String? gudangId,
    String? pembeli,
    Value<String?> tujuan = const Value.absent(),
    String? batchIds,
    double? beratKg,
    Value<String?> catatan = const Value.absent(),
  }) => BarisPengiriman(
    kecamatan: kecamatan ?? this.kecamatan,
    diubahPada: diubahPada ?? this.diubahPada,
    diubahOleh: diubahOleh ?? this.diubahOleh,
    seqServer: seqServer.present ? seqServer.value : this.seqServer,
    id: id ?? this.id,
    noSuratJalan: noSuratJalan ?? this.noSuratJalan,
    gudangId: gudangId ?? this.gudangId,
    pembeli: pembeli ?? this.pembeli,
    tujuan: tujuan.present ? tujuan.value : this.tujuan,
    batchIds: batchIds ?? this.batchIds,
    beratKg: beratKg ?? this.beratKg,
    catatan: catatan.present ? catatan.value : this.catatan,
  );
  BarisPengiriman copyWithCompanion(TabelPengirimanCompanion data) {
    return BarisPengiriman(
      kecamatan: data.kecamatan.present ? data.kecamatan.value : this.kecamatan,
      diubahPada: data.diubahPada.present
          ? data.diubahPada.value
          : this.diubahPada,
      diubahOleh: data.diubahOleh.present
          ? data.diubahOleh.value
          : this.diubahOleh,
      seqServer: data.seqServer.present ? data.seqServer.value : this.seqServer,
      id: data.id.present ? data.id.value : this.id,
      noSuratJalan: data.noSuratJalan.present
          ? data.noSuratJalan.value
          : this.noSuratJalan,
      gudangId: data.gudangId.present ? data.gudangId.value : this.gudangId,
      pembeli: data.pembeli.present ? data.pembeli.value : this.pembeli,
      tujuan: data.tujuan.present ? data.tujuan.value : this.tujuan,
      batchIds: data.batchIds.present ? data.batchIds.value : this.batchIds,
      beratKg: data.beratKg.present ? data.beratKg.value : this.beratKg,
      catatan: data.catatan.present ? data.catatan.value : this.catatan,
    );
  }

  @override
  String toString() {
    return (StringBuffer('BarisPengiriman(')
          ..write('kecamatan: $kecamatan, ')
          ..write('diubahPada: $diubahPada, ')
          ..write('diubahOleh: $diubahOleh, ')
          ..write('seqServer: $seqServer, ')
          ..write('id: $id, ')
          ..write('noSuratJalan: $noSuratJalan, ')
          ..write('gudangId: $gudangId, ')
          ..write('pembeli: $pembeli, ')
          ..write('tujuan: $tujuan, ')
          ..write('batchIds: $batchIds, ')
          ..write('beratKg: $beratKg, ')
          ..write('catatan: $catatan')
          ..write(')'))
        .toString();
  }

  @override
  int get hashCode => Object.hash(
    kecamatan,
    diubahPada,
    diubahOleh,
    seqServer,
    id,
    noSuratJalan,
    gudangId,
    pembeli,
    tujuan,
    batchIds,
    beratKg,
    catatan,
  );
  @override
  bool operator ==(Object other) =>
      identical(this, other) ||
      (other is BarisPengiriman &&
          other.kecamatan == this.kecamatan &&
          other.diubahPada == this.diubahPada &&
          other.diubahOleh == this.diubahOleh &&
          other.seqServer == this.seqServer &&
          other.id == this.id &&
          other.noSuratJalan == this.noSuratJalan &&
          other.gudangId == this.gudangId &&
          other.pembeli == this.pembeli &&
          other.tujuan == this.tujuan &&
          other.batchIds == this.batchIds &&
          other.beratKg == this.beratKg &&
          other.catatan == this.catatan);
}

class TabelPengirimanCompanion extends UpdateCompanion<BarisPengiriman> {
  final Value<String> kecamatan;
  final Value<DateTime> diubahPada;
  final Value<String> diubahOleh;
  final Value<int?> seqServer;
  final Value<String> id;
  final Value<String> noSuratJalan;
  final Value<String> gudangId;
  final Value<String> pembeli;
  final Value<String?> tujuan;
  final Value<String> batchIds;
  final Value<double> beratKg;
  final Value<String?> catatan;
  final Value<int> rowid;
  const TabelPengirimanCompanion({
    this.kecamatan = const Value.absent(),
    this.diubahPada = const Value.absent(),
    this.diubahOleh = const Value.absent(),
    this.seqServer = const Value.absent(),
    this.id = const Value.absent(),
    this.noSuratJalan = const Value.absent(),
    this.gudangId = const Value.absent(),
    this.pembeli = const Value.absent(),
    this.tujuan = const Value.absent(),
    this.batchIds = const Value.absent(),
    this.beratKg = const Value.absent(),
    this.catatan = const Value.absent(),
    this.rowid = const Value.absent(),
  });
  TabelPengirimanCompanion.insert({
    required String kecamatan,
    required DateTime diubahPada,
    required String diubahOleh,
    this.seqServer = const Value.absent(),
    required String id,
    required String noSuratJalan,
    required String gudangId,
    required String pembeli,
    this.tujuan = const Value.absent(),
    required String batchIds,
    required double beratKg,
    this.catatan = const Value.absent(),
    this.rowid = const Value.absent(),
  }) : kecamatan = Value(kecamatan),
       diubahPada = Value(diubahPada),
       diubahOleh = Value(diubahOleh),
       id = Value(id),
       noSuratJalan = Value(noSuratJalan),
       gudangId = Value(gudangId),
       pembeli = Value(pembeli),
       batchIds = Value(batchIds),
       beratKg = Value(beratKg);
  static Insertable<BarisPengiriman> custom({
    Expression<String>? kecamatan,
    Expression<DateTime>? diubahPada,
    Expression<String>? diubahOleh,
    Expression<int>? seqServer,
    Expression<String>? id,
    Expression<String>? noSuratJalan,
    Expression<String>? gudangId,
    Expression<String>? pembeli,
    Expression<String>? tujuan,
    Expression<String>? batchIds,
    Expression<double>? beratKg,
    Expression<String>? catatan,
    Expression<int>? rowid,
  }) {
    return RawValuesInsertable({
      if (kecamatan != null) 'kecamatan': kecamatan,
      if (diubahPada != null) 'diubah_pada': diubahPada,
      if (diubahOleh != null) 'diubah_oleh': diubahOleh,
      if (seqServer != null) 'seq_server': seqServer,
      if (id != null) 'id': id,
      if (noSuratJalan != null) 'no_surat_jalan': noSuratJalan,
      if (gudangId != null) 'gudang_id': gudangId,
      if (pembeli != null) 'pembeli': pembeli,
      if (tujuan != null) 'tujuan': tujuan,
      if (batchIds != null) 'batch_ids': batchIds,
      if (beratKg != null) 'berat_kg': beratKg,
      if (catatan != null) 'catatan': catatan,
      if (rowid != null) 'rowid': rowid,
    });
  }

  TabelPengirimanCompanion copyWith({
    Value<String>? kecamatan,
    Value<DateTime>? diubahPada,
    Value<String>? diubahOleh,
    Value<int?>? seqServer,
    Value<String>? id,
    Value<String>? noSuratJalan,
    Value<String>? gudangId,
    Value<String>? pembeli,
    Value<String?>? tujuan,
    Value<String>? batchIds,
    Value<double>? beratKg,
    Value<String?>? catatan,
    Value<int>? rowid,
  }) {
    return TabelPengirimanCompanion(
      kecamatan: kecamatan ?? this.kecamatan,
      diubahPada: diubahPada ?? this.diubahPada,
      diubahOleh: diubahOleh ?? this.diubahOleh,
      seqServer: seqServer ?? this.seqServer,
      id: id ?? this.id,
      noSuratJalan: noSuratJalan ?? this.noSuratJalan,
      gudangId: gudangId ?? this.gudangId,
      pembeli: pembeli ?? this.pembeli,
      tujuan: tujuan ?? this.tujuan,
      batchIds: batchIds ?? this.batchIds,
      beratKg: beratKg ?? this.beratKg,
      catatan: catatan ?? this.catatan,
      rowid: rowid ?? this.rowid,
    );
  }

  @override
  Map<String, Expression> toColumns(bool nullToAbsent) {
    final map = <String, Expression>{};
    if (kecamatan.present) {
      map['kecamatan'] = Variable<String>(kecamatan.value);
    }
    if (diubahPada.present) {
      map['diubah_pada'] = Variable<DateTime>(diubahPada.value);
    }
    if (diubahOleh.present) {
      map['diubah_oleh'] = Variable<String>(diubahOleh.value);
    }
    if (seqServer.present) {
      map['seq_server'] = Variable<int>(seqServer.value);
    }
    if (id.present) {
      map['id'] = Variable<String>(id.value);
    }
    if (noSuratJalan.present) {
      map['no_surat_jalan'] = Variable<String>(noSuratJalan.value);
    }
    if (gudangId.present) {
      map['gudang_id'] = Variable<String>(gudangId.value);
    }
    if (pembeli.present) {
      map['pembeli'] = Variable<String>(pembeli.value);
    }
    if (tujuan.present) {
      map['tujuan'] = Variable<String>(tujuan.value);
    }
    if (batchIds.present) {
      map['batch_ids'] = Variable<String>(batchIds.value);
    }
    if (beratKg.present) {
      map['berat_kg'] = Variable<double>(beratKg.value);
    }
    if (catatan.present) {
      map['catatan'] = Variable<String>(catatan.value);
    }
    if (rowid.present) {
      map['rowid'] = Variable<int>(rowid.value);
    }
    return map;
  }

  @override
  String toString() {
    return (StringBuffer('TabelPengirimanCompanion(')
          ..write('kecamatan: $kecamatan, ')
          ..write('diubahPada: $diubahPada, ')
          ..write('diubahOleh: $diubahOleh, ')
          ..write('seqServer: $seqServer, ')
          ..write('id: $id, ')
          ..write('noSuratJalan: $noSuratJalan, ')
          ..write('gudangId: $gudangId, ')
          ..write('pembeli: $pembeli, ')
          ..write('tujuan: $tujuan, ')
          ..write('batchIds: $batchIds, ')
          ..write('beratKg: $beratKg, ')
          ..write('catatan: $catatan, ')
          ..write('rowid: $rowid')
          ..write(')'))
        .toString();
  }
}

class $TabelKirimBatchTable extends TabelKirimBatch
    with TableInfo<$TabelKirimBatchTable, BarisKirimBatch> {
  @override
  final GeneratedDatabase attachedDatabase;
  final String? _alias;
  $TabelKirimBatchTable(this.attachedDatabase, [this._alias]);
  static const VerificationMeta _pengirimanIdMeta = const VerificationMeta(
    'pengirimanId',
  );
  @override
  late final GeneratedColumn<String> pengirimanId = GeneratedColumn<String>(
    'pengiriman_id',
    aliasedName,
    false,
    type: DriftSqlType.string,
    requiredDuringInsert: true,
  );
  static const VerificationMeta _batchIdMeta = const VerificationMeta(
    'batchId',
  );
  @override
  late final GeneratedColumn<String> batchId = GeneratedColumn<String>(
    'batch_id',
    aliasedName,
    false,
    type: DriftSqlType.string,
    requiredDuringInsert: true,
  );
  @override
  List<GeneratedColumn> get $columns => [pengirimanId, batchId];
  @override
  String get aliasedName => _alias ?? actualTableName;
  @override
  String get actualTableName => $name;
  static const String $name = 'kirim_batch';
  @override
  VerificationContext validateIntegrity(
    Insertable<BarisKirimBatch> instance, {
    bool isInserting = false,
  }) {
    final context = VerificationContext();
    final data = instance.toColumns(true);
    if (data.containsKey('pengiriman_id')) {
      context.handle(
        _pengirimanIdMeta,
        pengirimanId.isAcceptableOrUnknown(
          data['pengiriman_id']!,
          _pengirimanIdMeta,
        ),
      );
    } else if (isInserting) {
      context.missing(_pengirimanIdMeta);
    }
    if (data.containsKey('batch_id')) {
      context.handle(
        _batchIdMeta,
        batchId.isAcceptableOrUnknown(data['batch_id']!, _batchIdMeta),
      );
    } else if (isInserting) {
      context.missing(_batchIdMeta);
    }
    return context;
  }

  @override
  Set<GeneratedColumn> get $primaryKey => {pengirimanId, batchId};
  @override
  BarisKirimBatch map(Map<String, dynamic> data, {String? tablePrefix}) {
    final effectivePrefix = tablePrefix != null ? '$tablePrefix.' : '';
    return BarisKirimBatch(
      pengirimanId: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}pengiriman_id'],
      )!,
      batchId: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}batch_id'],
      )!,
    );
  }

  @override
  $TabelKirimBatchTable createAlias(String alias) {
    return $TabelKirimBatchTable(attachedDatabase, alias);
  }
}

class BarisKirimBatch extends DataClass implements Insertable<BarisKirimBatch> {
  final String pengirimanId;
  final String batchId;
  const BarisKirimBatch({required this.pengirimanId, required this.batchId});
  @override
  Map<String, Expression> toColumns(bool nullToAbsent) {
    final map = <String, Expression>{};
    map['pengiriman_id'] = Variable<String>(pengirimanId);
    map['batch_id'] = Variable<String>(batchId);
    return map;
  }

  TabelKirimBatchCompanion toCompanion(bool nullToAbsent) {
    return TabelKirimBatchCompanion(
      pengirimanId: Value(pengirimanId),
      batchId: Value(batchId),
    );
  }

  factory BarisKirimBatch.fromJson(
    Map<String, dynamic> json, {
    ValueSerializer? serializer,
  }) {
    serializer ??= driftRuntimeOptions.defaultSerializer;
    return BarisKirimBatch(
      pengirimanId: serializer.fromJson<String>(json['pengirimanId']),
      batchId: serializer.fromJson<String>(json['batchId']),
    );
  }
  @override
  Map<String, dynamic> toJson({ValueSerializer? serializer}) {
    serializer ??= driftRuntimeOptions.defaultSerializer;
    return <String, dynamic>{
      'pengirimanId': serializer.toJson<String>(pengirimanId),
      'batchId': serializer.toJson<String>(batchId),
    };
  }

  BarisKirimBatch copyWith({String? pengirimanId, String? batchId}) =>
      BarisKirimBatch(
        pengirimanId: pengirimanId ?? this.pengirimanId,
        batchId: batchId ?? this.batchId,
      );
  BarisKirimBatch copyWithCompanion(TabelKirimBatchCompanion data) {
    return BarisKirimBatch(
      pengirimanId: data.pengirimanId.present
          ? data.pengirimanId.value
          : this.pengirimanId,
      batchId: data.batchId.present ? data.batchId.value : this.batchId,
    );
  }

  @override
  String toString() {
    return (StringBuffer('BarisKirimBatch(')
          ..write('pengirimanId: $pengirimanId, ')
          ..write('batchId: $batchId')
          ..write(')'))
        .toString();
  }

  @override
  int get hashCode => Object.hash(pengirimanId, batchId);
  @override
  bool operator ==(Object other) =>
      identical(this, other) ||
      (other is BarisKirimBatch &&
          other.pengirimanId == this.pengirimanId &&
          other.batchId == this.batchId);
}

class TabelKirimBatchCompanion extends UpdateCompanion<BarisKirimBatch> {
  final Value<String> pengirimanId;
  final Value<String> batchId;
  final Value<int> rowid;
  const TabelKirimBatchCompanion({
    this.pengirimanId = const Value.absent(),
    this.batchId = const Value.absent(),
    this.rowid = const Value.absent(),
  });
  TabelKirimBatchCompanion.insert({
    required String pengirimanId,
    required String batchId,
    this.rowid = const Value.absent(),
  }) : pengirimanId = Value(pengirimanId),
       batchId = Value(batchId);
  static Insertable<BarisKirimBatch> custom({
    Expression<String>? pengirimanId,
    Expression<String>? batchId,
    Expression<int>? rowid,
  }) {
    return RawValuesInsertable({
      if (pengirimanId != null) 'pengiriman_id': pengirimanId,
      if (batchId != null) 'batch_id': batchId,
      if (rowid != null) 'rowid': rowid,
    });
  }

  TabelKirimBatchCompanion copyWith({
    Value<String>? pengirimanId,
    Value<String>? batchId,
    Value<int>? rowid,
  }) {
    return TabelKirimBatchCompanion(
      pengirimanId: pengirimanId ?? this.pengirimanId,
      batchId: batchId ?? this.batchId,
      rowid: rowid ?? this.rowid,
    );
  }

  @override
  Map<String, Expression> toColumns(bool nullToAbsent) {
    final map = <String, Expression>{};
    if (pengirimanId.present) {
      map['pengiriman_id'] = Variable<String>(pengirimanId.value);
    }
    if (batchId.present) {
      map['batch_id'] = Variable<String>(batchId.value);
    }
    if (rowid.present) {
      map['rowid'] = Variable<int>(rowid.value);
    }
    return map;
  }

  @override
  String toString() {
    return (StringBuffer('TabelKirimBatchCompanion(')
          ..write('pengirimanId: $pengirimanId, ')
          ..write('batchId: $batchId, ')
          ..write('rowid: $rowid')
          ..write(')'))
        .toString();
  }
}

class $TabelHasilPembeliTable extends TabelHasilPembeli
    with TableInfo<$TabelHasilPembeliTable, BarisHasilPembeli> {
  @override
  final GeneratedDatabase attachedDatabase;
  final String? _alias;
  $TabelHasilPembeliTable(this.attachedDatabase, [this._alias]);
  static const VerificationMeta _kecamatanMeta = const VerificationMeta(
    'kecamatan',
  );
  @override
  late final GeneratedColumn<String> kecamatan = GeneratedColumn<String>(
    'kecamatan',
    aliasedName,
    false,
    type: DriftSqlType.string,
    requiredDuringInsert: true,
  );
  static const VerificationMeta _diubahPadaMeta = const VerificationMeta(
    'diubahPada',
  );
  @override
  late final GeneratedColumn<DateTime> diubahPada = GeneratedColumn<DateTime>(
    'diubah_pada',
    aliasedName,
    false,
    type: DriftSqlType.dateTime,
    requiredDuringInsert: true,
  );
  static const VerificationMeta _diubahOlehMeta = const VerificationMeta(
    'diubahOleh',
  );
  @override
  late final GeneratedColumn<String> diubahOleh = GeneratedColumn<String>(
    'diubah_oleh',
    aliasedName,
    false,
    type: DriftSqlType.string,
    requiredDuringInsert: true,
  );
  static const VerificationMeta _seqServerMeta = const VerificationMeta(
    'seqServer',
  );
  @override
  late final GeneratedColumn<int> seqServer = GeneratedColumn<int>(
    'seq_server',
    aliasedName,
    true,
    type: DriftSqlType.int,
    requiredDuringInsert: false,
  );
  static const VerificationMeta _idMeta = const VerificationMeta('id');
  @override
  late final GeneratedColumn<String> id = GeneratedColumn<String>(
    'id',
    aliasedName,
    false,
    type: DriftSqlType.string,
    requiredDuringInsert: true,
  );
  static const VerificationMeta _tanggalTerimaMeta = const VerificationMeta(
    'tanggalTerima',
  );
  @override
  late final GeneratedColumn<DateTime> tanggalTerima =
      GeneratedColumn<DateTime>(
        'tanggal_terima',
        aliasedName,
        false,
        type: DriftSqlType.dateTime,
        requiredDuringInsert: true,
      );
  static const VerificationMeta _itemMeta = const VerificationMeta('item');
  @override
  late final GeneratedColumn<String> item = GeneratedColumn<String>(
    'item',
    aliasedName,
    false,
    type: DriftSqlType.string,
    requiredDuringInsert: true,
  );
  static const VerificationMeta _catatanMeta = const VerificationMeta(
    'catatan',
  );
  @override
  late final GeneratedColumn<String> catatan = GeneratedColumn<String>(
    'catatan',
    aliasedName,
    true,
    type: DriftSqlType.string,
    requiredDuringInsert: false,
  );
  @override
  List<GeneratedColumn> get $columns => [
    kecamatan,
    diubahPada,
    diubahOleh,
    seqServer,
    id,
    tanggalTerima,
    item,
    catatan,
  ];
  @override
  String get aliasedName => _alias ?? actualTableName;
  @override
  String get actualTableName => $name;
  static const String $name = 'hasil_pembeli';
  @override
  VerificationContext validateIntegrity(
    Insertable<BarisHasilPembeli> instance, {
    bool isInserting = false,
  }) {
    final context = VerificationContext();
    final data = instance.toColumns(true);
    if (data.containsKey('kecamatan')) {
      context.handle(
        _kecamatanMeta,
        kecamatan.isAcceptableOrUnknown(data['kecamatan']!, _kecamatanMeta),
      );
    } else if (isInserting) {
      context.missing(_kecamatanMeta);
    }
    if (data.containsKey('diubah_pada')) {
      context.handle(
        _diubahPadaMeta,
        diubahPada.isAcceptableOrUnknown(data['diubah_pada']!, _diubahPadaMeta),
      );
    } else if (isInserting) {
      context.missing(_diubahPadaMeta);
    }
    if (data.containsKey('diubah_oleh')) {
      context.handle(
        _diubahOlehMeta,
        diubahOleh.isAcceptableOrUnknown(data['diubah_oleh']!, _diubahOlehMeta),
      );
    } else if (isInserting) {
      context.missing(_diubahOlehMeta);
    }
    if (data.containsKey('seq_server')) {
      context.handle(
        _seqServerMeta,
        seqServer.isAcceptableOrUnknown(data['seq_server']!, _seqServerMeta),
      );
    }
    if (data.containsKey('id')) {
      context.handle(_idMeta, id.isAcceptableOrUnknown(data['id']!, _idMeta));
    } else if (isInserting) {
      context.missing(_idMeta);
    }
    if (data.containsKey('tanggal_terima')) {
      context.handle(
        _tanggalTerimaMeta,
        tanggalTerima.isAcceptableOrUnknown(
          data['tanggal_terima']!,
          _tanggalTerimaMeta,
        ),
      );
    } else if (isInserting) {
      context.missing(_tanggalTerimaMeta);
    }
    if (data.containsKey('item')) {
      context.handle(
        _itemMeta,
        item.isAcceptableOrUnknown(data['item']!, _itemMeta),
      );
    } else if (isInserting) {
      context.missing(_itemMeta);
    }
    if (data.containsKey('catatan')) {
      context.handle(
        _catatanMeta,
        catatan.isAcceptableOrUnknown(data['catatan']!, _catatanMeta),
      );
    }
    return context;
  }

  @override
  Set<GeneratedColumn> get $primaryKey => {id};
  @override
  BarisHasilPembeli map(Map<String, dynamic> data, {String? tablePrefix}) {
    final effectivePrefix = tablePrefix != null ? '$tablePrefix.' : '';
    return BarisHasilPembeli(
      kecamatan: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}kecamatan'],
      )!,
      diubahPada: attachedDatabase.typeMapping.read(
        DriftSqlType.dateTime,
        data['${effectivePrefix}diubah_pada'],
      )!,
      diubahOleh: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}diubah_oleh'],
      )!,
      seqServer: attachedDatabase.typeMapping.read(
        DriftSqlType.int,
        data['${effectivePrefix}seq_server'],
      ),
      id: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}id'],
      )!,
      tanggalTerima: attachedDatabase.typeMapping.read(
        DriftSqlType.dateTime,
        data['${effectivePrefix}tanggal_terima'],
      )!,
      item: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}item'],
      )!,
      catatan: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}catatan'],
      ),
    );
  }

  @override
  $TabelHasilPembeliTable createAlias(String alias) {
    return $TabelHasilPembeliTable(attachedDatabase, alias);
  }
}

class BarisHasilPembeli extends DataClass
    implements Insertable<BarisHasilPembeli> {
  final String kecamatan;
  final DateTime diubahPada;
  final String diubahOleh;

  /// Nomor urut server terakhir yang diketahui (null = belum pernah sampai
  /// server). Dipakai sebagai `seqDasar` saat mengubah data master.
  final int? seqServer;
  final String id;
  final DateTime tanggalTerima;

  /// JSON daftar hasil per batch (berat diterima/ditolak/turun kelas, alasan).
  final String item;
  final String? catatan;
  const BarisHasilPembeli({
    required this.kecamatan,
    required this.diubahPada,
    required this.diubahOleh,
    this.seqServer,
    required this.id,
    required this.tanggalTerima,
    required this.item,
    this.catatan,
  });
  @override
  Map<String, Expression> toColumns(bool nullToAbsent) {
    final map = <String, Expression>{};
    map['kecamatan'] = Variable<String>(kecamatan);
    map['diubah_pada'] = Variable<DateTime>(diubahPada);
    map['diubah_oleh'] = Variable<String>(diubahOleh);
    if (!nullToAbsent || seqServer != null) {
      map['seq_server'] = Variable<int>(seqServer);
    }
    map['id'] = Variable<String>(id);
    map['tanggal_terima'] = Variable<DateTime>(tanggalTerima);
    map['item'] = Variable<String>(item);
    if (!nullToAbsent || catatan != null) {
      map['catatan'] = Variable<String>(catatan);
    }
    return map;
  }

  TabelHasilPembeliCompanion toCompanion(bool nullToAbsent) {
    return TabelHasilPembeliCompanion(
      kecamatan: Value(kecamatan),
      diubahPada: Value(diubahPada),
      diubahOleh: Value(diubahOleh),
      seqServer: seqServer == null && nullToAbsent
          ? const Value.absent()
          : Value(seqServer),
      id: Value(id),
      tanggalTerima: Value(tanggalTerima),
      item: Value(item),
      catatan: catatan == null && nullToAbsent
          ? const Value.absent()
          : Value(catatan),
    );
  }

  factory BarisHasilPembeli.fromJson(
    Map<String, dynamic> json, {
    ValueSerializer? serializer,
  }) {
    serializer ??= driftRuntimeOptions.defaultSerializer;
    return BarisHasilPembeli(
      kecamatan: serializer.fromJson<String>(json['kecamatan']),
      diubahPada: serializer.fromJson<DateTime>(json['diubahPada']),
      diubahOleh: serializer.fromJson<String>(json['diubahOleh']),
      seqServer: serializer.fromJson<int?>(json['seqServer']),
      id: serializer.fromJson<String>(json['id']),
      tanggalTerima: serializer.fromJson<DateTime>(json['tanggalTerima']),
      item: serializer.fromJson<String>(json['item']),
      catatan: serializer.fromJson<String?>(json['catatan']),
    );
  }
  @override
  Map<String, dynamic> toJson({ValueSerializer? serializer}) {
    serializer ??= driftRuntimeOptions.defaultSerializer;
    return <String, dynamic>{
      'kecamatan': serializer.toJson<String>(kecamatan),
      'diubahPada': serializer.toJson<DateTime>(diubahPada),
      'diubahOleh': serializer.toJson<String>(diubahOleh),
      'seqServer': serializer.toJson<int?>(seqServer),
      'id': serializer.toJson<String>(id),
      'tanggalTerima': serializer.toJson<DateTime>(tanggalTerima),
      'item': serializer.toJson<String>(item),
      'catatan': serializer.toJson<String?>(catatan),
    };
  }

  BarisHasilPembeli copyWith({
    String? kecamatan,
    DateTime? diubahPada,
    String? diubahOleh,
    Value<int?> seqServer = const Value.absent(),
    String? id,
    DateTime? tanggalTerima,
    String? item,
    Value<String?> catatan = const Value.absent(),
  }) => BarisHasilPembeli(
    kecamatan: kecamatan ?? this.kecamatan,
    diubahPada: diubahPada ?? this.diubahPada,
    diubahOleh: diubahOleh ?? this.diubahOleh,
    seqServer: seqServer.present ? seqServer.value : this.seqServer,
    id: id ?? this.id,
    tanggalTerima: tanggalTerima ?? this.tanggalTerima,
    item: item ?? this.item,
    catatan: catatan.present ? catatan.value : this.catatan,
  );
  BarisHasilPembeli copyWithCompanion(TabelHasilPembeliCompanion data) {
    return BarisHasilPembeli(
      kecamatan: data.kecamatan.present ? data.kecamatan.value : this.kecamatan,
      diubahPada: data.diubahPada.present
          ? data.diubahPada.value
          : this.diubahPada,
      diubahOleh: data.diubahOleh.present
          ? data.diubahOleh.value
          : this.diubahOleh,
      seqServer: data.seqServer.present ? data.seqServer.value : this.seqServer,
      id: data.id.present ? data.id.value : this.id,
      tanggalTerima: data.tanggalTerima.present
          ? data.tanggalTerima.value
          : this.tanggalTerima,
      item: data.item.present ? data.item.value : this.item,
      catatan: data.catatan.present ? data.catatan.value : this.catatan,
    );
  }

  @override
  String toString() {
    return (StringBuffer('BarisHasilPembeli(')
          ..write('kecamatan: $kecamatan, ')
          ..write('diubahPada: $diubahPada, ')
          ..write('diubahOleh: $diubahOleh, ')
          ..write('seqServer: $seqServer, ')
          ..write('id: $id, ')
          ..write('tanggalTerima: $tanggalTerima, ')
          ..write('item: $item, ')
          ..write('catatan: $catatan')
          ..write(')'))
        .toString();
  }

  @override
  int get hashCode => Object.hash(
    kecamatan,
    diubahPada,
    diubahOleh,
    seqServer,
    id,
    tanggalTerima,
    item,
    catatan,
  );
  @override
  bool operator ==(Object other) =>
      identical(this, other) ||
      (other is BarisHasilPembeli &&
          other.kecamatan == this.kecamatan &&
          other.diubahPada == this.diubahPada &&
          other.diubahOleh == this.diubahOleh &&
          other.seqServer == this.seqServer &&
          other.id == this.id &&
          other.tanggalTerima == this.tanggalTerima &&
          other.item == this.item &&
          other.catatan == this.catatan);
}

class TabelHasilPembeliCompanion extends UpdateCompanion<BarisHasilPembeli> {
  final Value<String> kecamatan;
  final Value<DateTime> diubahPada;
  final Value<String> diubahOleh;
  final Value<int?> seqServer;
  final Value<String> id;
  final Value<DateTime> tanggalTerima;
  final Value<String> item;
  final Value<String?> catatan;
  final Value<int> rowid;
  const TabelHasilPembeliCompanion({
    this.kecamatan = const Value.absent(),
    this.diubahPada = const Value.absent(),
    this.diubahOleh = const Value.absent(),
    this.seqServer = const Value.absent(),
    this.id = const Value.absent(),
    this.tanggalTerima = const Value.absent(),
    this.item = const Value.absent(),
    this.catatan = const Value.absent(),
    this.rowid = const Value.absent(),
  });
  TabelHasilPembeliCompanion.insert({
    required String kecamatan,
    required DateTime diubahPada,
    required String diubahOleh,
    this.seqServer = const Value.absent(),
    required String id,
    required DateTime tanggalTerima,
    required String item,
    this.catatan = const Value.absent(),
    this.rowid = const Value.absent(),
  }) : kecamatan = Value(kecamatan),
       diubahPada = Value(diubahPada),
       diubahOleh = Value(diubahOleh),
       id = Value(id),
       tanggalTerima = Value(tanggalTerima),
       item = Value(item);
  static Insertable<BarisHasilPembeli> custom({
    Expression<String>? kecamatan,
    Expression<DateTime>? diubahPada,
    Expression<String>? diubahOleh,
    Expression<int>? seqServer,
    Expression<String>? id,
    Expression<DateTime>? tanggalTerima,
    Expression<String>? item,
    Expression<String>? catatan,
    Expression<int>? rowid,
  }) {
    return RawValuesInsertable({
      if (kecamatan != null) 'kecamatan': kecamatan,
      if (diubahPada != null) 'diubah_pada': diubahPada,
      if (diubahOleh != null) 'diubah_oleh': diubahOleh,
      if (seqServer != null) 'seq_server': seqServer,
      if (id != null) 'id': id,
      if (tanggalTerima != null) 'tanggal_terima': tanggalTerima,
      if (item != null) 'item': item,
      if (catatan != null) 'catatan': catatan,
      if (rowid != null) 'rowid': rowid,
    });
  }

  TabelHasilPembeliCompanion copyWith({
    Value<String>? kecamatan,
    Value<DateTime>? diubahPada,
    Value<String>? diubahOleh,
    Value<int?>? seqServer,
    Value<String>? id,
    Value<DateTime>? tanggalTerima,
    Value<String>? item,
    Value<String?>? catatan,
    Value<int>? rowid,
  }) {
    return TabelHasilPembeliCompanion(
      kecamatan: kecamatan ?? this.kecamatan,
      diubahPada: diubahPada ?? this.diubahPada,
      diubahOleh: diubahOleh ?? this.diubahOleh,
      seqServer: seqServer ?? this.seqServer,
      id: id ?? this.id,
      tanggalTerima: tanggalTerima ?? this.tanggalTerima,
      item: item ?? this.item,
      catatan: catatan ?? this.catatan,
      rowid: rowid ?? this.rowid,
    );
  }

  @override
  Map<String, Expression> toColumns(bool nullToAbsent) {
    final map = <String, Expression>{};
    if (kecamatan.present) {
      map['kecamatan'] = Variable<String>(kecamatan.value);
    }
    if (diubahPada.present) {
      map['diubah_pada'] = Variable<DateTime>(diubahPada.value);
    }
    if (diubahOleh.present) {
      map['diubah_oleh'] = Variable<String>(diubahOleh.value);
    }
    if (seqServer.present) {
      map['seq_server'] = Variable<int>(seqServer.value);
    }
    if (id.present) {
      map['id'] = Variable<String>(id.value);
    }
    if (tanggalTerima.present) {
      map['tanggal_terima'] = Variable<DateTime>(tanggalTerima.value);
    }
    if (item.present) {
      map['item'] = Variable<String>(item.value);
    }
    if (catatan.present) {
      map['catatan'] = Variable<String>(catatan.value);
    }
    if (rowid.present) {
      map['rowid'] = Variable<int>(rowid.value);
    }
    return map;
  }

  @override
  String toString() {
    return (StringBuffer('TabelHasilPembeliCompanion(')
          ..write('kecamatan: $kecamatan, ')
          ..write('diubahPada: $diubahPada, ')
          ..write('diubahOleh: $diubahOleh, ')
          ..write('seqServer: $seqServer, ')
          ..write('id: $id, ')
          ..write('tanggalTerima: $tanggalTerima, ')
          ..write('item: $item, ')
          ..write('catatan: $catatan, ')
          ..write('rowid: $rowid')
          ..write(')'))
        .toString();
  }
}

class $TabelUjiTelusurTable extends TabelUjiTelusur
    with TableInfo<$TabelUjiTelusurTable, BarisUjiTelusur> {
  @override
  final GeneratedDatabase attachedDatabase;
  final String? _alias;
  $TabelUjiTelusurTable(this.attachedDatabase, [this._alias]);
  static const VerificationMeta _kecamatanMeta = const VerificationMeta(
    'kecamatan',
  );
  @override
  late final GeneratedColumn<String> kecamatan = GeneratedColumn<String>(
    'kecamatan',
    aliasedName,
    false,
    type: DriftSqlType.string,
    requiredDuringInsert: true,
  );
  static const VerificationMeta _diubahPadaMeta = const VerificationMeta(
    'diubahPada',
  );
  @override
  late final GeneratedColumn<DateTime> diubahPada = GeneratedColumn<DateTime>(
    'diubah_pada',
    aliasedName,
    false,
    type: DriftSqlType.dateTime,
    requiredDuringInsert: true,
  );
  static const VerificationMeta _diubahOlehMeta = const VerificationMeta(
    'diubahOleh',
  );
  @override
  late final GeneratedColumn<String> diubahOleh = GeneratedColumn<String>(
    'diubah_oleh',
    aliasedName,
    false,
    type: DriftSqlType.string,
    requiredDuringInsert: true,
  );
  static const VerificationMeta _seqServerMeta = const VerificationMeta(
    'seqServer',
  );
  @override
  late final GeneratedColumn<int> seqServer = GeneratedColumn<int>(
    'seq_server',
    aliasedName,
    true,
    type: DriftSqlType.int,
    requiredDuringInsert: false,
  );
  static const VerificationMeta _idMeta = const VerificationMeta('id');
  @override
  late final GeneratedColumn<String> id = GeneratedColumn<String>(
    'id',
    aliasedName,
    false,
    type: DriftSqlType.string,
    requiredDuringInsert: true,
  );
  static const VerificationMeta _batchIdMeta = const VerificationMeta(
    'batchId',
  );
  @override
  late final GeneratedColumn<String> batchId = GeneratedColumn<String>(
    'batch_id',
    aliasedName,
    false,
    type: DriftSqlType.string,
    requiredDuringInsert: true,
  );
  static const VerificationMeta _terlacakMeta = const VerificationMeta(
    'terlacak',
  );
  @override
  late final GeneratedColumn<bool> terlacak = GeneratedColumn<bool>(
    'terlacak',
    aliasedName,
    false,
    type: DriftSqlType.bool,
    requiredDuringInsert: true,
    defaultConstraints: GeneratedColumn.constraintIsAlways(
      'CHECK ("terlacak" IN (0, 1))',
    ),
  );
  static const VerificationMeta _catatanMeta = const VerificationMeta(
    'catatan',
  );
  @override
  late final GeneratedColumn<String> catatan = GeneratedColumn<String>(
    'catatan',
    aliasedName,
    true,
    type: DriftSqlType.string,
    requiredDuringInsert: false,
  );
  @override
  List<GeneratedColumn> get $columns => [
    kecamatan,
    diubahPada,
    diubahOleh,
    seqServer,
    id,
    batchId,
    terlacak,
    catatan,
  ];
  @override
  String get aliasedName => _alias ?? actualTableName;
  @override
  String get actualTableName => $name;
  static const String $name = 'uji_telusur';
  @override
  VerificationContext validateIntegrity(
    Insertable<BarisUjiTelusur> instance, {
    bool isInserting = false,
  }) {
    final context = VerificationContext();
    final data = instance.toColumns(true);
    if (data.containsKey('kecamatan')) {
      context.handle(
        _kecamatanMeta,
        kecamatan.isAcceptableOrUnknown(data['kecamatan']!, _kecamatanMeta),
      );
    } else if (isInserting) {
      context.missing(_kecamatanMeta);
    }
    if (data.containsKey('diubah_pada')) {
      context.handle(
        _diubahPadaMeta,
        diubahPada.isAcceptableOrUnknown(data['diubah_pada']!, _diubahPadaMeta),
      );
    } else if (isInserting) {
      context.missing(_diubahPadaMeta);
    }
    if (data.containsKey('diubah_oleh')) {
      context.handle(
        _diubahOlehMeta,
        diubahOleh.isAcceptableOrUnknown(data['diubah_oleh']!, _diubahOlehMeta),
      );
    } else if (isInserting) {
      context.missing(_diubahOlehMeta);
    }
    if (data.containsKey('seq_server')) {
      context.handle(
        _seqServerMeta,
        seqServer.isAcceptableOrUnknown(data['seq_server']!, _seqServerMeta),
      );
    }
    if (data.containsKey('id')) {
      context.handle(_idMeta, id.isAcceptableOrUnknown(data['id']!, _idMeta));
    } else if (isInserting) {
      context.missing(_idMeta);
    }
    if (data.containsKey('batch_id')) {
      context.handle(
        _batchIdMeta,
        batchId.isAcceptableOrUnknown(data['batch_id']!, _batchIdMeta),
      );
    } else if (isInserting) {
      context.missing(_batchIdMeta);
    }
    if (data.containsKey('terlacak')) {
      context.handle(
        _terlacakMeta,
        terlacak.isAcceptableOrUnknown(data['terlacak']!, _terlacakMeta),
      );
    } else if (isInserting) {
      context.missing(_terlacakMeta);
    }
    if (data.containsKey('catatan')) {
      context.handle(
        _catatanMeta,
        catatan.isAcceptableOrUnknown(data['catatan']!, _catatanMeta),
      );
    }
    return context;
  }

  @override
  Set<GeneratedColumn> get $primaryKey => {id};
  @override
  BarisUjiTelusur map(Map<String, dynamic> data, {String? tablePrefix}) {
    final effectivePrefix = tablePrefix != null ? '$tablePrefix.' : '';
    return BarisUjiTelusur(
      kecamatan: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}kecamatan'],
      )!,
      diubahPada: attachedDatabase.typeMapping.read(
        DriftSqlType.dateTime,
        data['${effectivePrefix}diubah_pada'],
      )!,
      diubahOleh: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}diubah_oleh'],
      )!,
      seqServer: attachedDatabase.typeMapping.read(
        DriftSqlType.int,
        data['${effectivePrefix}seq_server'],
      ),
      id: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}id'],
      )!,
      batchId: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}batch_id'],
      )!,
      terlacak: attachedDatabase.typeMapping.read(
        DriftSqlType.bool,
        data['${effectivePrefix}terlacak'],
      )!,
      catatan: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}catatan'],
      ),
    );
  }

  @override
  $TabelUjiTelusurTable createAlias(String alias) {
    return $TabelUjiTelusurTable(attachedDatabase, alias);
  }
}

class BarisUjiTelusur extends DataClass implements Insertable<BarisUjiTelusur> {
  final String kecamatan;
  final DateTime diubahPada;
  final String diubahOleh;

  /// Nomor urut server terakhir yang diketahui (null = belum pernah sampai
  /// server). Dipakai sebagai `seqDasar` saat mengubah data master.
  final int? seqServer;
  final String id;
  final String batchId;
  final bool terlacak;
  final String? catatan;
  const BarisUjiTelusur({
    required this.kecamatan,
    required this.diubahPada,
    required this.diubahOleh,
    this.seqServer,
    required this.id,
    required this.batchId,
    required this.terlacak,
    this.catatan,
  });
  @override
  Map<String, Expression> toColumns(bool nullToAbsent) {
    final map = <String, Expression>{};
    map['kecamatan'] = Variable<String>(kecamatan);
    map['diubah_pada'] = Variable<DateTime>(diubahPada);
    map['diubah_oleh'] = Variable<String>(diubahOleh);
    if (!nullToAbsent || seqServer != null) {
      map['seq_server'] = Variable<int>(seqServer);
    }
    map['id'] = Variable<String>(id);
    map['batch_id'] = Variable<String>(batchId);
    map['terlacak'] = Variable<bool>(terlacak);
    if (!nullToAbsent || catatan != null) {
      map['catatan'] = Variable<String>(catatan);
    }
    return map;
  }

  TabelUjiTelusurCompanion toCompanion(bool nullToAbsent) {
    return TabelUjiTelusurCompanion(
      kecamatan: Value(kecamatan),
      diubahPada: Value(diubahPada),
      diubahOleh: Value(diubahOleh),
      seqServer: seqServer == null && nullToAbsent
          ? const Value.absent()
          : Value(seqServer),
      id: Value(id),
      batchId: Value(batchId),
      terlacak: Value(terlacak),
      catatan: catatan == null && nullToAbsent
          ? const Value.absent()
          : Value(catatan),
    );
  }

  factory BarisUjiTelusur.fromJson(
    Map<String, dynamic> json, {
    ValueSerializer? serializer,
  }) {
    serializer ??= driftRuntimeOptions.defaultSerializer;
    return BarisUjiTelusur(
      kecamatan: serializer.fromJson<String>(json['kecamatan']),
      diubahPada: serializer.fromJson<DateTime>(json['diubahPada']),
      diubahOleh: serializer.fromJson<String>(json['diubahOleh']),
      seqServer: serializer.fromJson<int?>(json['seqServer']),
      id: serializer.fromJson<String>(json['id']),
      batchId: serializer.fromJson<String>(json['batchId']),
      terlacak: serializer.fromJson<bool>(json['terlacak']),
      catatan: serializer.fromJson<String?>(json['catatan']),
    );
  }
  @override
  Map<String, dynamic> toJson({ValueSerializer? serializer}) {
    serializer ??= driftRuntimeOptions.defaultSerializer;
    return <String, dynamic>{
      'kecamatan': serializer.toJson<String>(kecamatan),
      'diubahPada': serializer.toJson<DateTime>(diubahPada),
      'diubahOleh': serializer.toJson<String>(diubahOleh),
      'seqServer': serializer.toJson<int?>(seqServer),
      'id': serializer.toJson<String>(id),
      'batchId': serializer.toJson<String>(batchId),
      'terlacak': serializer.toJson<bool>(terlacak),
      'catatan': serializer.toJson<String?>(catatan),
    };
  }

  BarisUjiTelusur copyWith({
    String? kecamatan,
    DateTime? diubahPada,
    String? diubahOleh,
    Value<int?> seqServer = const Value.absent(),
    String? id,
    String? batchId,
    bool? terlacak,
    Value<String?> catatan = const Value.absent(),
  }) => BarisUjiTelusur(
    kecamatan: kecamatan ?? this.kecamatan,
    diubahPada: diubahPada ?? this.diubahPada,
    diubahOleh: diubahOleh ?? this.diubahOleh,
    seqServer: seqServer.present ? seqServer.value : this.seqServer,
    id: id ?? this.id,
    batchId: batchId ?? this.batchId,
    terlacak: terlacak ?? this.terlacak,
    catatan: catatan.present ? catatan.value : this.catatan,
  );
  BarisUjiTelusur copyWithCompanion(TabelUjiTelusurCompanion data) {
    return BarisUjiTelusur(
      kecamatan: data.kecamatan.present ? data.kecamatan.value : this.kecamatan,
      diubahPada: data.diubahPada.present
          ? data.diubahPada.value
          : this.diubahPada,
      diubahOleh: data.diubahOleh.present
          ? data.diubahOleh.value
          : this.diubahOleh,
      seqServer: data.seqServer.present ? data.seqServer.value : this.seqServer,
      id: data.id.present ? data.id.value : this.id,
      batchId: data.batchId.present ? data.batchId.value : this.batchId,
      terlacak: data.terlacak.present ? data.terlacak.value : this.terlacak,
      catatan: data.catatan.present ? data.catatan.value : this.catatan,
    );
  }

  @override
  String toString() {
    return (StringBuffer('BarisUjiTelusur(')
          ..write('kecamatan: $kecamatan, ')
          ..write('diubahPada: $diubahPada, ')
          ..write('diubahOleh: $diubahOleh, ')
          ..write('seqServer: $seqServer, ')
          ..write('id: $id, ')
          ..write('batchId: $batchId, ')
          ..write('terlacak: $terlacak, ')
          ..write('catatan: $catatan')
          ..write(')'))
        .toString();
  }

  @override
  int get hashCode => Object.hash(
    kecamatan,
    diubahPada,
    diubahOleh,
    seqServer,
    id,
    batchId,
    terlacak,
    catatan,
  );
  @override
  bool operator ==(Object other) =>
      identical(this, other) ||
      (other is BarisUjiTelusur &&
          other.kecamatan == this.kecamatan &&
          other.diubahPada == this.diubahPada &&
          other.diubahOleh == this.diubahOleh &&
          other.seqServer == this.seqServer &&
          other.id == this.id &&
          other.batchId == this.batchId &&
          other.terlacak == this.terlacak &&
          other.catatan == this.catatan);
}

class TabelUjiTelusurCompanion extends UpdateCompanion<BarisUjiTelusur> {
  final Value<String> kecamatan;
  final Value<DateTime> diubahPada;
  final Value<String> diubahOleh;
  final Value<int?> seqServer;
  final Value<String> id;
  final Value<String> batchId;
  final Value<bool> terlacak;
  final Value<String?> catatan;
  final Value<int> rowid;
  const TabelUjiTelusurCompanion({
    this.kecamatan = const Value.absent(),
    this.diubahPada = const Value.absent(),
    this.diubahOleh = const Value.absent(),
    this.seqServer = const Value.absent(),
    this.id = const Value.absent(),
    this.batchId = const Value.absent(),
    this.terlacak = const Value.absent(),
    this.catatan = const Value.absent(),
    this.rowid = const Value.absent(),
  });
  TabelUjiTelusurCompanion.insert({
    required String kecamatan,
    required DateTime diubahPada,
    required String diubahOleh,
    this.seqServer = const Value.absent(),
    required String id,
    required String batchId,
    required bool terlacak,
    this.catatan = const Value.absent(),
    this.rowid = const Value.absent(),
  }) : kecamatan = Value(kecamatan),
       diubahPada = Value(diubahPada),
       diubahOleh = Value(diubahOleh),
       id = Value(id),
       batchId = Value(batchId),
       terlacak = Value(terlacak);
  static Insertable<BarisUjiTelusur> custom({
    Expression<String>? kecamatan,
    Expression<DateTime>? diubahPada,
    Expression<String>? diubahOleh,
    Expression<int>? seqServer,
    Expression<String>? id,
    Expression<String>? batchId,
    Expression<bool>? terlacak,
    Expression<String>? catatan,
    Expression<int>? rowid,
  }) {
    return RawValuesInsertable({
      if (kecamatan != null) 'kecamatan': kecamatan,
      if (diubahPada != null) 'diubah_pada': diubahPada,
      if (diubahOleh != null) 'diubah_oleh': diubahOleh,
      if (seqServer != null) 'seq_server': seqServer,
      if (id != null) 'id': id,
      if (batchId != null) 'batch_id': batchId,
      if (terlacak != null) 'terlacak': terlacak,
      if (catatan != null) 'catatan': catatan,
      if (rowid != null) 'rowid': rowid,
    });
  }

  TabelUjiTelusurCompanion copyWith({
    Value<String>? kecamatan,
    Value<DateTime>? diubahPada,
    Value<String>? diubahOleh,
    Value<int?>? seqServer,
    Value<String>? id,
    Value<String>? batchId,
    Value<bool>? terlacak,
    Value<String?>? catatan,
    Value<int>? rowid,
  }) {
    return TabelUjiTelusurCompanion(
      kecamatan: kecamatan ?? this.kecamatan,
      diubahPada: diubahPada ?? this.diubahPada,
      diubahOleh: diubahOleh ?? this.diubahOleh,
      seqServer: seqServer ?? this.seqServer,
      id: id ?? this.id,
      batchId: batchId ?? this.batchId,
      terlacak: terlacak ?? this.terlacak,
      catatan: catatan ?? this.catatan,
      rowid: rowid ?? this.rowid,
    );
  }

  @override
  Map<String, Expression> toColumns(bool nullToAbsent) {
    final map = <String, Expression>{};
    if (kecamatan.present) {
      map['kecamatan'] = Variable<String>(kecamatan.value);
    }
    if (diubahPada.present) {
      map['diubah_pada'] = Variable<DateTime>(diubahPada.value);
    }
    if (diubahOleh.present) {
      map['diubah_oleh'] = Variable<String>(diubahOleh.value);
    }
    if (seqServer.present) {
      map['seq_server'] = Variable<int>(seqServer.value);
    }
    if (id.present) {
      map['id'] = Variable<String>(id.value);
    }
    if (batchId.present) {
      map['batch_id'] = Variable<String>(batchId.value);
    }
    if (terlacak.present) {
      map['terlacak'] = Variable<bool>(terlacak.value);
    }
    if (catatan.present) {
      map['catatan'] = Variable<String>(catatan.value);
    }
    if (rowid.present) {
      map['rowid'] = Variable<int>(rowid.value);
    }
    return map;
  }

  @override
  String toString() {
    return (StringBuffer('TabelUjiTelusurCompanion(')
          ..write('kecamatan: $kecamatan, ')
          ..write('diubahPada: $diubahPada, ')
          ..write('diubahOleh: $diubahOleh, ')
          ..write('seqServer: $seqServer, ')
          ..write('id: $id, ')
          ..write('batchId: $batchId, ')
          ..write('terlacak: $terlacak, ')
          ..write('catatan: $catatan, ')
          ..write('rowid: $rowid')
          ..write(')'))
        .toString();
  }
}

class $TabelAuditTable extends TabelAudit
    with TableInfo<$TabelAuditTable, BarisAudit> {
  @override
  final GeneratedDatabase attachedDatabase;
  final String? _alias;
  $TabelAuditTable(this.attachedDatabase, [this._alias]);
  static const VerificationMeta _idMeta = const VerificationMeta('id');
  @override
  late final GeneratedColumn<String> id = GeneratedColumn<String>(
    'id',
    aliasedName,
    false,
    type: DriftSqlType.string,
    requiredDuringInsert: true,
  );
  static const VerificationMeta _entitasMeta = const VerificationMeta(
    'entitas',
  );
  @override
  late final GeneratedColumn<String> entitas = GeneratedColumn<String>(
    'entitas',
    aliasedName,
    false,
    type: DriftSqlType.string,
    requiredDuringInsert: true,
  );
  static const VerificationMeta _entitasIdMeta = const VerificationMeta(
    'entitasId',
  );
  @override
  late final GeneratedColumn<String> entitasId = GeneratedColumn<String>(
    'entitas_id',
    aliasedName,
    false,
    type: DriftSqlType.string,
    requiredDuringInsert: true,
  );
  static const VerificationMeta _aksiMeta = const VerificationMeta('aksi');
  @override
  late final GeneratedColumn<String> aksi = GeneratedColumn<String>(
    'aksi',
    aliasedName,
    false,
    type: DriftSqlType.string,
    requiredDuringInsert: true,
  );
  static const VerificationMeta _sebelumMeta = const VerificationMeta(
    'sebelum',
  );
  @override
  late final GeneratedColumn<String> sebelum = GeneratedColumn<String>(
    'sebelum',
    aliasedName,
    true,
    type: DriftSqlType.string,
    requiredDuringInsert: false,
  );
  static const VerificationMeta _sesudahMeta = const VerificationMeta(
    'sesudah',
  );
  @override
  late final GeneratedColumn<String> sesudah = GeneratedColumn<String>(
    'sesudah',
    aliasedName,
    true,
    type: DriftSqlType.string,
    requiredDuringInsert: false,
  );
  static const VerificationMeta _olehMeta = const VerificationMeta('oleh');
  @override
  late final GeneratedColumn<String> oleh = GeneratedColumn<String>(
    'oleh',
    aliasedName,
    false,
    type: DriftSqlType.string,
    requiredDuringInsert: true,
  );
  static const VerificationMeta _peranMeta = const VerificationMeta('peran');
  @override
  late final GeneratedColumn<String> peran = GeneratedColumn<String>(
    'peran',
    aliasedName,
    false,
    type: DriftSqlType.string,
    requiredDuringInsert: true,
  );
  static const VerificationMeta _perangkatIdMeta = const VerificationMeta(
    'perangkatId',
  );
  @override
  late final GeneratedColumn<String> perangkatId = GeneratedColumn<String>(
    'perangkat_id',
    aliasedName,
    false,
    type: DriftSqlType.string,
    requiredDuringInsert: true,
  );
  static const VerificationMeta _kecamatanMeta = const VerificationMeta(
    'kecamatan',
  );
  @override
  late final GeneratedColumn<String> kecamatan = GeneratedColumn<String>(
    'kecamatan',
    aliasedName,
    false,
    type: DriftSqlType.string,
    requiredDuringInsert: true,
  );
  static const VerificationMeta _padaMeta = const VerificationMeta('pada');
  @override
  late final GeneratedColumn<DateTime> pada = GeneratedColumn<DateTime>(
    'pada',
    aliasedName,
    false,
    type: DriftSqlType.dateTime,
    requiredDuringInsert: true,
  );
  @override
  List<GeneratedColumn> get $columns => [
    id,
    entitas,
    entitasId,
    aksi,
    sebelum,
    sesudah,
    oleh,
    peran,
    perangkatId,
    kecamatan,
    pada,
  ];
  @override
  String get aliasedName => _alias ?? actualTableName;
  @override
  String get actualTableName => $name;
  static const String $name = 'audit_log';
  @override
  VerificationContext validateIntegrity(
    Insertable<BarisAudit> instance, {
    bool isInserting = false,
  }) {
    final context = VerificationContext();
    final data = instance.toColumns(true);
    if (data.containsKey('id')) {
      context.handle(_idMeta, id.isAcceptableOrUnknown(data['id']!, _idMeta));
    } else if (isInserting) {
      context.missing(_idMeta);
    }
    if (data.containsKey('entitas')) {
      context.handle(
        _entitasMeta,
        entitas.isAcceptableOrUnknown(data['entitas']!, _entitasMeta),
      );
    } else if (isInserting) {
      context.missing(_entitasMeta);
    }
    if (data.containsKey('entitas_id')) {
      context.handle(
        _entitasIdMeta,
        entitasId.isAcceptableOrUnknown(data['entitas_id']!, _entitasIdMeta),
      );
    } else if (isInserting) {
      context.missing(_entitasIdMeta);
    }
    if (data.containsKey('aksi')) {
      context.handle(
        _aksiMeta,
        aksi.isAcceptableOrUnknown(data['aksi']!, _aksiMeta),
      );
    } else if (isInserting) {
      context.missing(_aksiMeta);
    }
    if (data.containsKey('sebelum')) {
      context.handle(
        _sebelumMeta,
        sebelum.isAcceptableOrUnknown(data['sebelum']!, _sebelumMeta),
      );
    }
    if (data.containsKey('sesudah')) {
      context.handle(
        _sesudahMeta,
        sesudah.isAcceptableOrUnknown(data['sesudah']!, _sesudahMeta),
      );
    }
    if (data.containsKey('oleh')) {
      context.handle(
        _olehMeta,
        oleh.isAcceptableOrUnknown(data['oleh']!, _olehMeta),
      );
    } else if (isInserting) {
      context.missing(_olehMeta);
    }
    if (data.containsKey('peran')) {
      context.handle(
        _peranMeta,
        peran.isAcceptableOrUnknown(data['peran']!, _peranMeta),
      );
    } else if (isInserting) {
      context.missing(_peranMeta);
    }
    if (data.containsKey('perangkat_id')) {
      context.handle(
        _perangkatIdMeta,
        perangkatId.isAcceptableOrUnknown(
          data['perangkat_id']!,
          _perangkatIdMeta,
        ),
      );
    } else if (isInserting) {
      context.missing(_perangkatIdMeta);
    }
    if (data.containsKey('kecamatan')) {
      context.handle(
        _kecamatanMeta,
        kecamatan.isAcceptableOrUnknown(data['kecamatan']!, _kecamatanMeta),
      );
    } else if (isInserting) {
      context.missing(_kecamatanMeta);
    }
    if (data.containsKey('pada')) {
      context.handle(
        _padaMeta,
        pada.isAcceptableOrUnknown(data['pada']!, _padaMeta),
      );
    } else if (isInserting) {
      context.missing(_padaMeta);
    }
    return context;
  }

  @override
  Set<GeneratedColumn> get $primaryKey => {id};
  @override
  BarisAudit map(Map<String, dynamic> data, {String? tablePrefix}) {
    final effectivePrefix = tablePrefix != null ? '$tablePrefix.' : '';
    return BarisAudit(
      id: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}id'],
      )!,
      entitas: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}entitas'],
      )!,
      entitasId: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}entitas_id'],
      )!,
      aksi: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}aksi'],
      )!,
      sebelum: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}sebelum'],
      ),
      sesudah: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}sesudah'],
      ),
      oleh: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}oleh'],
      )!,
      peran: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}peran'],
      )!,
      perangkatId: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}perangkat_id'],
      )!,
      kecamatan: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}kecamatan'],
      )!,
      pada: attachedDatabase.typeMapping.read(
        DriftSqlType.dateTime,
        data['${effectivePrefix}pada'],
      )!,
    );
  }

  @override
  $TabelAuditTable createAlias(String alias) {
    return $TabelAuditTable(attachedDatabase, alias);
  }
}

class BarisAudit extends DataClass implements Insertable<BarisAudit> {
  final String id;
  final String entitas;
  final String entitasId;
  final String aksi;
  final String? sebelum;
  final String? sesudah;
  final String oleh;
  final String peran;
  final String perangkatId;
  final String kecamatan;
  final DateTime pada;
  const BarisAudit({
    required this.id,
    required this.entitas,
    required this.entitasId,
    required this.aksi,
    this.sebelum,
    this.sesudah,
    required this.oleh,
    required this.peran,
    required this.perangkatId,
    required this.kecamatan,
    required this.pada,
  });
  @override
  Map<String, Expression> toColumns(bool nullToAbsent) {
    final map = <String, Expression>{};
    map['id'] = Variable<String>(id);
    map['entitas'] = Variable<String>(entitas);
    map['entitas_id'] = Variable<String>(entitasId);
    map['aksi'] = Variable<String>(aksi);
    if (!nullToAbsent || sebelum != null) {
      map['sebelum'] = Variable<String>(sebelum);
    }
    if (!nullToAbsent || sesudah != null) {
      map['sesudah'] = Variable<String>(sesudah);
    }
    map['oleh'] = Variable<String>(oleh);
    map['peran'] = Variable<String>(peran);
    map['perangkat_id'] = Variable<String>(perangkatId);
    map['kecamatan'] = Variable<String>(kecamatan);
    map['pada'] = Variable<DateTime>(pada);
    return map;
  }

  TabelAuditCompanion toCompanion(bool nullToAbsent) {
    return TabelAuditCompanion(
      id: Value(id),
      entitas: Value(entitas),
      entitasId: Value(entitasId),
      aksi: Value(aksi),
      sebelum: sebelum == null && nullToAbsent
          ? const Value.absent()
          : Value(sebelum),
      sesudah: sesudah == null && nullToAbsent
          ? const Value.absent()
          : Value(sesudah),
      oleh: Value(oleh),
      peran: Value(peran),
      perangkatId: Value(perangkatId),
      kecamatan: Value(kecamatan),
      pada: Value(pada),
    );
  }

  factory BarisAudit.fromJson(
    Map<String, dynamic> json, {
    ValueSerializer? serializer,
  }) {
    serializer ??= driftRuntimeOptions.defaultSerializer;
    return BarisAudit(
      id: serializer.fromJson<String>(json['id']),
      entitas: serializer.fromJson<String>(json['entitas']),
      entitasId: serializer.fromJson<String>(json['entitasId']),
      aksi: serializer.fromJson<String>(json['aksi']),
      sebelum: serializer.fromJson<String?>(json['sebelum']),
      sesudah: serializer.fromJson<String?>(json['sesudah']),
      oleh: serializer.fromJson<String>(json['oleh']),
      peran: serializer.fromJson<String>(json['peran']),
      perangkatId: serializer.fromJson<String>(json['perangkatId']),
      kecamatan: serializer.fromJson<String>(json['kecamatan']),
      pada: serializer.fromJson<DateTime>(json['pada']),
    );
  }
  @override
  Map<String, dynamic> toJson({ValueSerializer? serializer}) {
    serializer ??= driftRuntimeOptions.defaultSerializer;
    return <String, dynamic>{
      'id': serializer.toJson<String>(id),
      'entitas': serializer.toJson<String>(entitas),
      'entitasId': serializer.toJson<String>(entitasId),
      'aksi': serializer.toJson<String>(aksi),
      'sebelum': serializer.toJson<String?>(sebelum),
      'sesudah': serializer.toJson<String?>(sesudah),
      'oleh': serializer.toJson<String>(oleh),
      'peran': serializer.toJson<String>(peran),
      'perangkatId': serializer.toJson<String>(perangkatId),
      'kecamatan': serializer.toJson<String>(kecamatan),
      'pada': serializer.toJson<DateTime>(pada),
    };
  }

  BarisAudit copyWith({
    String? id,
    String? entitas,
    String? entitasId,
    String? aksi,
    Value<String?> sebelum = const Value.absent(),
    Value<String?> sesudah = const Value.absent(),
    String? oleh,
    String? peran,
    String? perangkatId,
    String? kecamatan,
    DateTime? pada,
  }) => BarisAudit(
    id: id ?? this.id,
    entitas: entitas ?? this.entitas,
    entitasId: entitasId ?? this.entitasId,
    aksi: aksi ?? this.aksi,
    sebelum: sebelum.present ? sebelum.value : this.sebelum,
    sesudah: sesudah.present ? sesudah.value : this.sesudah,
    oleh: oleh ?? this.oleh,
    peran: peran ?? this.peran,
    perangkatId: perangkatId ?? this.perangkatId,
    kecamatan: kecamatan ?? this.kecamatan,
    pada: pada ?? this.pada,
  );
  BarisAudit copyWithCompanion(TabelAuditCompanion data) {
    return BarisAudit(
      id: data.id.present ? data.id.value : this.id,
      entitas: data.entitas.present ? data.entitas.value : this.entitas,
      entitasId: data.entitasId.present ? data.entitasId.value : this.entitasId,
      aksi: data.aksi.present ? data.aksi.value : this.aksi,
      sebelum: data.sebelum.present ? data.sebelum.value : this.sebelum,
      sesudah: data.sesudah.present ? data.sesudah.value : this.sesudah,
      oleh: data.oleh.present ? data.oleh.value : this.oleh,
      peran: data.peran.present ? data.peran.value : this.peran,
      perangkatId: data.perangkatId.present
          ? data.perangkatId.value
          : this.perangkatId,
      kecamatan: data.kecamatan.present ? data.kecamatan.value : this.kecamatan,
      pada: data.pada.present ? data.pada.value : this.pada,
    );
  }

  @override
  String toString() {
    return (StringBuffer('BarisAudit(')
          ..write('id: $id, ')
          ..write('entitas: $entitas, ')
          ..write('entitasId: $entitasId, ')
          ..write('aksi: $aksi, ')
          ..write('sebelum: $sebelum, ')
          ..write('sesudah: $sesudah, ')
          ..write('oleh: $oleh, ')
          ..write('peran: $peran, ')
          ..write('perangkatId: $perangkatId, ')
          ..write('kecamatan: $kecamatan, ')
          ..write('pada: $pada')
          ..write(')'))
        .toString();
  }

  @override
  int get hashCode => Object.hash(
    id,
    entitas,
    entitasId,
    aksi,
    sebelum,
    sesudah,
    oleh,
    peran,
    perangkatId,
    kecamatan,
    pada,
  );
  @override
  bool operator ==(Object other) =>
      identical(this, other) ||
      (other is BarisAudit &&
          other.id == this.id &&
          other.entitas == this.entitas &&
          other.entitasId == this.entitasId &&
          other.aksi == this.aksi &&
          other.sebelum == this.sebelum &&
          other.sesudah == this.sesudah &&
          other.oleh == this.oleh &&
          other.peran == this.peran &&
          other.perangkatId == this.perangkatId &&
          other.kecamatan == this.kecamatan &&
          other.pada == this.pada);
}

class TabelAuditCompanion extends UpdateCompanion<BarisAudit> {
  final Value<String> id;
  final Value<String> entitas;
  final Value<String> entitasId;
  final Value<String> aksi;
  final Value<String?> sebelum;
  final Value<String?> sesudah;
  final Value<String> oleh;
  final Value<String> peran;
  final Value<String> perangkatId;
  final Value<String> kecamatan;
  final Value<DateTime> pada;
  final Value<int> rowid;
  const TabelAuditCompanion({
    this.id = const Value.absent(),
    this.entitas = const Value.absent(),
    this.entitasId = const Value.absent(),
    this.aksi = const Value.absent(),
    this.sebelum = const Value.absent(),
    this.sesudah = const Value.absent(),
    this.oleh = const Value.absent(),
    this.peran = const Value.absent(),
    this.perangkatId = const Value.absent(),
    this.kecamatan = const Value.absent(),
    this.pada = const Value.absent(),
    this.rowid = const Value.absent(),
  });
  TabelAuditCompanion.insert({
    required String id,
    required String entitas,
    required String entitasId,
    required String aksi,
    this.sebelum = const Value.absent(),
    this.sesudah = const Value.absent(),
    required String oleh,
    required String peran,
    required String perangkatId,
    required String kecamatan,
    required DateTime pada,
    this.rowid = const Value.absent(),
  }) : id = Value(id),
       entitas = Value(entitas),
       entitasId = Value(entitasId),
       aksi = Value(aksi),
       oleh = Value(oleh),
       peran = Value(peran),
       perangkatId = Value(perangkatId),
       kecamatan = Value(kecamatan),
       pada = Value(pada);
  static Insertable<BarisAudit> custom({
    Expression<String>? id,
    Expression<String>? entitas,
    Expression<String>? entitasId,
    Expression<String>? aksi,
    Expression<String>? sebelum,
    Expression<String>? sesudah,
    Expression<String>? oleh,
    Expression<String>? peran,
    Expression<String>? perangkatId,
    Expression<String>? kecamatan,
    Expression<DateTime>? pada,
    Expression<int>? rowid,
  }) {
    return RawValuesInsertable({
      if (id != null) 'id': id,
      if (entitas != null) 'entitas': entitas,
      if (entitasId != null) 'entitas_id': entitasId,
      if (aksi != null) 'aksi': aksi,
      if (sebelum != null) 'sebelum': sebelum,
      if (sesudah != null) 'sesudah': sesudah,
      if (oleh != null) 'oleh': oleh,
      if (peran != null) 'peran': peran,
      if (perangkatId != null) 'perangkat_id': perangkatId,
      if (kecamatan != null) 'kecamatan': kecamatan,
      if (pada != null) 'pada': pada,
      if (rowid != null) 'rowid': rowid,
    });
  }

  TabelAuditCompanion copyWith({
    Value<String>? id,
    Value<String>? entitas,
    Value<String>? entitasId,
    Value<String>? aksi,
    Value<String?>? sebelum,
    Value<String?>? sesudah,
    Value<String>? oleh,
    Value<String>? peran,
    Value<String>? perangkatId,
    Value<String>? kecamatan,
    Value<DateTime>? pada,
    Value<int>? rowid,
  }) {
    return TabelAuditCompanion(
      id: id ?? this.id,
      entitas: entitas ?? this.entitas,
      entitasId: entitasId ?? this.entitasId,
      aksi: aksi ?? this.aksi,
      sebelum: sebelum ?? this.sebelum,
      sesudah: sesudah ?? this.sesudah,
      oleh: oleh ?? this.oleh,
      peran: peran ?? this.peran,
      perangkatId: perangkatId ?? this.perangkatId,
      kecamatan: kecamatan ?? this.kecamatan,
      pada: pada ?? this.pada,
      rowid: rowid ?? this.rowid,
    );
  }

  @override
  Map<String, Expression> toColumns(bool nullToAbsent) {
    final map = <String, Expression>{};
    if (id.present) {
      map['id'] = Variable<String>(id.value);
    }
    if (entitas.present) {
      map['entitas'] = Variable<String>(entitas.value);
    }
    if (entitasId.present) {
      map['entitas_id'] = Variable<String>(entitasId.value);
    }
    if (aksi.present) {
      map['aksi'] = Variable<String>(aksi.value);
    }
    if (sebelum.present) {
      map['sebelum'] = Variable<String>(sebelum.value);
    }
    if (sesudah.present) {
      map['sesudah'] = Variable<String>(sesudah.value);
    }
    if (oleh.present) {
      map['oleh'] = Variable<String>(oleh.value);
    }
    if (peran.present) {
      map['peran'] = Variable<String>(peran.value);
    }
    if (perangkatId.present) {
      map['perangkat_id'] = Variable<String>(perangkatId.value);
    }
    if (kecamatan.present) {
      map['kecamatan'] = Variable<String>(kecamatan.value);
    }
    if (pada.present) {
      map['pada'] = Variable<DateTime>(pada.value);
    }
    if (rowid.present) {
      map['rowid'] = Variable<int>(rowid.value);
    }
    return map;
  }

  @override
  String toString() {
    return (StringBuffer('TabelAuditCompanion(')
          ..write('id: $id, ')
          ..write('entitas: $entitas, ')
          ..write('entitasId: $entitasId, ')
          ..write('aksi: $aksi, ')
          ..write('sebelum: $sebelum, ')
          ..write('sesudah: $sesudah, ')
          ..write('oleh: $oleh, ')
          ..write('peran: $peran, ')
          ..write('perangkatId: $perangkatId, ')
          ..write('kecamatan: $kecamatan, ')
          ..write('pada: $pada, ')
          ..write('rowid: $rowid')
          ..write(')'))
        .toString();
  }
}

class $TabelOutboxTable extends TabelOutbox
    with TableInfo<$TabelOutboxTable, BarisOutbox> {
  @override
  final GeneratedDatabase attachedDatabase;
  final String? _alias;
  $TabelOutboxTable(this.attachedDatabase, [this._alias]);
  static const VerificationMeta _urutMeta = const VerificationMeta('urut');
  @override
  late final GeneratedColumn<int> urut = GeneratedColumn<int>(
    'urut',
    aliasedName,
    false,
    hasAutoIncrement: true,
    type: DriftSqlType.int,
    requiredDuringInsert: false,
    defaultConstraints: GeneratedColumn.constraintIsAlways(
      'PRIMARY KEY AUTOINCREMENT',
    ),
  );
  static const VerificationMeta _entitasMeta = const VerificationMeta(
    'entitas',
  );
  @override
  late final GeneratedColumn<String> entitas = GeneratedColumn<String>(
    'entitas',
    aliasedName,
    false,
    type: DriftSqlType.string,
    requiredDuringInsert: true,
  );
  static const VerificationMeta _entitasIdMeta = const VerificationMeta(
    'entitasId',
  );
  @override
  late final GeneratedColumn<String> entitasId = GeneratedColumn<String>(
    'entitas_id',
    aliasedName,
    false,
    type: DriftSqlType.string,
    requiredDuringInsert: true,
  );
  static const VerificationMeta _muatanMeta = const VerificationMeta('muatan');
  @override
  late final GeneratedColumn<String> muatan = GeneratedColumn<String>(
    'muatan',
    aliasedName,
    false,
    type: DriftSqlType.string,
    requiredDuringInsert: true,
  );
  static const VerificationMeta _dibuatPadaMeta = const VerificationMeta(
    'dibuatPada',
  );
  @override
  late final GeneratedColumn<DateTime> dibuatPada = GeneratedColumn<DateTime>(
    'dibuat_pada',
    aliasedName,
    false,
    type: DriftSqlType.dateTime,
    requiredDuringInsert: true,
  );
  static const VerificationMeta _percobaanMeta = const VerificationMeta(
    'percobaan',
  );
  @override
  late final GeneratedColumn<int> percobaan = GeneratedColumn<int>(
    'percobaan',
    aliasedName,
    false,
    type: DriftSqlType.int,
    requiredDuringInsert: false,
    defaultValue: const Constant(0),
  );
  static const VerificationMeta _galatTerakhirMeta = const VerificationMeta(
    'galatTerakhir',
  );
  @override
  late final GeneratedColumn<String> galatTerakhir = GeneratedColumn<String>(
    'galat_terakhir',
    aliasedName,
    true,
    type: DriftSqlType.string,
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
    defaultValue: const Constant('menunggu'),
  );
  static const VerificationMeta _alasanTolakMeta = const VerificationMeta(
    'alasanTolak',
  );
  @override
  late final GeneratedColumn<String> alasanTolak = GeneratedColumn<String>(
    'alasan_tolak',
    aliasedName,
    true,
    type: DriftSqlType.string,
    requiredDuringInsert: false,
  );
  @override
  List<GeneratedColumn> get $columns => [
    urut,
    entitas,
    entitasId,
    muatan,
    dibuatPada,
    percobaan,
    galatTerakhir,
    status,
    alasanTolak,
  ];
  @override
  String get aliasedName => _alias ?? actualTableName;
  @override
  String get actualTableName => $name;
  static const String $name = 'outbox';
  @override
  VerificationContext validateIntegrity(
    Insertable<BarisOutbox> instance, {
    bool isInserting = false,
  }) {
    final context = VerificationContext();
    final data = instance.toColumns(true);
    if (data.containsKey('urut')) {
      context.handle(
        _urutMeta,
        urut.isAcceptableOrUnknown(data['urut']!, _urutMeta),
      );
    }
    if (data.containsKey('entitas')) {
      context.handle(
        _entitasMeta,
        entitas.isAcceptableOrUnknown(data['entitas']!, _entitasMeta),
      );
    } else if (isInserting) {
      context.missing(_entitasMeta);
    }
    if (data.containsKey('entitas_id')) {
      context.handle(
        _entitasIdMeta,
        entitasId.isAcceptableOrUnknown(data['entitas_id']!, _entitasIdMeta),
      );
    } else if (isInserting) {
      context.missing(_entitasIdMeta);
    }
    if (data.containsKey('muatan')) {
      context.handle(
        _muatanMeta,
        muatan.isAcceptableOrUnknown(data['muatan']!, _muatanMeta),
      );
    } else if (isInserting) {
      context.missing(_muatanMeta);
    }
    if (data.containsKey('dibuat_pada')) {
      context.handle(
        _dibuatPadaMeta,
        dibuatPada.isAcceptableOrUnknown(data['dibuat_pada']!, _dibuatPadaMeta),
      );
    } else if (isInserting) {
      context.missing(_dibuatPadaMeta);
    }
    if (data.containsKey('percobaan')) {
      context.handle(
        _percobaanMeta,
        percobaan.isAcceptableOrUnknown(data['percobaan']!, _percobaanMeta),
      );
    }
    if (data.containsKey('galat_terakhir')) {
      context.handle(
        _galatTerakhirMeta,
        galatTerakhir.isAcceptableOrUnknown(
          data['galat_terakhir']!,
          _galatTerakhirMeta,
        ),
      );
    }
    if (data.containsKey('status')) {
      context.handle(
        _statusMeta,
        status.isAcceptableOrUnknown(data['status']!, _statusMeta),
      );
    }
    if (data.containsKey('alasan_tolak')) {
      context.handle(
        _alasanTolakMeta,
        alasanTolak.isAcceptableOrUnknown(
          data['alasan_tolak']!,
          _alasanTolakMeta,
        ),
      );
    }
    return context;
  }

  @override
  Set<GeneratedColumn> get $primaryKey => {urut};
  @override
  BarisOutbox map(Map<String, dynamic> data, {String? tablePrefix}) {
    final effectivePrefix = tablePrefix != null ? '$tablePrefix.' : '';
    return BarisOutbox(
      urut: attachedDatabase.typeMapping.read(
        DriftSqlType.int,
        data['${effectivePrefix}urut'],
      )!,
      entitas: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}entitas'],
      )!,
      entitasId: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}entitas_id'],
      )!,
      muatan: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}muatan'],
      )!,
      dibuatPada: attachedDatabase.typeMapping.read(
        DriftSqlType.dateTime,
        data['${effectivePrefix}dibuat_pada'],
      )!,
      percobaan: attachedDatabase.typeMapping.read(
        DriftSqlType.int,
        data['${effectivePrefix}percobaan'],
      )!,
      galatTerakhir: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}galat_terakhir'],
      ),
      status: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}status'],
      )!,
      alasanTolak: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}alasan_tolak'],
      ),
    );
  }

  @override
  $TabelOutboxTable createAlias(String alias) {
    return $TabelOutboxTable(attachedDatabase, alias);
  }
}

class BarisOutbox extends DataClass implements Insertable<BarisOutbox> {
  final int urut;
  final String entitas;
  final String entitasId;

  /// JSON [Rekaman] lengkap.
  final String muatan;
  final DateTime dibuatPada;
  final int percobaan;
  final String? galatTerakhir;

  /// `menunggu` atau `ditolak` (ditolak server, tidak dicoba ulang).
  final String status;
  final String? alasanTolak;
  const BarisOutbox({
    required this.urut,
    required this.entitas,
    required this.entitasId,
    required this.muatan,
    required this.dibuatPada,
    required this.percobaan,
    this.galatTerakhir,
    required this.status,
    this.alasanTolak,
  });
  @override
  Map<String, Expression> toColumns(bool nullToAbsent) {
    final map = <String, Expression>{};
    map['urut'] = Variable<int>(urut);
    map['entitas'] = Variable<String>(entitas);
    map['entitas_id'] = Variable<String>(entitasId);
    map['muatan'] = Variable<String>(muatan);
    map['dibuat_pada'] = Variable<DateTime>(dibuatPada);
    map['percobaan'] = Variable<int>(percobaan);
    if (!nullToAbsent || galatTerakhir != null) {
      map['galat_terakhir'] = Variable<String>(galatTerakhir);
    }
    map['status'] = Variable<String>(status);
    if (!nullToAbsent || alasanTolak != null) {
      map['alasan_tolak'] = Variable<String>(alasanTolak);
    }
    return map;
  }

  TabelOutboxCompanion toCompanion(bool nullToAbsent) {
    return TabelOutboxCompanion(
      urut: Value(urut),
      entitas: Value(entitas),
      entitasId: Value(entitasId),
      muatan: Value(muatan),
      dibuatPada: Value(dibuatPada),
      percobaan: Value(percobaan),
      galatTerakhir: galatTerakhir == null && nullToAbsent
          ? const Value.absent()
          : Value(galatTerakhir),
      status: Value(status),
      alasanTolak: alasanTolak == null && nullToAbsent
          ? const Value.absent()
          : Value(alasanTolak),
    );
  }

  factory BarisOutbox.fromJson(
    Map<String, dynamic> json, {
    ValueSerializer? serializer,
  }) {
    serializer ??= driftRuntimeOptions.defaultSerializer;
    return BarisOutbox(
      urut: serializer.fromJson<int>(json['urut']),
      entitas: serializer.fromJson<String>(json['entitas']),
      entitasId: serializer.fromJson<String>(json['entitasId']),
      muatan: serializer.fromJson<String>(json['muatan']),
      dibuatPada: serializer.fromJson<DateTime>(json['dibuatPada']),
      percobaan: serializer.fromJson<int>(json['percobaan']),
      galatTerakhir: serializer.fromJson<String?>(json['galatTerakhir']),
      status: serializer.fromJson<String>(json['status']),
      alasanTolak: serializer.fromJson<String?>(json['alasanTolak']),
    );
  }
  @override
  Map<String, dynamic> toJson({ValueSerializer? serializer}) {
    serializer ??= driftRuntimeOptions.defaultSerializer;
    return <String, dynamic>{
      'urut': serializer.toJson<int>(urut),
      'entitas': serializer.toJson<String>(entitas),
      'entitasId': serializer.toJson<String>(entitasId),
      'muatan': serializer.toJson<String>(muatan),
      'dibuatPada': serializer.toJson<DateTime>(dibuatPada),
      'percobaan': serializer.toJson<int>(percobaan),
      'galatTerakhir': serializer.toJson<String?>(galatTerakhir),
      'status': serializer.toJson<String>(status),
      'alasanTolak': serializer.toJson<String?>(alasanTolak),
    };
  }

  BarisOutbox copyWith({
    int? urut,
    String? entitas,
    String? entitasId,
    String? muatan,
    DateTime? dibuatPada,
    int? percobaan,
    Value<String?> galatTerakhir = const Value.absent(),
    String? status,
    Value<String?> alasanTolak = const Value.absent(),
  }) => BarisOutbox(
    urut: urut ?? this.urut,
    entitas: entitas ?? this.entitas,
    entitasId: entitasId ?? this.entitasId,
    muatan: muatan ?? this.muatan,
    dibuatPada: dibuatPada ?? this.dibuatPada,
    percobaan: percobaan ?? this.percobaan,
    galatTerakhir: galatTerakhir.present
        ? galatTerakhir.value
        : this.galatTerakhir,
    status: status ?? this.status,
    alasanTolak: alasanTolak.present ? alasanTolak.value : this.alasanTolak,
  );
  BarisOutbox copyWithCompanion(TabelOutboxCompanion data) {
    return BarisOutbox(
      urut: data.urut.present ? data.urut.value : this.urut,
      entitas: data.entitas.present ? data.entitas.value : this.entitas,
      entitasId: data.entitasId.present ? data.entitasId.value : this.entitasId,
      muatan: data.muatan.present ? data.muatan.value : this.muatan,
      dibuatPada: data.dibuatPada.present
          ? data.dibuatPada.value
          : this.dibuatPada,
      percobaan: data.percobaan.present ? data.percobaan.value : this.percobaan,
      galatTerakhir: data.galatTerakhir.present
          ? data.galatTerakhir.value
          : this.galatTerakhir,
      status: data.status.present ? data.status.value : this.status,
      alasanTolak: data.alasanTolak.present
          ? data.alasanTolak.value
          : this.alasanTolak,
    );
  }

  @override
  String toString() {
    return (StringBuffer('BarisOutbox(')
          ..write('urut: $urut, ')
          ..write('entitas: $entitas, ')
          ..write('entitasId: $entitasId, ')
          ..write('muatan: $muatan, ')
          ..write('dibuatPada: $dibuatPada, ')
          ..write('percobaan: $percobaan, ')
          ..write('galatTerakhir: $galatTerakhir, ')
          ..write('status: $status, ')
          ..write('alasanTolak: $alasanTolak')
          ..write(')'))
        .toString();
  }

  @override
  int get hashCode => Object.hash(
    urut,
    entitas,
    entitasId,
    muatan,
    dibuatPada,
    percobaan,
    galatTerakhir,
    status,
    alasanTolak,
  );
  @override
  bool operator ==(Object other) =>
      identical(this, other) ||
      (other is BarisOutbox &&
          other.urut == this.urut &&
          other.entitas == this.entitas &&
          other.entitasId == this.entitasId &&
          other.muatan == this.muatan &&
          other.dibuatPada == this.dibuatPada &&
          other.percobaan == this.percobaan &&
          other.galatTerakhir == this.galatTerakhir &&
          other.status == this.status &&
          other.alasanTolak == this.alasanTolak);
}

class TabelOutboxCompanion extends UpdateCompanion<BarisOutbox> {
  final Value<int> urut;
  final Value<String> entitas;
  final Value<String> entitasId;
  final Value<String> muatan;
  final Value<DateTime> dibuatPada;
  final Value<int> percobaan;
  final Value<String?> galatTerakhir;
  final Value<String> status;
  final Value<String?> alasanTolak;
  const TabelOutboxCompanion({
    this.urut = const Value.absent(),
    this.entitas = const Value.absent(),
    this.entitasId = const Value.absent(),
    this.muatan = const Value.absent(),
    this.dibuatPada = const Value.absent(),
    this.percobaan = const Value.absent(),
    this.galatTerakhir = const Value.absent(),
    this.status = const Value.absent(),
    this.alasanTolak = const Value.absent(),
  });
  TabelOutboxCompanion.insert({
    this.urut = const Value.absent(),
    required String entitas,
    required String entitasId,
    required String muatan,
    required DateTime dibuatPada,
    this.percobaan = const Value.absent(),
    this.galatTerakhir = const Value.absent(),
    this.status = const Value.absent(),
    this.alasanTolak = const Value.absent(),
  }) : entitas = Value(entitas),
       entitasId = Value(entitasId),
       muatan = Value(muatan),
       dibuatPada = Value(dibuatPada);
  static Insertable<BarisOutbox> custom({
    Expression<int>? urut,
    Expression<String>? entitas,
    Expression<String>? entitasId,
    Expression<String>? muatan,
    Expression<DateTime>? dibuatPada,
    Expression<int>? percobaan,
    Expression<String>? galatTerakhir,
    Expression<String>? status,
    Expression<String>? alasanTolak,
  }) {
    return RawValuesInsertable({
      if (urut != null) 'urut': urut,
      if (entitas != null) 'entitas': entitas,
      if (entitasId != null) 'entitas_id': entitasId,
      if (muatan != null) 'muatan': muatan,
      if (dibuatPada != null) 'dibuat_pada': dibuatPada,
      if (percobaan != null) 'percobaan': percobaan,
      if (galatTerakhir != null) 'galat_terakhir': galatTerakhir,
      if (status != null) 'status': status,
      if (alasanTolak != null) 'alasan_tolak': alasanTolak,
    });
  }

  TabelOutboxCompanion copyWith({
    Value<int>? urut,
    Value<String>? entitas,
    Value<String>? entitasId,
    Value<String>? muatan,
    Value<DateTime>? dibuatPada,
    Value<int>? percobaan,
    Value<String?>? galatTerakhir,
    Value<String>? status,
    Value<String?>? alasanTolak,
  }) {
    return TabelOutboxCompanion(
      urut: urut ?? this.urut,
      entitas: entitas ?? this.entitas,
      entitasId: entitasId ?? this.entitasId,
      muatan: muatan ?? this.muatan,
      dibuatPada: dibuatPada ?? this.dibuatPada,
      percobaan: percobaan ?? this.percobaan,
      galatTerakhir: galatTerakhir ?? this.galatTerakhir,
      status: status ?? this.status,
      alasanTolak: alasanTolak ?? this.alasanTolak,
    );
  }

  @override
  Map<String, Expression> toColumns(bool nullToAbsent) {
    final map = <String, Expression>{};
    if (urut.present) {
      map['urut'] = Variable<int>(urut.value);
    }
    if (entitas.present) {
      map['entitas'] = Variable<String>(entitas.value);
    }
    if (entitasId.present) {
      map['entitas_id'] = Variable<String>(entitasId.value);
    }
    if (muatan.present) {
      map['muatan'] = Variable<String>(muatan.value);
    }
    if (dibuatPada.present) {
      map['dibuat_pada'] = Variable<DateTime>(dibuatPada.value);
    }
    if (percobaan.present) {
      map['percobaan'] = Variable<int>(percobaan.value);
    }
    if (galatTerakhir.present) {
      map['galat_terakhir'] = Variable<String>(galatTerakhir.value);
    }
    if (status.present) {
      map['status'] = Variable<String>(status.value);
    }
    if (alasanTolak.present) {
      map['alasan_tolak'] = Variable<String>(alasanTolak.value);
    }
    return map;
  }

  @override
  String toString() {
    return (StringBuffer('TabelOutboxCompanion(')
          ..write('urut: $urut, ')
          ..write('entitas: $entitas, ')
          ..write('entitasId: $entitasId, ')
          ..write('muatan: $muatan, ')
          ..write('dibuatPada: $dibuatPada, ')
          ..write('percobaan: $percobaan, ')
          ..write('galatTerakhir: $galatTerakhir, ')
          ..write('status: $status, ')
          ..write('alasanTolak: $alasanTolak')
          ..write(')'))
        .toString();
  }
}

class $TabelLogSinkronTable extends TabelLogSinkron
    with TableInfo<$TabelLogSinkronTable, BarisLogSinkron> {
  @override
  final GeneratedDatabase attachedDatabase;
  final String? _alias;
  $TabelLogSinkronTable(this.attachedDatabase, [this._alias]);
  static const VerificationMeta _idMeta = const VerificationMeta('id');
  @override
  late final GeneratedColumn<String> id = GeneratedColumn<String>(
    'id',
    aliasedName,
    false,
    type: DriftSqlType.string,
    requiredDuringInsert: true,
  );
  static const VerificationMeta _mulaiMeta = const VerificationMeta('mulai');
  @override
  late final GeneratedColumn<DateTime> mulai = GeneratedColumn<DateTime>(
    'mulai',
    aliasedName,
    false,
    type: DriftSqlType.dateTime,
    requiredDuringInsert: true,
  );
  static const VerificationMeta _selesaiMeta = const VerificationMeta(
    'selesai',
  );
  @override
  late final GeneratedColumn<DateTime> selesai = GeneratedColumn<DateTime>(
    'selesai',
    aliasedName,
    false,
    type: DriftSqlType.dateTime,
    requiredDuringInsert: true,
  );
  static const VerificationMeta _berhasilMeta = const VerificationMeta(
    'berhasil',
  );
  @override
  late final GeneratedColumn<bool> berhasil = GeneratedColumn<bool>(
    'berhasil',
    aliasedName,
    false,
    type: DriftSqlType.bool,
    requiredDuringInsert: true,
    defaultConstraints: GeneratedColumn.constraintIsAlways(
      'CHECK ("berhasil" IN (0, 1))',
    ),
  );
  static const VerificationMeta _terkirimMeta = const VerificationMeta(
    'terkirim',
  );
  @override
  late final GeneratedColumn<int> terkirim = GeneratedColumn<int>(
    'terkirim',
    aliasedName,
    false,
    type: DriftSqlType.int,
    requiredDuringInsert: true,
  );
  static const VerificationMeta _ditarikMeta = const VerificationMeta(
    'ditarik',
  );
  @override
  late final GeneratedColumn<int> ditarik = GeneratedColumn<int>(
    'ditarik',
    aliasedName,
    false,
    type: DriftSqlType.int,
    requiredDuringInsert: true,
  );
  static const VerificationMeta _ditolakMeta = const VerificationMeta(
    'ditolak',
  );
  @override
  late final GeneratedColumn<int> ditolak = GeneratedColumn<int>(
    'ditolak',
    aliasedName,
    false,
    type: DriftSqlType.int,
    requiredDuringInsert: true,
  );
  static const VerificationMeta _galatMeta = const VerificationMeta('galat');
  @override
  late final GeneratedColumn<String> galat = GeneratedColumn<String>(
    'galat',
    aliasedName,
    true,
    type: DriftSqlType.string,
    requiredDuringInsert: false,
  );
  @override
  List<GeneratedColumn> get $columns => [
    id,
    mulai,
    selesai,
    berhasil,
    terkirim,
    ditarik,
    ditolak,
    galat,
  ];
  @override
  String get aliasedName => _alias ?? actualTableName;
  @override
  String get actualTableName => $name;
  static const String $name = 'log_sinkron';
  @override
  VerificationContext validateIntegrity(
    Insertable<BarisLogSinkron> instance, {
    bool isInserting = false,
  }) {
    final context = VerificationContext();
    final data = instance.toColumns(true);
    if (data.containsKey('id')) {
      context.handle(_idMeta, id.isAcceptableOrUnknown(data['id']!, _idMeta));
    } else if (isInserting) {
      context.missing(_idMeta);
    }
    if (data.containsKey('mulai')) {
      context.handle(
        _mulaiMeta,
        mulai.isAcceptableOrUnknown(data['mulai']!, _mulaiMeta),
      );
    } else if (isInserting) {
      context.missing(_mulaiMeta);
    }
    if (data.containsKey('selesai')) {
      context.handle(
        _selesaiMeta,
        selesai.isAcceptableOrUnknown(data['selesai']!, _selesaiMeta),
      );
    } else if (isInserting) {
      context.missing(_selesaiMeta);
    }
    if (data.containsKey('berhasil')) {
      context.handle(
        _berhasilMeta,
        berhasil.isAcceptableOrUnknown(data['berhasil']!, _berhasilMeta),
      );
    } else if (isInserting) {
      context.missing(_berhasilMeta);
    }
    if (data.containsKey('terkirim')) {
      context.handle(
        _terkirimMeta,
        terkirim.isAcceptableOrUnknown(data['terkirim']!, _terkirimMeta),
      );
    } else if (isInserting) {
      context.missing(_terkirimMeta);
    }
    if (data.containsKey('ditarik')) {
      context.handle(
        _ditarikMeta,
        ditarik.isAcceptableOrUnknown(data['ditarik']!, _ditarikMeta),
      );
    } else if (isInserting) {
      context.missing(_ditarikMeta);
    }
    if (data.containsKey('ditolak')) {
      context.handle(
        _ditolakMeta,
        ditolak.isAcceptableOrUnknown(data['ditolak']!, _ditolakMeta),
      );
    } else if (isInserting) {
      context.missing(_ditolakMeta);
    }
    if (data.containsKey('galat')) {
      context.handle(
        _galatMeta,
        galat.isAcceptableOrUnknown(data['galat']!, _galatMeta),
      );
    }
    return context;
  }

  @override
  Set<GeneratedColumn> get $primaryKey => {id};
  @override
  BarisLogSinkron map(Map<String, dynamic> data, {String? tablePrefix}) {
    final effectivePrefix = tablePrefix != null ? '$tablePrefix.' : '';
    return BarisLogSinkron(
      id: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}id'],
      )!,
      mulai: attachedDatabase.typeMapping.read(
        DriftSqlType.dateTime,
        data['${effectivePrefix}mulai'],
      )!,
      selesai: attachedDatabase.typeMapping.read(
        DriftSqlType.dateTime,
        data['${effectivePrefix}selesai'],
      )!,
      berhasil: attachedDatabase.typeMapping.read(
        DriftSqlType.bool,
        data['${effectivePrefix}berhasil'],
      )!,
      terkirim: attachedDatabase.typeMapping.read(
        DriftSqlType.int,
        data['${effectivePrefix}terkirim'],
      )!,
      ditarik: attachedDatabase.typeMapping.read(
        DriftSqlType.int,
        data['${effectivePrefix}ditarik'],
      )!,
      ditolak: attachedDatabase.typeMapping.read(
        DriftSqlType.int,
        data['${effectivePrefix}ditolak'],
      )!,
      galat: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}galat'],
      ),
    );
  }

  @override
  $TabelLogSinkronTable createAlias(String alias) {
    return $TabelLogSinkronTable(attachedDatabase, alias);
  }
}

class BarisLogSinkron extends DataClass implements Insertable<BarisLogSinkron> {
  final String id;
  final DateTime mulai;
  final DateTime selesai;
  final bool berhasil;
  final int terkirim;
  final int ditarik;
  final int ditolak;
  final String? galat;
  const BarisLogSinkron({
    required this.id,
    required this.mulai,
    required this.selesai,
    required this.berhasil,
    required this.terkirim,
    required this.ditarik,
    required this.ditolak,
    this.galat,
  });
  @override
  Map<String, Expression> toColumns(bool nullToAbsent) {
    final map = <String, Expression>{};
    map['id'] = Variable<String>(id);
    map['mulai'] = Variable<DateTime>(mulai);
    map['selesai'] = Variable<DateTime>(selesai);
    map['berhasil'] = Variable<bool>(berhasil);
    map['terkirim'] = Variable<int>(terkirim);
    map['ditarik'] = Variable<int>(ditarik);
    map['ditolak'] = Variable<int>(ditolak);
    if (!nullToAbsent || galat != null) {
      map['galat'] = Variable<String>(galat);
    }
    return map;
  }

  TabelLogSinkronCompanion toCompanion(bool nullToAbsent) {
    return TabelLogSinkronCompanion(
      id: Value(id),
      mulai: Value(mulai),
      selesai: Value(selesai),
      berhasil: Value(berhasil),
      terkirim: Value(terkirim),
      ditarik: Value(ditarik),
      ditolak: Value(ditolak),
      galat: galat == null && nullToAbsent
          ? const Value.absent()
          : Value(galat),
    );
  }

  factory BarisLogSinkron.fromJson(
    Map<String, dynamic> json, {
    ValueSerializer? serializer,
  }) {
    serializer ??= driftRuntimeOptions.defaultSerializer;
    return BarisLogSinkron(
      id: serializer.fromJson<String>(json['id']),
      mulai: serializer.fromJson<DateTime>(json['mulai']),
      selesai: serializer.fromJson<DateTime>(json['selesai']),
      berhasil: serializer.fromJson<bool>(json['berhasil']),
      terkirim: serializer.fromJson<int>(json['terkirim']),
      ditarik: serializer.fromJson<int>(json['ditarik']),
      ditolak: serializer.fromJson<int>(json['ditolak']),
      galat: serializer.fromJson<String?>(json['galat']),
    );
  }
  @override
  Map<String, dynamic> toJson({ValueSerializer? serializer}) {
    serializer ??= driftRuntimeOptions.defaultSerializer;
    return <String, dynamic>{
      'id': serializer.toJson<String>(id),
      'mulai': serializer.toJson<DateTime>(mulai),
      'selesai': serializer.toJson<DateTime>(selesai),
      'berhasil': serializer.toJson<bool>(berhasil),
      'terkirim': serializer.toJson<int>(terkirim),
      'ditarik': serializer.toJson<int>(ditarik),
      'ditolak': serializer.toJson<int>(ditolak),
      'galat': serializer.toJson<String?>(galat),
    };
  }

  BarisLogSinkron copyWith({
    String? id,
    DateTime? mulai,
    DateTime? selesai,
    bool? berhasil,
    int? terkirim,
    int? ditarik,
    int? ditolak,
    Value<String?> galat = const Value.absent(),
  }) => BarisLogSinkron(
    id: id ?? this.id,
    mulai: mulai ?? this.mulai,
    selesai: selesai ?? this.selesai,
    berhasil: berhasil ?? this.berhasil,
    terkirim: terkirim ?? this.terkirim,
    ditarik: ditarik ?? this.ditarik,
    ditolak: ditolak ?? this.ditolak,
    galat: galat.present ? galat.value : this.galat,
  );
  BarisLogSinkron copyWithCompanion(TabelLogSinkronCompanion data) {
    return BarisLogSinkron(
      id: data.id.present ? data.id.value : this.id,
      mulai: data.mulai.present ? data.mulai.value : this.mulai,
      selesai: data.selesai.present ? data.selesai.value : this.selesai,
      berhasil: data.berhasil.present ? data.berhasil.value : this.berhasil,
      terkirim: data.terkirim.present ? data.terkirim.value : this.terkirim,
      ditarik: data.ditarik.present ? data.ditarik.value : this.ditarik,
      ditolak: data.ditolak.present ? data.ditolak.value : this.ditolak,
      galat: data.galat.present ? data.galat.value : this.galat,
    );
  }

  @override
  String toString() {
    return (StringBuffer('BarisLogSinkron(')
          ..write('id: $id, ')
          ..write('mulai: $mulai, ')
          ..write('selesai: $selesai, ')
          ..write('berhasil: $berhasil, ')
          ..write('terkirim: $terkirim, ')
          ..write('ditarik: $ditarik, ')
          ..write('ditolak: $ditolak, ')
          ..write('galat: $galat')
          ..write(')'))
        .toString();
  }

  @override
  int get hashCode => Object.hash(
    id,
    mulai,
    selesai,
    berhasil,
    terkirim,
    ditarik,
    ditolak,
    galat,
  );
  @override
  bool operator ==(Object other) =>
      identical(this, other) ||
      (other is BarisLogSinkron &&
          other.id == this.id &&
          other.mulai == this.mulai &&
          other.selesai == this.selesai &&
          other.berhasil == this.berhasil &&
          other.terkirim == this.terkirim &&
          other.ditarik == this.ditarik &&
          other.ditolak == this.ditolak &&
          other.galat == this.galat);
}

class TabelLogSinkronCompanion extends UpdateCompanion<BarisLogSinkron> {
  final Value<String> id;
  final Value<DateTime> mulai;
  final Value<DateTime> selesai;
  final Value<bool> berhasil;
  final Value<int> terkirim;
  final Value<int> ditarik;
  final Value<int> ditolak;
  final Value<String?> galat;
  final Value<int> rowid;
  const TabelLogSinkronCompanion({
    this.id = const Value.absent(),
    this.mulai = const Value.absent(),
    this.selesai = const Value.absent(),
    this.berhasil = const Value.absent(),
    this.terkirim = const Value.absent(),
    this.ditarik = const Value.absent(),
    this.ditolak = const Value.absent(),
    this.galat = const Value.absent(),
    this.rowid = const Value.absent(),
  });
  TabelLogSinkronCompanion.insert({
    required String id,
    required DateTime mulai,
    required DateTime selesai,
    required bool berhasil,
    required int terkirim,
    required int ditarik,
    required int ditolak,
    this.galat = const Value.absent(),
    this.rowid = const Value.absent(),
  }) : id = Value(id),
       mulai = Value(mulai),
       selesai = Value(selesai),
       berhasil = Value(berhasil),
       terkirim = Value(terkirim),
       ditarik = Value(ditarik),
       ditolak = Value(ditolak);
  static Insertable<BarisLogSinkron> custom({
    Expression<String>? id,
    Expression<DateTime>? mulai,
    Expression<DateTime>? selesai,
    Expression<bool>? berhasil,
    Expression<int>? terkirim,
    Expression<int>? ditarik,
    Expression<int>? ditolak,
    Expression<String>? galat,
    Expression<int>? rowid,
  }) {
    return RawValuesInsertable({
      if (id != null) 'id': id,
      if (mulai != null) 'mulai': mulai,
      if (selesai != null) 'selesai': selesai,
      if (berhasil != null) 'berhasil': berhasil,
      if (terkirim != null) 'terkirim': terkirim,
      if (ditarik != null) 'ditarik': ditarik,
      if (ditolak != null) 'ditolak': ditolak,
      if (galat != null) 'galat': galat,
      if (rowid != null) 'rowid': rowid,
    });
  }

  TabelLogSinkronCompanion copyWith({
    Value<String>? id,
    Value<DateTime>? mulai,
    Value<DateTime>? selesai,
    Value<bool>? berhasil,
    Value<int>? terkirim,
    Value<int>? ditarik,
    Value<int>? ditolak,
    Value<String?>? galat,
    Value<int>? rowid,
  }) {
    return TabelLogSinkronCompanion(
      id: id ?? this.id,
      mulai: mulai ?? this.mulai,
      selesai: selesai ?? this.selesai,
      berhasil: berhasil ?? this.berhasil,
      terkirim: terkirim ?? this.terkirim,
      ditarik: ditarik ?? this.ditarik,
      ditolak: ditolak ?? this.ditolak,
      galat: galat ?? this.galat,
      rowid: rowid ?? this.rowid,
    );
  }

  @override
  Map<String, Expression> toColumns(bool nullToAbsent) {
    final map = <String, Expression>{};
    if (id.present) {
      map['id'] = Variable<String>(id.value);
    }
    if (mulai.present) {
      map['mulai'] = Variable<DateTime>(mulai.value);
    }
    if (selesai.present) {
      map['selesai'] = Variable<DateTime>(selesai.value);
    }
    if (berhasil.present) {
      map['berhasil'] = Variable<bool>(berhasil.value);
    }
    if (terkirim.present) {
      map['terkirim'] = Variable<int>(terkirim.value);
    }
    if (ditarik.present) {
      map['ditarik'] = Variable<int>(ditarik.value);
    }
    if (ditolak.present) {
      map['ditolak'] = Variable<int>(ditolak.value);
    }
    if (galat.present) {
      map['galat'] = Variable<String>(galat.value);
    }
    if (rowid.present) {
      map['rowid'] = Variable<int>(rowid.value);
    }
    return map;
  }

  @override
  String toString() {
    return (StringBuffer('TabelLogSinkronCompanion(')
          ..write('id: $id, ')
          ..write('mulai: $mulai, ')
          ..write('selesai: $selesai, ')
          ..write('berhasil: $berhasil, ')
          ..write('terkirim: $terkirim, ')
          ..write('ditarik: $ditarik, ')
          ..write('ditolak: $ditolak, ')
          ..write('galat: $galat, ')
          ..write('rowid: $rowid')
          ..write(')'))
        .toString();
  }
}

class $TabelMetaTable extends TabelMeta
    with TableInfo<$TabelMetaTable, BarisMeta> {
  @override
  final GeneratedDatabase attachedDatabase;
  final String? _alias;
  $TabelMetaTable(this.attachedDatabase, [this._alias]);
  static const VerificationMeta _kunciMeta = const VerificationMeta('kunci');
  @override
  late final GeneratedColumn<String> kunci = GeneratedColumn<String>(
    'kunci',
    aliasedName,
    false,
    type: DriftSqlType.string,
    requiredDuringInsert: true,
  );
  static const VerificationMeta _nilaiMeta = const VerificationMeta('nilai');
  @override
  late final GeneratedColumn<String> nilai = GeneratedColumn<String>(
    'nilai',
    aliasedName,
    false,
    type: DriftSqlType.string,
    requiredDuringInsert: true,
  );
  @override
  List<GeneratedColumn> get $columns => [kunci, nilai];
  @override
  String get aliasedName => _alias ?? actualTableName;
  @override
  String get actualTableName => $name;
  static const String $name = 'meta';
  @override
  VerificationContext validateIntegrity(
    Insertable<BarisMeta> instance, {
    bool isInserting = false,
  }) {
    final context = VerificationContext();
    final data = instance.toColumns(true);
    if (data.containsKey('kunci')) {
      context.handle(
        _kunciMeta,
        kunci.isAcceptableOrUnknown(data['kunci']!, _kunciMeta),
      );
    } else if (isInserting) {
      context.missing(_kunciMeta);
    }
    if (data.containsKey('nilai')) {
      context.handle(
        _nilaiMeta,
        nilai.isAcceptableOrUnknown(data['nilai']!, _nilaiMeta),
      );
    } else if (isInserting) {
      context.missing(_nilaiMeta);
    }
    return context;
  }

  @override
  Set<GeneratedColumn> get $primaryKey => {kunci};
  @override
  BarisMeta map(Map<String, dynamic> data, {String? tablePrefix}) {
    final effectivePrefix = tablePrefix != null ? '$tablePrefix.' : '';
    return BarisMeta(
      kunci: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}kunci'],
      )!,
      nilai: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}nilai'],
      )!,
    );
  }

  @override
  $TabelMetaTable createAlias(String alias) {
    return $TabelMetaTable(attachedDatabase, alias);
  }
}

class BarisMeta extends DataClass implements Insertable<BarisMeta> {
  final String kunci;
  final String nilai;
  const BarisMeta({required this.kunci, required this.nilai});
  @override
  Map<String, Expression> toColumns(bool nullToAbsent) {
    final map = <String, Expression>{};
    map['kunci'] = Variable<String>(kunci);
    map['nilai'] = Variable<String>(nilai);
    return map;
  }

  TabelMetaCompanion toCompanion(bool nullToAbsent) {
    return TabelMetaCompanion(kunci: Value(kunci), nilai: Value(nilai));
  }

  factory BarisMeta.fromJson(
    Map<String, dynamic> json, {
    ValueSerializer? serializer,
  }) {
    serializer ??= driftRuntimeOptions.defaultSerializer;
    return BarisMeta(
      kunci: serializer.fromJson<String>(json['kunci']),
      nilai: serializer.fromJson<String>(json['nilai']),
    );
  }
  @override
  Map<String, dynamic> toJson({ValueSerializer? serializer}) {
    serializer ??= driftRuntimeOptions.defaultSerializer;
    return <String, dynamic>{
      'kunci': serializer.toJson<String>(kunci),
      'nilai': serializer.toJson<String>(nilai),
    };
  }

  BarisMeta copyWith({String? kunci, String? nilai}) =>
      BarisMeta(kunci: kunci ?? this.kunci, nilai: nilai ?? this.nilai);
  BarisMeta copyWithCompanion(TabelMetaCompanion data) {
    return BarisMeta(
      kunci: data.kunci.present ? data.kunci.value : this.kunci,
      nilai: data.nilai.present ? data.nilai.value : this.nilai,
    );
  }

  @override
  String toString() {
    return (StringBuffer('BarisMeta(')
          ..write('kunci: $kunci, ')
          ..write('nilai: $nilai')
          ..write(')'))
        .toString();
  }

  @override
  int get hashCode => Object.hash(kunci, nilai);
  @override
  bool operator ==(Object other) =>
      identical(this, other) ||
      (other is BarisMeta &&
          other.kunci == this.kunci &&
          other.nilai == this.nilai);
}

class TabelMetaCompanion extends UpdateCompanion<BarisMeta> {
  final Value<String> kunci;
  final Value<String> nilai;
  final Value<int> rowid;
  const TabelMetaCompanion({
    this.kunci = const Value.absent(),
    this.nilai = const Value.absent(),
    this.rowid = const Value.absent(),
  });
  TabelMetaCompanion.insert({
    required String kunci,
    required String nilai,
    this.rowid = const Value.absent(),
  }) : kunci = Value(kunci),
       nilai = Value(nilai);
  static Insertable<BarisMeta> custom({
    Expression<String>? kunci,
    Expression<String>? nilai,
    Expression<int>? rowid,
  }) {
    return RawValuesInsertable({
      if (kunci != null) 'kunci': kunci,
      if (nilai != null) 'nilai': nilai,
      if (rowid != null) 'rowid': rowid,
    });
  }

  TabelMetaCompanion copyWith({
    Value<String>? kunci,
    Value<String>? nilai,
    Value<int>? rowid,
  }) {
    return TabelMetaCompanion(
      kunci: kunci ?? this.kunci,
      nilai: nilai ?? this.nilai,
      rowid: rowid ?? this.rowid,
    );
  }

  @override
  Map<String, Expression> toColumns(bool nullToAbsent) {
    final map = <String, Expression>{};
    if (kunci.present) {
      map['kunci'] = Variable<String>(kunci.value);
    }
    if (nilai.present) {
      map['nilai'] = Variable<String>(nilai.value);
    }
    if (rowid.present) {
      map['rowid'] = Variable<int>(rowid.value);
    }
    return map;
  }

  @override
  String toString() {
    return (StringBuffer('TabelMetaCompanion(')
          ..write('kunci: $kunci, ')
          ..write('nilai: $nilai, ')
          ..write('rowid: $rowid')
          ..write(')'))
        .toString();
  }
}

abstract class _$BasisData extends GeneratedDatabase {
  _$BasisData(QueryExecutor e) : super(e);
  $BasisDataManager get managers => $BasisDataManager(this);
  late final $TabelGudangTable tabelGudang = $TabelGudangTable(this);
  late final $TabelKomoditasTable tabelKomoditas = $TabelKomoditasTable(this);
  late final $TabelPetaniTable tabelPetani = $TabelPetaniTable(this);
  late final $TabelLahanTable tabelLahan = $TabelLahanTable(this);
  late final $TabelPembelianTable tabelPembelian = $TabelPembelianTable(this);
  late final $TabelPembatalanTable tabelPembatalan = $TabelPembatalanTable(
    this,
  );
  late final $TabelPenerimaanTable tabelPenerimaan = $TabelPenerimaanTable(
    this,
  );
  late final $TabelMutasiStokTable tabelMutasiStok = $TabelMutasiStokTable(
    this,
  );
  late final $TabelOpnameTable tabelOpname = $TabelOpnameTable(this);
  late final $TabelStandarGradeTable tabelStandarGrade =
      $TabelStandarGradeTable(this);
  late final $TabelHargaTable tabelHarga = $TabelHargaTable(this);
  late final $TabelFotoTable tabelFoto = $TabelFotoTable(this);
  late final $TabelUjiSilangTable tabelUjiSilang = $TabelUjiSilangTable(this);
  late final $TabelSlipTable tabelSlip = $TabelSlipTable(this);
  late final $TabelStatusBayarTable tabelStatusBayar = $TabelStatusBayarTable(
    this,
  );
  late final $TabelBatchTable tabelBatch = $TabelBatchTable(this);
  late final $TabelAnggotaBatchTable tabelAnggotaBatch =
      $TabelAnggotaBatchTable(this);
  late final $TabelPengirimanTable tabelPengiriman = $TabelPengirimanTable(
    this,
  );
  late final $TabelKirimBatchTable tabelKirimBatch = $TabelKirimBatchTable(
    this,
  );
  late final $TabelHasilPembeliTable tabelHasilPembeli =
      $TabelHasilPembeliTable(this);
  late final $TabelUjiTelusurTable tabelUjiTelusur = $TabelUjiTelusurTable(
    this,
  );
  late final $TabelAuditTable tabelAudit = $TabelAuditTable(this);
  late final $TabelOutboxTable tabelOutbox = $TabelOutboxTable(this);
  late final $TabelLogSinkronTable tabelLogSinkron = $TabelLogSinkronTable(
    this,
  );
  late final $TabelMetaTable tabelMeta = $TabelMetaTable(this);
  @override
  Iterable<TableInfo<Table, Object?>> get allTables =>
      allSchemaEntities.whereType<TableInfo<Table, Object?>>();
  @override
  List<DatabaseSchemaEntity> get allSchemaEntities => [
    tabelGudang,
    tabelKomoditas,
    tabelPetani,
    tabelLahan,
    tabelPembelian,
    tabelPembatalan,
    tabelPenerimaan,
    tabelMutasiStok,
    tabelOpname,
    tabelStandarGrade,
    tabelHarga,
    tabelFoto,
    tabelUjiSilang,
    tabelSlip,
    tabelStatusBayar,
    tabelBatch,
    tabelAnggotaBatch,
    tabelPengiriman,
    tabelKirimBatch,
    tabelHasilPembeli,
    tabelUjiTelusur,
    tabelAudit,
    tabelOutbox,
    tabelLogSinkron,
    tabelMeta,
  ];
}

typedef $$TabelGudangTableCreateCompanionBuilder =
    TabelGudangCompanion Function({
      required String id,
      required String nama,
      required String kecamatan,
      Value<int> rowid,
    });
typedef $$TabelGudangTableUpdateCompanionBuilder =
    TabelGudangCompanion Function({
      Value<String> id,
      Value<String> nama,
      Value<String> kecamatan,
      Value<int> rowid,
    });

class $$TabelGudangTableFilterComposer
    extends Composer<_$BasisData, $TabelGudangTable> {
  $$TabelGudangTableFilterComposer({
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

  ColumnFilters<String> get nama => $composableBuilder(
    column: $table.nama,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<String> get kecamatan => $composableBuilder(
    column: $table.kecamatan,
    builder: (column) => ColumnFilters(column),
  );
}

class $$TabelGudangTableOrderingComposer
    extends Composer<_$BasisData, $TabelGudangTable> {
  $$TabelGudangTableOrderingComposer({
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

  ColumnOrderings<String> get nama => $composableBuilder(
    column: $table.nama,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get kecamatan => $composableBuilder(
    column: $table.kecamatan,
    builder: (column) => ColumnOrderings(column),
  );
}

class $$TabelGudangTableAnnotationComposer
    extends Composer<_$BasisData, $TabelGudangTable> {
  $$TabelGudangTableAnnotationComposer({
    required super.$db,
    required super.$table,
    super.joinBuilder,
    super.$addJoinBuilderToRootComposer,
    super.$removeJoinBuilderFromRootComposer,
  });
  GeneratedColumn<String> get id =>
      $composableBuilder(column: $table.id, builder: (column) => column);

  GeneratedColumn<String> get nama =>
      $composableBuilder(column: $table.nama, builder: (column) => column);

  GeneratedColumn<String> get kecamatan =>
      $composableBuilder(column: $table.kecamatan, builder: (column) => column);
}

class $$TabelGudangTableTableManager
    extends
        RootTableManager<
          _$BasisData,
          $TabelGudangTable,
          BarisGudang,
          $$TabelGudangTableFilterComposer,
          $$TabelGudangTableOrderingComposer,
          $$TabelGudangTableAnnotationComposer,
          $$TabelGudangTableCreateCompanionBuilder,
          $$TabelGudangTableUpdateCompanionBuilder,
          (
            BarisGudang,
            BaseReferences<_$BasisData, $TabelGudangTable, BarisGudang>,
          ),
          BarisGudang,
          PrefetchHooks Function()
        > {
  $$TabelGudangTableTableManager(_$BasisData db, $TabelGudangTable table)
    : super(
        TableManagerState(
          db: db,
          table: table,
          createFilteringComposer: () =>
              $$TabelGudangTableFilterComposer($db: db, $table: table),
          createOrderingComposer: () =>
              $$TabelGudangTableOrderingComposer($db: db, $table: table),
          createComputedFieldComposer: () =>
              $$TabelGudangTableAnnotationComposer($db: db, $table: table),
          updateCompanionCallback:
              ({
                Value<String> id = const Value.absent(),
                Value<String> nama = const Value.absent(),
                Value<String> kecamatan = const Value.absent(),
                Value<int> rowid = const Value.absent(),
              }) => TabelGudangCompanion(
                id: id,
                nama: nama,
                kecamatan: kecamatan,
                rowid: rowid,
              ),
          createCompanionCallback:
              ({
                required String id,
                required String nama,
                required String kecamatan,
                Value<int> rowid = const Value.absent(),
              }) => TabelGudangCompanion.insert(
                id: id,
                nama: nama,
                kecamatan: kecamatan,
                rowid: rowid,
              ),
          withReferenceMapper: (p0) => p0
              .map((e) => (e.readTable(table), BaseReferences(db, table, e)))
              .toList(),
          prefetchHooksCallback: null,
        ),
      );
}

typedef $$TabelGudangTableProcessedTableManager =
    ProcessedTableManager<
      _$BasisData,
      $TabelGudangTable,
      BarisGudang,
      $$TabelGudangTableFilterComposer,
      $$TabelGudangTableOrderingComposer,
      $$TabelGudangTableAnnotationComposer,
      $$TabelGudangTableCreateCompanionBuilder,
      $$TabelGudangTableUpdateCompanionBuilder,
      (
        BarisGudang,
        BaseReferences<_$BasisData, $TabelGudangTable, BarisGudang>,
      ),
      BarisGudang,
      PrefetchHooks Function()
    >;
typedef $$TabelKomoditasTableCreateCompanionBuilder =
    TabelKomoditasCompanion Function({
      required String id,
      required String nama,
      Value<double> beratMinKg,
      Value<double> beratMaksKg,
      Value<int> hargaMin,
      Value<int> hargaMaks,
      Value<int> rowid,
    });
typedef $$TabelKomoditasTableUpdateCompanionBuilder =
    TabelKomoditasCompanion Function({
      Value<String> id,
      Value<String> nama,
      Value<double> beratMinKg,
      Value<double> beratMaksKg,
      Value<int> hargaMin,
      Value<int> hargaMaks,
      Value<int> rowid,
    });

class $$TabelKomoditasTableFilterComposer
    extends Composer<_$BasisData, $TabelKomoditasTable> {
  $$TabelKomoditasTableFilterComposer({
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

  ColumnFilters<String> get nama => $composableBuilder(
    column: $table.nama,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<double> get beratMinKg => $composableBuilder(
    column: $table.beratMinKg,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<double> get beratMaksKg => $composableBuilder(
    column: $table.beratMaksKg,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<int> get hargaMin => $composableBuilder(
    column: $table.hargaMin,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<int> get hargaMaks => $composableBuilder(
    column: $table.hargaMaks,
    builder: (column) => ColumnFilters(column),
  );
}

class $$TabelKomoditasTableOrderingComposer
    extends Composer<_$BasisData, $TabelKomoditasTable> {
  $$TabelKomoditasTableOrderingComposer({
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

  ColumnOrderings<String> get nama => $composableBuilder(
    column: $table.nama,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<double> get beratMinKg => $composableBuilder(
    column: $table.beratMinKg,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<double> get beratMaksKg => $composableBuilder(
    column: $table.beratMaksKg,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<int> get hargaMin => $composableBuilder(
    column: $table.hargaMin,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<int> get hargaMaks => $composableBuilder(
    column: $table.hargaMaks,
    builder: (column) => ColumnOrderings(column),
  );
}

class $$TabelKomoditasTableAnnotationComposer
    extends Composer<_$BasisData, $TabelKomoditasTable> {
  $$TabelKomoditasTableAnnotationComposer({
    required super.$db,
    required super.$table,
    super.joinBuilder,
    super.$addJoinBuilderToRootComposer,
    super.$removeJoinBuilderFromRootComposer,
  });
  GeneratedColumn<String> get id =>
      $composableBuilder(column: $table.id, builder: (column) => column);

  GeneratedColumn<String> get nama =>
      $composableBuilder(column: $table.nama, builder: (column) => column);

  GeneratedColumn<double> get beratMinKg => $composableBuilder(
    column: $table.beratMinKg,
    builder: (column) => column,
  );

  GeneratedColumn<double> get beratMaksKg => $composableBuilder(
    column: $table.beratMaksKg,
    builder: (column) => column,
  );

  GeneratedColumn<int> get hargaMin =>
      $composableBuilder(column: $table.hargaMin, builder: (column) => column);

  GeneratedColumn<int> get hargaMaks =>
      $composableBuilder(column: $table.hargaMaks, builder: (column) => column);
}

class $$TabelKomoditasTableTableManager
    extends
        RootTableManager<
          _$BasisData,
          $TabelKomoditasTable,
          BarisKomoditas,
          $$TabelKomoditasTableFilterComposer,
          $$TabelKomoditasTableOrderingComposer,
          $$TabelKomoditasTableAnnotationComposer,
          $$TabelKomoditasTableCreateCompanionBuilder,
          $$TabelKomoditasTableUpdateCompanionBuilder,
          (
            BarisKomoditas,
            BaseReferences<_$BasisData, $TabelKomoditasTable, BarisKomoditas>,
          ),
          BarisKomoditas,
          PrefetchHooks Function()
        > {
  $$TabelKomoditasTableTableManager(_$BasisData db, $TabelKomoditasTable table)
    : super(
        TableManagerState(
          db: db,
          table: table,
          createFilteringComposer: () =>
              $$TabelKomoditasTableFilterComposer($db: db, $table: table),
          createOrderingComposer: () =>
              $$TabelKomoditasTableOrderingComposer($db: db, $table: table),
          createComputedFieldComposer: () =>
              $$TabelKomoditasTableAnnotationComposer($db: db, $table: table),
          updateCompanionCallback:
              ({
                Value<String> id = const Value.absent(),
                Value<String> nama = const Value.absent(),
                Value<double> beratMinKg = const Value.absent(),
                Value<double> beratMaksKg = const Value.absent(),
                Value<int> hargaMin = const Value.absent(),
                Value<int> hargaMaks = const Value.absent(),
                Value<int> rowid = const Value.absent(),
              }) => TabelKomoditasCompanion(
                id: id,
                nama: nama,
                beratMinKg: beratMinKg,
                beratMaksKg: beratMaksKg,
                hargaMin: hargaMin,
                hargaMaks: hargaMaks,
                rowid: rowid,
              ),
          createCompanionCallback:
              ({
                required String id,
                required String nama,
                Value<double> beratMinKg = const Value.absent(),
                Value<double> beratMaksKg = const Value.absent(),
                Value<int> hargaMin = const Value.absent(),
                Value<int> hargaMaks = const Value.absent(),
                Value<int> rowid = const Value.absent(),
              }) => TabelKomoditasCompanion.insert(
                id: id,
                nama: nama,
                beratMinKg: beratMinKg,
                beratMaksKg: beratMaksKg,
                hargaMin: hargaMin,
                hargaMaks: hargaMaks,
                rowid: rowid,
              ),
          withReferenceMapper: (p0) => p0
              .map((e) => (e.readTable(table), BaseReferences(db, table, e)))
              .toList(),
          prefetchHooksCallback: null,
        ),
      );
}

typedef $$TabelKomoditasTableProcessedTableManager =
    ProcessedTableManager<
      _$BasisData,
      $TabelKomoditasTable,
      BarisKomoditas,
      $$TabelKomoditasTableFilterComposer,
      $$TabelKomoditasTableOrderingComposer,
      $$TabelKomoditasTableAnnotationComposer,
      $$TabelKomoditasTableCreateCompanionBuilder,
      $$TabelKomoditasTableUpdateCompanionBuilder,
      (
        BarisKomoditas,
        BaseReferences<_$BasisData, $TabelKomoditasTable, BarisKomoditas>,
      ),
      BarisKomoditas,
      PrefetchHooks Function()
    >;
typedef $$TabelPetaniTableCreateCompanionBuilder =
    TabelPetaniCompanion Function({
      required String kecamatan,
      required DateTime diubahPada,
      required String diubahOleh,
      Value<int?> seqServer,
      required String id,
      required String kode,
      required String nama,
      Value<String?> nikSandi,
      Value<String?> nikIndeks,
      Value<String?> teleponSandi,
      Value<String?> bank,
      Value<String?> rekeningSandi,
      Value<String?> namaRekening,
      required String desa,
      Value<String?> kelompokTani,
      required bool persetujuanData,
      Value<DateTime?> persetujuanPada,
      Value<bool> aktif,
      Value<int> rowid,
    });
typedef $$TabelPetaniTableUpdateCompanionBuilder =
    TabelPetaniCompanion Function({
      Value<String> kecamatan,
      Value<DateTime> diubahPada,
      Value<String> diubahOleh,
      Value<int?> seqServer,
      Value<String> id,
      Value<String> kode,
      Value<String> nama,
      Value<String?> nikSandi,
      Value<String?> nikIndeks,
      Value<String?> teleponSandi,
      Value<String?> bank,
      Value<String?> rekeningSandi,
      Value<String?> namaRekening,
      Value<String> desa,
      Value<String?> kelompokTani,
      Value<bool> persetujuanData,
      Value<DateTime?> persetujuanPada,
      Value<bool> aktif,
      Value<int> rowid,
    });

class $$TabelPetaniTableFilterComposer
    extends Composer<_$BasisData, $TabelPetaniTable> {
  $$TabelPetaniTableFilterComposer({
    required super.$db,
    required super.$table,
    super.joinBuilder,
    super.$addJoinBuilderToRootComposer,
    super.$removeJoinBuilderFromRootComposer,
  });
  ColumnFilters<String> get kecamatan => $composableBuilder(
    column: $table.kecamatan,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<DateTime> get diubahPada => $composableBuilder(
    column: $table.diubahPada,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<String> get diubahOleh => $composableBuilder(
    column: $table.diubahOleh,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<int> get seqServer => $composableBuilder(
    column: $table.seqServer,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<String> get id => $composableBuilder(
    column: $table.id,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<String> get kode => $composableBuilder(
    column: $table.kode,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<String> get nama => $composableBuilder(
    column: $table.nama,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<String> get nikSandi => $composableBuilder(
    column: $table.nikSandi,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<String> get nikIndeks => $composableBuilder(
    column: $table.nikIndeks,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<String> get teleponSandi => $composableBuilder(
    column: $table.teleponSandi,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<String> get bank => $composableBuilder(
    column: $table.bank,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<String> get rekeningSandi => $composableBuilder(
    column: $table.rekeningSandi,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<String> get namaRekening => $composableBuilder(
    column: $table.namaRekening,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<String> get desa => $composableBuilder(
    column: $table.desa,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<String> get kelompokTani => $composableBuilder(
    column: $table.kelompokTani,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<bool> get persetujuanData => $composableBuilder(
    column: $table.persetujuanData,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<DateTime> get persetujuanPada => $composableBuilder(
    column: $table.persetujuanPada,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<bool> get aktif => $composableBuilder(
    column: $table.aktif,
    builder: (column) => ColumnFilters(column),
  );
}

class $$TabelPetaniTableOrderingComposer
    extends Composer<_$BasisData, $TabelPetaniTable> {
  $$TabelPetaniTableOrderingComposer({
    required super.$db,
    required super.$table,
    super.joinBuilder,
    super.$addJoinBuilderToRootComposer,
    super.$removeJoinBuilderFromRootComposer,
  });
  ColumnOrderings<String> get kecamatan => $composableBuilder(
    column: $table.kecamatan,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<DateTime> get diubahPada => $composableBuilder(
    column: $table.diubahPada,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get diubahOleh => $composableBuilder(
    column: $table.diubahOleh,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<int> get seqServer => $composableBuilder(
    column: $table.seqServer,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get id => $composableBuilder(
    column: $table.id,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get kode => $composableBuilder(
    column: $table.kode,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get nama => $composableBuilder(
    column: $table.nama,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get nikSandi => $composableBuilder(
    column: $table.nikSandi,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get nikIndeks => $composableBuilder(
    column: $table.nikIndeks,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get teleponSandi => $composableBuilder(
    column: $table.teleponSandi,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get bank => $composableBuilder(
    column: $table.bank,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get rekeningSandi => $composableBuilder(
    column: $table.rekeningSandi,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get namaRekening => $composableBuilder(
    column: $table.namaRekening,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get desa => $composableBuilder(
    column: $table.desa,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get kelompokTani => $composableBuilder(
    column: $table.kelompokTani,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<bool> get persetujuanData => $composableBuilder(
    column: $table.persetujuanData,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<DateTime> get persetujuanPada => $composableBuilder(
    column: $table.persetujuanPada,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<bool> get aktif => $composableBuilder(
    column: $table.aktif,
    builder: (column) => ColumnOrderings(column),
  );
}

class $$TabelPetaniTableAnnotationComposer
    extends Composer<_$BasisData, $TabelPetaniTable> {
  $$TabelPetaniTableAnnotationComposer({
    required super.$db,
    required super.$table,
    super.joinBuilder,
    super.$addJoinBuilderToRootComposer,
    super.$removeJoinBuilderFromRootComposer,
  });
  GeneratedColumn<String> get kecamatan =>
      $composableBuilder(column: $table.kecamatan, builder: (column) => column);

  GeneratedColumn<DateTime> get diubahPada => $composableBuilder(
    column: $table.diubahPada,
    builder: (column) => column,
  );

  GeneratedColumn<String> get diubahOleh => $composableBuilder(
    column: $table.diubahOleh,
    builder: (column) => column,
  );

  GeneratedColumn<int> get seqServer =>
      $composableBuilder(column: $table.seqServer, builder: (column) => column);

  GeneratedColumn<String> get id =>
      $composableBuilder(column: $table.id, builder: (column) => column);

  GeneratedColumn<String> get kode =>
      $composableBuilder(column: $table.kode, builder: (column) => column);

  GeneratedColumn<String> get nama =>
      $composableBuilder(column: $table.nama, builder: (column) => column);

  GeneratedColumn<String> get nikSandi =>
      $composableBuilder(column: $table.nikSandi, builder: (column) => column);

  GeneratedColumn<String> get nikIndeks =>
      $composableBuilder(column: $table.nikIndeks, builder: (column) => column);

  GeneratedColumn<String> get teleponSandi => $composableBuilder(
    column: $table.teleponSandi,
    builder: (column) => column,
  );

  GeneratedColumn<String> get bank =>
      $composableBuilder(column: $table.bank, builder: (column) => column);

  GeneratedColumn<String> get rekeningSandi => $composableBuilder(
    column: $table.rekeningSandi,
    builder: (column) => column,
  );

  GeneratedColumn<String> get namaRekening => $composableBuilder(
    column: $table.namaRekening,
    builder: (column) => column,
  );

  GeneratedColumn<String> get desa =>
      $composableBuilder(column: $table.desa, builder: (column) => column);

  GeneratedColumn<String> get kelompokTani => $composableBuilder(
    column: $table.kelompokTani,
    builder: (column) => column,
  );

  GeneratedColumn<bool> get persetujuanData => $composableBuilder(
    column: $table.persetujuanData,
    builder: (column) => column,
  );

  GeneratedColumn<DateTime> get persetujuanPada => $composableBuilder(
    column: $table.persetujuanPada,
    builder: (column) => column,
  );

  GeneratedColumn<bool> get aktif =>
      $composableBuilder(column: $table.aktif, builder: (column) => column);
}

class $$TabelPetaniTableTableManager
    extends
        RootTableManager<
          _$BasisData,
          $TabelPetaniTable,
          BarisPetani,
          $$TabelPetaniTableFilterComposer,
          $$TabelPetaniTableOrderingComposer,
          $$TabelPetaniTableAnnotationComposer,
          $$TabelPetaniTableCreateCompanionBuilder,
          $$TabelPetaniTableUpdateCompanionBuilder,
          (
            BarisPetani,
            BaseReferences<_$BasisData, $TabelPetaniTable, BarisPetani>,
          ),
          BarisPetani,
          PrefetchHooks Function()
        > {
  $$TabelPetaniTableTableManager(_$BasisData db, $TabelPetaniTable table)
    : super(
        TableManagerState(
          db: db,
          table: table,
          createFilteringComposer: () =>
              $$TabelPetaniTableFilterComposer($db: db, $table: table),
          createOrderingComposer: () =>
              $$TabelPetaniTableOrderingComposer($db: db, $table: table),
          createComputedFieldComposer: () =>
              $$TabelPetaniTableAnnotationComposer($db: db, $table: table),
          updateCompanionCallback:
              ({
                Value<String> kecamatan = const Value.absent(),
                Value<DateTime> diubahPada = const Value.absent(),
                Value<String> diubahOleh = const Value.absent(),
                Value<int?> seqServer = const Value.absent(),
                Value<String> id = const Value.absent(),
                Value<String> kode = const Value.absent(),
                Value<String> nama = const Value.absent(),
                Value<String?> nikSandi = const Value.absent(),
                Value<String?> nikIndeks = const Value.absent(),
                Value<String?> teleponSandi = const Value.absent(),
                Value<String?> bank = const Value.absent(),
                Value<String?> rekeningSandi = const Value.absent(),
                Value<String?> namaRekening = const Value.absent(),
                Value<String> desa = const Value.absent(),
                Value<String?> kelompokTani = const Value.absent(),
                Value<bool> persetujuanData = const Value.absent(),
                Value<DateTime?> persetujuanPada = const Value.absent(),
                Value<bool> aktif = const Value.absent(),
                Value<int> rowid = const Value.absent(),
              }) => TabelPetaniCompanion(
                kecamatan: kecamatan,
                diubahPada: diubahPada,
                diubahOleh: diubahOleh,
                seqServer: seqServer,
                id: id,
                kode: kode,
                nama: nama,
                nikSandi: nikSandi,
                nikIndeks: nikIndeks,
                teleponSandi: teleponSandi,
                bank: bank,
                rekeningSandi: rekeningSandi,
                namaRekening: namaRekening,
                desa: desa,
                kelompokTani: kelompokTani,
                persetujuanData: persetujuanData,
                persetujuanPada: persetujuanPada,
                aktif: aktif,
                rowid: rowid,
              ),
          createCompanionCallback:
              ({
                required String kecamatan,
                required DateTime diubahPada,
                required String diubahOleh,
                Value<int?> seqServer = const Value.absent(),
                required String id,
                required String kode,
                required String nama,
                Value<String?> nikSandi = const Value.absent(),
                Value<String?> nikIndeks = const Value.absent(),
                Value<String?> teleponSandi = const Value.absent(),
                Value<String?> bank = const Value.absent(),
                Value<String?> rekeningSandi = const Value.absent(),
                Value<String?> namaRekening = const Value.absent(),
                required String desa,
                Value<String?> kelompokTani = const Value.absent(),
                required bool persetujuanData,
                Value<DateTime?> persetujuanPada = const Value.absent(),
                Value<bool> aktif = const Value.absent(),
                Value<int> rowid = const Value.absent(),
              }) => TabelPetaniCompanion.insert(
                kecamatan: kecamatan,
                diubahPada: diubahPada,
                diubahOleh: diubahOleh,
                seqServer: seqServer,
                id: id,
                kode: kode,
                nama: nama,
                nikSandi: nikSandi,
                nikIndeks: nikIndeks,
                teleponSandi: teleponSandi,
                bank: bank,
                rekeningSandi: rekeningSandi,
                namaRekening: namaRekening,
                desa: desa,
                kelompokTani: kelompokTani,
                persetujuanData: persetujuanData,
                persetujuanPada: persetujuanPada,
                aktif: aktif,
                rowid: rowid,
              ),
          withReferenceMapper: (p0) => p0
              .map((e) => (e.readTable(table), BaseReferences(db, table, e)))
              .toList(),
          prefetchHooksCallback: null,
        ),
      );
}

typedef $$TabelPetaniTableProcessedTableManager =
    ProcessedTableManager<
      _$BasisData,
      $TabelPetaniTable,
      BarisPetani,
      $$TabelPetaniTableFilterComposer,
      $$TabelPetaniTableOrderingComposer,
      $$TabelPetaniTableAnnotationComposer,
      $$TabelPetaniTableCreateCompanionBuilder,
      $$TabelPetaniTableUpdateCompanionBuilder,
      (
        BarisPetani,
        BaseReferences<_$BasisData, $TabelPetaniTable, BarisPetani>,
      ),
      BarisPetani,
      PrefetchHooks Function()
    >;
typedef $$TabelLahanTableCreateCompanionBuilder =
    TabelLahanCompanion Function({
      required String kecamatan,
      required DateTime diubahPada,
      required String diubahOleh,
      Value<int?> seqServer,
      required String id,
      required String petaniId,
      required String nama,
      required String desa,
      required double luasHa,
      required String komoditas,
      Value<int?> jumlahPohon,
      Value<bool> aktif,
      Value<int> rowid,
    });
typedef $$TabelLahanTableUpdateCompanionBuilder =
    TabelLahanCompanion Function({
      Value<String> kecamatan,
      Value<DateTime> diubahPada,
      Value<String> diubahOleh,
      Value<int?> seqServer,
      Value<String> id,
      Value<String> petaniId,
      Value<String> nama,
      Value<String> desa,
      Value<double> luasHa,
      Value<String> komoditas,
      Value<int?> jumlahPohon,
      Value<bool> aktif,
      Value<int> rowid,
    });

class $$TabelLahanTableFilterComposer
    extends Composer<_$BasisData, $TabelLahanTable> {
  $$TabelLahanTableFilterComposer({
    required super.$db,
    required super.$table,
    super.joinBuilder,
    super.$addJoinBuilderToRootComposer,
    super.$removeJoinBuilderFromRootComposer,
  });
  ColumnFilters<String> get kecamatan => $composableBuilder(
    column: $table.kecamatan,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<DateTime> get diubahPada => $composableBuilder(
    column: $table.diubahPada,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<String> get diubahOleh => $composableBuilder(
    column: $table.diubahOleh,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<int> get seqServer => $composableBuilder(
    column: $table.seqServer,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<String> get id => $composableBuilder(
    column: $table.id,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<String> get petaniId => $composableBuilder(
    column: $table.petaniId,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<String> get nama => $composableBuilder(
    column: $table.nama,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<String> get desa => $composableBuilder(
    column: $table.desa,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<double> get luasHa => $composableBuilder(
    column: $table.luasHa,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<String> get komoditas => $composableBuilder(
    column: $table.komoditas,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<int> get jumlahPohon => $composableBuilder(
    column: $table.jumlahPohon,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<bool> get aktif => $composableBuilder(
    column: $table.aktif,
    builder: (column) => ColumnFilters(column),
  );
}

class $$TabelLahanTableOrderingComposer
    extends Composer<_$BasisData, $TabelLahanTable> {
  $$TabelLahanTableOrderingComposer({
    required super.$db,
    required super.$table,
    super.joinBuilder,
    super.$addJoinBuilderToRootComposer,
    super.$removeJoinBuilderFromRootComposer,
  });
  ColumnOrderings<String> get kecamatan => $composableBuilder(
    column: $table.kecamatan,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<DateTime> get diubahPada => $composableBuilder(
    column: $table.diubahPada,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get diubahOleh => $composableBuilder(
    column: $table.diubahOleh,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<int> get seqServer => $composableBuilder(
    column: $table.seqServer,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get id => $composableBuilder(
    column: $table.id,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get petaniId => $composableBuilder(
    column: $table.petaniId,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get nama => $composableBuilder(
    column: $table.nama,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get desa => $composableBuilder(
    column: $table.desa,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<double> get luasHa => $composableBuilder(
    column: $table.luasHa,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get komoditas => $composableBuilder(
    column: $table.komoditas,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<int> get jumlahPohon => $composableBuilder(
    column: $table.jumlahPohon,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<bool> get aktif => $composableBuilder(
    column: $table.aktif,
    builder: (column) => ColumnOrderings(column),
  );
}

class $$TabelLahanTableAnnotationComposer
    extends Composer<_$BasisData, $TabelLahanTable> {
  $$TabelLahanTableAnnotationComposer({
    required super.$db,
    required super.$table,
    super.joinBuilder,
    super.$addJoinBuilderToRootComposer,
    super.$removeJoinBuilderFromRootComposer,
  });
  GeneratedColumn<String> get kecamatan =>
      $composableBuilder(column: $table.kecamatan, builder: (column) => column);

  GeneratedColumn<DateTime> get diubahPada => $composableBuilder(
    column: $table.diubahPada,
    builder: (column) => column,
  );

  GeneratedColumn<String> get diubahOleh => $composableBuilder(
    column: $table.diubahOleh,
    builder: (column) => column,
  );

  GeneratedColumn<int> get seqServer =>
      $composableBuilder(column: $table.seqServer, builder: (column) => column);

  GeneratedColumn<String> get id =>
      $composableBuilder(column: $table.id, builder: (column) => column);

  GeneratedColumn<String> get petaniId =>
      $composableBuilder(column: $table.petaniId, builder: (column) => column);

  GeneratedColumn<String> get nama =>
      $composableBuilder(column: $table.nama, builder: (column) => column);

  GeneratedColumn<String> get desa =>
      $composableBuilder(column: $table.desa, builder: (column) => column);

  GeneratedColumn<double> get luasHa =>
      $composableBuilder(column: $table.luasHa, builder: (column) => column);

  GeneratedColumn<String> get komoditas =>
      $composableBuilder(column: $table.komoditas, builder: (column) => column);

  GeneratedColumn<int> get jumlahPohon => $composableBuilder(
    column: $table.jumlahPohon,
    builder: (column) => column,
  );

  GeneratedColumn<bool> get aktif =>
      $composableBuilder(column: $table.aktif, builder: (column) => column);
}

class $$TabelLahanTableTableManager
    extends
        RootTableManager<
          _$BasisData,
          $TabelLahanTable,
          BarisLahan,
          $$TabelLahanTableFilterComposer,
          $$TabelLahanTableOrderingComposer,
          $$TabelLahanTableAnnotationComposer,
          $$TabelLahanTableCreateCompanionBuilder,
          $$TabelLahanTableUpdateCompanionBuilder,
          (
            BarisLahan,
            BaseReferences<_$BasisData, $TabelLahanTable, BarisLahan>,
          ),
          BarisLahan,
          PrefetchHooks Function()
        > {
  $$TabelLahanTableTableManager(_$BasisData db, $TabelLahanTable table)
    : super(
        TableManagerState(
          db: db,
          table: table,
          createFilteringComposer: () =>
              $$TabelLahanTableFilterComposer($db: db, $table: table),
          createOrderingComposer: () =>
              $$TabelLahanTableOrderingComposer($db: db, $table: table),
          createComputedFieldComposer: () =>
              $$TabelLahanTableAnnotationComposer($db: db, $table: table),
          updateCompanionCallback:
              ({
                Value<String> kecamatan = const Value.absent(),
                Value<DateTime> diubahPada = const Value.absent(),
                Value<String> diubahOleh = const Value.absent(),
                Value<int?> seqServer = const Value.absent(),
                Value<String> id = const Value.absent(),
                Value<String> petaniId = const Value.absent(),
                Value<String> nama = const Value.absent(),
                Value<String> desa = const Value.absent(),
                Value<double> luasHa = const Value.absent(),
                Value<String> komoditas = const Value.absent(),
                Value<int?> jumlahPohon = const Value.absent(),
                Value<bool> aktif = const Value.absent(),
                Value<int> rowid = const Value.absent(),
              }) => TabelLahanCompanion(
                kecamatan: kecamatan,
                diubahPada: diubahPada,
                diubahOleh: diubahOleh,
                seqServer: seqServer,
                id: id,
                petaniId: petaniId,
                nama: nama,
                desa: desa,
                luasHa: luasHa,
                komoditas: komoditas,
                jumlahPohon: jumlahPohon,
                aktif: aktif,
                rowid: rowid,
              ),
          createCompanionCallback:
              ({
                required String kecamatan,
                required DateTime diubahPada,
                required String diubahOleh,
                Value<int?> seqServer = const Value.absent(),
                required String id,
                required String petaniId,
                required String nama,
                required String desa,
                required double luasHa,
                required String komoditas,
                Value<int?> jumlahPohon = const Value.absent(),
                Value<bool> aktif = const Value.absent(),
                Value<int> rowid = const Value.absent(),
              }) => TabelLahanCompanion.insert(
                kecamatan: kecamatan,
                diubahPada: diubahPada,
                diubahOleh: diubahOleh,
                seqServer: seqServer,
                id: id,
                petaniId: petaniId,
                nama: nama,
                desa: desa,
                luasHa: luasHa,
                komoditas: komoditas,
                jumlahPohon: jumlahPohon,
                aktif: aktif,
                rowid: rowid,
              ),
          withReferenceMapper: (p0) => p0
              .map((e) => (e.readTable(table), BaseReferences(db, table, e)))
              .toList(),
          prefetchHooksCallback: null,
        ),
      );
}

typedef $$TabelLahanTableProcessedTableManager =
    ProcessedTableManager<
      _$BasisData,
      $TabelLahanTable,
      BarisLahan,
      $$TabelLahanTableFilterComposer,
      $$TabelLahanTableOrderingComposer,
      $$TabelLahanTableAnnotationComposer,
      $$TabelLahanTableCreateCompanionBuilder,
      $$TabelLahanTableUpdateCompanionBuilder,
      (BarisLahan, BaseReferences<_$BasisData, $TabelLahanTable, BarisLahan>),
      BarisLahan,
      PrefetchHooks Function()
    >;
typedef $$TabelPembelianTableCreateCompanionBuilder =
    TabelPembelianCompanion Function({
      required String kecamatan,
      required DateTime diubahPada,
      required String diubahOleh,
      Value<int?> seqServer,
      required String id,
      required String noNota,
      Value<String?> noNotaKertas,
      required String petaniId,
      required String petaniKode,
      required String petaniNama,
      Value<String?> lahanId,
      required String desa,
      required String komoditas,
      required String gudangId,
      required double beratKotorKg,
      required double potonganKg,
      required double beratBersihKg,
      required int hargaPerKg,
      required int totalRp,
      Value<String?> grade,
      Value<String?> hargaId,
      Value<String?> fotoSampelId,
      required int durasiCatatDetik,
      required String dicatatOlehKode,
      Value<int> rowid,
    });
typedef $$TabelPembelianTableUpdateCompanionBuilder =
    TabelPembelianCompanion Function({
      Value<String> kecamatan,
      Value<DateTime> diubahPada,
      Value<String> diubahOleh,
      Value<int?> seqServer,
      Value<String> id,
      Value<String> noNota,
      Value<String?> noNotaKertas,
      Value<String> petaniId,
      Value<String> petaniKode,
      Value<String> petaniNama,
      Value<String?> lahanId,
      Value<String> desa,
      Value<String> komoditas,
      Value<String> gudangId,
      Value<double> beratKotorKg,
      Value<double> potonganKg,
      Value<double> beratBersihKg,
      Value<int> hargaPerKg,
      Value<int> totalRp,
      Value<String?> grade,
      Value<String?> hargaId,
      Value<String?> fotoSampelId,
      Value<int> durasiCatatDetik,
      Value<String> dicatatOlehKode,
      Value<int> rowid,
    });

class $$TabelPembelianTableFilterComposer
    extends Composer<_$BasisData, $TabelPembelianTable> {
  $$TabelPembelianTableFilterComposer({
    required super.$db,
    required super.$table,
    super.joinBuilder,
    super.$addJoinBuilderToRootComposer,
    super.$removeJoinBuilderFromRootComposer,
  });
  ColumnFilters<String> get kecamatan => $composableBuilder(
    column: $table.kecamatan,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<DateTime> get diubahPada => $composableBuilder(
    column: $table.diubahPada,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<String> get diubahOleh => $composableBuilder(
    column: $table.diubahOleh,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<int> get seqServer => $composableBuilder(
    column: $table.seqServer,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<String> get id => $composableBuilder(
    column: $table.id,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<String> get noNota => $composableBuilder(
    column: $table.noNota,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<String> get noNotaKertas => $composableBuilder(
    column: $table.noNotaKertas,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<String> get petaniId => $composableBuilder(
    column: $table.petaniId,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<String> get petaniKode => $composableBuilder(
    column: $table.petaniKode,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<String> get petaniNama => $composableBuilder(
    column: $table.petaniNama,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<String> get lahanId => $composableBuilder(
    column: $table.lahanId,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<String> get desa => $composableBuilder(
    column: $table.desa,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<String> get komoditas => $composableBuilder(
    column: $table.komoditas,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<String> get gudangId => $composableBuilder(
    column: $table.gudangId,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<double> get beratKotorKg => $composableBuilder(
    column: $table.beratKotorKg,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<double> get potonganKg => $composableBuilder(
    column: $table.potonganKg,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<double> get beratBersihKg => $composableBuilder(
    column: $table.beratBersihKg,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<int> get hargaPerKg => $composableBuilder(
    column: $table.hargaPerKg,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<int> get totalRp => $composableBuilder(
    column: $table.totalRp,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<String> get grade => $composableBuilder(
    column: $table.grade,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<String> get hargaId => $composableBuilder(
    column: $table.hargaId,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<String> get fotoSampelId => $composableBuilder(
    column: $table.fotoSampelId,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<int> get durasiCatatDetik => $composableBuilder(
    column: $table.durasiCatatDetik,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<String> get dicatatOlehKode => $composableBuilder(
    column: $table.dicatatOlehKode,
    builder: (column) => ColumnFilters(column),
  );
}

class $$TabelPembelianTableOrderingComposer
    extends Composer<_$BasisData, $TabelPembelianTable> {
  $$TabelPembelianTableOrderingComposer({
    required super.$db,
    required super.$table,
    super.joinBuilder,
    super.$addJoinBuilderToRootComposer,
    super.$removeJoinBuilderFromRootComposer,
  });
  ColumnOrderings<String> get kecamatan => $composableBuilder(
    column: $table.kecamatan,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<DateTime> get diubahPada => $composableBuilder(
    column: $table.diubahPada,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get diubahOleh => $composableBuilder(
    column: $table.diubahOleh,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<int> get seqServer => $composableBuilder(
    column: $table.seqServer,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get id => $composableBuilder(
    column: $table.id,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get noNota => $composableBuilder(
    column: $table.noNota,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get noNotaKertas => $composableBuilder(
    column: $table.noNotaKertas,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get petaniId => $composableBuilder(
    column: $table.petaniId,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get petaniKode => $composableBuilder(
    column: $table.petaniKode,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get petaniNama => $composableBuilder(
    column: $table.petaniNama,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get lahanId => $composableBuilder(
    column: $table.lahanId,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get desa => $composableBuilder(
    column: $table.desa,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get komoditas => $composableBuilder(
    column: $table.komoditas,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get gudangId => $composableBuilder(
    column: $table.gudangId,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<double> get beratKotorKg => $composableBuilder(
    column: $table.beratKotorKg,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<double> get potonganKg => $composableBuilder(
    column: $table.potonganKg,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<double> get beratBersihKg => $composableBuilder(
    column: $table.beratBersihKg,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<int> get hargaPerKg => $composableBuilder(
    column: $table.hargaPerKg,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<int> get totalRp => $composableBuilder(
    column: $table.totalRp,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get grade => $composableBuilder(
    column: $table.grade,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get hargaId => $composableBuilder(
    column: $table.hargaId,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get fotoSampelId => $composableBuilder(
    column: $table.fotoSampelId,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<int> get durasiCatatDetik => $composableBuilder(
    column: $table.durasiCatatDetik,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get dicatatOlehKode => $composableBuilder(
    column: $table.dicatatOlehKode,
    builder: (column) => ColumnOrderings(column),
  );
}

class $$TabelPembelianTableAnnotationComposer
    extends Composer<_$BasisData, $TabelPembelianTable> {
  $$TabelPembelianTableAnnotationComposer({
    required super.$db,
    required super.$table,
    super.joinBuilder,
    super.$addJoinBuilderToRootComposer,
    super.$removeJoinBuilderFromRootComposer,
  });
  GeneratedColumn<String> get kecamatan =>
      $composableBuilder(column: $table.kecamatan, builder: (column) => column);

  GeneratedColumn<DateTime> get diubahPada => $composableBuilder(
    column: $table.diubahPada,
    builder: (column) => column,
  );

  GeneratedColumn<String> get diubahOleh => $composableBuilder(
    column: $table.diubahOleh,
    builder: (column) => column,
  );

  GeneratedColumn<int> get seqServer =>
      $composableBuilder(column: $table.seqServer, builder: (column) => column);

  GeneratedColumn<String> get id =>
      $composableBuilder(column: $table.id, builder: (column) => column);

  GeneratedColumn<String> get noNota =>
      $composableBuilder(column: $table.noNota, builder: (column) => column);

  GeneratedColumn<String> get noNotaKertas => $composableBuilder(
    column: $table.noNotaKertas,
    builder: (column) => column,
  );

  GeneratedColumn<String> get petaniId =>
      $composableBuilder(column: $table.petaniId, builder: (column) => column);

  GeneratedColumn<String> get petaniKode => $composableBuilder(
    column: $table.petaniKode,
    builder: (column) => column,
  );

  GeneratedColumn<String> get petaniNama => $composableBuilder(
    column: $table.petaniNama,
    builder: (column) => column,
  );

  GeneratedColumn<String> get lahanId =>
      $composableBuilder(column: $table.lahanId, builder: (column) => column);

  GeneratedColumn<String> get desa =>
      $composableBuilder(column: $table.desa, builder: (column) => column);

  GeneratedColumn<String> get komoditas =>
      $composableBuilder(column: $table.komoditas, builder: (column) => column);

  GeneratedColumn<String> get gudangId =>
      $composableBuilder(column: $table.gudangId, builder: (column) => column);

  GeneratedColumn<double> get beratKotorKg => $composableBuilder(
    column: $table.beratKotorKg,
    builder: (column) => column,
  );

  GeneratedColumn<double> get potonganKg => $composableBuilder(
    column: $table.potonganKg,
    builder: (column) => column,
  );

  GeneratedColumn<double> get beratBersihKg => $composableBuilder(
    column: $table.beratBersihKg,
    builder: (column) => column,
  );

  GeneratedColumn<int> get hargaPerKg => $composableBuilder(
    column: $table.hargaPerKg,
    builder: (column) => column,
  );

  GeneratedColumn<int> get totalRp =>
      $composableBuilder(column: $table.totalRp, builder: (column) => column);

  GeneratedColumn<String> get grade =>
      $composableBuilder(column: $table.grade, builder: (column) => column);

  GeneratedColumn<String> get hargaId =>
      $composableBuilder(column: $table.hargaId, builder: (column) => column);

  GeneratedColumn<String> get fotoSampelId => $composableBuilder(
    column: $table.fotoSampelId,
    builder: (column) => column,
  );

  GeneratedColumn<int> get durasiCatatDetik => $composableBuilder(
    column: $table.durasiCatatDetik,
    builder: (column) => column,
  );

  GeneratedColumn<String> get dicatatOlehKode => $composableBuilder(
    column: $table.dicatatOlehKode,
    builder: (column) => column,
  );
}

class $$TabelPembelianTableTableManager
    extends
        RootTableManager<
          _$BasisData,
          $TabelPembelianTable,
          BarisPembelian,
          $$TabelPembelianTableFilterComposer,
          $$TabelPembelianTableOrderingComposer,
          $$TabelPembelianTableAnnotationComposer,
          $$TabelPembelianTableCreateCompanionBuilder,
          $$TabelPembelianTableUpdateCompanionBuilder,
          (
            BarisPembelian,
            BaseReferences<_$BasisData, $TabelPembelianTable, BarisPembelian>,
          ),
          BarisPembelian,
          PrefetchHooks Function()
        > {
  $$TabelPembelianTableTableManager(_$BasisData db, $TabelPembelianTable table)
    : super(
        TableManagerState(
          db: db,
          table: table,
          createFilteringComposer: () =>
              $$TabelPembelianTableFilterComposer($db: db, $table: table),
          createOrderingComposer: () =>
              $$TabelPembelianTableOrderingComposer($db: db, $table: table),
          createComputedFieldComposer: () =>
              $$TabelPembelianTableAnnotationComposer($db: db, $table: table),
          updateCompanionCallback:
              ({
                Value<String> kecamatan = const Value.absent(),
                Value<DateTime> diubahPada = const Value.absent(),
                Value<String> diubahOleh = const Value.absent(),
                Value<int?> seqServer = const Value.absent(),
                Value<String> id = const Value.absent(),
                Value<String> noNota = const Value.absent(),
                Value<String?> noNotaKertas = const Value.absent(),
                Value<String> petaniId = const Value.absent(),
                Value<String> petaniKode = const Value.absent(),
                Value<String> petaniNama = const Value.absent(),
                Value<String?> lahanId = const Value.absent(),
                Value<String> desa = const Value.absent(),
                Value<String> komoditas = const Value.absent(),
                Value<String> gudangId = const Value.absent(),
                Value<double> beratKotorKg = const Value.absent(),
                Value<double> potonganKg = const Value.absent(),
                Value<double> beratBersihKg = const Value.absent(),
                Value<int> hargaPerKg = const Value.absent(),
                Value<int> totalRp = const Value.absent(),
                Value<String?> grade = const Value.absent(),
                Value<String?> hargaId = const Value.absent(),
                Value<String?> fotoSampelId = const Value.absent(),
                Value<int> durasiCatatDetik = const Value.absent(),
                Value<String> dicatatOlehKode = const Value.absent(),
                Value<int> rowid = const Value.absent(),
              }) => TabelPembelianCompanion(
                kecamatan: kecamatan,
                diubahPada: diubahPada,
                diubahOleh: diubahOleh,
                seqServer: seqServer,
                id: id,
                noNota: noNota,
                noNotaKertas: noNotaKertas,
                petaniId: petaniId,
                petaniKode: petaniKode,
                petaniNama: petaniNama,
                lahanId: lahanId,
                desa: desa,
                komoditas: komoditas,
                gudangId: gudangId,
                beratKotorKg: beratKotorKg,
                potonganKg: potonganKg,
                beratBersihKg: beratBersihKg,
                hargaPerKg: hargaPerKg,
                totalRp: totalRp,
                grade: grade,
                hargaId: hargaId,
                fotoSampelId: fotoSampelId,
                durasiCatatDetik: durasiCatatDetik,
                dicatatOlehKode: dicatatOlehKode,
                rowid: rowid,
              ),
          createCompanionCallback:
              ({
                required String kecamatan,
                required DateTime diubahPada,
                required String diubahOleh,
                Value<int?> seqServer = const Value.absent(),
                required String id,
                required String noNota,
                Value<String?> noNotaKertas = const Value.absent(),
                required String petaniId,
                required String petaniKode,
                required String petaniNama,
                Value<String?> lahanId = const Value.absent(),
                required String desa,
                required String komoditas,
                required String gudangId,
                required double beratKotorKg,
                required double potonganKg,
                required double beratBersihKg,
                required int hargaPerKg,
                required int totalRp,
                Value<String?> grade = const Value.absent(),
                Value<String?> hargaId = const Value.absent(),
                Value<String?> fotoSampelId = const Value.absent(),
                required int durasiCatatDetik,
                required String dicatatOlehKode,
                Value<int> rowid = const Value.absent(),
              }) => TabelPembelianCompanion.insert(
                kecamatan: kecamatan,
                diubahPada: diubahPada,
                diubahOleh: diubahOleh,
                seqServer: seqServer,
                id: id,
                noNota: noNota,
                noNotaKertas: noNotaKertas,
                petaniId: petaniId,
                petaniKode: petaniKode,
                petaniNama: petaniNama,
                lahanId: lahanId,
                desa: desa,
                komoditas: komoditas,
                gudangId: gudangId,
                beratKotorKg: beratKotorKg,
                potonganKg: potonganKg,
                beratBersihKg: beratBersihKg,
                hargaPerKg: hargaPerKg,
                totalRp: totalRp,
                grade: grade,
                hargaId: hargaId,
                fotoSampelId: fotoSampelId,
                durasiCatatDetik: durasiCatatDetik,
                dicatatOlehKode: dicatatOlehKode,
                rowid: rowid,
              ),
          withReferenceMapper: (p0) => p0
              .map((e) => (e.readTable(table), BaseReferences(db, table, e)))
              .toList(),
          prefetchHooksCallback: null,
        ),
      );
}

typedef $$TabelPembelianTableProcessedTableManager =
    ProcessedTableManager<
      _$BasisData,
      $TabelPembelianTable,
      BarisPembelian,
      $$TabelPembelianTableFilterComposer,
      $$TabelPembelianTableOrderingComposer,
      $$TabelPembelianTableAnnotationComposer,
      $$TabelPembelianTableCreateCompanionBuilder,
      $$TabelPembelianTableUpdateCompanionBuilder,
      (
        BarisPembelian,
        BaseReferences<_$BasisData, $TabelPembelianTable, BarisPembelian>,
      ),
      BarisPembelian,
      PrefetchHooks Function()
    >;
typedef $$TabelPembatalanTableCreateCompanionBuilder =
    TabelPembatalanCompanion Function({
      required String kecamatan,
      required DateTime diubahPada,
      required String diubahOleh,
      Value<int?> seqServer,
      required String id,
      required String alasan,
      Value<int> rowid,
    });
typedef $$TabelPembatalanTableUpdateCompanionBuilder =
    TabelPembatalanCompanion Function({
      Value<String> kecamatan,
      Value<DateTime> diubahPada,
      Value<String> diubahOleh,
      Value<int?> seqServer,
      Value<String> id,
      Value<String> alasan,
      Value<int> rowid,
    });

class $$TabelPembatalanTableFilterComposer
    extends Composer<_$BasisData, $TabelPembatalanTable> {
  $$TabelPembatalanTableFilterComposer({
    required super.$db,
    required super.$table,
    super.joinBuilder,
    super.$addJoinBuilderToRootComposer,
    super.$removeJoinBuilderFromRootComposer,
  });
  ColumnFilters<String> get kecamatan => $composableBuilder(
    column: $table.kecamatan,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<DateTime> get diubahPada => $composableBuilder(
    column: $table.diubahPada,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<String> get diubahOleh => $composableBuilder(
    column: $table.diubahOleh,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<int> get seqServer => $composableBuilder(
    column: $table.seqServer,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<String> get id => $composableBuilder(
    column: $table.id,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<String> get alasan => $composableBuilder(
    column: $table.alasan,
    builder: (column) => ColumnFilters(column),
  );
}

class $$TabelPembatalanTableOrderingComposer
    extends Composer<_$BasisData, $TabelPembatalanTable> {
  $$TabelPembatalanTableOrderingComposer({
    required super.$db,
    required super.$table,
    super.joinBuilder,
    super.$addJoinBuilderToRootComposer,
    super.$removeJoinBuilderFromRootComposer,
  });
  ColumnOrderings<String> get kecamatan => $composableBuilder(
    column: $table.kecamatan,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<DateTime> get diubahPada => $composableBuilder(
    column: $table.diubahPada,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get diubahOleh => $composableBuilder(
    column: $table.diubahOleh,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<int> get seqServer => $composableBuilder(
    column: $table.seqServer,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get id => $composableBuilder(
    column: $table.id,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get alasan => $composableBuilder(
    column: $table.alasan,
    builder: (column) => ColumnOrderings(column),
  );
}

class $$TabelPembatalanTableAnnotationComposer
    extends Composer<_$BasisData, $TabelPembatalanTable> {
  $$TabelPembatalanTableAnnotationComposer({
    required super.$db,
    required super.$table,
    super.joinBuilder,
    super.$addJoinBuilderToRootComposer,
    super.$removeJoinBuilderFromRootComposer,
  });
  GeneratedColumn<String> get kecamatan =>
      $composableBuilder(column: $table.kecamatan, builder: (column) => column);

  GeneratedColumn<DateTime> get diubahPada => $composableBuilder(
    column: $table.diubahPada,
    builder: (column) => column,
  );

  GeneratedColumn<String> get diubahOleh => $composableBuilder(
    column: $table.diubahOleh,
    builder: (column) => column,
  );

  GeneratedColumn<int> get seqServer =>
      $composableBuilder(column: $table.seqServer, builder: (column) => column);

  GeneratedColumn<String> get id =>
      $composableBuilder(column: $table.id, builder: (column) => column);

  GeneratedColumn<String> get alasan =>
      $composableBuilder(column: $table.alasan, builder: (column) => column);
}

class $$TabelPembatalanTableTableManager
    extends
        RootTableManager<
          _$BasisData,
          $TabelPembatalanTable,
          BarisPembatalan,
          $$TabelPembatalanTableFilterComposer,
          $$TabelPembatalanTableOrderingComposer,
          $$TabelPembatalanTableAnnotationComposer,
          $$TabelPembatalanTableCreateCompanionBuilder,
          $$TabelPembatalanTableUpdateCompanionBuilder,
          (
            BarisPembatalan,
            BaseReferences<_$BasisData, $TabelPembatalanTable, BarisPembatalan>,
          ),
          BarisPembatalan,
          PrefetchHooks Function()
        > {
  $$TabelPembatalanTableTableManager(
    _$BasisData db,
    $TabelPembatalanTable table,
  ) : super(
        TableManagerState(
          db: db,
          table: table,
          createFilteringComposer: () =>
              $$TabelPembatalanTableFilterComposer($db: db, $table: table),
          createOrderingComposer: () =>
              $$TabelPembatalanTableOrderingComposer($db: db, $table: table),
          createComputedFieldComposer: () =>
              $$TabelPembatalanTableAnnotationComposer($db: db, $table: table),
          updateCompanionCallback:
              ({
                Value<String> kecamatan = const Value.absent(),
                Value<DateTime> diubahPada = const Value.absent(),
                Value<String> diubahOleh = const Value.absent(),
                Value<int?> seqServer = const Value.absent(),
                Value<String> id = const Value.absent(),
                Value<String> alasan = const Value.absent(),
                Value<int> rowid = const Value.absent(),
              }) => TabelPembatalanCompanion(
                kecamatan: kecamatan,
                diubahPada: diubahPada,
                diubahOleh: diubahOleh,
                seqServer: seqServer,
                id: id,
                alasan: alasan,
                rowid: rowid,
              ),
          createCompanionCallback:
              ({
                required String kecamatan,
                required DateTime diubahPada,
                required String diubahOleh,
                Value<int?> seqServer = const Value.absent(),
                required String id,
                required String alasan,
                Value<int> rowid = const Value.absent(),
              }) => TabelPembatalanCompanion.insert(
                kecamatan: kecamatan,
                diubahPada: diubahPada,
                diubahOleh: diubahOleh,
                seqServer: seqServer,
                id: id,
                alasan: alasan,
                rowid: rowid,
              ),
          withReferenceMapper: (p0) => p0
              .map((e) => (e.readTable(table), BaseReferences(db, table, e)))
              .toList(),
          prefetchHooksCallback: null,
        ),
      );
}

typedef $$TabelPembatalanTableProcessedTableManager =
    ProcessedTableManager<
      _$BasisData,
      $TabelPembatalanTable,
      BarisPembatalan,
      $$TabelPembatalanTableFilterComposer,
      $$TabelPembatalanTableOrderingComposer,
      $$TabelPembatalanTableAnnotationComposer,
      $$TabelPembatalanTableCreateCompanionBuilder,
      $$TabelPembatalanTableUpdateCompanionBuilder,
      (
        BarisPembatalan,
        BaseReferences<_$BasisData, $TabelPembatalanTable, BarisPembatalan>,
      ),
      BarisPembatalan,
      PrefetchHooks Function()
    >;
typedef $$TabelPenerimaanTableCreateCompanionBuilder =
    TabelPenerimaanCompanion Function({
      required String kecamatan,
      required DateTime diubahPada,
      required String diubahOleh,
      Value<int?> seqServer,
      required String id,
      required String gudangId,
      required String komoditas,
      required double beratTerimaKg,
      required double selisihPersen,
      Value<String?> gradeGudang,
      Value<int> rowid,
    });
typedef $$TabelPenerimaanTableUpdateCompanionBuilder =
    TabelPenerimaanCompanion Function({
      Value<String> kecamatan,
      Value<DateTime> diubahPada,
      Value<String> diubahOleh,
      Value<int?> seqServer,
      Value<String> id,
      Value<String> gudangId,
      Value<String> komoditas,
      Value<double> beratTerimaKg,
      Value<double> selisihPersen,
      Value<String?> gradeGudang,
      Value<int> rowid,
    });

class $$TabelPenerimaanTableFilterComposer
    extends Composer<_$BasisData, $TabelPenerimaanTable> {
  $$TabelPenerimaanTableFilterComposer({
    required super.$db,
    required super.$table,
    super.joinBuilder,
    super.$addJoinBuilderToRootComposer,
    super.$removeJoinBuilderFromRootComposer,
  });
  ColumnFilters<String> get kecamatan => $composableBuilder(
    column: $table.kecamatan,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<DateTime> get diubahPada => $composableBuilder(
    column: $table.diubahPada,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<String> get diubahOleh => $composableBuilder(
    column: $table.diubahOleh,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<int> get seqServer => $composableBuilder(
    column: $table.seqServer,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<String> get id => $composableBuilder(
    column: $table.id,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<String> get gudangId => $composableBuilder(
    column: $table.gudangId,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<String> get komoditas => $composableBuilder(
    column: $table.komoditas,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<double> get beratTerimaKg => $composableBuilder(
    column: $table.beratTerimaKg,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<double> get selisihPersen => $composableBuilder(
    column: $table.selisihPersen,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<String> get gradeGudang => $composableBuilder(
    column: $table.gradeGudang,
    builder: (column) => ColumnFilters(column),
  );
}

class $$TabelPenerimaanTableOrderingComposer
    extends Composer<_$BasisData, $TabelPenerimaanTable> {
  $$TabelPenerimaanTableOrderingComposer({
    required super.$db,
    required super.$table,
    super.joinBuilder,
    super.$addJoinBuilderToRootComposer,
    super.$removeJoinBuilderFromRootComposer,
  });
  ColumnOrderings<String> get kecamatan => $composableBuilder(
    column: $table.kecamatan,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<DateTime> get diubahPada => $composableBuilder(
    column: $table.diubahPada,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get diubahOleh => $composableBuilder(
    column: $table.diubahOleh,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<int> get seqServer => $composableBuilder(
    column: $table.seqServer,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get id => $composableBuilder(
    column: $table.id,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get gudangId => $composableBuilder(
    column: $table.gudangId,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get komoditas => $composableBuilder(
    column: $table.komoditas,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<double> get beratTerimaKg => $composableBuilder(
    column: $table.beratTerimaKg,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<double> get selisihPersen => $composableBuilder(
    column: $table.selisihPersen,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get gradeGudang => $composableBuilder(
    column: $table.gradeGudang,
    builder: (column) => ColumnOrderings(column),
  );
}

class $$TabelPenerimaanTableAnnotationComposer
    extends Composer<_$BasisData, $TabelPenerimaanTable> {
  $$TabelPenerimaanTableAnnotationComposer({
    required super.$db,
    required super.$table,
    super.joinBuilder,
    super.$addJoinBuilderToRootComposer,
    super.$removeJoinBuilderFromRootComposer,
  });
  GeneratedColumn<String> get kecamatan =>
      $composableBuilder(column: $table.kecamatan, builder: (column) => column);

  GeneratedColumn<DateTime> get diubahPada => $composableBuilder(
    column: $table.diubahPada,
    builder: (column) => column,
  );

  GeneratedColumn<String> get diubahOleh => $composableBuilder(
    column: $table.diubahOleh,
    builder: (column) => column,
  );

  GeneratedColumn<int> get seqServer =>
      $composableBuilder(column: $table.seqServer, builder: (column) => column);

  GeneratedColumn<String> get id =>
      $composableBuilder(column: $table.id, builder: (column) => column);

  GeneratedColumn<String> get gudangId =>
      $composableBuilder(column: $table.gudangId, builder: (column) => column);

  GeneratedColumn<String> get komoditas =>
      $composableBuilder(column: $table.komoditas, builder: (column) => column);

  GeneratedColumn<double> get beratTerimaKg => $composableBuilder(
    column: $table.beratTerimaKg,
    builder: (column) => column,
  );

  GeneratedColumn<double> get selisihPersen => $composableBuilder(
    column: $table.selisihPersen,
    builder: (column) => column,
  );

  GeneratedColumn<String> get gradeGudang => $composableBuilder(
    column: $table.gradeGudang,
    builder: (column) => column,
  );
}

class $$TabelPenerimaanTableTableManager
    extends
        RootTableManager<
          _$BasisData,
          $TabelPenerimaanTable,
          BarisPenerimaan,
          $$TabelPenerimaanTableFilterComposer,
          $$TabelPenerimaanTableOrderingComposer,
          $$TabelPenerimaanTableAnnotationComposer,
          $$TabelPenerimaanTableCreateCompanionBuilder,
          $$TabelPenerimaanTableUpdateCompanionBuilder,
          (
            BarisPenerimaan,
            BaseReferences<_$BasisData, $TabelPenerimaanTable, BarisPenerimaan>,
          ),
          BarisPenerimaan,
          PrefetchHooks Function()
        > {
  $$TabelPenerimaanTableTableManager(
    _$BasisData db,
    $TabelPenerimaanTable table,
  ) : super(
        TableManagerState(
          db: db,
          table: table,
          createFilteringComposer: () =>
              $$TabelPenerimaanTableFilterComposer($db: db, $table: table),
          createOrderingComposer: () =>
              $$TabelPenerimaanTableOrderingComposer($db: db, $table: table),
          createComputedFieldComposer: () =>
              $$TabelPenerimaanTableAnnotationComposer($db: db, $table: table),
          updateCompanionCallback:
              ({
                Value<String> kecamatan = const Value.absent(),
                Value<DateTime> diubahPada = const Value.absent(),
                Value<String> diubahOleh = const Value.absent(),
                Value<int?> seqServer = const Value.absent(),
                Value<String> id = const Value.absent(),
                Value<String> gudangId = const Value.absent(),
                Value<String> komoditas = const Value.absent(),
                Value<double> beratTerimaKg = const Value.absent(),
                Value<double> selisihPersen = const Value.absent(),
                Value<String?> gradeGudang = const Value.absent(),
                Value<int> rowid = const Value.absent(),
              }) => TabelPenerimaanCompanion(
                kecamatan: kecamatan,
                diubahPada: diubahPada,
                diubahOleh: diubahOleh,
                seqServer: seqServer,
                id: id,
                gudangId: gudangId,
                komoditas: komoditas,
                beratTerimaKg: beratTerimaKg,
                selisihPersen: selisihPersen,
                gradeGudang: gradeGudang,
                rowid: rowid,
              ),
          createCompanionCallback:
              ({
                required String kecamatan,
                required DateTime diubahPada,
                required String diubahOleh,
                Value<int?> seqServer = const Value.absent(),
                required String id,
                required String gudangId,
                required String komoditas,
                required double beratTerimaKg,
                required double selisihPersen,
                Value<String?> gradeGudang = const Value.absent(),
                Value<int> rowid = const Value.absent(),
              }) => TabelPenerimaanCompanion.insert(
                kecamatan: kecamatan,
                diubahPada: diubahPada,
                diubahOleh: diubahOleh,
                seqServer: seqServer,
                id: id,
                gudangId: gudangId,
                komoditas: komoditas,
                beratTerimaKg: beratTerimaKg,
                selisihPersen: selisihPersen,
                gradeGudang: gradeGudang,
                rowid: rowid,
              ),
          withReferenceMapper: (p0) => p0
              .map((e) => (e.readTable(table), BaseReferences(db, table, e)))
              .toList(),
          prefetchHooksCallback: null,
        ),
      );
}

typedef $$TabelPenerimaanTableProcessedTableManager =
    ProcessedTableManager<
      _$BasisData,
      $TabelPenerimaanTable,
      BarisPenerimaan,
      $$TabelPenerimaanTableFilterComposer,
      $$TabelPenerimaanTableOrderingComposer,
      $$TabelPenerimaanTableAnnotationComposer,
      $$TabelPenerimaanTableCreateCompanionBuilder,
      $$TabelPenerimaanTableUpdateCompanionBuilder,
      (
        BarisPenerimaan,
        BaseReferences<_$BasisData, $TabelPenerimaanTable, BarisPenerimaan>,
      ),
      BarisPenerimaan,
      PrefetchHooks Function()
    >;
typedef $$TabelMutasiStokTableCreateCompanionBuilder =
    TabelMutasiStokCompanion Function({
      required String kecamatan,
      required DateTime diubahPada,
      required String diubahOleh,
      Value<int?> seqServer,
      required String id,
      required String gudangId,
      required String komoditas,
      required String jenis,
      required double beratKg,
      Value<String?> refId,
      required String catatan,
      Value<int> rowid,
    });
typedef $$TabelMutasiStokTableUpdateCompanionBuilder =
    TabelMutasiStokCompanion Function({
      Value<String> kecamatan,
      Value<DateTime> diubahPada,
      Value<String> diubahOleh,
      Value<int?> seqServer,
      Value<String> id,
      Value<String> gudangId,
      Value<String> komoditas,
      Value<String> jenis,
      Value<double> beratKg,
      Value<String?> refId,
      Value<String> catatan,
      Value<int> rowid,
    });

class $$TabelMutasiStokTableFilterComposer
    extends Composer<_$BasisData, $TabelMutasiStokTable> {
  $$TabelMutasiStokTableFilterComposer({
    required super.$db,
    required super.$table,
    super.joinBuilder,
    super.$addJoinBuilderToRootComposer,
    super.$removeJoinBuilderFromRootComposer,
  });
  ColumnFilters<String> get kecamatan => $composableBuilder(
    column: $table.kecamatan,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<DateTime> get diubahPada => $composableBuilder(
    column: $table.diubahPada,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<String> get diubahOleh => $composableBuilder(
    column: $table.diubahOleh,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<int> get seqServer => $composableBuilder(
    column: $table.seqServer,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<String> get id => $composableBuilder(
    column: $table.id,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<String> get gudangId => $composableBuilder(
    column: $table.gudangId,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<String> get komoditas => $composableBuilder(
    column: $table.komoditas,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<String> get jenis => $composableBuilder(
    column: $table.jenis,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<double> get beratKg => $composableBuilder(
    column: $table.beratKg,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<String> get refId => $composableBuilder(
    column: $table.refId,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<String> get catatan => $composableBuilder(
    column: $table.catatan,
    builder: (column) => ColumnFilters(column),
  );
}

class $$TabelMutasiStokTableOrderingComposer
    extends Composer<_$BasisData, $TabelMutasiStokTable> {
  $$TabelMutasiStokTableOrderingComposer({
    required super.$db,
    required super.$table,
    super.joinBuilder,
    super.$addJoinBuilderToRootComposer,
    super.$removeJoinBuilderFromRootComposer,
  });
  ColumnOrderings<String> get kecamatan => $composableBuilder(
    column: $table.kecamatan,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<DateTime> get diubahPada => $composableBuilder(
    column: $table.diubahPada,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get diubahOleh => $composableBuilder(
    column: $table.diubahOleh,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<int> get seqServer => $composableBuilder(
    column: $table.seqServer,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get id => $composableBuilder(
    column: $table.id,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get gudangId => $composableBuilder(
    column: $table.gudangId,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get komoditas => $composableBuilder(
    column: $table.komoditas,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get jenis => $composableBuilder(
    column: $table.jenis,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<double> get beratKg => $composableBuilder(
    column: $table.beratKg,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get refId => $composableBuilder(
    column: $table.refId,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get catatan => $composableBuilder(
    column: $table.catatan,
    builder: (column) => ColumnOrderings(column),
  );
}

class $$TabelMutasiStokTableAnnotationComposer
    extends Composer<_$BasisData, $TabelMutasiStokTable> {
  $$TabelMutasiStokTableAnnotationComposer({
    required super.$db,
    required super.$table,
    super.joinBuilder,
    super.$addJoinBuilderToRootComposer,
    super.$removeJoinBuilderFromRootComposer,
  });
  GeneratedColumn<String> get kecamatan =>
      $composableBuilder(column: $table.kecamatan, builder: (column) => column);

  GeneratedColumn<DateTime> get diubahPada => $composableBuilder(
    column: $table.diubahPada,
    builder: (column) => column,
  );

  GeneratedColumn<String> get diubahOleh => $composableBuilder(
    column: $table.diubahOleh,
    builder: (column) => column,
  );

  GeneratedColumn<int> get seqServer =>
      $composableBuilder(column: $table.seqServer, builder: (column) => column);

  GeneratedColumn<String> get id =>
      $composableBuilder(column: $table.id, builder: (column) => column);

  GeneratedColumn<String> get gudangId =>
      $composableBuilder(column: $table.gudangId, builder: (column) => column);

  GeneratedColumn<String> get komoditas =>
      $composableBuilder(column: $table.komoditas, builder: (column) => column);

  GeneratedColumn<String> get jenis =>
      $composableBuilder(column: $table.jenis, builder: (column) => column);

  GeneratedColumn<double> get beratKg =>
      $composableBuilder(column: $table.beratKg, builder: (column) => column);

  GeneratedColumn<String> get refId =>
      $composableBuilder(column: $table.refId, builder: (column) => column);

  GeneratedColumn<String> get catatan =>
      $composableBuilder(column: $table.catatan, builder: (column) => column);
}

class $$TabelMutasiStokTableTableManager
    extends
        RootTableManager<
          _$BasisData,
          $TabelMutasiStokTable,
          BarisMutasiStok,
          $$TabelMutasiStokTableFilterComposer,
          $$TabelMutasiStokTableOrderingComposer,
          $$TabelMutasiStokTableAnnotationComposer,
          $$TabelMutasiStokTableCreateCompanionBuilder,
          $$TabelMutasiStokTableUpdateCompanionBuilder,
          (
            BarisMutasiStok,
            BaseReferences<_$BasisData, $TabelMutasiStokTable, BarisMutasiStok>,
          ),
          BarisMutasiStok,
          PrefetchHooks Function()
        > {
  $$TabelMutasiStokTableTableManager(
    _$BasisData db,
    $TabelMutasiStokTable table,
  ) : super(
        TableManagerState(
          db: db,
          table: table,
          createFilteringComposer: () =>
              $$TabelMutasiStokTableFilterComposer($db: db, $table: table),
          createOrderingComposer: () =>
              $$TabelMutasiStokTableOrderingComposer($db: db, $table: table),
          createComputedFieldComposer: () =>
              $$TabelMutasiStokTableAnnotationComposer($db: db, $table: table),
          updateCompanionCallback:
              ({
                Value<String> kecamatan = const Value.absent(),
                Value<DateTime> diubahPada = const Value.absent(),
                Value<String> diubahOleh = const Value.absent(),
                Value<int?> seqServer = const Value.absent(),
                Value<String> id = const Value.absent(),
                Value<String> gudangId = const Value.absent(),
                Value<String> komoditas = const Value.absent(),
                Value<String> jenis = const Value.absent(),
                Value<double> beratKg = const Value.absent(),
                Value<String?> refId = const Value.absent(),
                Value<String> catatan = const Value.absent(),
                Value<int> rowid = const Value.absent(),
              }) => TabelMutasiStokCompanion(
                kecamatan: kecamatan,
                diubahPada: diubahPada,
                diubahOleh: diubahOleh,
                seqServer: seqServer,
                id: id,
                gudangId: gudangId,
                komoditas: komoditas,
                jenis: jenis,
                beratKg: beratKg,
                refId: refId,
                catatan: catatan,
                rowid: rowid,
              ),
          createCompanionCallback:
              ({
                required String kecamatan,
                required DateTime diubahPada,
                required String diubahOleh,
                Value<int?> seqServer = const Value.absent(),
                required String id,
                required String gudangId,
                required String komoditas,
                required String jenis,
                required double beratKg,
                Value<String?> refId = const Value.absent(),
                required String catatan,
                Value<int> rowid = const Value.absent(),
              }) => TabelMutasiStokCompanion.insert(
                kecamatan: kecamatan,
                diubahPada: diubahPada,
                diubahOleh: diubahOleh,
                seqServer: seqServer,
                id: id,
                gudangId: gudangId,
                komoditas: komoditas,
                jenis: jenis,
                beratKg: beratKg,
                refId: refId,
                catatan: catatan,
                rowid: rowid,
              ),
          withReferenceMapper: (p0) => p0
              .map((e) => (e.readTable(table), BaseReferences(db, table, e)))
              .toList(),
          prefetchHooksCallback: null,
        ),
      );
}

typedef $$TabelMutasiStokTableProcessedTableManager =
    ProcessedTableManager<
      _$BasisData,
      $TabelMutasiStokTable,
      BarisMutasiStok,
      $$TabelMutasiStokTableFilterComposer,
      $$TabelMutasiStokTableOrderingComposer,
      $$TabelMutasiStokTableAnnotationComposer,
      $$TabelMutasiStokTableCreateCompanionBuilder,
      $$TabelMutasiStokTableUpdateCompanionBuilder,
      (
        BarisMutasiStok,
        BaseReferences<_$BasisData, $TabelMutasiStokTable, BarisMutasiStok>,
      ),
      BarisMutasiStok,
      PrefetchHooks Function()
    >;
typedef $$TabelOpnameTableCreateCompanionBuilder =
    TabelOpnameCompanion Function({
      required String kecamatan,
      required DateTime diubahPada,
      required String diubahOleh,
      Value<int?> seqServer,
      required String id,
      required String gudangId,
      required String komoditas,
      required double beratSistemKg,
      required double beratFisikKg,
      required double selisihKg,
      required double selisihPersen,
      required bool disesuaikan,
      required String catatan,
      Value<int> rowid,
    });
typedef $$TabelOpnameTableUpdateCompanionBuilder =
    TabelOpnameCompanion Function({
      Value<String> kecamatan,
      Value<DateTime> diubahPada,
      Value<String> diubahOleh,
      Value<int?> seqServer,
      Value<String> id,
      Value<String> gudangId,
      Value<String> komoditas,
      Value<double> beratSistemKg,
      Value<double> beratFisikKg,
      Value<double> selisihKg,
      Value<double> selisihPersen,
      Value<bool> disesuaikan,
      Value<String> catatan,
      Value<int> rowid,
    });

class $$TabelOpnameTableFilterComposer
    extends Composer<_$BasisData, $TabelOpnameTable> {
  $$TabelOpnameTableFilterComposer({
    required super.$db,
    required super.$table,
    super.joinBuilder,
    super.$addJoinBuilderToRootComposer,
    super.$removeJoinBuilderFromRootComposer,
  });
  ColumnFilters<String> get kecamatan => $composableBuilder(
    column: $table.kecamatan,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<DateTime> get diubahPada => $composableBuilder(
    column: $table.diubahPada,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<String> get diubahOleh => $composableBuilder(
    column: $table.diubahOleh,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<int> get seqServer => $composableBuilder(
    column: $table.seqServer,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<String> get id => $composableBuilder(
    column: $table.id,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<String> get gudangId => $composableBuilder(
    column: $table.gudangId,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<String> get komoditas => $composableBuilder(
    column: $table.komoditas,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<double> get beratSistemKg => $composableBuilder(
    column: $table.beratSistemKg,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<double> get beratFisikKg => $composableBuilder(
    column: $table.beratFisikKg,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<double> get selisihKg => $composableBuilder(
    column: $table.selisihKg,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<double> get selisihPersen => $composableBuilder(
    column: $table.selisihPersen,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<bool> get disesuaikan => $composableBuilder(
    column: $table.disesuaikan,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<String> get catatan => $composableBuilder(
    column: $table.catatan,
    builder: (column) => ColumnFilters(column),
  );
}

class $$TabelOpnameTableOrderingComposer
    extends Composer<_$BasisData, $TabelOpnameTable> {
  $$TabelOpnameTableOrderingComposer({
    required super.$db,
    required super.$table,
    super.joinBuilder,
    super.$addJoinBuilderToRootComposer,
    super.$removeJoinBuilderFromRootComposer,
  });
  ColumnOrderings<String> get kecamatan => $composableBuilder(
    column: $table.kecamatan,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<DateTime> get diubahPada => $composableBuilder(
    column: $table.diubahPada,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get diubahOleh => $composableBuilder(
    column: $table.diubahOleh,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<int> get seqServer => $composableBuilder(
    column: $table.seqServer,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get id => $composableBuilder(
    column: $table.id,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get gudangId => $composableBuilder(
    column: $table.gudangId,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get komoditas => $composableBuilder(
    column: $table.komoditas,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<double> get beratSistemKg => $composableBuilder(
    column: $table.beratSistemKg,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<double> get beratFisikKg => $composableBuilder(
    column: $table.beratFisikKg,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<double> get selisihKg => $composableBuilder(
    column: $table.selisihKg,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<double> get selisihPersen => $composableBuilder(
    column: $table.selisihPersen,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<bool> get disesuaikan => $composableBuilder(
    column: $table.disesuaikan,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get catatan => $composableBuilder(
    column: $table.catatan,
    builder: (column) => ColumnOrderings(column),
  );
}

class $$TabelOpnameTableAnnotationComposer
    extends Composer<_$BasisData, $TabelOpnameTable> {
  $$TabelOpnameTableAnnotationComposer({
    required super.$db,
    required super.$table,
    super.joinBuilder,
    super.$addJoinBuilderToRootComposer,
    super.$removeJoinBuilderFromRootComposer,
  });
  GeneratedColumn<String> get kecamatan =>
      $composableBuilder(column: $table.kecamatan, builder: (column) => column);

  GeneratedColumn<DateTime> get diubahPada => $composableBuilder(
    column: $table.diubahPada,
    builder: (column) => column,
  );

  GeneratedColumn<String> get diubahOleh => $composableBuilder(
    column: $table.diubahOleh,
    builder: (column) => column,
  );

  GeneratedColumn<int> get seqServer =>
      $composableBuilder(column: $table.seqServer, builder: (column) => column);

  GeneratedColumn<String> get id =>
      $composableBuilder(column: $table.id, builder: (column) => column);

  GeneratedColumn<String> get gudangId =>
      $composableBuilder(column: $table.gudangId, builder: (column) => column);

  GeneratedColumn<String> get komoditas =>
      $composableBuilder(column: $table.komoditas, builder: (column) => column);

  GeneratedColumn<double> get beratSistemKg => $composableBuilder(
    column: $table.beratSistemKg,
    builder: (column) => column,
  );

  GeneratedColumn<double> get beratFisikKg => $composableBuilder(
    column: $table.beratFisikKg,
    builder: (column) => column,
  );

  GeneratedColumn<double> get selisihKg =>
      $composableBuilder(column: $table.selisihKg, builder: (column) => column);

  GeneratedColumn<double> get selisihPersen => $composableBuilder(
    column: $table.selisihPersen,
    builder: (column) => column,
  );

  GeneratedColumn<bool> get disesuaikan => $composableBuilder(
    column: $table.disesuaikan,
    builder: (column) => column,
  );

  GeneratedColumn<String> get catatan =>
      $composableBuilder(column: $table.catatan, builder: (column) => column);
}

class $$TabelOpnameTableTableManager
    extends
        RootTableManager<
          _$BasisData,
          $TabelOpnameTable,
          BarisOpname,
          $$TabelOpnameTableFilterComposer,
          $$TabelOpnameTableOrderingComposer,
          $$TabelOpnameTableAnnotationComposer,
          $$TabelOpnameTableCreateCompanionBuilder,
          $$TabelOpnameTableUpdateCompanionBuilder,
          (
            BarisOpname,
            BaseReferences<_$BasisData, $TabelOpnameTable, BarisOpname>,
          ),
          BarisOpname,
          PrefetchHooks Function()
        > {
  $$TabelOpnameTableTableManager(_$BasisData db, $TabelOpnameTable table)
    : super(
        TableManagerState(
          db: db,
          table: table,
          createFilteringComposer: () =>
              $$TabelOpnameTableFilterComposer($db: db, $table: table),
          createOrderingComposer: () =>
              $$TabelOpnameTableOrderingComposer($db: db, $table: table),
          createComputedFieldComposer: () =>
              $$TabelOpnameTableAnnotationComposer($db: db, $table: table),
          updateCompanionCallback:
              ({
                Value<String> kecamatan = const Value.absent(),
                Value<DateTime> diubahPada = const Value.absent(),
                Value<String> diubahOleh = const Value.absent(),
                Value<int?> seqServer = const Value.absent(),
                Value<String> id = const Value.absent(),
                Value<String> gudangId = const Value.absent(),
                Value<String> komoditas = const Value.absent(),
                Value<double> beratSistemKg = const Value.absent(),
                Value<double> beratFisikKg = const Value.absent(),
                Value<double> selisihKg = const Value.absent(),
                Value<double> selisihPersen = const Value.absent(),
                Value<bool> disesuaikan = const Value.absent(),
                Value<String> catatan = const Value.absent(),
                Value<int> rowid = const Value.absent(),
              }) => TabelOpnameCompanion(
                kecamatan: kecamatan,
                diubahPada: diubahPada,
                diubahOleh: diubahOleh,
                seqServer: seqServer,
                id: id,
                gudangId: gudangId,
                komoditas: komoditas,
                beratSistemKg: beratSistemKg,
                beratFisikKg: beratFisikKg,
                selisihKg: selisihKg,
                selisihPersen: selisihPersen,
                disesuaikan: disesuaikan,
                catatan: catatan,
                rowid: rowid,
              ),
          createCompanionCallback:
              ({
                required String kecamatan,
                required DateTime diubahPada,
                required String diubahOleh,
                Value<int?> seqServer = const Value.absent(),
                required String id,
                required String gudangId,
                required String komoditas,
                required double beratSistemKg,
                required double beratFisikKg,
                required double selisihKg,
                required double selisihPersen,
                required bool disesuaikan,
                required String catatan,
                Value<int> rowid = const Value.absent(),
              }) => TabelOpnameCompanion.insert(
                kecamatan: kecamatan,
                diubahPada: diubahPada,
                diubahOleh: diubahOleh,
                seqServer: seqServer,
                id: id,
                gudangId: gudangId,
                komoditas: komoditas,
                beratSistemKg: beratSistemKg,
                beratFisikKg: beratFisikKg,
                selisihKg: selisihKg,
                selisihPersen: selisihPersen,
                disesuaikan: disesuaikan,
                catatan: catatan,
                rowid: rowid,
              ),
          withReferenceMapper: (p0) => p0
              .map((e) => (e.readTable(table), BaseReferences(db, table, e)))
              .toList(),
          prefetchHooksCallback: null,
        ),
      );
}

typedef $$TabelOpnameTableProcessedTableManager =
    ProcessedTableManager<
      _$BasisData,
      $TabelOpnameTable,
      BarisOpname,
      $$TabelOpnameTableFilterComposer,
      $$TabelOpnameTableOrderingComposer,
      $$TabelOpnameTableAnnotationComposer,
      $$TabelOpnameTableCreateCompanionBuilder,
      $$TabelOpnameTableUpdateCompanionBuilder,
      (
        BarisOpname,
        BaseReferences<_$BasisData, $TabelOpnameTable, BarisOpname>,
      ),
      BarisOpname,
      PrefetchHooks Function()
    >;
typedef $$TabelStandarGradeTableCreateCompanionBuilder =
    TabelStandarGradeCompanion Function({
      required String kecamatan,
      required DateTime diubahPada,
      required String diubahOleh,
      Value<int?> seqServer,
      required String id,
      required String komoditas,
      required String grade,
      required String nama,
      required String kriteria,
      Value<String?> fotoPanduanId,
      Value<int> urutan,
      Value<bool> aktif,
      Value<int> rowid,
    });
typedef $$TabelStandarGradeTableUpdateCompanionBuilder =
    TabelStandarGradeCompanion Function({
      Value<String> kecamatan,
      Value<DateTime> diubahPada,
      Value<String> diubahOleh,
      Value<int?> seqServer,
      Value<String> id,
      Value<String> komoditas,
      Value<String> grade,
      Value<String> nama,
      Value<String> kriteria,
      Value<String?> fotoPanduanId,
      Value<int> urutan,
      Value<bool> aktif,
      Value<int> rowid,
    });

class $$TabelStandarGradeTableFilterComposer
    extends Composer<_$BasisData, $TabelStandarGradeTable> {
  $$TabelStandarGradeTableFilterComposer({
    required super.$db,
    required super.$table,
    super.joinBuilder,
    super.$addJoinBuilderToRootComposer,
    super.$removeJoinBuilderFromRootComposer,
  });
  ColumnFilters<String> get kecamatan => $composableBuilder(
    column: $table.kecamatan,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<DateTime> get diubahPada => $composableBuilder(
    column: $table.diubahPada,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<String> get diubahOleh => $composableBuilder(
    column: $table.diubahOleh,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<int> get seqServer => $composableBuilder(
    column: $table.seqServer,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<String> get id => $composableBuilder(
    column: $table.id,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<String> get komoditas => $composableBuilder(
    column: $table.komoditas,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<String> get grade => $composableBuilder(
    column: $table.grade,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<String> get nama => $composableBuilder(
    column: $table.nama,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<String> get kriteria => $composableBuilder(
    column: $table.kriteria,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<String> get fotoPanduanId => $composableBuilder(
    column: $table.fotoPanduanId,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<int> get urutan => $composableBuilder(
    column: $table.urutan,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<bool> get aktif => $composableBuilder(
    column: $table.aktif,
    builder: (column) => ColumnFilters(column),
  );
}

class $$TabelStandarGradeTableOrderingComposer
    extends Composer<_$BasisData, $TabelStandarGradeTable> {
  $$TabelStandarGradeTableOrderingComposer({
    required super.$db,
    required super.$table,
    super.joinBuilder,
    super.$addJoinBuilderToRootComposer,
    super.$removeJoinBuilderFromRootComposer,
  });
  ColumnOrderings<String> get kecamatan => $composableBuilder(
    column: $table.kecamatan,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<DateTime> get diubahPada => $composableBuilder(
    column: $table.diubahPada,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get diubahOleh => $composableBuilder(
    column: $table.diubahOleh,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<int> get seqServer => $composableBuilder(
    column: $table.seqServer,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get id => $composableBuilder(
    column: $table.id,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get komoditas => $composableBuilder(
    column: $table.komoditas,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get grade => $composableBuilder(
    column: $table.grade,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get nama => $composableBuilder(
    column: $table.nama,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get kriteria => $composableBuilder(
    column: $table.kriteria,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get fotoPanduanId => $composableBuilder(
    column: $table.fotoPanduanId,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<int> get urutan => $composableBuilder(
    column: $table.urutan,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<bool> get aktif => $composableBuilder(
    column: $table.aktif,
    builder: (column) => ColumnOrderings(column),
  );
}

class $$TabelStandarGradeTableAnnotationComposer
    extends Composer<_$BasisData, $TabelStandarGradeTable> {
  $$TabelStandarGradeTableAnnotationComposer({
    required super.$db,
    required super.$table,
    super.joinBuilder,
    super.$addJoinBuilderToRootComposer,
    super.$removeJoinBuilderFromRootComposer,
  });
  GeneratedColumn<String> get kecamatan =>
      $composableBuilder(column: $table.kecamatan, builder: (column) => column);

  GeneratedColumn<DateTime> get diubahPada => $composableBuilder(
    column: $table.diubahPada,
    builder: (column) => column,
  );

  GeneratedColumn<String> get diubahOleh => $composableBuilder(
    column: $table.diubahOleh,
    builder: (column) => column,
  );

  GeneratedColumn<int> get seqServer =>
      $composableBuilder(column: $table.seqServer, builder: (column) => column);

  GeneratedColumn<String> get id =>
      $composableBuilder(column: $table.id, builder: (column) => column);

  GeneratedColumn<String> get komoditas =>
      $composableBuilder(column: $table.komoditas, builder: (column) => column);

  GeneratedColumn<String> get grade =>
      $composableBuilder(column: $table.grade, builder: (column) => column);

  GeneratedColumn<String> get nama =>
      $composableBuilder(column: $table.nama, builder: (column) => column);

  GeneratedColumn<String> get kriteria =>
      $composableBuilder(column: $table.kriteria, builder: (column) => column);

  GeneratedColumn<String> get fotoPanduanId => $composableBuilder(
    column: $table.fotoPanduanId,
    builder: (column) => column,
  );

  GeneratedColumn<int> get urutan =>
      $composableBuilder(column: $table.urutan, builder: (column) => column);

  GeneratedColumn<bool> get aktif =>
      $composableBuilder(column: $table.aktif, builder: (column) => column);
}

class $$TabelStandarGradeTableTableManager
    extends
        RootTableManager<
          _$BasisData,
          $TabelStandarGradeTable,
          BarisStandarGrade,
          $$TabelStandarGradeTableFilterComposer,
          $$TabelStandarGradeTableOrderingComposer,
          $$TabelStandarGradeTableAnnotationComposer,
          $$TabelStandarGradeTableCreateCompanionBuilder,
          $$TabelStandarGradeTableUpdateCompanionBuilder,
          (
            BarisStandarGrade,
            BaseReferences<
              _$BasisData,
              $TabelStandarGradeTable,
              BarisStandarGrade
            >,
          ),
          BarisStandarGrade,
          PrefetchHooks Function()
        > {
  $$TabelStandarGradeTableTableManager(
    _$BasisData db,
    $TabelStandarGradeTable table,
  ) : super(
        TableManagerState(
          db: db,
          table: table,
          createFilteringComposer: () =>
              $$TabelStandarGradeTableFilterComposer($db: db, $table: table),
          createOrderingComposer: () =>
              $$TabelStandarGradeTableOrderingComposer($db: db, $table: table),
          createComputedFieldComposer: () =>
              $$TabelStandarGradeTableAnnotationComposer(
                $db: db,
                $table: table,
              ),
          updateCompanionCallback:
              ({
                Value<String> kecamatan = const Value.absent(),
                Value<DateTime> diubahPada = const Value.absent(),
                Value<String> diubahOleh = const Value.absent(),
                Value<int?> seqServer = const Value.absent(),
                Value<String> id = const Value.absent(),
                Value<String> komoditas = const Value.absent(),
                Value<String> grade = const Value.absent(),
                Value<String> nama = const Value.absent(),
                Value<String> kriteria = const Value.absent(),
                Value<String?> fotoPanduanId = const Value.absent(),
                Value<int> urutan = const Value.absent(),
                Value<bool> aktif = const Value.absent(),
                Value<int> rowid = const Value.absent(),
              }) => TabelStandarGradeCompanion(
                kecamatan: kecamatan,
                diubahPada: diubahPada,
                diubahOleh: diubahOleh,
                seqServer: seqServer,
                id: id,
                komoditas: komoditas,
                grade: grade,
                nama: nama,
                kriteria: kriteria,
                fotoPanduanId: fotoPanduanId,
                urutan: urutan,
                aktif: aktif,
                rowid: rowid,
              ),
          createCompanionCallback:
              ({
                required String kecamatan,
                required DateTime diubahPada,
                required String diubahOleh,
                Value<int?> seqServer = const Value.absent(),
                required String id,
                required String komoditas,
                required String grade,
                required String nama,
                required String kriteria,
                Value<String?> fotoPanduanId = const Value.absent(),
                Value<int> urutan = const Value.absent(),
                Value<bool> aktif = const Value.absent(),
                Value<int> rowid = const Value.absent(),
              }) => TabelStandarGradeCompanion.insert(
                kecamatan: kecamatan,
                diubahPada: diubahPada,
                diubahOleh: diubahOleh,
                seqServer: seqServer,
                id: id,
                komoditas: komoditas,
                grade: grade,
                nama: nama,
                kriteria: kriteria,
                fotoPanduanId: fotoPanduanId,
                urutan: urutan,
                aktif: aktif,
                rowid: rowid,
              ),
          withReferenceMapper: (p0) => p0
              .map((e) => (e.readTable(table), BaseReferences(db, table, e)))
              .toList(),
          prefetchHooksCallback: null,
        ),
      );
}

typedef $$TabelStandarGradeTableProcessedTableManager =
    ProcessedTableManager<
      _$BasisData,
      $TabelStandarGradeTable,
      BarisStandarGrade,
      $$TabelStandarGradeTableFilterComposer,
      $$TabelStandarGradeTableOrderingComposer,
      $$TabelStandarGradeTableAnnotationComposer,
      $$TabelStandarGradeTableCreateCompanionBuilder,
      $$TabelStandarGradeTableUpdateCompanionBuilder,
      (
        BarisStandarGrade,
        BaseReferences<_$BasisData, $TabelStandarGradeTable, BarisStandarGrade>,
      ),
      BarisStandarGrade,
      PrefetchHooks Function()
    >;
typedef $$TabelHargaTableCreateCompanionBuilder =
    TabelHargaCompanion Function({
      required String kecamatan,
      required DateTime diubahPada,
      required String diubahOleh,
      Value<int?> seqServer,
      required String id,
      required String komoditas,
      required String grade,
      required int hargaPerKg,
      required DateTime berlakuMulai,
      Value<String?> catatan,
      Value<int> rowid,
    });
typedef $$TabelHargaTableUpdateCompanionBuilder =
    TabelHargaCompanion Function({
      Value<String> kecamatan,
      Value<DateTime> diubahPada,
      Value<String> diubahOleh,
      Value<int?> seqServer,
      Value<String> id,
      Value<String> komoditas,
      Value<String> grade,
      Value<int> hargaPerKg,
      Value<DateTime> berlakuMulai,
      Value<String?> catatan,
      Value<int> rowid,
    });

class $$TabelHargaTableFilterComposer
    extends Composer<_$BasisData, $TabelHargaTable> {
  $$TabelHargaTableFilterComposer({
    required super.$db,
    required super.$table,
    super.joinBuilder,
    super.$addJoinBuilderToRootComposer,
    super.$removeJoinBuilderFromRootComposer,
  });
  ColumnFilters<String> get kecamatan => $composableBuilder(
    column: $table.kecamatan,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<DateTime> get diubahPada => $composableBuilder(
    column: $table.diubahPada,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<String> get diubahOleh => $composableBuilder(
    column: $table.diubahOleh,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<int> get seqServer => $composableBuilder(
    column: $table.seqServer,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<String> get id => $composableBuilder(
    column: $table.id,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<String> get komoditas => $composableBuilder(
    column: $table.komoditas,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<String> get grade => $composableBuilder(
    column: $table.grade,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<int> get hargaPerKg => $composableBuilder(
    column: $table.hargaPerKg,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<DateTime> get berlakuMulai => $composableBuilder(
    column: $table.berlakuMulai,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<String> get catatan => $composableBuilder(
    column: $table.catatan,
    builder: (column) => ColumnFilters(column),
  );
}

class $$TabelHargaTableOrderingComposer
    extends Composer<_$BasisData, $TabelHargaTable> {
  $$TabelHargaTableOrderingComposer({
    required super.$db,
    required super.$table,
    super.joinBuilder,
    super.$addJoinBuilderToRootComposer,
    super.$removeJoinBuilderFromRootComposer,
  });
  ColumnOrderings<String> get kecamatan => $composableBuilder(
    column: $table.kecamatan,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<DateTime> get diubahPada => $composableBuilder(
    column: $table.diubahPada,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get diubahOleh => $composableBuilder(
    column: $table.diubahOleh,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<int> get seqServer => $composableBuilder(
    column: $table.seqServer,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get id => $composableBuilder(
    column: $table.id,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get komoditas => $composableBuilder(
    column: $table.komoditas,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get grade => $composableBuilder(
    column: $table.grade,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<int> get hargaPerKg => $composableBuilder(
    column: $table.hargaPerKg,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<DateTime> get berlakuMulai => $composableBuilder(
    column: $table.berlakuMulai,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get catatan => $composableBuilder(
    column: $table.catatan,
    builder: (column) => ColumnOrderings(column),
  );
}

class $$TabelHargaTableAnnotationComposer
    extends Composer<_$BasisData, $TabelHargaTable> {
  $$TabelHargaTableAnnotationComposer({
    required super.$db,
    required super.$table,
    super.joinBuilder,
    super.$addJoinBuilderToRootComposer,
    super.$removeJoinBuilderFromRootComposer,
  });
  GeneratedColumn<String> get kecamatan =>
      $composableBuilder(column: $table.kecamatan, builder: (column) => column);

  GeneratedColumn<DateTime> get diubahPada => $composableBuilder(
    column: $table.diubahPada,
    builder: (column) => column,
  );

  GeneratedColumn<String> get diubahOleh => $composableBuilder(
    column: $table.diubahOleh,
    builder: (column) => column,
  );

  GeneratedColumn<int> get seqServer =>
      $composableBuilder(column: $table.seqServer, builder: (column) => column);

  GeneratedColumn<String> get id =>
      $composableBuilder(column: $table.id, builder: (column) => column);

  GeneratedColumn<String> get komoditas =>
      $composableBuilder(column: $table.komoditas, builder: (column) => column);

  GeneratedColumn<String> get grade =>
      $composableBuilder(column: $table.grade, builder: (column) => column);

  GeneratedColumn<int> get hargaPerKg => $composableBuilder(
    column: $table.hargaPerKg,
    builder: (column) => column,
  );

  GeneratedColumn<DateTime> get berlakuMulai => $composableBuilder(
    column: $table.berlakuMulai,
    builder: (column) => column,
  );

  GeneratedColumn<String> get catatan =>
      $composableBuilder(column: $table.catatan, builder: (column) => column);
}

class $$TabelHargaTableTableManager
    extends
        RootTableManager<
          _$BasisData,
          $TabelHargaTable,
          BarisHarga,
          $$TabelHargaTableFilterComposer,
          $$TabelHargaTableOrderingComposer,
          $$TabelHargaTableAnnotationComposer,
          $$TabelHargaTableCreateCompanionBuilder,
          $$TabelHargaTableUpdateCompanionBuilder,
          (
            BarisHarga,
            BaseReferences<_$BasisData, $TabelHargaTable, BarisHarga>,
          ),
          BarisHarga,
          PrefetchHooks Function()
        > {
  $$TabelHargaTableTableManager(_$BasisData db, $TabelHargaTable table)
    : super(
        TableManagerState(
          db: db,
          table: table,
          createFilteringComposer: () =>
              $$TabelHargaTableFilterComposer($db: db, $table: table),
          createOrderingComposer: () =>
              $$TabelHargaTableOrderingComposer($db: db, $table: table),
          createComputedFieldComposer: () =>
              $$TabelHargaTableAnnotationComposer($db: db, $table: table),
          updateCompanionCallback:
              ({
                Value<String> kecamatan = const Value.absent(),
                Value<DateTime> diubahPada = const Value.absent(),
                Value<String> diubahOleh = const Value.absent(),
                Value<int?> seqServer = const Value.absent(),
                Value<String> id = const Value.absent(),
                Value<String> komoditas = const Value.absent(),
                Value<String> grade = const Value.absent(),
                Value<int> hargaPerKg = const Value.absent(),
                Value<DateTime> berlakuMulai = const Value.absent(),
                Value<String?> catatan = const Value.absent(),
                Value<int> rowid = const Value.absent(),
              }) => TabelHargaCompanion(
                kecamatan: kecamatan,
                diubahPada: diubahPada,
                diubahOleh: diubahOleh,
                seqServer: seqServer,
                id: id,
                komoditas: komoditas,
                grade: grade,
                hargaPerKg: hargaPerKg,
                berlakuMulai: berlakuMulai,
                catatan: catatan,
                rowid: rowid,
              ),
          createCompanionCallback:
              ({
                required String kecamatan,
                required DateTime diubahPada,
                required String diubahOleh,
                Value<int?> seqServer = const Value.absent(),
                required String id,
                required String komoditas,
                required String grade,
                required int hargaPerKg,
                required DateTime berlakuMulai,
                Value<String?> catatan = const Value.absent(),
                Value<int> rowid = const Value.absent(),
              }) => TabelHargaCompanion.insert(
                kecamatan: kecamatan,
                diubahPada: diubahPada,
                diubahOleh: diubahOleh,
                seqServer: seqServer,
                id: id,
                komoditas: komoditas,
                grade: grade,
                hargaPerKg: hargaPerKg,
                berlakuMulai: berlakuMulai,
                catatan: catatan,
                rowid: rowid,
              ),
          withReferenceMapper: (p0) => p0
              .map((e) => (e.readTable(table), BaseReferences(db, table, e)))
              .toList(),
          prefetchHooksCallback: null,
        ),
      );
}

typedef $$TabelHargaTableProcessedTableManager =
    ProcessedTableManager<
      _$BasisData,
      $TabelHargaTable,
      BarisHarga,
      $$TabelHargaTableFilterComposer,
      $$TabelHargaTableOrderingComposer,
      $$TabelHargaTableAnnotationComposer,
      $$TabelHargaTableCreateCompanionBuilder,
      $$TabelHargaTableUpdateCompanionBuilder,
      (BarisHarga, BaseReferences<_$BasisData, $TabelHargaTable, BarisHarga>),
      BarisHarga,
      PrefetchHooks Function()
    >;
typedef $$TabelFotoTableCreateCompanionBuilder =
    TabelFotoCompanion Function({
      required String kecamatan,
      required DateTime diubahPada,
      required String diubahOleh,
      Value<int?> seqServer,
      required String id,
      required String jenis,
      Value<String?> jalurLokal,
      Value<bool> terunggah,
      Value<int> rowid,
    });
typedef $$TabelFotoTableUpdateCompanionBuilder =
    TabelFotoCompanion Function({
      Value<String> kecamatan,
      Value<DateTime> diubahPada,
      Value<String> diubahOleh,
      Value<int?> seqServer,
      Value<String> id,
      Value<String> jenis,
      Value<String?> jalurLokal,
      Value<bool> terunggah,
      Value<int> rowid,
    });

class $$TabelFotoTableFilterComposer
    extends Composer<_$BasisData, $TabelFotoTable> {
  $$TabelFotoTableFilterComposer({
    required super.$db,
    required super.$table,
    super.joinBuilder,
    super.$addJoinBuilderToRootComposer,
    super.$removeJoinBuilderFromRootComposer,
  });
  ColumnFilters<String> get kecamatan => $composableBuilder(
    column: $table.kecamatan,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<DateTime> get diubahPada => $composableBuilder(
    column: $table.diubahPada,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<String> get diubahOleh => $composableBuilder(
    column: $table.diubahOleh,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<int> get seqServer => $composableBuilder(
    column: $table.seqServer,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<String> get id => $composableBuilder(
    column: $table.id,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<String> get jenis => $composableBuilder(
    column: $table.jenis,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<String> get jalurLokal => $composableBuilder(
    column: $table.jalurLokal,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<bool> get terunggah => $composableBuilder(
    column: $table.terunggah,
    builder: (column) => ColumnFilters(column),
  );
}

class $$TabelFotoTableOrderingComposer
    extends Composer<_$BasisData, $TabelFotoTable> {
  $$TabelFotoTableOrderingComposer({
    required super.$db,
    required super.$table,
    super.joinBuilder,
    super.$addJoinBuilderToRootComposer,
    super.$removeJoinBuilderFromRootComposer,
  });
  ColumnOrderings<String> get kecamatan => $composableBuilder(
    column: $table.kecamatan,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<DateTime> get diubahPada => $composableBuilder(
    column: $table.diubahPada,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get diubahOleh => $composableBuilder(
    column: $table.diubahOleh,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<int> get seqServer => $composableBuilder(
    column: $table.seqServer,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get id => $composableBuilder(
    column: $table.id,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get jenis => $composableBuilder(
    column: $table.jenis,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get jalurLokal => $composableBuilder(
    column: $table.jalurLokal,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<bool> get terunggah => $composableBuilder(
    column: $table.terunggah,
    builder: (column) => ColumnOrderings(column),
  );
}

class $$TabelFotoTableAnnotationComposer
    extends Composer<_$BasisData, $TabelFotoTable> {
  $$TabelFotoTableAnnotationComposer({
    required super.$db,
    required super.$table,
    super.joinBuilder,
    super.$addJoinBuilderToRootComposer,
    super.$removeJoinBuilderFromRootComposer,
  });
  GeneratedColumn<String> get kecamatan =>
      $composableBuilder(column: $table.kecamatan, builder: (column) => column);

  GeneratedColumn<DateTime> get diubahPada => $composableBuilder(
    column: $table.diubahPada,
    builder: (column) => column,
  );

  GeneratedColumn<String> get diubahOleh => $composableBuilder(
    column: $table.diubahOleh,
    builder: (column) => column,
  );

  GeneratedColumn<int> get seqServer =>
      $composableBuilder(column: $table.seqServer, builder: (column) => column);

  GeneratedColumn<String> get id =>
      $composableBuilder(column: $table.id, builder: (column) => column);

  GeneratedColumn<String> get jenis =>
      $composableBuilder(column: $table.jenis, builder: (column) => column);

  GeneratedColumn<String> get jalurLokal => $composableBuilder(
    column: $table.jalurLokal,
    builder: (column) => column,
  );

  GeneratedColumn<bool> get terunggah =>
      $composableBuilder(column: $table.terunggah, builder: (column) => column);
}

class $$TabelFotoTableTableManager
    extends
        RootTableManager<
          _$BasisData,
          $TabelFotoTable,
          BarisFoto,
          $$TabelFotoTableFilterComposer,
          $$TabelFotoTableOrderingComposer,
          $$TabelFotoTableAnnotationComposer,
          $$TabelFotoTableCreateCompanionBuilder,
          $$TabelFotoTableUpdateCompanionBuilder,
          (BarisFoto, BaseReferences<_$BasisData, $TabelFotoTable, BarisFoto>),
          BarisFoto,
          PrefetchHooks Function()
        > {
  $$TabelFotoTableTableManager(_$BasisData db, $TabelFotoTable table)
    : super(
        TableManagerState(
          db: db,
          table: table,
          createFilteringComposer: () =>
              $$TabelFotoTableFilterComposer($db: db, $table: table),
          createOrderingComposer: () =>
              $$TabelFotoTableOrderingComposer($db: db, $table: table),
          createComputedFieldComposer: () =>
              $$TabelFotoTableAnnotationComposer($db: db, $table: table),
          updateCompanionCallback:
              ({
                Value<String> kecamatan = const Value.absent(),
                Value<DateTime> diubahPada = const Value.absent(),
                Value<String> diubahOleh = const Value.absent(),
                Value<int?> seqServer = const Value.absent(),
                Value<String> id = const Value.absent(),
                Value<String> jenis = const Value.absent(),
                Value<String?> jalurLokal = const Value.absent(),
                Value<bool> terunggah = const Value.absent(),
                Value<int> rowid = const Value.absent(),
              }) => TabelFotoCompanion(
                kecamatan: kecamatan,
                diubahPada: diubahPada,
                diubahOleh: diubahOleh,
                seqServer: seqServer,
                id: id,
                jenis: jenis,
                jalurLokal: jalurLokal,
                terunggah: terunggah,
                rowid: rowid,
              ),
          createCompanionCallback:
              ({
                required String kecamatan,
                required DateTime diubahPada,
                required String diubahOleh,
                Value<int?> seqServer = const Value.absent(),
                required String id,
                required String jenis,
                Value<String?> jalurLokal = const Value.absent(),
                Value<bool> terunggah = const Value.absent(),
                Value<int> rowid = const Value.absent(),
              }) => TabelFotoCompanion.insert(
                kecamatan: kecamatan,
                diubahPada: diubahPada,
                diubahOleh: diubahOleh,
                seqServer: seqServer,
                id: id,
                jenis: jenis,
                jalurLokal: jalurLokal,
                terunggah: terunggah,
                rowid: rowid,
              ),
          withReferenceMapper: (p0) => p0
              .map((e) => (e.readTable(table), BaseReferences(db, table, e)))
              .toList(),
          prefetchHooksCallback: null,
        ),
      );
}

typedef $$TabelFotoTableProcessedTableManager =
    ProcessedTableManager<
      _$BasisData,
      $TabelFotoTable,
      BarisFoto,
      $$TabelFotoTableFilterComposer,
      $$TabelFotoTableOrderingComposer,
      $$TabelFotoTableAnnotationComposer,
      $$TabelFotoTableCreateCompanionBuilder,
      $$TabelFotoTableUpdateCompanionBuilder,
      (BarisFoto, BaseReferences<_$BasisData, $TabelFotoTable, BarisFoto>),
      BarisFoto,
      PrefetchHooks Function()
    >;
typedef $$TabelUjiSilangTableCreateCompanionBuilder =
    TabelUjiSilangCompanion Function({
      required String kecamatan,
      required DateTime diubahPada,
      required String diubahOleh,
      Value<int?> seqServer,
      required String id,
      required String pembelianId,
      required String gradePetugas,
      required String gradePembeli,
      required String pembeli,
      Value<String?> catatan,
      Value<int> rowid,
    });
typedef $$TabelUjiSilangTableUpdateCompanionBuilder =
    TabelUjiSilangCompanion Function({
      Value<String> kecamatan,
      Value<DateTime> diubahPada,
      Value<String> diubahOleh,
      Value<int?> seqServer,
      Value<String> id,
      Value<String> pembelianId,
      Value<String> gradePetugas,
      Value<String> gradePembeli,
      Value<String> pembeli,
      Value<String?> catatan,
      Value<int> rowid,
    });

class $$TabelUjiSilangTableFilterComposer
    extends Composer<_$BasisData, $TabelUjiSilangTable> {
  $$TabelUjiSilangTableFilterComposer({
    required super.$db,
    required super.$table,
    super.joinBuilder,
    super.$addJoinBuilderToRootComposer,
    super.$removeJoinBuilderFromRootComposer,
  });
  ColumnFilters<String> get kecamatan => $composableBuilder(
    column: $table.kecamatan,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<DateTime> get diubahPada => $composableBuilder(
    column: $table.diubahPada,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<String> get diubahOleh => $composableBuilder(
    column: $table.diubahOleh,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<int> get seqServer => $composableBuilder(
    column: $table.seqServer,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<String> get id => $composableBuilder(
    column: $table.id,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<String> get pembelianId => $composableBuilder(
    column: $table.pembelianId,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<String> get gradePetugas => $composableBuilder(
    column: $table.gradePetugas,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<String> get gradePembeli => $composableBuilder(
    column: $table.gradePembeli,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<String> get pembeli => $composableBuilder(
    column: $table.pembeli,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<String> get catatan => $composableBuilder(
    column: $table.catatan,
    builder: (column) => ColumnFilters(column),
  );
}

class $$TabelUjiSilangTableOrderingComposer
    extends Composer<_$BasisData, $TabelUjiSilangTable> {
  $$TabelUjiSilangTableOrderingComposer({
    required super.$db,
    required super.$table,
    super.joinBuilder,
    super.$addJoinBuilderToRootComposer,
    super.$removeJoinBuilderFromRootComposer,
  });
  ColumnOrderings<String> get kecamatan => $composableBuilder(
    column: $table.kecamatan,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<DateTime> get diubahPada => $composableBuilder(
    column: $table.diubahPada,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get diubahOleh => $composableBuilder(
    column: $table.diubahOleh,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<int> get seqServer => $composableBuilder(
    column: $table.seqServer,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get id => $composableBuilder(
    column: $table.id,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get pembelianId => $composableBuilder(
    column: $table.pembelianId,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get gradePetugas => $composableBuilder(
    column: $table.gradePetugas,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get gradePembeli => $composableBuilder(
    column: $table.gradePembeli,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get pembeli => $composableBuilder(
    column: $table.pembeli,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get catatan => $composableBuilder(
    column: $table.catatan,
    builder: (column) => ColumnOrderings(column),
  );
}

class $$TabelUjiSilangTableAnnotationComposer
    extends Composer<_$BasisData, $TabelUjiSilangTable> {
  $$TabelUjiSilangTableAnnotationComposer({
    required super.$db,
    required super.$table,
    super.joinBuilder,
    super.$addJoinBuilderToRootComposer,
    super.$removeJoinBuilderFromRootComposer,
  });
  GeneratedColumn<String> get kecamatan =>
      $composableBuilder(column: $table.kecamatan, builder: (column) => column);

  GeneratedColumn<DateTime> get diubahPada => $composableBuilder(
    column: $table.diubahPada,
    builder: (column) => column,
  );

  GeneratedColumn<String> get diubahOleh => $composableBuilder(
    column: $table.diubahOleh,
    builder: (column) => column,
  );

  GeneratedColumn<int> get seqServer =>
      $composableBuilder(column: $table.seqServer, builder: (column) => column);

  GeneratedColumn<String> get id =>
      $composableBuilder(column: $table.id, builder: (column) => column);

  GeneratedColumn<String> get pembelianId => $composableBuilder(
    column: $table.pembelianId,
    builder: (column) => column,
  );

  GeneratedColumn<String> get gradePetugas => $composableBuilder(
    column: $table.gradePetugas,
    builder: (column) => column,
  );

  GeneratedColumn<String> get gradePembeli => $composableBuilder(
    column: $table.gradePembeli,
    builder: (column) => column,
  );

  GeneratedColumn<String> get pembeli =>
      $composableBuilder(column: $table.pembeli, builder: (column) => column);

  GeneratedColumn<String> get catatan =>
      $composableBuilder(column: $table.catatan, builder: (column) => column);
}

class $$TabelUjiSilangTableTableManager
    extends
        RootTableManager<
          _$BasisData,
          $TabelUjiSilangTable,
          BarisUjiSilang,
          $$TabelUjiSilangTableFilterComposer,
          $$TabelUjiSilangTableOrderingComposer,
          $$TabelUjiSilangTableAnnotationComposer,
          $$TabelUjiSilangTableCreateCompanionBuilder,
          $$TabelUjiSilangTableUpdateCompanionBuilder,
          (
            BarisUjiSilang,
            BaseReferences<_$BasisData, $TabelUjiSilangTable, BarisUjiSilang>,
          ),
          BarisUjiSilang,
          PrefetchHooks Function()
        > {
  $$TabelUjiSilangTableTableManager(_$BasisData db, $TabelUjiSilangTable table)
    : super(
        TableManagerState(
          db: db,
          table: table,
          createFilteringComposer: () =>
              $$TabelUjiSilangTableFilterComposer($db: db, $table: table),
          createOrderingComposer: () =>
              $$TabelUjiSilangTableOrderingComposer($db: db, $table: table),
          createComputedFieldComposer: () =>
              $$TabelUjiSilangTableAnnotationComposer($db: db, $table: table),
          updateCompanionCallback:
              ({
                Value<String> kecamatan = const Value.absent(),
                Value<DateTime> diubahPada = const Value.absent(),
                Value<String> diubahOleh = const Value.absent(),
                Value<int?> seqServer = const Value.absent(),
                Value<String> id = const Value.absent(),
                Value<String> pembelianId = const Value.absent(),
                Value<String> gradePetugas = const Value.absent(),
                Value<String> gradePembeli = const Value.absent(),
                Value<String> pembeli = const Value.absent(),
                Value<String?> catatan = const Value.absent(),
                Value<int> rowid = const Value.absent(),
              }) => TabelUjiSilangCompanion(
                kecamatan: kecamatan,
                diubahPada: diubahPada,
                diubahOleh: diubahOleh,
                seqServer: seqServer,
                id: id,
                pembelianId: pembelianId,
                gradePetugas: gradePetugas,
                gradePembeli: gradePembeli,
                pembeli: pembeli,
                catatan: catatan,
                rowid: rowid,
              ),
          createCompanionCallback:
              ({
                required String kecamatan,
                required DateTime diubahPada,
                required String diubahOleh,
                Value<int?> seqServer = const Value.absent(),
                required String id,
                required String pembelianId,
                required String gradePetugas,
                required String gradePembeli,
                required String pembeli,
                Value<String?> catatan = const Value.absent(),
                Value<int> rowid = const Value.absent(),
              }) => TabelUjiSilangCompanion.insert(
                kecamatan: kecamatan,
                diubahPada: diubahPada,
                diubahOleh: diubahOleh,
                seqServer: seqServer,
                id: id,
                pembelianId: pembelianId,
                gradePetugas: gradePetugas,
                gradePembeli: gradePembeli,
                pembeli: pembeli,
                catatan: catatan,
                rowid: rowid,
              ),
          withReferenceMapper: (p0) => p0
              .map((e) => (e.readTable(table), BaseReferences(db, table, e)))
              .toList(),
          prefetchHooksCallback: null,
        ),
      );
}

typedef $$TabelUjiSilangTableProcessedTableManager =
    ProcessedTableManager<
      _$BasisData,
      $TabelUjiSilangTable,
      BarisUjiSilang,
      $$TabelUjiSilangTableFilterComposer,
      $$TabelUjiSilangTableOrderingComposer,
      $$TabelUjiSilangTableAnnotationComposer,
      $$TabelUjiSilangTableCreateCompanionBuilder,
      $$TabelUjiSilangTableUpdateCompanionBuilder,
      (
        BarisUjiSilang,
        BaseReferences<_$BasisData, $TabelUjiSilangTable, BarisUjiSilang>,
      ),
      BarisUjiSilang,
      PrefetchHooks Function()
    >;
typedef $$TabelSlipTableCreateCompanionBuilder =
    TabelSlipCompanion Function({
      required String kecamatan,
      required DateTime diubahPada,
      required String diubahOleh,
      Value<int?> seqServer,
      required String id,
      required String jenis,
      required String refId,
      Value<String?> noNota,
      Value<String?> petaniNama,
      Value<String?> tujuan,
      required String kanal,
      required String status,
      Value<String?> keterangan,
      required String isi,
      Value<int> rowid,
    });
typedef $$TabelSlipTableUpdateCompanionBuilder =
    TabelSlipCompanion Function({
      Value<String> kecamatan,
      Value<DateTime> diubahPada,
      Value<String> diubahOleh,
      Value<int?> seqServer,
      Value<String> id,
      Value<String> jenis,
      Value<String> refId,
      Value<String?> noNota,
      Value<String?> petaniNama,
      Value<String?> tujuan,
      Value<String> kanal,
      Value<String> status,
      Value<String?> keterangan,
      Value<String> isi,
      Value<int> rowid,
    });

class $$TabelSlipTableFilterComposer
    extends Composer<_$BasisData, $TabelSlipTable> {
  $$TabelSlipTableFilterComposer({
    required super.$db,
    required super.$table,
    super.joinBuilder,
    super.$addJoinBuilderToRootComposer,
    super.$removeJoinBuilderFromRootComposer,
  });
  ColumnFilters<String> get kecamatan => $composableBuilder(
    column: $table.kecamatan,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<DateTime> get diubahPada => $composableBuilder(
    column: $table.diubahPada,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<String> get diubahOleh => $composableBuilder(
    column: $table.diubahOleh,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<int> get seqServer => $composableBuilder(
    column: $table.seqServer,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<String> get id => $composableBuilder(
    column: $table.id,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<String> get jenis => $composableBuilder(
    column: $table.jenis,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<String> get refId => $composableBuilder(
    column: $table.refId,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<String> get noNota => $composableBuilder(
    column: $table.noNota,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<String> get petaniNama => $composableBuilder(
    column: $table.petaniNama,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<String> get tujuan => $composableBuilder(
    column: $table.tujuan,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<String> get kanal => $composableBuilder(
    column: $table.kanal,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<String> get status => $composableBuilder(
    column: $table.status,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<String> get keterangan => $composableBuilder(
    column: $table.keterangan,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<String> get isi => $composableBuilder(
    column: $table.isi,
    builder: (column) => ColumnFilters(column),
  );
}

class $$TabelSlipTableOrderingComposer
    extends Composer<_$BasisData, $TabelSlipTable> {
  $$TabelSlipTableOrderingComposer({
    required super.$db,
    required super.$table,
    super.joinBuilder,
    super.$addJoinBuilderToRootComposer,
    super.$removeJoinBuilderFromRootComposer,
  });
  ColumnOrderings<String> get kecamatan => $composableBuilder(
    column: $table.kecamatan,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<DateTime> get diubahPada => $composableBuilder(
    column: $table.diubahPada,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get diubahOleh => $composableBuilder(
    column: $table.diubahOleh,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<int> get seqServer => $composableBuilder(
    column: $table.seqServer,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get id => $composableBuilder(
    column: $table.id,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get jenis => $composableBuilder(
    column: $table.jenis,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get refId => $composableBuilder(
    column: $table.refId,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get noNota => $composableBuilder(
    column: $table.noNota,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get petaniNama => $composableBuilder(
    column: $table.petaniNama,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get tujuan => $composableBuilder(
    column: $table.tujuan,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get kanal => $composableBuilder(
    column: $table.kanal,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get status => $composableBuilder(
    column: $table.status,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get keterangan => $composableBuilder(
    column: $table.keterangan,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get isi => $composableBuilder(
    column: $table.isi,
    builder: (column) => ColumnOrderings(column),
  );
}

class $$TabelSlipTableAnnotationComposer
    extends Composer<_$BasisData, $TabelSlipTable> {
  $$TabelSlipTableAnnotationComposer({
    required super.$db,
    required super.$table,
    super.joinBuilder,
    super.$addJoinBuilderToRootComposer,
    super.$removeJoinBuilderFromRootComposer,
  });
  GeneratedColumn<String> get kecamatan =>
      $composableBuilder(column: $table.kecamatan, builder: (column) => column);

  GeneratedColumn<DateTime> get diubahPada => $composableBuilder(
    column: $table.diubahPada,
    builder: (column) => column,
  );

  GeneratedColumn<String> get diubahOleh => $composableBuilder(
    column: $table.diubahOleh,
    builder: (column) => column,
  );

  GeneratedColumn<int> get seqServer =>
      $composableBuilder(column: $table.seqServer, builder: (column) => column);

  GeneratedColumn<String> get id =>
      $composableBuilder(column: $table.id, builder: (column) => column);

  GeneratedColumn<String> get jenis =>
      $composableBuilder(column: $table.jenis, builder: (column) => column);

  GeneratedColumn<String> get refId =>
      $composableBuilder(column: $table.refId, builder: (column) => column);

  GeneratedColumn<String> get noNota =>
      $composableBuilder(column: $table.noNota, builder: (column) => column);

  GeneratedColumn<String> get petaniNama => $composableBuilder(
    column: $table.petaniNama,
    builder: (column) => column,
  );

  GeneratedColumn<String> get tujuan =>
      $composableBuilder(column: $table.tujuan, builder: (column) => column);

  GeneratedColumn<String> get kanal =>
      $composableBuilder(column: $table.kanal, builder: (column) => column);

  GeneratedColumn<String> get status =>
      $composableBuilder(column: $table.status, builder: (column) => column);

  GeneratedColumn<String> get keterangan => $composableBuilder(
    column: $table.keterangan,
    builder: (column) => column,
  );

  GeneratedColumn<String> get isi =>
      $composableBuilder(column: $table.isi, builder: (column) => column);
}

class $$TabelSlipTableTableManager
    extends
        RootTableManager<
          _$BasisData,
          $TabelSlipTable,
          BarisSlip,
          $$TabelSlipTableFilterComposer,
          $$TabelSlipTableOrderingComposer,
          $$TabelSlipTableAnnotationComposer,
          $$TabelSlipTableCreateCompanionBuilder,
          $$TabelSlipTableUpdateCompanionBuilder,
          (BarisSlip, BaseReferences<_$BasisData, $TabelSlipTable, BarisSlip>),
          BarisSlip,
          PrefetchHooks Function()
        > {
  $$TabelSlipTableTableManager(_$BasisData db, $TabelSlipTable table)
    : super(
        TableManagerState(
          db: db,
          table: table,
          createFilteringComposer: () =>
              $$TabelSlipTableFilterComposer($db: db, $table: table),
          createOrderingComposer: () =>
              $$TabelSlipTableOrderingComposer($db: db, $table: table),
          createComputedFieldComposer: () =>
              $$TabelSlipTableAnnotationComposer($db: db, $table: table),
          updateCompanionCallback:
              ({
                Value<String> kecamatan = const Value.absent(),
                Value<DateTime> diubahPada = const Value.absent(),
                Value<String> diubahOleh = const Value.absent(),
                Value<int?> seqServer = const Value.absent(),
                Value<String> id = const Value.absent(),
                Value<String> jenis = const Value.absent(),
                Value<String> refId = const Value.absent(),
                Value<String?> noNota = const Value.absent(),
                Value<String?> petaniNama = const Value.absent(),
                Value<String?> tujuan = const Value.absent(),
                Value<String> kanal = const Value.absent(),
                Value<String> status = const Value.absent(),
                Value<String?> keterangan = const Value.absent(),
                Value<String> isi = const Value.absent(),
                Value<int> rowid = const Value.absent(),
              }) => TabelSlipCompanion(
                kecamatan: kecamatan,
                diubahPada: diubahPada,
                diubahOleh: diubahOleh,
                seqServer: seqServer,
                id: id,
                jenis: jenis,
                refId: refId,
                noNota: noNota,
                petaniNama: petaniNama,
                tujuan: tujuan,
                kanal: kanal,
                status: status,
                keterangan: keterangan,
                isi: isi,
                rowid: rowid,
              ),
          createCompanionCallback:
              ({
                required String kecamatan,
                required DateTime diubahPada,
                required String diubahOleh,
                Value<int?> seqServer = const Value.absent(),
                required String id,
                required String jenis,
                required String refId,
                Value<String?> noNota = const Value.absent(),
                Value<String?> petaniNama = const Value.absent(),
                Value<String?> tujuan = const Value.absent(),
                required String kanal,
                required String status,
                Value<String?> keterangan = const Value.absent(),
                required String isi,
                Value<int> rowid = const Value.absent(),
              }) => TabelSlipCompanion.insert(
                kecamatan: kecamatan,
                diubahPada: diubahPada,
                diubahOleh: diubahOleh,
                seqServer: seqServer,
                id: id,
                jenis: jenis,
                refId: refId,
                noNota: noNota,
                petaniNama: petaniNama,
                tujuan: tujuan,
                kanal: kanal,
                status: status,
                keterangan: keterangan,
                isi: isi,
                rowid: rowid,
              ),
          withReferenceMapper: (p0) => p0
              .map((e) => (e.readTable(table), BaseReferences(db, table, e)))
              .toList(),
          prefetchHooksCallback: null,
        ),
      );
}

typedef $$TabelSlipTableProcessedTableManager =
    ProcessedTableManager<
      _$BasisData,
      $TabelSlipTable,
      BarisSlip,
      $$TabelSlipTableFilterComposer,
      $$TabelSlipTableOrderingComposer,
      $$TabelSlipTableAnnotationComposer,
      $$TabelSlipTableCreateCompanionBuilder,
      $$TabelSlipTableUpdateCompanionBuilder,
      (BarisSlip, BaseReferences<_$BasisData, $TabelSlipTable, BarisSlip>),
      BarisSlip,
      PrefetchHooks Function()
    >;
typedef $$TabelStatusBayarTableCreateCompanionBuilder =
    TabelStatusBayarCompanion Function({
      required String kecamatan,
      required DateTime diubahPada,
      required String diubahOleh,
      Value<int?> seqServer,
      required String id,
      required String pembelianId,
      required String status,
      required int urutan,
      Value<String?> batch,
      Value<DateTime?> tanggalBank,
      Value<String?> keterangan,
      Value<int> rowid,
    });
typedef $$TabelStatusBayarTableUpdateCompanionBuilder =
    TabelStatusBayarCompanion Function({
      Value<String> kecamatan,
      Value<DateTime> diubahPada,
      Value<String> diubahOleh,
      Value<int?> seqServer,
      Value<String> id,
      Value<String> pembelianId,
      Value<String> status,
      Value<int> urutan,
      Value<String?> batch,
      Value<DateTime?> tanggalBank,
      Value<String?> keterangan,
      Value<int> rowid,
    });

class $$TabelStatusBayarTableFilterComposer
    extends Composer<_$BasisData, $TabelStatusBayarTable> {
  $$TabelStatusBayarTableFilterComposer({
    required super.$db,
    required super.$table,
    super.joinBuilder,
    super.$addJoinBuilderToRootComposer,
    super.$removeJoinBuilderFromRootComposer,
  });
  ColumnFilters<String> get kecamatan => $composableBuilder(
    column: $table.kecamatan,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<DateTime> get diubahPada => $composableBuilder(
    column: $table.diubahPada,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<String> get diubahOleh => $composableBuilder(
    column: $table.diubahOleh,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<int> get seqServer => $composableBuilder(
    column: $table.seqServer,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<String> get id => $composableBuilder(
    column: $table.id,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<String> get pembelianId => $composableBuilder(
    column: $table.pembelianId,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<String> get status => $composableBuilder(
    column: $table.status,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<int> get urutan => $composableBuilder(
    column: $table.urutan,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<String> get batch => $composableBuilder(
    column: $table.batch,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<DateTime> get tanggalBank => $composableBuilder(
    column: $table.tanggalBank,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<String> get keterangan => $composableBuilder(
    column: $table.keterangan,
    builder: (column) => ColumnFilters(column),
  );
}

class $$TabelStatusBayarTableOrderingComposer
    extends Composer<_$BasisData, $TabelStatusBayarTable> {
  $$TabelStatusBayarTableOrderingComposer({
    required super.$db,
    required super.$table,
    super.joinBuilder,
    super.$addJoinBuilderToRootComposer,
    super.$removeJoinBuilderFromRootComposer,
  });
  ColumnOrderings<String> get kecamatan => $composableBuilder(
    column: $table.kecamatan,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<DateTime> get diubahPada => $composableBuilder(
    column: $table.diubahPada,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get diubahOleh => $composableBuilder(
    column: $table.diubahOleh,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<int> get seqServer => $composableBuilder(
    column: $table.seqServer,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get id => $composableBuilder(
    column: $table.id,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get pembelianId => $composableBuilder(
    column: $table.pembelianId,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get status => $composableBuilder(
    column: $table.status,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<int> get urutan => $composableBuilder(
    column: $table.urutan,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get batch => $composableBuilder(
    column: $table.batch,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<DateTime> get tanggalBank => $composableBuilder(
    column: $table.tanggalBank,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get keterangan => $composableBuilder(
    column: $table.keterangan,
    builder: (column) => ColumnOrderings(column),
  );
}

class $$TabelStatusBayarTableAnnotationComposer
    extends Composer<_$BasisData, $TabelStatusBayarTable> {
  $$TabelStatusBayarTableAnnotationComposer({
    required super.$db,
    required super.$table,
    super.joinBuilder,
    super.$addJoinBuilderToRootComposer,
    super.$removeJoinBuilderFromRootComposer,
  });
  GeneratedColumn<String> get kecamatan =>
      $composableBuilder(column: $table.kecamatan, builder: (column) => column);

  GeneratedColumn<DateTime> get diubahPada => $composableBuilder(
    column: $table.diubahPada,
    builder: (column) => column,
  );

  GeneratedColumn<String> get diubahOleh => $composableBuilder(
    column: $table.diubahOleh,
    builder: (column) => column,
  );

  GeneratedColumn<int> get seqServer =>
      $composableBuilder(column: $table.seqServer, builder: (column) => column);

  GeneratedColumn<String> get id =>
      $composableBuilder(column: $table.id, builder: (column) => column);

  GeneratedColumn<String> get pembelianId => $composableBuilder(
    column: $table.pembelianId,
    builder: (column) => column,
  );

  GeneratedColumn<String> get status =>
      $composableBuilder(column: $table.status, builder: (column) => column);

  GeneratedColumn<int> get urutan =>
      $composableBuilder(column: $table.urutan, builder: (column) => column);

  GeneratedColumn<String> get batch =>
      $composableBuilder(column: $table.batch, builder: (column) => column);

  GeneratedColumn<DateTime> get tanggalBank => $composableBuilder(
    column: $table.tanggalBank,
    builder: (column) => column,
  );

  GeneratedColumn<String> get keterangan => $composableBuilder(
    column: $table.keterangan,
    builder: (column) => column,
  );
}

class $$TabelStatusBayarTableTableManager
    extends
        RootTableManager<
          _$BasisData,
          $TabelStatusBayarTable,
          BarisStatusBayar,
          $$TabelStatusBayarTableFilterComposer,
          $$TabelStatusBayarTableOrderingComposer,
          $$TabelStatusBayarTableAnnotationComposer,
          $$TabelStatusBayarTableCreateCompanionBuilder,
          $$TabelStatusBayarTableUpdateCompanionBuilder,
          (
            BarisStatusBayar,
            BaseReferences<
              _$BasisData,
              $TabelStatusBayarTable,
              BarisStatusBayar
            >,
          ),
          BarisStatusBayar,
          PrefetchHooks Function()
        > {
  $$TabelStatusBayarTableTableManager(
    _$BasisData db,
    $TabelStatusBayarTable table,
  ) : super(
        TableManagerState(
          db: db,
          table: table,
          createFilteringComposer: () =>
              $$TabelStatusBayarTableFilterComposer($db: db, $table: table),
          createOrderingComposer: () =>
              $$TabelStatusBayarTableOrderingComposer($db: db, $table: table),
          createComputedFieldComposer: () =>
              $$TabelStatusBayarTableAnnotationComposer($db: db, $table: table),
          updateCompanionCallback:
              ({
                Value<String> kecamatan = const Value.absent(),
                Value<DateTime> diubahPada = const Value.absent(),
                Value<String> diubahOleh = const Value.absent(),
                Value<int?> seqServer = const Value.absent(),
                Value<String> id = const Value.absent(),
                Value<String> pembelianId = const Value.absent(),
                Value<String> status = const Value.absent(),
                Value<int> urutan = const Value.absent(),
                Value<String?> batch = const Value.absent(),
                Value<DateTime?> tanggalBank = const Value.absent(),
                Value<String?> keterangan = const Value.absent(),
                Value<int> rowid = const Value.absent(),
              }) => TabelStatusBayarCompanion(
                kecamatan: kecamatan,
                diubahPada: diubahPada,
                diubahOleh: diubahOleh,
                seqServer: seqServer,
                id: id,
                pembelianId: pembelianId,
                status: status,
                urutan: urutan,
                batch: batch,
                tanggalBank: tanggalBank,
                keterangan: keterangan,
                rowid: rowid,
              ),
          createCompanionCallback:
              ({
                required String kecamatan,
                required DateTime diubahPada,
                required String diubahOleh,
                Value<int?> seqServer = const Value.absent(),
                required String id,
                required String pembelianId,
                required String status,
                required int urutan,
                Value<String?> batch = const Value.absent(),
                Value<DateTime?> tanggalBank = const Value.absent(),
                Value<String?> keterangan = const Value.absent(),
                Value<int> rowid = const Value.absent(),
              }) => TabelStatusBayarCompanion.insert(
                kecamatan: kecamatan,
                diubahPada: diubahPada,
                diubahOleh: diubahOleh,
                seqServer: seqServer,
                id: id,
                pembelianId: pembelianId,
                status: status,
                urutan: urutan,
                batch: batch,
                tanggalBank: tanggalBank,
                keterangan: keterangan,
                rowid: rowid,
              ),
          withReferenceMapper: (p0) => p0
              .map((e) => (e.readTable(table), BaseReferences(db, table, e)))
              .toList(),
          prefetchHooksCallback: null,
        ),
      );
}

typedef $$TabelStatusBayarTableProcessedTableManager =
    ProcessedTableManager<
      _$BasisData,
      $TabelStatusBayarTable,
      BarisStatusBayar,
      $$TabelStatusBayarTableFilterComposer,
      $$TabelStatusBayarTableOrderingComposer,
      $$TabelStatusBayarTableAnnotationComposer,
      $$TabelStatusBayarTableCreateCompanionBuilder,
      $$TabelStatusBayarTableUpdateCompanionBuilder,
      (
        BarisStatusBayar,
        BaseReferences<_$BasisData, $TabelStatusBayarTable, BarisStatusBayar>,
      ),
      BarisStatusBayar,
      PrefetchHooks Function()
    >;
typedef $$TabelBatchTableCreateCompanionBuilder =
    TabelBatchCompanion Function({
      required String kecamatan,
      required DateTime diubahPada,
      required String diubahOleh,
      Value<int?> seqServer,
      required String id,
      required String kode,
      required String gudangId,
      required String komoditas,
      required String grade,
      required String pembelianIds,
      required double beratKg,
      Value<String?> catatan,
      Value<int> rowid,
    });
typedef $$TabelBatchTableUpdateCompanionBuilder =
    TabelBatchCompanion Function({
      Value<String> kecamatan,
      Value<DateTime> diubahPada,
      Value<String> diubahOleh,
      Value<int?> seqServer,
      Value<String> id,
      Value<String> kode,
      Value<String> gudangId,
      Value<String> komoditas,
      Value<String> grade,
      Value<String> pembelianIds,
      Value<double> beratKg,
      Value<String?> catatan,
      Value<int> rowid,
    });

class $$TabelBatchTableFilterComposer
    extends Composer<_$BasisData, $TabelBatchTable> {
  $$TabelBatchTableFilterComposer({
    required super.$db,
    required super.$table,
    super.joinBuilder,
    super.$addJoinBuilderToRootComposer,
    super.$removeJoinBuilderFromRootComposer,
  });
  ColumnFilters<String> get kecamatan => $composableBuilder(
    column: $table.kecamatan,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<DateTime> get diubahPada => $composableBuilder(
    column: $table.diubahPada,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<String> get diubahOleh => $composableBuilder(
    column: $table.diubahOleh,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<int> get seqServer => $composableBuilder(
    column: $table.seqServer,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<String> get id => $composableBuilder(
    column: $table.id,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<String> get kode => $composableBuilder(
    column: $table.kode,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<String> get gudangId => $composableBuilder(
    column: $table.gudangId,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<String> get komoditas => $composableBuilder(
    column: $table.komoditas,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<String> get grade => $composableBuilder(
    column: $table.grade,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<String> get pembelianIds => $composableBuilder(
    column: $table.pembelianIds,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<double> get beratKg => $composableBuilder(
    column: $table.beratKg,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<String> get catatan => $composableBuilder(
    column: $table.catatan,
    builder: (column) => ColumnFilters(column),
  );
}

class $$TabelBatchTableOrderingComposer
    extends Composer<_$BasisData, $TabelBatchTable> {
  $$TabelBatchTableOrderingComposer({
    required super.$db,
    required super.$table,
    super.joinBuilder,
    super.$addJoinBuilderToRootComposer,
    super.$removeJoinBuilderFromRootComposer,
  });
  ColumnOrderings<String> get kecamatan => $composableBuilder(
    column: $table.kecamatan,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<DateTime> get diubahPada => $composableBuilder(
    column: $table.diubahPada,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get diubahOleh => $composableBuilder(
    column: $table.diubahOleh,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<int> get seqServer => $composableBuilder(
    column: $table.seqServer,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get id => $composableBuilder(
    column: $table.id,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get kode => $composableBuilder(
    column: $table.kode,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get gudangId => $composableBuilder(
    column: $table.gudangId,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get komoditas => $composableBuilder(
    column: $table.komoditas,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get grade => $composableBuilder(
    column: $table.grade,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get pembelianIds => $composableBuilder(
    column: $table.pembelianIds,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<double> get beratKg => $composableBuilder(
    column: $table.beratKg,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get catatan => $composableBuilder(
    column: $table.catatan,
    builder: (column) => ColumnOrderings(column),
  );
}

class $$TabelBatchTableAnnotationComposer
    extends Composer<_$BasisData, $TabelBatchTable> {
  $$TabelBatchTableAnnotationComposer({
    required super.$db,
    required super.$table,
    super.joinBuilder,
    super.$addJoinBuilderToRootComposer,
    super.$removeJoinBuilderFromRootComposer,
  });
  GeneratedColumn<String> get kecamatan =>
      $composableBuilder(column: $table.kecamatan, builder: (column) => column);

  GeneratedColumn<DateTime> get diubahPada => $composableBuilder(
    column: $table.diubahPada,
    builder: (column) => column,
  );

  GeneratedColumn<String> get diubahOleh => $composableBuilder(
    column: $table.diubahOleh,
    builder: (column) => column,
  );

  GeneratedColumn<int> get seqServer =>
      $composableBuilder(column: $table.seqServer, builder: (column) => column);

  GeneratedColumn<String> get id =>
      $composableBuilder(column: $table.id, builder: (column) => column);

  GeneratedColumn<String> get kode =>
      $composableBuilder(column: $table.kode, builder: (column) => column);

  GeneratedColumn<String> get gudangId =>
      $composableBuilder(column: $table.gudangId, builder: (column) => column);

  GeneratedColumn<String> get komoditas =>
      $composableBuilder(column: $table.komoditas, builder: (column) => column);

  GeneratedColumn<String> get grade =>
      $composableBuilder(column: $table.grade, builder: (column) => column);

  GeneratedColumn<String> get pembelianIds => $composableBuilder(
    column: $table.pembelianIds,
    builder: (column) => column,
  );

  GeneratedColumn<double> get beratKg =>
      $composableBuilder(column: $table.beratKg, builder: (column) => column);

  GeneratedColumn<String> get catatan =>
      $composableBuilder(column: $table.catatan, builder: (column) => column);
}

class $$TabelBatchTableTableManager
    extends
        RootTableManager<
          _$BasisData,
          $TabelBatchTable,
          BarisBatch,
          $$TabelBatchTableFilterComposer,
          $$TabelBatchTableOrderingComposer,
          $$TabelBatchTableAnnotationComposer,
          $$TabelBatchTableCreateCompanionBuilder,
          $$TabelBatchTableUpdateCompanionBuilder,
          (
            BarisBatch,
            BaseReferences<_$BasisData, $TabelBatchTable, BarisBatch>,
          ),
          BarisBatch,
          PrefetchHooks Function()
        > {
  $$TabelBatchTableTableManager(_$BasisData db, $TabelBatchTable table)
    : super(
        TableManagerState(
          db: db,
          table: table,
          createFilteringComposer: () =>
              $$TabelBatchTableFilterComposer($db: db, $table: table),
          createOrderingComposer: () =>
              $$TabelBatchTableOrderingComposer($db: db, $table: table),
          createComputedFieldComposer: () =>
              $$TabelBatchTableAnnotationComposer($db: db, $table: table),
          updateCompanionCallback:
              ({
                Value<String> kecamatan = const Value.absent(),
                Value<DateTime> diubahPada = const Value.absent(),
                Value<String> diubahOleh = const Value.absent(),
                Value<int?> seqServer = const Value.absent(),
                Value<String> id = const Value.absent(),
                Value<String> kode = const Value.absent(),
                Value<String> gudangId = const Value.absent(),
                Value<String> komoditas = const Value.absent(),
                Value<String> grade = const Value.absent(),
                Value<String> pembelianIds = const Value.absent(),
                Value<double> beratKg = const Value.absent(),
                Value<String?> catatan = const Value.absent(),
                Value<int> rowid = const Value.absent(),
              }) => TabelBatchCompanion(
                kecamatan: kecamatan,
                diubahPada: diubahPada,
                diubahOleh: diubahOleh,
                seqServer: seqServer,
                id: id,
                kode: kode,
                gudangId: gudangId,
                komoditas: komoditas,
                grade: grade,
                pembelianIds: pembelianIds,
                beratKg: beratKg,
                catatan: catatan,
                rowid: rowid,
              ),
          createCompanionCallback:
              ({
                required String kecamatan,
                required DateTime diubahPada,
                required String diubahOleh,
                Value<int?> seqServer = const Value.absent(),
                required String id,
                required String kode,
                required String gudangId,
                required String komoditas,
                required String grade,
                required String pembelianIds,
                required double beratKg,
                Value<String?> catatan = const Value.absent(),
                Value<int> rowid = const Value.absent(),
              }) => TabelBatchCompanion.insert(
                kecamatan: kecamatan,
                diubahPada: diubahPada,
                diubahOleh: diubahOleh,
                seqServer: seqServer,
                id: id,
                kode: kode,
                gudangId: gudangId,
                komoditas: komoditas,
                grade: grade,
                pembelianIds: pembelianIds,
                beratKg: beratKg,
                catatan: catatan,
                rowid: rowid,
              ),
          withReferenceMapper: (p0) => p0
              .map((e) => (e.readTable(table), BaseReferences(db, table, e)))
              .toList(),
          prefetchHooksCallback: null,
        ),
      );
}

typedef $$TabelBatchTableProcessedTableManager =
    ProcessedTableManager<
      _$BasisData,
      $TabelBatchTable,
      BarisBatch,
      $$TabelBatchTableFilterComposer,
      $$TabelBatchTableOrderingComposer,
      $$TabelBatchTableAnnotationComposer,
      $$TabelBatchTableCreateCompanionBuilder,
      $$TabelBatchTableUpdateCompanionBuilder,
      (BarisBatch, BaseReferences<_$BasisData, $TabelBatchTable, BarisBatch>),
      BarisBatch,
      PrefetchHooks Function()
    >;
typedef $$TabelAnggotaBatchTableCreateCompanionBuilder =
    TabelAnggotaBatchCompanion Function({
      required String batchId,
      required String pembelianId,
      Value<int> rowid,
    });
typedef $$TabelAnggotaBatchTableUpdateCompanionBuilder =
    TabelAnggotaBatchCompanion Function({
      Value<String> batchId,
      Value<String> pembelianId,
      Value<int> rowid,
    });

class $$TabelAnggotaBatchTableFilterComposer
    extends Composer<_$BasisData, $TabelAnggotaBatchTable> {
  $$TabelAnggotaBatchTableFilterComposer({
    required super.$db,
    required super.$table,
    super.joinBuilder,
    super.$addJoinBuilderToRootComposer,
    super.$removeJoinBuilderFromRootComposer,
  });
  ColumnFilters<String> get batchId => $composableBuilder(
    column: $table.batchId,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<String> get pembelianId => $composableBuilder(
    column: $table.pembelianId,
    builder: (column) => ColumnFilters(column),
  );
}

class $$TabelAnggotaBatchTableOrderingComposer
    extends Composer<_$BasisData, $TabelAnggotaBatchTable> {
  $$TabelAnggotaBatchTableOrderingComposer({
    required super.$db,
    required super.$table,
    super.joinBuilder,
    super.$addJoinBuilderToRootComposer,
    super.$removeJoinBuilderFromRootComposer,
  });
  ColumnOrderings<String> get batchId => $composableBuilder(
    column: $table.batchId,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get pembelianId => $composableBuilder(
    column: $table.pembelianId,
    builder: (column) => ColumnOrderings(column),
  );
}

class $$TabelAnggotaBatchTableAnnotationComposer
    extends Composer<_$BasisData, $TabelAnggotaBatchTable> {
  $$TabelAnggotaBatchTableAnnotationComposer({
    required super.$db,
    required super.$table,
    super.joinBuilder,
    super.$addJoinBuilderToRootComposer,
    super.$removeJoinBuilderFromRootComposer,
  });
  GeneratedColumn<String> get batchId =>
      $composableBuilder(column: $table.batchId, builder: (column) => column);

  GeneratedColumn<String> get pembelianId => $composableBuilder(
    column: $table.pembelianId,
    builder: (column) => column,
  );
}

class $$TabelAnggotaBatchTableTableManager
    extends
        RootTableManager<
          _$BasisData,
          $TabelAnggotaBatchTable,
          BarisAnggotaBatch,
          $$TabelAnggotaBatchTableFilterComposer,
          $$TabelAnggotaBatchTableOrderingComposer,
          $$TabelAnggotaBatchTableAnnotationComposer,
          $$TabelAnggotaBatchTableCreateCompanionBuilder,
          $$TabelAnggotaBatchTableUpdateCompanionBuilder,
          (
            BarisAnggotaBatch,
            BaseReferences<
              _$BasisData,
              $TabelAnggotaBatchTable,
              BarisAnggotaBatch
            >,
          ),
          BarisAnggotaBatch,
          PrefetchHooks Function()
        > {
  $$TabelAnggotaBatchTableTableManager(
    _$BasisData db,
    $TabelAnggotaBatchTable table,
  ) : super(
        TableManagerState(
          db: db,
          table: table,
          createFilteringComposer: () =>
              $$TabelAnggotaBatchTableFilterComposer($db: db, $table: table),
          createOrderingComposer: () =>
              $$TabelAnggotaBatchTableOrderingComposer($db: db, $table: table),
          createComputedFieldComposer: () =>
              $$TabelAnggotaBatchTableAnnotationComposer(
                $db: db,
                $table: table,
              ),
          updateCompanionCallback:
              ({
                Value<String> batchId = const Value.absent(),
                Value<String> pembelianId = const Value.absent(),
                Value<int> rowid = const Value.absent(),
              }) => TabelAnggotaBatchCompanion(
                batchId: batchId,
                pembelianId: pembelianId,
                rowid: rowid,
              ),
          createCompanionCallback:
              ({
                required String batchId,
                required String pembelianId,
                Value<int> rowid = const Value.absent(),
              }) => TabelAnggotaBatchCompanion.insert(
                batchId: batchId,
                pembelianId: pembelianId,
                rowid: rowid,
              ),
          withReferenceMapper: (p0) => p0
              .map((e) => (e.readTable(table), BaseReferences(db, table, e)))
              .toList(),
          prefetchHooksCallback: null,
        ),
      );
}

typedef $$TabelAnggotaBatchTableProcessedTableManager =
    ProcessedTableManager<
      _$BasisData,
      $TabelAnggotaBatchTable,
      BarisAnggotaBatch,
      $$TabelAnggotaBatchTableFilterComposer,
      $$TabelAnggotaBatchTableOrderingComposer,
      $$TabelAnggotaBatchTableAnnotationComposer,
      $$TabelAnggotaBatchTableCreateCompanionBuilder,
      $$TabelAnggotaBatchTableUpdateCompanionBuilder,
      (
        BarisAnggotaBatch,
        BaseReferences<_$BasisData, $TabelAnggotaBatchTable, BarisAnggotaBatch>,
      ),
      BarisAnggotaBatch,
      PrefetchHooks Function()
    >;
typedef $$TabelPengirimanTableCreateCompanionBuilder =
    TabelPengirimanCompanion Function({
      required String kecamatan,
      required DateTime diubahPada,
      required String diubahOleh,
      Value<int?> seqServer,
      required String id,
      required String noSuratJalan,
      required String gudangId,
      required String pembeli,
      Value<String?> tujuan,
      required String batchIds,
      required double beratKg,
      Value<String?> catatan,
      Value<int> rowid,
    });
typedef $$TabelPengirimanTableUpdateCompanionBuilder =
    TabelPengirimanCompanion Function({
      Value<String> kecamatan,
      Value<DateTime> diubahPada,
      Value<String> diubahOleh,
      Value<int?> seqServer,
      Value<String> id,
      Value<String> noSuratJalan,
      Value<String> gudangId,
      Value<String> pembeli,
      Value<String?> tujuan,
      Value<String> batchIds,
      Value<double> beratKg,
      Value<String?> catatan,
      Value<int> rowid,
    });

class $$TabelPengirimanTableFilterComposer
    extends Composer<_$BasisData, $TabelPengirimanTable> {
  $$TabelPengirimanTableFilterComposer({
    required super.$db,
    required super.$table,
    super.joinBuilder,
    super.$addJoinBuilderToRootComposer,
    super.$removeJoinBuilderFromRootComposer,
  });
  ColumnFilters<String> get kecamatan => $composableBuilder(
    column: $table.kecamatan,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<DateTime> get diubahPada => $composableBuilder(
    column: $table.diubahPada,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<String> get diubahOleh => $composableBuilder(
    column: $table.diubahOleh,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<int> get seqServer => $composableBuilder(
    column: $table.seqServer,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<String> get id => $composableBuilder(
    column: $table.id,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<String> get noSuratJalan => $composableBuilder(
    column: $table.noSuratJalan,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<String> get gudangId => $composableBuilder(
    column: $table.gudangId,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<String> get pembeli => $composableBuilder(
    column: $table.pembeli,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<String> get tujuan => $composableBuilder(
    column: $table.tujuan,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<String> get batchIds => $composableBuilder(
    column: $table.batchIds,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<double> get beratKg => $composableBuilder(
    column: $table.beratKg,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<String> get catatan => $composableBuilder(
    column: $table.catatan,
    builder: (column) => ColumnFilters(column),
  );
}

class $$TabelPengirimanTableOrderingComposer
    extends Composer<_$BasisData, $TabelPengirimanTable> {
  $$TabelPengirimanTableOrderingComposer({
    required super.$db,
    required super.$table,
    super.joinBuilder,
    super.$addJoinBuilderToRootComposer,
    super.$removeJoinBuilderFromRootComposer,
  });
  ColumnOrderings<String> get kecamatan => $composableBuilder(
    column: $table.kecamatan,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<DateTime> get diubahPada => $composableBuilder(
    column: $table.diubahPada,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get diubahOleh => $composableBuilder(
    column: $table.diubahOleh,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<int> get seqServer => $composableBuilder(
    column: $table.seqServer,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get id => $composableBuilder(
    column: $table.id,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get noSuratJalan => $composableBuilder(
    column: $table.noSuratJalan,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get gudangId => $composableBuilder(
    column: $table.gudangId,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get pembeli => $composableBuilder(
    column: $table.pembeli,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get tujuan => $composableBuilder(
    column: $table.tujuan,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get batchIds => $composableBuilder(
    column: $table.batchIds,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<double> get beratKg => $composableBuilder(
    column: $table.beratKg,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get catatan => $composableBuilder(
    column: $table.catatan,
    builder: (column) => ColumnOrderings(column),
  );
}

class $$TabelPengirimanTableAnnotationComposer
    extends Composer<_$BasisData, $TabelPengirimanTable> {
  $$TabelPengirimanTableAnnotationComposer({
    required super.$db,
    required super.$table,
    super.joinBuilder,
    super.$addJoinBuilderToRootComposer,
    super.$removeJoinBuilderFromRootComposer,
  });
  GeneratedColumn<String> get kecamatan =>
      $composableBuilder(column: $table.kecamatan, builder: (column) => column);

  GeneratedColumn<DateTime> get diubahPada => $composableBuilder(
    column: $table.diubahPada,
    builder: (column) => column,
  );

  GeneratedColumn<String> get diubahOleh => $composableBuilder(
    column: $table.diubahOleh,
    builder: (column) => column,
  );

  GeneratedColumn<int> get seqServer =>
      $composableBuilder(column: $table.seqServer, builder: (column) => column);

  GeneratedColumn<String> get id =>
      $composableBuilder(column: $table.id, builder: (column) => column);

  GeneratedColumn<String> get noSuratJalan => $composableBuilder(
    column: $table.noSuratJalan,
    builder: (column) => column,
  );

  GeneratedColumn<String> get gudangId =>
      $composableBuilder(column: $table.gudangId, builder: (column) => column);

  GeneratedColumn<String> get pembeli =>
      $composableBuilder(column: $table.pembeli, builder: (column) => column);

  GeneratedColumn<String> get tujuan =>
      $composableBuilder(column: $table.tujuan, builder: (column) => column);

  GeneratedColumn<String> get batchIds =>
      $composableBuilder(column: $table.batchIds, builder: (column) => column);

  GeneratedColumn<double> get beratKg =>
      $composableBuilder(column: $table.beratKg, builder: (column) => column);

  GeneratedColumn<String> get catatan =>
      $composableBuilder(column: $table.catatan, builder: (column) => column);
}

class $$TabelPengirimanTableTableManager
    extends
        RootTableManager<
          _$BasisData,
          $TabelPengirimanTable,
          BarisPengiriman,
          $$TabelPengirimanTableFilterComposer,
          $$TabelPengirimanTableOrderingComposer,
          $$TabelPengirimanTableAnnotationComposer,
          $$TabelPengirimanTableCreateCompanionBuilder,
          $$TabelPengirimanTableUpdateCompanionBuilder,
          (
            BarisPengiriman,
            BaseReferences<_$BasisData, $TabelPengirimanTable, BarisPengiriman>,
          ),
          BarisPengiriman,
          PrefetchHooks Function()
        > {
  $$TabelPengirimanTableTableManager(
    _$BasisData db,
    $TabelPengirimanTable table,
  ) : super(
        TableManagerState(
          db: db,
          table: table,
          createFilteringComposer: () =>
              $$TabelPengirimanTableFilterComposer($db: db, $table: table),
          createOrderingComposer: () =>
              $$TabelPengirimanTableOrderingComposer($db: db, $table: table),
          createComputedFieldComposer: () =>
              $$TabelPengirimanTableAnnotationComposer($db: db, $table: table),
          updateCompanionCallback:
              ({
                Value<String> kecamatan = const Value.absent(),
                Value<DateTime> diubahPada = const Value.absent(),
                Value<String> diubahOleh = const Value.absent(),
                Value<int?> seqServer = const Value.absent(),
                Value<String> id = const Value.absent(),
                Value<String> noSuratJalan = const Value.absent(),
                Value<String> gudangId = const Value.absent(),
                Value<String> pembeli = const Value.absent(),
                Value<String?> tujuan = const Value.absent(),
                Value<String> batchIds = const Value.absent(),
                Value<double> beratKg = const Value.absent(),
                Value<String?> catatan = const Value.absent(),
                Value<int> rowid = const Value.absent(),
              }) => TabelPengirimanCompanion(
                kecamatan: kecamatan,
                diubahPada: diubahPada,
                diubahOleh: diubahOleh,
                seqServer: seqServer,
                id: id,
                noSuratJalan: noSuratJalan,
                gudangId: gudangId,
                pembeli: pembeli,
                tujuan: tujuan,
                batchIds: batchIds,
                beratKg: beratKg,
                catatan: catatan,
                rowid: rowid,
              ),
          createCompanionCallback:
              ({
                required String kecamatan,
                required DateTime diubahPada,
                required String diubahOleh,
                Value<int?> seqServer = const Value.absent(),
                required String id,
                required String noSuratJalan,
                required String gudangId,
                required String pembeli,
                Value<String?> tujuan = const Value.absent(),
                required String batchIds,
                required double beratKg,
                Value<String?> catatan = const Value.absent(),
                Value<int> rowid = const Value.absent(),
              }) => TabelPengirimanCompanion.insert(
                kecamatan: kecamatan,
                diubahPada: diubahPada,
                diubahOleh: diubahOleh,
                seqServer: seqServer,
                id: id,
                noSuratJalan: noSuratJalan,
                gudangId: gudangId,
                pembeli: pembeli,
                tujuan: tujuan,
                batchIds: batchIds,
                beratKg: beratKg,
                catatan: catatan,
                rowid: rowid,
              ),
          withReferenceMapper: (p0) => p0
              .map((e) => (e.readTable(table), BaseReferences(db, table, e)))
              .toList(),
          prefetchHooksCallback: null,
        ),
      );
}

typedef $$TabelPengirimanTableProcessedTableManager =
    ProcessedTableManager<
      _$BasisData,
      $TabelPengirimanTable,
      BarisPengiriman,
      $$TabelPengirimanTableFilterComposer,
      $$TabelPengirimanTableOrderingComposer,
      $$TabelPengirimanTableAnnotationComposer,
      $$TabelPengirimanTableCreateCompanionBuilder,
      $$TabelPengirimanTableUpdateCompanionBuilder,
      (
        BarisPengiriman,
        BaseReferences<_$BasisData, $TabelPengirimanTable, BarisPengiriman>,
      ),
      BarisPengiriman,
      PrefetchHooks Function()
    >;
typedef $$TabelKirimBatchTableCreateCompanionBuilder =
    TabelKirimBatchCompanion Function({
      required String pengirimanId,
      required String batchId,
      Value<int> rowid,
    });
typedef $$TabelKirimBatchTableUpdateCompanionBuilder =
    TabelKirimBatchCompanion Function({
      Value<String> pengirimanId,
      Value<String> batchId,
      Value<int> rowid,
    });

class $$TabelKirimBatchTableFilterComposer
    extends Composer<_$BasisData, $TabelKirimBatchTable> {
  $$TabelKirimBatchTableFilterComposer({
    required super.$db,
    required super.$table,
    super.joinBuilder,
    super.$addJoinBuilderToRootComposer,
    super.$removeJoinBuilderFromRootComposer,
  });
  ColumnFilters<String> get pengirimanId => $composableBuilder(
    column: $table.pengirimanId,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<String> get batchId => $composableBuilder(
    column: $table.batchId,
    builder: (column) => ColumnFilters(column),
  );
}

class $$TabelKirimBatchTableOrderingComposer
    extends Composer<_$BasisData, $TabelKirimBatchTable> {
  $$TabelKirimBatchTableOrderingComposer({
    required super.$db,
    required super.$table,
    super.joinBuilder,
    super.$addJoinBuilderToRootComposer,
    super.$removeJoinBuilderFromRootComposer,
  });
  ColumnOrderings<String> get pengirimanId => $composableBuilder(
    column: $table.pengirimanId,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get batchId => $composableBuilder(
    column: $table.batchId,
    builder: (column) => ColumnOrderings(column),
  );
}

class $$TabelKirimBatchTableAnnotationComposer
    extends Composer<_$BasisData, $TabelKirimBatchTable> {
  $$TabelKirimBatchTableAnnotationComposer({
    required super.$db,
    required super.$table,
    super.joinBuilder,
    super.$addJoinBuilderToRootComposer,
    super.$removeJoinBuilderFromRootComposer,
  });
  GeneratedColumn<String> get pengirimanId => $composableBuilder(
    column: $table.pengirimanId,
    builder: (column) => column,
  );

  GeneratedColumn<String> get batchId =>
      $composableBuilder(column: $table.batchId, builder: (column) => column);
}

class $$TabelKirimBatchTableTableManager
    extends
        RootTableManager<
          _$BasisData,
          $TabelKirimBatchTable,
          BarisKirimBatch,
          $$TabelKirimBatchTableFilterComposer,
          $$TabelKirimBatchTableOrderingComposer,
          $$TabelKirimBatchTableAnnotationComposer,
          $$TabelKirimBatchTableCreateCompanionBuilder,
          $$TabelKirimBatchTableUpdateCompanionBuilder,
          (
            BarisKirimBatch,
            BaseReferences<_$BasisData, $TabelKirimBatchTable, BarisKirimBatch>,
          ),
          BarisKirimBatch,
          PrefetchHooks Function()
        > {
  $$TabelKirimBatchTableTableManager(
    _$BasisData db,
    $TabelKirimBatchTable table,
  ) : super(
        TableManagerState(
          db: db,
          table: table,
          createFilteringComposer: () =>
              $$TabelKirimBatchTableFilterComposer($db: db, $table: table),
          createOrderingComposer: () =>
              $$TabelKirimBatchTableOrderingComposer($db: db, $table: table),
          createComputedFieldComposer: () =>
              $$TabelKirimBatchTableAnnotationComposer($db: db, $table: table),
          updateCompanionCallback:
              ({
                Value<String> pengirimanId = const Value.absent(),
                Value<String> batchId = const Value.absent(),
                Value<int> rowid = const Value.absent(),
              }) => TabelKirimBatchCompanion(
                pengirimanId: pengirimanId,
                batchId: batchId,
                rowid: rowid,
              ),
          createCompanionCallback:
              ({
                required String pengirimanId,
                required String batchId,
                Value<int> rowid = const Value.absent(),
              }) => TabelKirimBatchCompanion.insert(
                pengirimanId: pengirimanId,
                batchId: batchId,
                rowid: rowid,
              ),
          withReferenceMapper: (p0) => p0
              .map((e) => (e.readTable(table), BaseReferences(db, table, e)))
              .toList(),
          prefetchHooksCallback: null,
        ),
      );
}

typedef $$TabelKirimBatchTableProcessedTableManager =
    ProcessedTableManager<
      _$BasisData,
      $TabelKirimBatchTable,
      BarisKirimBatch,
      $$TabelKirimBatchTableFilterComposer,
      $$TabelKirimBatchTableOrderingComposer,
      $$TabelKirimBatchTableAnnotationComposer,
      $$TabelKirimBatchTableCreateCompanionBuilder,
      $$TabelKirimBatchTableUpdateCompanionBuilder,
      (
        BarisKirimBatch,
        BaseReferences<_$BasisData, $TabelKirimBatchTable, BarisKirimBatch>,
      ),
      BarisKirimBatch,
      PrefetchHooks Function()
    >;
typedef $$TabelHasilPembeliTableCreateCompanionBuilder =
    TabelHasilPembeliCompanion Function({
      required String kecamatan,
      required DateTime diubahPada,
      required String diubahOleh,
      Value<int?> seqServer,
      required String id,
      required DateTime tanggalTerima,
      required String item,
      Value<String?> catatan,
      Value<int> rowid,
    });
typedef $$TabelHasilPembeliTableUpdateCompanionBuilder =
    TabelHasilPembeliCompanion Function({
      Value<String> kecamatan,
      Value<DateTime> diubahPada,
      Value<String> diubahOleh,
      Value<int?> seqServer,
      Value<String> id,
      Value<DateTime> tanggalTerima,
      Value<String> item,
      Value<String?> catatan,
      Value<int> rowid,
    });

class $$TabelHasilPembeliTableFilterComposer
    extends Composer<_$BasisData, $TabelHasilPembeliTable> {
  $$TabelHasilPembeliTableFilterComposer({
    required super.$db,
    required super.$table,
    super.joinBuilder,
    super.$addJoinBuilderToRootComposer,
    super.$removeJoinBuilderFromRootComposer,
  });
  ColumnFilters<String> get kecamatan => $composableBuilder(
    column: $table.kecamatan,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<DateTime> get diubahPada => $composableBuilder(
    column: $table.diubahPada,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<String> get diubahOleh => $composableBuilder(
    column: $table.diubahOleh,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<int> get seqServer => $composableBuilder(
    column: $table.seqServer,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<String> get id => $composableBuilder(
    column: $table.id,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<DateTime> get tanggalTerima => $composableBuilder(
    column: $table.tanggalTerima,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<String> get item => $composableBuilder(
    column: $table.item,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<String> get catatan => $composableBuilder(
    column: $table.catatan,
    builder: (column) => ColumnFilters(column),
  );
}

class $$TabelHasilPembeliTableOrderingComposer
    extends Composer<_$BasisData, $TabelHasilPembeliTable> {
  $$TabelHasilPembeliTableOrderingComposer({
    required super.$db,
    required super.$table,
    super.joinBuilder,
    super.$addJoinBuilderToRootComposer,
    super.$removeJoinBuilderFromRootComposer,
  });
  ColumnOrderings<String> get kecamatan => $composableBuilder(
    column: $table.kecamatan,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<DateTime> get diubahPada => $composableBuilder(
    column: $table.diubahPada,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get diubahOleh => $composableBuilder(
    column: $table.diubahOleh,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<int> get seqServer => $composableBuilder(
    column: $table.seqServer,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get id => $composableBuilder(
    column: $table.id,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<DateTime> get tanggalTerima => $composableBuilder(
    column: $table.tanggalTerima,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get item => $composableBuilder(
    column: $table.item,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get catatan => $composableBuilder(
    column: $table.catatan,
    builder: (column) => ColumnOrderings(column),
  );
}

class $$TabelHasilPembeliTableAnnotationComposer
    extends Composer<_$BasisData, $TabelHasilPembeliTable> {
  $$TabelHasilPembeliTableAnnotationComposer({
    required super.$db,
    required super.$table,
    super.joinBuilder,
    super.$addJoinBuilderToRootComposer,
    super.$removeJoinBuilderFromRootComposer,
  });
  GeneratedColumn<String> get kecamatan =>
      $composableBuilder(column: $table.kecamatan, builder: (column) => column);

  GeneratedColumn<DateTime> get diubahPada => $composableBuilder(
    column: $table.diubahPada,
    builder: (column) => column,
  );

  GeneratedColumn<String> get diubahOleh => $composableBuilder(
    column: $table.diubahOleh,
    builder: (column) => column,
  );

  GeneratedColumn<int> get seqServer =>
      $composableBuilder(column: $table.seqServer, builder: (column) => column);

  GeneratedColumn<String> get id =>
      $composableBuilder(column: $table.id, builder: (column) => column);

  GeneratedColumn<DateTime> get tanggalTerima => $composableBuilder(
    column: $table.tanggalTerima,
    builder: (column) => column,
  );

  GeneratedColumn<String> get item =>
      $composableBuilder(column: $table.item, builder: (column) => column);

  GeneratedColumn<String> get catatan =>
      $composableBuilder(column: $table.catatan, builder: (column) => column);
}

class $$TabelHasilPembeliTableTableManager
    extends
        RootTableManager<
          _$BasisData,
          $TabelHasilPembeliTable,
          BarisHasilPembeli,
          $$TabelHasilPembeliTableFilterComposer,
          $$TabelHasilPembeliTableOrderingComposer,
          $$TabelHasilPembeliTableAnnotationComposer,
          $$TabelHasilPembeliTableCreateCompanionBuilder,
          $$TabelHasilPembeliTableUpdateCompanionBuilder,
          (
            BarisHasilPembeli,
            BaseReferences<
              _$BasisData,
              $TabelHasilPembeliTable,
              BarisHasilPembeli
            >,
          ),
          BarisHasilPembeli,
          PrefetchHooks Function()
        > {
  $$TabelHasilPembeliTableTableManager(
    _$BasisData db,
    $TabelHasilPembeliTable table,
  ) : super(
        TableManagerState(
          db: db,
          table: table,
          createFilteringComposer: () =>
              $$TabelHasilPembeliTableFilterComposer($db: db, $table: table),
          createOrderingComposer: () =>
              $$TabelHasilPembeliTableOrderingComposer($db: db, $table: table),
          createComputedFieldComposer: () =>
              $$TabelHasilPembeliTableAnnotationComposer(
                $db: db,
                $table: table,
              ),
          updateCompanionCallback:
              ({
                Value<String> kecamatan = const Value.absent(),
                Value<DateTime> diubahPada = const Value.absent(),
                Value<String> diubahOleh = const Value.absent(),
                Value<int?> seqServer = const Value.absent(),
                Value<String> id = const Value.absent(),
                Value<DateTime> tanggalTerima = const Value.absent(),
                Value<String> item = const Value.absent(),
                Value<String?> catatan = const Value.absent(),
                Value<int> rowid = const Value.absent(),
              }) => TabelHasilPembeliCompanion(
                kecamatan: kecamatan,
                diubahPada: diubahPada,
                diubahOleh: diubahOleh,
                seqServer: seqServer,
                id: id,
                tanggalTerima: tanggalTerima,
                item: item,
                catatan: catatan,
                rowid: rowid,
              ),
          createCompanionCallback:
              ({
                required String kecamatan,
                required DateTime diubahPada,
                required String diubahOleh,
                Value<int?> seqServer = const Value.absent(),
                required String id,
                required DateTime tanggalTerima,
                required String item,
                Value<String?> catatan = const Value.absent(),
                Value<int> rowid = const Value.absent(),
              }) => TabelHasilPembeliCompanion.insert(
                kecamatan: kecamatan,
                diubahPada: diubahPada,
                diubahOleh: diubahOleh,
                seqServer: seqServer,
                id: id,
                tanggalTerima: tanggalTerima,
                item: item,
                catatan: catatan,
                rowid: rowid,
              ),
          withReferenceMapper: (p0) => p0
              .map((e) => (e.readTable(table), BaseReferences(db, table, e)))
              .toList(),
          prefetchHooksCallback: null,
        ),
      );
}

typedef $$TabelHasilPembeliTableProcessedTableManager =
    ProcessedTableManager<
      _$BasisData,
      $TabelHasilPembeliTable,
      BarisHasilPembeli,
      $$TabelHasilPembeliTableFilterComposer,
      $$TabelHasilPembeliTableOrderingComposer,
      $$TabelHasilPembeliTableAnnotationComposer,
      $$TabelHasilPembeliTableCreateCompanionBuilder,
      $$TabelHasilPembeliTableUpdateCompanionBuilder,
      (
        BarisHasilPembeli,
        BaseReferences<_$BasisData, $TabelHasilPembeliTable, BarisHasilPembeli>,
      ),
      BarisHasilPembeli,
      PrefetchHooks Function()
    >;
typedef $$TabelUjiTelusurTableCreateCompanionBuilder =
    TabelUjiTelusurCompanion Function({
      required String kecamatan,
      required DateTime diubahPada,
      required String diubahOleh,
      Value<int?> seqServer,
      required String id,
      required String batchId,
      required bool terlacak,
      Value<String?> catatan,
      Value<int> rowid,
    });
typedef $$TabelUjiTelusurTableUpdateCompanionBuilder =
    TabelUjiTelusurCompanion Function({
      Value<String> kecamatan,
      Value<DateTime> diubahPada,
      Value<String> diubahOleh,
      Value<int?> seqServer,
      Value<String> id,
      Value<String> batchId,
      Value<bool> terlacak,
      Value<String?> catatan,
      Value<int> rowid,
    });

class $$TabelUjiTelusurTableFilterComposer
    extends Composer<_$BasisData, $TabelUjiTelusurTable> {
  $$TabelUjiTelusurTableFilterComposer({
    required super.$db,
    required super.$table,
    super.joinBuilder,
    super.$addJoinBuilderToRootComposer,
    super.$removeJoinBuilderFromRootComposer,
  });
  ColumnFilters<String> get kecamatan => $composableBuilder(
    column: $table.kecamatan,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<DateTime> get diubahPada => $composableBuilder(
    column: $table.diubahPada,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<String> get diubahOleh => $composableBuilder(
    column: $table.diubahOleh,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<int> get seqServer => $composableBuilder(
    column: $table.seqServer,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<String> get id => $composableBuilder(
    column: $table.id,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<String> get batchId => $composableBuilder(
    column: $table.batchId,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<bool> get terlacak => $composableBuilder(
    column: $table.terlacak,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<String> get catatan => $composableBuilder(
    column: $table.catatan,
    builder: (column) => ColumnFilters(column),
  );
}

class $$TabelUjiTelusurTableOrderingComposer
    extends Composer<_$BasisData, $TabelUjiTelusurTable> {
  $$TabelUjiTelusurTableOrderingComposer({
    required super.$db,
    required super.$table,
    super.joinBuilder,
    super.$addJoinBuilderToRootComposer,
    super.$removeJoinBuilderFromRootComposer,
  });
  ColumnOrderings<String> get kecamatan => $composableBuilder(
    column: $table.kecamatan,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<DateTime> get diubahPada => $composableBuilder(
    column: $table.diubahPada,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get diubahOleh => $composableBuilder(
    column: $table.diubahOleh,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<int> get seqServer => $composableBuilder(
    column: $table.seqServer,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get id => $composableBuilder(
    column: $table.id,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get batchId => $composableBuilder(
    column: $table.batchId,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<bool> get terlacak => $composableBuilder(
    column: $table.terlacak,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get catatan => $composableBuilder(
    column: $table.catatan,
    builder: (column) => ColumnOrderings(column),
  );
}

class $$TabelUjiTelusurTableAnnotationComposer
    extends Composer<_$BasisData, $TabelUjiTelusurTable> {
  $$TabelUjiTelusurTableAnnotationComposer({
    required super.$db,
    required super.$table,
    super.joinBuilder,
    super.$addJoinBuilderToRootComposer,
    super.$removeJoinBuilderFromRootComposer,
  });
  GeneratedColumn<String> get kecamatan =>
      $composableBuilder(column: $table.kecamatan, builder: (column) => column);

  GeneratedColumn<DateTime> get diubahPada => $composableBuilder(
    column: $table.diubahPada,
    builder: (column) => column,
  );

  GeneratedColumn<String> get diubahOleh => $composableBuilder(
    column: $table.diubahOleh,
    builder: (column) => column,
  );

  GeneratedColumn<int> get seqServer =>
      $composableBuilder(column: $table.seqServer, builder: (column) => column);

  GeneratedColumn<String> get id =>
      $composableBuilder(column: $table.id, builder: (column) => column);

  GeneratedColumn<String> get batchId =>
      $composableBuilder(column: $table.batchId, builder: (column) => column);

  GeneratedColumn<bool> get terlacak =>
      $composableBuilder(column: $table.terlacak, builder: (column) => column);

  GeneratedColumn<String> get catatan =>
      $composableBuilder(column: $table.catatan, builder: (column) => column);
}

class $$TabelUjiTelusurTableTableManager
    extends
        RootTableManager<
          _$BasisData,
          $TabelUjiTelusurTable,
          BarisUjiTelusur,
          $$TabelUjiTelusurTableFilterComposer,
          $$TabelUjiTelusurTableOrderingComposer,
          $$TabelUjiTelusurTableAnnotationComposer,
          $$TabelUjiTelusurTableCreateCompanionBuilder,
          $$TabelUjiTelusurTableUpdateCompanionBuilder,
          (
            BarisUjiTelusur,
            BaseReferences<_$BasisData, $TabelUjiTelusurTable, BarisUjiTelusur>,
          ),
          BarisUjiTelusur,
          PrefetchHooks Function()
        > {
  $$TabelUjiTelusurTableTableManager(
    _$BasisData db,
    $TabelUjiTelusurTable table,
  ) : super(
        TableManagerState(
          db: db,
          table: table,
          createFilteringComposer: () =>
              $$TabelUjiTelusurTableFilterComposer($db: db, $table: table),
          createOrderingComposer: () =>
              $$TabelUjiTelusurTableOrderingComposer($db: db, $table: table),
          createComputedFieldComposer: () =>
              $$TabelUjiTelusurTableAnnotationComposer($db: db, $table: table),
          updateCompanionCallback:
              ({
                Value<String> kecamatan = const Value.absent(),
                Value<DateTime> diubahPada = const Value.absent(),
                Value<String> diubahOleh = const Value.absent(),
                Value<int?> seqServer = const Value.absent(),
                Value<String> id = const Value.absent(),
                Value<String> batchId = const Value.absent(),
                Value<bool> terlacak = const Value.absent(),
                Value<String?> catatan = const Value.absent(),
                Value<int> rowid = const Value.absent(),
              }) => TabelUjiTelusurCompanion(
                kecamatan: kecamatan,
                diubahPada: diubahPada,
                diubahOleh: diubahOleh,
                seqServer: seqServer,
                id: id,
                batchId: batchId,
                terlacak: terlacak,
                catatan: catatan,
                rowid: rowid,
              ),
          createCompanionCallback:
              ({
                required String kecamatan,
                required DateTime diubahPada,
                required String diubahOleh,
                Value<int?> seqServer = const Value.absent(),
                required String id,
                required String batchId,
                required bool terlacak,
                Value<String?> catatan = const Value.absent(),
                Value<int> rowid = const Value.absent(),
              }) => TabelUjiTelusurCompanion.insert(
                kecamatan: kecamatan,
                diubahPada: diubahPada,
                diubahOleh: diubahOleh,
                seqServer: seqServer,
                id: id,
                batchId: batchId,
                terlacak: terlacak,
                catatan: catatan,
                rowid: rowid,
              ),
          withReferenceMapper: (p0) => p0
              .map((e) => (e.readTable(table), BaseReferences(db, table, e)))
              .toList(),
          prefetchHooksCallback: null,
        ),
      );
}

typedef $$TabelUjiTelusurTableProcessedTableManager =
    ProcessedTableManager<
      _$BasisData,
      $TabelUjiTelusurTable,
      BarisUjiTelusur,
      $$TabelUjiTelusurTableFilterComposer,
      $$TabelUjiTelusurTableOrderingComposer,
      $$TabelUjiTelusurTableAnnotationComposer,
      $$TabelUjiTelusurTableCreateCompanionBuilder,
      $$TabelUjiTelusurTableUpdateCompanionBuilder,
      (
        BarisUjiTelusur,
        BaseReferences<_$BasisData, $TabelUjiTelusurTable, BarisUjiTelusur>,
      ),
      BarisUjiTelusur,
      PrefetchHooks Function()
    >;
typedef $$TabelAuditTableCreateCompanionBuilder =
    TabelAuditCompanion Function({
      required String id,
      required String entitas,
      required String entitasId,
      required String aksi,
      Value<String?> sebelum,
      Value<String?> sesudah,
      required String oleh,
      required String peran,
      required String perangkatId,
      required String kecamatan,
      required DateTime pada,
      Value<int> rowid,
    });
typedef $$TabelAuditTableUpdateCompanionBuilder =
    TabelAuditCompanion Function({
      Value<String> id,
      Value<String> entitas,
      Value<String> entitasId,
      Value<String> aksi,
      Value<String?> sebelum,
      Value<String?> sesudah,
      Value<String> oleh,
      Value<String> peran,
      Value<String> perangkatId,
      Value<String> kecamatan,
      Value<DateTime> pada,
      Value<int> rowid,
    });

class $$TabelAuditTableFilterComposer
    extends Composer<_$BasisData, $TabelAuditTable> {
  $$TabelAuditTableFilterComposer({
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

  ColumnFilters<String> get entitas => $composableBuilder(
    column: $table.entitas,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<String> get entitasId => $composableBuilder(
    column: $table.entitasId,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<String> get aksi => $composableBuilder(
    column: $table.aksi,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<String> get sebelum => $composableBuilder(
    column: $table.sebelum,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<String> get sesudah => $composableBuilder(
    column: $table.sesudah,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<String> get oleh => $composableBuilder(
    column: $table.oleh,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<String> get peran => $composableBuilder(
    column: $table.peran,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<String> get perangkatId => $composableBuilder(
    column: $table.perangkatId,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<String> get kecamatan => $composableBuilder(
    column: $table.kecamatan,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<DateTime> get pada => $composableBuilder(
    column: $table.pada,
    builder: (column) => ColumnFilters(column),
  );
}

class $$TabelAuditTableOrderingComposer
    extends Composer<_$BasisData, $TabelAuditTable> {
  $$TabelAuditTableOrderingComposer({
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

  ColumnOrderings<String> get entitas => $composableBuilder(
    column: $table.entitas,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get entitasId => $composableBuilder(
    column: $table.entitasId,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get aksi => $composableBuilder(
    column: $table.aksi,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get sebelum => $composableBuilder(
    column: $table.sebelum,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get sesudah => $composableBuilder(
    column: $table.sesudah,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get oleh => $composableBuilder(
    column: $table.oleh,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get peran => $composableBuilder(
    column: $table.peran,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get perangkatId => $composableBuilder(
    column: $table.perangkatId,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get kecamatan => $composableBuilder(
    column: $table.kecamatan,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<DateTime> get pada => $composableBuilder(
    column: $table.pada,
    builder: (column) => ColumnOrderings(column),
  );
}

class $$TabelAuditTableAnnotationComposer
    extends Composer<_$BasisData, $TabelAuditTable> {
  $$TabelAuditTableAnnotationComposer({
    required super.$db,
    required super.$table,
    super.joinBuilder,
    super.$addJoinBuilderToRootComposer,
    super.$removeJoinBuilderFromRootComposer,
  });
  GeneratedColumn<String> get id =>
      $composableBuilder(column: $table.id, builder: (column) => column);

  GeneratedColumn<String> get entitas =>
      $composableBuilder(column: $table.entitas, builder: (column) => column);

  GeneratedColumn<String> get entitasId =>
      $composableBuilder(column: $table.entitasId, builder: (column) => column);

  GeneratedColumn<String> get aksi =>
      $composableBuilder(column: $table.aksi, builder: (column) => column);

  GeneratedColumn<String> get sebelum =>
      $composableBuilder(column: $table.sebelum, builder: (column) => column);

  GeneratedColumn<String> get sesudah =>
      $composableBuilder(column: $table.sesudah, builder: (column) => column);

  GeneratedColumn<String> get oleh =>
      $composableBuilder(column: $table.oleh, builder: (column) => column);

  GeneratedColumn<String> get peran =>
      $composableBuilder(column: $table.peran, builder: (column) => column);

  GeneratedColumn<String> get perangkatId => $composableBuilder(
    column: $table.perangkatId,
    builder: (column) => column,
  );

  GeneratedColumn<String> get kecamatan =>
      $composableBuilder(column: $table.kecamatan, builder: (column) => column);

  GeneratedColumn<DateTime> get pada =>
      $composableBuilder(column: $table.pada, builder: (column) => column);
}

class $$TabelAuditTableTableManager
    extends
        RootTableManager<
          _$BasisData,
          $TabelAuditTable,
          BarisAudit,
          $$TabelAuditTableFilterComposer,
          $$TabelAuditTableOrderingComposer,
          $$TabelAuditTableAnnotationComposer,
          $$TabelAuditTableCreateCompanionBuilder,
          $$TabelAuditTableUpdateCompanionBuilder,
          (
            BarisAudit,
            BaseReferences<_$BasisData, $TabelAuditTable, BarisAudit>,
          ),
          BarisAudit,
          PrefetchHooks Function()
        > {
  $$TabelAuditTableTableManager(_$BasisData db, $TabelAuditTable table)
    : super(
        TableManagerState(
          db: db,
          table: table,
          createFilteringComposer: () =>
              $$TabelAuditTableFilterComposer($db: db, $table: table),
          createOrderingComposer: () =>
              $$TabelAuditTableOrderingComposer($db: db, $table: table),
          createComputedFieldComposer: () =>
              $$TabelAuditTableAnnotationComposer($db: db, $table: table),
          updateCompanionCallback:
              ({
                Value<String> id = const Value.absent(),
                Value<String> entitas = const Value.absent(),
                Value<String> entitasId = const Value.absent(),
                Value<String> aksi = const Value.absent(),
                Value<String?> sebelum = const Value.absent(),
                Value<String?> sesudah = const Value.absent(),
                Value<String> oleh = const Value.absent(),
                Value<String> peran = const Value.absent(),
                Value<String> perangkatId = const Value.absent(),
                Value<String> kecamatan = const Value.absent(),
                Value<DateTime> pada = const Value.absent(),
                Value<int> rowid = const Value.absent(),
              }) => TabelAuditCompanion(
                id: id,
                entitas: entitas,
                entitasId: entitasId,
                aksi: aksi,
                sebelum: sebelum,
                sesudah: sesudah,
                oleh: oleh,
                peran: peran,
                perangkatId: perangkatId,
                kecamatan: kecamatan,
                pada: pada,
                rowid: rowid,
              ),
          createCompanionCallback:
              ({
                required String id,
                required String entitas,
                required String entitasId,
                required String aksi,
                Value<String?> sebelum = const Value.absent(),
                Value<String?> sesudah = const Value.absent(),
                required String oleh,
                required String peran,
                required String perangkatId,
                required String kecamatan,
                required DateTime pada,
                Value<int> rowid = const Value.absent(),
              }) => TabelAuditCompanion.insert(
                id: id,
                entitas: entitas,
                entitasId: entitasId,
                aksi: aksi,
                sebelum: sebelum,
                sesudah: sesudah,
                oleh: oleh,
                peran: peran,
                perangkatId: perangkatId,
                kecamatan: kecamatan,
                pada: pada,
                rowid: rowid,
              ),
          withReferenceMapper: (p0) => p0
              .map((e) => (e.readTable(table), BaseReferences(db, table, e)))
              .toList(),
          prefetchHooksCallback: null,
        ),
      );
}

typedef $$TabelAuditTableProcessedTableManager =
    ProcessedTableManager<
      _$BasisData,
      $TabelAuditTable,
      BarisAudit,
      $$TabelAuditTableFilterComposer,
      $$TabelAuditTableOrderingComposer,
      $$TabelAuditTableAnnotationComposer,
      $$TabelAuditTableCreateCompanionBuilder,
      $$TabelAuditTableUpdateCompanionBuilder,
      (BarisAudit, BaseReferences<_$BasisData, $TabelAuditTable, BarisAudit>),
      BarisAudit,
      PrefetchHooks Function()
    >;
typedef $$TabelOutboxTableCreateCompanionBuilder =
    TabelOutboxCompanion Function({
      Value<int> urut,
      required String entitas,
      required String entitasId,
      required String muatan,
      required DateTime dibuatPada,
      Value<int> percobaan,
      Value<String?> galatTerakhir,
      Value<String> status,
      Value<String?> alasanTolak,
    });
typedef $$TabelOutboxTableUpdateCompanionBuilder =
    TabelOutboxCompanion Function({
      Value<int> urut,
      Value<String> entitas,
      Value<String> entitasId,
      Value<String> muatan,
      Value<DateTime> dibuatPada,
      Value<int> percobaan,
      Value<String?> galatTerakhir,
      Value<String> status,
      Value<String?> alasanTolak,
    });

class $$TabelOutboxTableFilterComposer
    extends Composer<_$BasisData, $TabelOutboxTable> {
  $$TabelOutboxTableFilterComposer({
    required super.$db,
    required super.$table,
    super.joinBuilder,
    super.$addJoinBuilderToRootComposer,
    super.$removeJoinBuilderFromRootComposer,
  });
  ColumnFilters<int> get urut => $composableBuilder(
    column: $table.urut,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<String> get entitas => $composableBuilder(
    column: $table.entitas,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<String> get entitasId => $composableBuilder(
    column: $table.entitasId,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<String> get muatan => $composableBuilder(
    column: $table.muatan,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<DateTime> get dibuatPada => $composableBuilder(
    column: $table.dibuatPada,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<int> get percobaan => $composableBuilder(
    column: $table.percobaan,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<String> get galatTerakhir => $composableBuilder(
    column: $table.galatTerakhir,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<String> get status => $composableBuilder(
    column: $table.status,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<String> get alasanTolak => $composableBuilder(
    column: $table.alasanTolak,
    builder: (column) => ColumnFilters(column),
  );
}

class $$TabelOutboxTableOrderingComposer
    extends Composer<_$BasisData, $TabelOutboxTable> {
  $$TabelOutboxTableOrderingComposer({
    required super.$db,
    required super.$table,
    super.joinBuilder,
    super.$addJoinBuilderToRootComposer,
    super.$removeJoinBuilderFromRootComposer,
  });
  ColumnOrderings<int> get urut => $composableBuilder(
    column: $table.urut,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get entitas => $composableBuilder(
    column: $table.entitas,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get entitasId => $composableBuilder(
    column: $table.entitasId,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get muatan => $composableBuilder(
    column: $table.muatan,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<DateTime> get dibuatPada => $composableBuilder(
    column: $table.dibuatPada,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<int> get percobaan => $composableBuilder(
    column: $table.percobaan,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get galatTerakhir => $composableBuilder(
    column: $table.galatTerakhir,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get status => $composableBuilder(
    column: $table.status,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get alasanTolak => $composableBuilder(
    column: $table.alasanTolak,
    builder: (column) => ColumnOrderings(column),
  );
}

class $$TabelOutboxTableAnnotationComposer
    extends Composer<_$BasisData, $TabelOutboxTable> {
  $$TabelOutboxTableAnnotationComposer({
    required super.$db,
    required super.$table,
    super.joinBuilder,
    super.$addJoinBuilderToRootComposer,
    super.$removeJoinBuilderFromRootComposer,
  });
  GeneratedColumn<int> get urut =>
      $composableBuilder(column: $table.urut, builder: (column) => column);

  GeneratedColumn<String> get entitas =>
      $composableBuilder(column: $table.entitas, builder: (column) => column);

  GeneratedColumn<String> get entitasId =>
      $composableBuilder(column: $table.entitasId, builder: (column) => column);

  GeneratedColumn<String> get muatan =>
      $composableBuilder(column: $table.muatan, builder: (column) => column);

  GeneratedColumn<DateTime> get dibuatPada => $composableBuilder(
    column: $table.dibuatPada,
    builder: (column) => column,
  );

  GeneratedColumn<int> get percobaan =>
      $composableBuilder(column: $table.percobaan, builder: (column) => column);

  GeneratedColumn<String> get galatTerakhir => $composableBuilder(
    column: $table.galatTerakhir,
    builder: (column) => column,
  );

  GeneratedColumn<String> get status =>
      $composableBuilder(column: $table.status, builder: (column) => column);

  GeneratedColumn<String> get alasanTolak => $composableBuilder(
    column: $table.alasanTolak,
    builder: (column) => column,
  );
}

class $$TabelOutboxTableTableManager
    extends
        RootTableManager<
          _$BasisData,
          $TabelOutboxTable,
          BarisOutbox,
          $$TabelOutboxTableFilterComposer,
          $$TabelOutboxTableOrderingComposer,
          $$TabelOutboxTableAnnotationComposer,
          $$TabelOutboxTableCreateCompanionBuilder,
          $$TabelOutboxTableUpdateCompanionBuilder,
          (
            BarisOutbox,
            BaseReferences<_$BasisData, $TabelOutboxTable, BarisOutbox>,
          ),
          BarisOutbox,
          PrefetchHooks Function()
        > {
  $$TabelOutboxTableTableManager(_$BasisData db, $TabelOutboxTable table)
    : super(
        TableManagerState(
          db: db,
          table: table,
          createFilteringComposer: () =>
              $$TabelOutboxTableFilterComposer($db: db, $table: table),
          createOrderingComposer: () =>
              $$TabelOutboxTableOrderingComposer($db: db, $table: table),
          createComputedFieldComposer: () =>
              $$TabelOutboxTableAnnotationComposer($db: db, $table: table),
          updateCompanionCallback:
              ({
                Value<int> urut = const Value.absent(),
                Value<String> entitas = const Value.absent(),
                Value<String> entitasId = const Value.absent(),
                Value<String> muatan = const Value.absent(),
                Value<DateTime> dibuatPada = const Value.absent(),
                Value<int> percobaan = const Value.absent(),
                Value<String?> galatTerakhir = const Value.absent(),
                Value<String> status = const Value.absent(),
                Value<String?> alasanTolak = const Value.absent(),
              }) => TabelOutboxCompanion(
                urut: urut,
                entitas: entitas,
                entitasId: entitasId,
                muatan: muatan,
                dibuatPada: dibuatPada,
                percobaan: percobaan,
                galatTerakhir: galatTerakhir,
                status: status,
                alasanTolak: alasanTolak,
              ),
          createCompanionCallback:
              ({
                Value<int> urut = const Value.absent(),
                required String entitas,
                required String entitasId,
                required String muatan,
                required DateTime dibuatPada,
                Value<int> percobaan = const Value.absent(),
                Value<String?> galatTerakhir = const Value.absent(),
                Value<String> status = const Value.absent(),
                Value<String?> alasanTolak = const Value.absent(),
              }) => TabelOutboxCompanion.insert(
                urut: urut,
                entitas: entitas,
                entitasId: entitasId,
                muatan: muatan,
                dibuatPada: dibuatPada,
                percobaan: percobaan,
                galatTerakhir: galatTerakhir,
                status: status,
                alasanTolak: alasanTolak,
              ),
          withReferenceMapper: (p0) => p0
              .map((e) => (e.readTable(table), BaseReferences(db, table, e)))
              .toList(),
          prefetchHooksCallback: null,
        ),
      );
}

typedef $$TabelOutboxTableProcessedTableManager =
    ProcessedTableManager<
      _$BasisData,
      $TabelOutboxTable,
      BarisOutbox,
      $$TabelOutboxTableFilterComposer,
      $$TabelOutboxTableOrderingComposer,
      $$TabelOutboxTableAnnotationComposer,
      $$TabelOutboxTableCreateCompanionBuilder,
      $$TabelOutboxTableUpdateCompanionBuilder,
      (
        BarisOutbox,
        BaseReferences<_$BasisData, $TabelOutboxTable, BarisOutbox>,
      ),
      BarisOutbox,
      PrefetchHooks Function()
    >;
typedef $$TabelLogSinkronTableCreateCompanionBuilder =
    TabelLogSinkronCompanion Function({
      required String id,
      required DateTime mulai,
      required DateTime selesai,
      required bool berhasil,
      required int terkirim,
      required int ditarik,
      required int ditolak,
      Value<String?> galat,
      Value<int> rowid,
    });
typedef $$TabelLogSinkronTableUpdateCompanionBuilder =
    TabelLogSinkronCompanion Function({
      Value<String> id,
      Value<DateTime> mulai,
      Value<DateTime> selesai,
      Value<bool> berhasil,
      Value<int> terkirim,
      Value<int> ditarik,
      Value<int> ditolak,
      Value<String?> galat,
      Value<int> rowid,
    });

class $$TabelLogSinkronTableFilterComposer
    extends Composer<_$BasisData, $TabelLogSinkronTable> {
  $$TabelLogSinkronTableFilterComposer({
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

  ColumnFilters<DateTime> get mulai => $composableBuilder(
    column: $table.mulai,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<DateTime> get selesai => $composableBuilder(
    column: $table.selesai,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<bool> get berhasil => $composableBuilder(
    column: $table.berhasil,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<int> get terkirim => $composableBuilder(
    column: $table.terkirim,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<int> get ditarik => $composableBuilder(
    column: $table.ditarik,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<int> get ditolak => $composableBuilder(
    column: $table.ditolak,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<String> get galat => $composableBuilder(
    column: $table.galat,
    builder: (column) => ColumnFilters(column),
  );
}

class $$TabelLogSinkronTableOrderingComposer
    extends Composer<_$BasisData, $TabelLogSinkronTable> {
  $$TabelLogSinkronTableOrderingComposer({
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

  ColumnOrderings<DateTime> get mulai => $composableBuilder(
    column: $table.mulai,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<DateTime> get selesai => $composableBuilder(
    column: $table.selesai,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<bool> get berhasil => $composableBuilder(
    column: $table.berhasil,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<int> get terkirim => $composableBuilder(
    column: $table.terkirim,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<int> get ditarik => $composableBuilder(
    column: $table.ditarik,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<int> get ditolak => $composableBuilder(
    column: $table.ditolak,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get galat => $composableBuilder(
    column: $table.galat,
    builder: (column) => ColumnOrderings(column),
  );
}

class $$TabelLogSinkronTableAnnotationComposer
    extends Composer<_$BasisData, $TabelLogSinkronTable> {
  $$TabelLogSinkronTableAnnotationComposer({
    required super.$db,
    required super.$table,
    super.joinBuilder,
    super.$addJoinBuilderToRootComposer,
    super.$removeJoinBuilderFromRootComposer,
  });
  GeneratedColumn<String> get id =>
      $composableBuilder(column: $table.id, builder: (column) => column);

  GeneratedColumn<DateTime> get mulai =>
      $composableBuilder(column: $table.mulai, builder: (column) => column);

  GeneratedColumn<DateTime> get selesai =>
      $composableBuilder(column: $table.selesai, builder: (column) => column);

  GeneratedColumn<bool> get berhasil =>
      $composableBuilder(column: $table.berhasil, builder: (column) => column);

  GeneratedColumn<int> get terkirim =>
      $composableBuilder(column: $table.terkirim, builder: (column) => column);

  GeneratedColumn<int> get ditarik =>
      $composableBuilder(column: $table.ditarik, builder: (column) => column);

  GeneratedColumn<int> get ditolak =>
      $composableBuilder(column: $table.ditolak, builder: (column) => column);

  GeneratedColumn<String> get galat =>
      $composableBuilder(column: $table.galat, builder: (column) => column);
}

class $$TabelLogSinkronTableTableManager
    extends
        RootTableManager<
          _$BasisData,
          $TabelLogSinkronTable,
          BarisLogSinkron,
          $$TabelLogSinkronTableFilterComposer,
          $$TabelLogSinkronTableOrderingComposer,
          $$TabelLogSinkronTableAnnotationComposer,
          $$TabelLogSinkronTableCreateCompanionBuilder,
          $$TabelLogSinkronTableUpdateCompanionBuilder,
          (
            BarisLogSinkron,
            BaseReferences<_$BasisData, $TabelLogSinkronTable, BarisLogSinkron>,
          ),
          BarisLogSinkron,
          PrefetchHooks Function()
        > {
  $$TabelLogSinkronTableTableManager(
    _$BasisData db,
    $TabelLogSinkronTable table,
  ) : super(
        TableManagerState(
          db: db,
          table: table,
          createFilteringComposer: () =>
              $$TabelLogSinkronTableFilterComposer($db: db, $table: table),
          createOrderingComposer: () =>
              $$TabelLogSinkronTableOrderingComposer($db: db, $table: table),
          createComputedFieldComposer: () =>
              $$TabelLogSinkronTableAnnotationComposer($db: db, $table: table),
          updateCompanionCallback:
              ({
                Value<String> id = const Value.absent(),
                Value<DateTime> mulai = const Value.absent(),
                Value<DateTime> selesai = const Value.absent(),
                Value<bool> berhasil = const Value.absent(),
                Value<int> terkirim = const Value.absent(),
                Value<int> ditarik = const Value.absent(),
                Value<int> ditolak = const Value.absent(),
                Value<String?> galat = const Value.absent(),
                Value<int> rowid = const Value.absent(),
              }) => TabelLogSinkronCompanion(
                id: id,
                mulai: mulai,
                selesai: selesai,
                berhasil: berhasil,
                terkirim: terkirim,
                ditarik: ditarik,
                ditolak: ditolak,
                galat: galat,
                rowid: rowid,
              ),
          createCompanionCallback:
              ({
                required String id,
                required DateTime mulai,
                required DateTime selesai,
                required bool berhasil,
                required int terkirim,
                required int ditarik,
                required int ditolak,
                Value<String?> galat = const Value.absent(),
                Value<int> rowid = const Value.absent(),
              }) => TabelLogSinkronCompanion.insert(
                id: id,
                mulai: mulai,
                selesai: selesai,
                berhasil: berhasil,
                terkirim: terkirim,
                ditarik: ditarik,
                ditolak: ditolak,
                galat: galat,
                rowid: rowid,
              ),
          withReferenceMapper: (p0) => p0
              .map((e) => (e.readTable(table), BaseReferences(db, table, e)))
              .toList(),
          prefetchHooksCallback: null,
        ),
      );
}

typedef $$TabelLogSinkronTableProcessedTableManager =
    ProcessedTableManager<
      _$BasisData,
      $TabelLogSinkronTable,
      BarisLogSinkron,
      $$TabelLogSinkronTableFilterComposer,
      $$TabelLogSinkronTableOrderingComposer,
      $$TabelLogSinkronTableAnnotationComposer,
      $$TabelLogSinkronTableCreateCompanionBuilder,
      $$TabelLogSinkronTableUpdateCompanionBuilder,
      (
        BarisLogSinkron,
        BaseReferences<_$BasisData, $TabelLogSinkronTable, BarisLogSinkron>,
      ),
      BarisLogSinkron,
      PrefetchHooks Function()
    >;
typedef $$TabelMetaTableCreateCompanionBuilder =
    TabelMetaCompanion Function({
      required String kunci,
      required String nilai,
      Value<int> rowid,
    });
typedef $$TabelMetaTableUpdateCompanionBuilder =
    TabelMetaCompanion Function({
      Value<String> kunci,
      Value<String> nilai,
      Value<int> rowid,
    });

class $$TabelMetaTableFilterComposer
    extends Composer<_$BasisData, $TabelMetaTable> {
  $$TabelMetaTableFilterComposer({
    required super.$db,
    required super.$table,
    super.joinBuilder,
    super.$addJoinBuilderToRootComposer,
    super.$removeJoinBuilderFromRootComposer,
  });
  ColumnFilters<String> get kunci => $composableBuilder(
    column: $table.kunci,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<String> get nilai => $composableBuilder(
    column: $table.nilai,
    builder: (column) => ColumnFilters(column),
  );
}

class $$TabelMetaTableOrderingComposer
    extends Composer<_$BasisData, $TabelMetaTable> {
  $$TabelMetaTableOrderingComposer({
    required super.$db,
    required super.$table,
    super.joinBuilder,
    super.$addJoinBuilderToRootComposer,
    super.$removeJoinBuilderFromRootComposer,
  });
  ColumnOrderings<String> get kunci => $composableBuilder(
    column: $table.kunci,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get nilai => $composableBuilder(
    column: $table.nilai,
    builder: (column) => ColumnOrderings(column),
  );
}

class $$TabelMetaTableAnnotationComposer
    extends Composer<_$BasisData, $TabelMetaTable> {
  $$TabelMetaTableAnnotationComposer({
    required super.$db,
    required super.$table,
    super.joinBuilder,
    super.$addJoinBuilderToRootComposer,
    super.$removeJoinBuilderFromRootComposer,
  });
  GeneratedColumn<String> get kunci =>
      $composableBuilder(column: $table.kunci, builder: (column) => column);

  GeneratedColumn<String> get nilai =>
      $composableBuilder(column: $table.nilai, builder: (column) => column);
}

class $$TabelMetaTableTableManager
    extends
        RootTableManager<
          _$BasisData,
          $TabelMetaTable,
          BarisMeta,
          $$TabelMetaTableFilterComposer,
          $$TabelMetaTableOrderingComposer,
          $$TabelMetaTableAnnotationComposer,
          $$TabelMetaTableCreateCompanionBuilder,
          $$TabelMetaTableUpdateCompanionBuilder,
          (BarisMeta, BaseReferences<_$BasisData, $TabelMetaTable, BarisMeta>),
          BarisMeta,
          PrefetchHooks Function()
        > {
  $$TabelMetaTableTableManager(_$BasisData db, $TabelMetaTable table)
    : super(
        TableManagerState(
          db: db,
          table: table,
          createFilteringComposer: () =>
              $$TabelMetaTableFilterComposer($db: db, $table: table),
          createOrderingComposer: () =>
              $$TabelMetaTableOrderingComposer($db: db, $table: table),
          createComputedFieldComposer: () =>
              $$TabelMetaTableAnnotationComposer($db: db, $table: table),
          updateCompanionCallback:
              ({
                Value<String> kunci = const Value.absent(),
                Value<String> nilai = const Value.absent(),
                Value<int> rowid = const Value.absent(),
              }) =>
                  TabelMetaCompanion(kunci: kunci, nilai: nilai, rowid: rowid),
          createCompanionCallback:
              ({
                required String kunci,
                required String nilai,
                Value<int> rowid = const Value.absent(),
              }) => TabelMetaCompanion.insert(
                kunci: kunci,
                nilai: nilai,
                rowid: rowid,
              ),
          withReferenceMapper: (p0) => p0
              .map((e) => (e.readTable(table), BaseReferences(db, table, e)))
              .toList(),
          prefetchHooksCallback: null,
        ),
      );
}

typedef $$TabelMetaTableProcessedTableManager =
    ProcessedTableManager<
      _$BasisData,
      $TabelMetaTable,
      BarisMeta,
      $$TabelMetaTableFilterComposer,
      $$TabelMetaTableOrderingComposer,
      $$TabelMetaTableAnnotationComposer,
      $$TabelMetaTableCreateCompanionBuilder,
      $$TabelMetaTableUpdateCompanionBuilder,
      (BarisMeta, BaseReferences<_$BasisData, $TabelMetaTable, BarisMeta>),
      BarisMeta,
      PrefetchHooks Function()
    >;

class $BasisDataManager {
  final _$BasisData _db;
  $BasisDataManager(this._db);
  $$TabelGudangTableTableManager get tabelGudang =>
      $$TabelGudangTableTableManager(_db, _db.tabelGudang);
  $$TabelKomoditasTableTableManager get tabelKomoditas =>
      $$TabelKomoditasTableTableManager(_db, _db.tabelKomoditas);
  $$TabelPetaniTableTableManager get tabelPetani =>
      $$TabelPetaniTableTableManager(_db, _db.tabelPetani);
  $$TabelLahanTableTableManager get tabelLahan =>
      $$TabelLahanTableTableManager(_db, _db.tabelLahan);
  $$TabelPembelianTableTableManager get tabelPembelian =>
      $$TabelPembelianTableTableManager(_db, _db.tabelPembelian);
  $$TabelPembatalanTableTableManager get tabelPembatalan =>
      $$TabelPembatalanTableTableManager(_db, _db.tabelPembatalan);
  $$TabelPenerimaanTableTableManager get tabelPenerimaan =>
      $$TabelPenerimaanTableTableManager(_db, _db.tabelPenerimaan);
  $$TabelMutasiStokTableTableManager get tabelMutasiStok =>
      $$TabelMutasiStokTableTableManager(_db, _db.tabelMutasiStok);
  $$TabelOpnameTableTableManager get tabelOpname =>
      $$TabelOpnameTableTableManager(_db, _db.tabelOpname);
  $$TabelStandarGradeTableTableManager get tabelStandarGrade =>
      $$TabelStandarGradeTableTableManager(_db, _db.tabelStandarGrade);
  $$TabelHargaTableTableManager get tabelHarga =>
      $$TabelHargaTableTableManager(_db, _db.tabelHarga);
  $$TabelFotoTableTableManager get tabelFoto =>
      $$TabelFotoTableTableManager(_db, _db.tabelFoto);
  $$TabelUjiSilangTableTableManager get tabelUjiSilang =>
      $$TabelUjiSilangTableTableManager(_db, _db.tabelUjiSilang);
  $$TabelSlipTableTableManager get tabelSlip =>
      $$TabelSlipTableTableManager(_db, _db.tabelSlip);
  $$TabelStatusBayarTableTableManager get tabelStatusBayar =>
      $$TabelStatusBayarTableTableManager(_db, _db.tabelStatusBayar);
  $$TabelBatchTableTableManager get tabelBatch =>
      $$TabelBatchTableTableManager(_db, _db.tabelBatch);
  $$TabelAnggotaBatchTableTableManager get tabelAnggotaBatch =>
      $$TabelAnggotaBatchTableTableManager(_db, _db.tabelAnggotaBatch);
  $$TabelPengirimanTableTableManager get tabelPengiriman =>
      $$TabelPengirimanTableTableManager(_db, _db.tabelPengiriman);
  $$TabelKirimBatchTableTableManager get tabelKirimBatch =>
      $$TabelKirimBatchTableTableManager(_db, _db.tabelKirimBatch);
  $$TabelHasilPembeliTableTableManager get tabelHasilPembeli =>
      $$TabelHasilPembeliTableTableManager(_db, _db.tabelHasilPembeli);
  $$TabelUjiTelusurTableTableManager get tabelUjiTelusur =>
      $$TabelUjiTelusurTableTableManager(_db, _db.tabelUjiTelusur);
  $$TabelAuditTableTableManager get tabelAudit =>
      $$TabelAuditTableTableManager(_db, _db.tabelAudit);
  $$TabelOutboxTableTableManager get tabelOutbox =>
      $$TabelOutboxTableTableManager(_db, _db.tabelOutbox);
  $$TabelLogSinkronTableTableManager get tabelLogSinkron =>
      $$TabelLogSinkronTableTableManager(_db, _db.tabelLogSinkron);
  $$TabelMetaTableTableManager get tabelMeta =>
      $$TabelMetaTableTableManager(_db, _db.tabelMeta);
}
