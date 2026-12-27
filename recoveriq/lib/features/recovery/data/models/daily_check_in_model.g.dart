// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'daily_check_in_model.dart';

// **************************************************************************
// IsarCollectionGenerator
// **************************************************************************

// coverage:ignore-file
// ignore_for_file: duplicate_ignore, non_constant_identifier_names, constant_identifier_names, invalid_use_of_protected_member, unnecessary_cast, prefer_const_constructors, lines_longer_than_80_chars, require_trailing_commas, inference_failure_on_function_invocation, unnecessary_parenthesis, unnecessary_raw_strings, unnecessary_null_checks, join_return_with_assignment, prefer_final_locals, avoid_js_rounded_ints, avoid_positional_boolean_parameters, always_specify_types

extension GetDailyCheckInModelCollection on Isar {
  IsarCollection<DailyCheckInModel> get dailyCheckInModels => this.collection();
}

const DailyCheckInModelSchema = CollectionSchema(
  name: r'DailyCheckInModel',
  id: -1509949476720620696,
  properties: {
    r'sleepQuality': PropertySchema(
      id: 0,
      name: r'sleepQuality',
      type: IsarType.long,
    ),
    r'soreness': PropertySchema(
      id: 1,
      name: r'soreness',
      type: IsarType.objectList,
      target: r'MuscleSorenessModel',
    )
  },
  estimateSize: _dailyCheckInModelEstimateSize,
  serialize: _dailyCheckInModelSerialize,
  deserialize: _dailyCheckInModelDeserialize,
  deserializeProp: _dailyCheckInModelDeserializeProp,
  idName: r'id',
  indexes: {},
  links: {},
  embeddedSchemas: {r'MuscleSorenessModel': MuscleSorenessModelSchema},
  getId: _dailyCheckInModelGetId,
  getLinks: _dailyCheckInModelGetLinks,
  attach: _dailyCheckInModelAttach,
  version: '3.1.0+1',
);

int _dailyCheckInModelEstimateSize(
  DailyCheckInModel object,
  List<int> offsets,
  Map<Type, List<int>> allOffsets,
) {
  var bytesCount = offsets.last;
  bytesCount += 3 + object.soreness.length * 3;
  {
    final offsets = allOffsets[MuscleSorenessModel]!;
    for (var i = 0; i < object.soreness.length; i++) {
      final value = object.soreness[i];
      bytesCount +=
          MuscleSorenessModelSchema.estimateSize(value, offsets, allOffsets);
    }
  }
  return bytesCount;
}

void _dailyCheckInModelSerialize(
  DailyCheckInModel object,
  IsarWriter writer,
  List<int> offsets,
  Map<Type, List<int>> allOffsets,
) {
  writer.writeLong(offsets[0], object.sleepQuality);
  writer.writeObjectList<MuscleSorenessModel>(
    offsets[1],
    allOffsets,
    MuscleSorenessModelSchema.serialize,
    object.soreness,
  );
}

DailyCheckInModel _dailyCheckInModelDeserialize(
  Id id,
  IsarReader reader,
  List<int> offsets,
  Map<Type, List<int>> allOffsets,
) {
  final object = DailyCheckInModel();
  object.id = id;
  object.sleepQuality = reader.readLong(offsets[0]);
  object.soreness = reader.readObjectList<MuscleSorenessModel>(
        offsets[1],
        MuscleSorenessModelSchema.deserialize,
        allOffsets,
        MuscleSorenessModel(),
      ) ??
      [];
  return object;
}

P _dailyCheckInModelDeserializeProp<P>(
  IsarReader reader,
  int propertyId,
  int offset,
  Map<Type, List<int>> allOffsets,
) {
  switch (propertyId) {
    case 0:
      return (reader.readLong(offset)) as P;
    case 1:
      return (reader.readObjectList<MuscleSorenessModel>(
            offset,
            MuscleSorenessModelSchema.deserialize,
            allOffsets,
            MuscleSorenessModel(),
          ) ??
          []) as P;
    default:
      throw IsarError('Unknown property with id $propertyId');
  }
}

Id _dailyCheckInModelGetId(DailyCheckInModel object) {
  return object.id;
}

List<IsarLinkBase<dynamic>> _dailyCheckInModelGetLinks(
    DailyCheckInModel object) {
  return [];
}

void _dailyCheckInModelAttach(
    IsarCollection<dynamic> col, Id id, DailyCheckInModel object) {
  object.id = id;
}

extension DailyCheckInModelQueryWhereSort
    on QueryBuilder<DailyCheckInModel, DailyCheckInModel, QWhere> {
  QueryBuilder<DailyCheckInModel, DailyCheckInModel, QAfterWhere> anyId() {
    return QueryBuilder.apply(this, (query) {
      return query.addWhereClause(const IdWhereClause.any());
    });
  }
}

extension DailyCheckInModelQueryWhere
    on QueryBuilder<DailyCheckInModel, DailyCheckInModel, QWhereClause> {
  QueryBuilder<DailyCheckInModel, DailyCheckInModel, QAfterWhereClause>
      idEqualTo(Id id) {
    return QueryBuilder.apply(this, (query) {
      return query.addWhereClause(IdWhereClause.between(
        lower: id,
        upper: id,
      ));
    });
  }

  QueryBuilder<DailyCheckInModel, DailyCheckInModel, QAfterWhereClause>
      idNotEqualTo(Id id) {
    return QueryBuilder.apply(this, (query) {
      if (query.whereSort == Sort.asc) {
        return query
            .addWhereClause(
              IdWhereClause.lessThan(upper: id, includeUpper: false),
            )
            .addWhereClause(
              IdWhereClause.greaterThan(lower: id, includeLower: false),
            );
      } else {
        return query
            .addWhereClause(
              IdWhereClause.greaterThan(lower: id, includeLower: false),
            )
            .addWhereClause(
              IdWhereClause.lessThan(upper: id, includeUpper: false),
            );
      }
    });
  }

  QueryBuilder<DailyCheckInModel, DailyCheckInModel, QAfterWhereClause>
      idGreaterThan(Id id, {bool include = false}) {
    return QueryBuilder.apply(this, (query) {
      return query.addWhereClause(
        IdWhereClause.greaterThan(lower: id, includeLower: include),
      );
    });
  }

  QueryBuilder<DailyCheckInModel, DailyCheckInModel, QAfterWhereClause>
      idLessThan(Id id, {bool include = false}) {
    return QueryBuilder.apply(this, (query) {
      return query.addWhereClause(
        IdWhereClause.lessThan(upper: id, includeUpper: include),
      );
    });
  }

  QueryBuilder<DailyCheckInModel, DailyCheckInModel, QAfterWhereClause>
      idBetween(
    Id lowerId,
    Id upperId, {
    bool includeLower = true,
    bool includeUpper = true,
  }) {
    return QueryBuilder.apply(this, (query) {
      return query.addWhereClause(IdWhereClause.between(
        lower: lowerId,
        includeLower: includeLower,
        upper: upperId,
        includeUpper: includeUpper,
      ));
    });
  }
}

extension DailyCheckInModelQueryFilter
    on QueryBuilder<DailyCheckInModel, DailyCheckInModel, QFilterCondition> {
  QueryBuilder<DailyCheckInModel, DailyCheckInModel, QAfterFilterCondition>
      idEqualTo(Id value) {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(FilterCondition.equalTo(
        property: r'id',
        value: value,
      ));
    });
  }

  QueryBuilder<DailyCheckInModel, DailyCheckInModel, QAfterFilterCondition>
      idGreaterThan(
    Id value, {
    bool include = false,
  }) {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(FilterCondition.greaterThan(
        include: include,
        property: r'id',
        value: value,
      ));
    });
  }

  QueryBuilder<DailyCheckInModel, DailyCheckInModel, QAfterFilterCondition>
      idLessThan(
    Id value, {
    bool include = false,
  }) {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(FilterCondition.lessThan(
        include: include,
        property: r'id',
        value: value,
      ));
    });
  }

  QueryBuilder<DailyCheckInModel, DailyCheckInModel, QAfterFilterCondition>
      idBetween(
    Id lower,
    Id upper, {
    bool includeLower = true,
    bool includeUpper = true,
  }) {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(FilterCondition.between(
        property: r'id',
        lower: lower,
        includeLower: includeLower,
        upper: upper,
        includeUpper: includeUpper,
      ));
    });
  }

  QueryBuilder<DailyCheckInModel, DailyCheckInModel, QAfterFilterCondition>
      sleepQualityEqualTo(int value) {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(FilterCondition.equalTo(
        property: r'sleepQuality',
        value: value,
      ));
    });
  }

  QueryBuilder<DailyCheckInModel, DailyCheckInModel, QAfterFilterCondition>
      sleepQualityGreaterThan(
    int value, {
    bool include = false,
  }) {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(FilterCondition.greaterThan(
        include: include,
        property: r'sleepQuality',
        value: value,
      ));
    });
  }

  QueryBuilder<DailyCheckInModel, DailyCheckInModel, QAfterFilterCondition>
      sleepQualityLessThan(
    int value, {
    bool include = false,
  }) {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(FilterCondition.lessThan(
        include: include,
        property: r'sleepQuality',
        value: value,
      ));
    });
  }

  QueryBuilder<DailyCheckInModel, DailyCheckInModel, QAfterFilterCondition>
      sleepQualityBetween(
    int lower,
    int upper, {
    bool includeLower = true,
    bool includeUpper = true,
  }) {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(FilterCondition.between(
        property: r'sleepQuality',
        lower: lower,
        includeLower: includeLower,
        upper: upper,
        includeUpper: includeUpper,
      ));
    });
  }

  QueryBuilder<DailyCheckInModel, DailyCheckInModel, QAfterFilterCondition>
      sorenessLengthEqualTo(int length) {
    return QueryBuilder.apply(this, (query) {
      return query.listLength(
        r'soreness',
        length,
        true,
        length,
        true,
      );
    });
  }

  QueryBuilder<DailyCheckInModel, DailyCheckInModel, QAfterFilterCondition>
      sorenessIsEmpty() {
    return QueryBuilder.apply(this, (query) {
      return query.listLength(
        r'soreness',
        0,
        true,
        0,
        true,
      );
    });
  }

  QueryBuilder<DailyCheckInModel, DailyCheckInModel, QAfterFilterCondition>
      sorenessIsNotEmpty() {
    return QueryBuilder.apply(this, (query) {
      return query.listLength(
        r'soreness',
        0,
        false,
        999999,
        true,
      );
    });
  }

  QueryBuilder<DailyCheckInModel, DailyCheckInModel, QAfterFilterCondition>
      sorenessLengthLessThan(
    int length, {
    bool include = false,
  }) {
    return QueryBuilder.apply(this, (query) {
      return query.listLength(
        r'soreness',
        0,
        true,
        length,
        include,
      );
    });
  }

  QueryBuilder<DailyCheckInModel, DailyCheckInModel, QAfterFilterCondition>
      sorenessLengthGreaterThan(
    int length, {
    bool include = false,
  }) {
    return QueryBuilder.apply(this, (query) {
      return query.listLength(
        r'soreness',
        length,
        include,
        999999,
        true,
      );
    });
  }

  QueryBuilder<DailyCheckInModel, DailyCheckInModel, QAfterFilterCondition>
      sorenessLengthBetween(
    int lower,
    int upper, {
    bool includeLower = true,
    bool includeUpper = true,
  }) {
    return QueryBuilder.apply(this, (query) {
      return query.listLength(
        r'soreness',
        lower,
        includeLower,
        upper,
        includeUpper,
      );
    });
  }
}

extension DailyCheckInModelQueryObject
    on QueryBuilder<DailyCheckInModel, DailyCheckInModel, QFilterCondition> {
  QueryBuilder<DailyCheckInModel, DailyCheckInModel, QAfterFilterCondition>
      sorenessElement(FilterQuery<MuscleSorenessModel> q) {
    return QueryBuilder.apply(this, (query) {
      return query.object(q, r'soreness');
    });
  }
}

extension DailyCheckInModelQueryLinks
    on QueryBuilder<DailyCheckInModel, DailyCheckInModel, QFilterCondition> {}

extension DailyCheckInModelQuerySortBy
    on QueryBuilder<DailyCheckInModel, DailyCheckInModel, QSortBy> {
  QueryBuilder<DailyCheckInModel, DailyCheckInModel, QAfterSortBy>
      sortBySleepQuality() {
    return QueryBuilder.apply(this, (query) {
      return query.addSortBy(r'sleepQuality', Sort.asc);
    });
  }

  QueryBuilder<DailyCheckInModel, DailyCheckInModel, QAfterSortBy>
      sortBySleepQualityDesc() {
    return QueryBuilder.apply(this, (query) {
      return query.addSortBy(r'sleepQuality', Sort.desc);
    });
  }
}

extension DailyCheckInModelQuerySortThenBy
    on QueryBuilder<DailyCheckInModel, DailyCheckInModel, QSortThenBy> {
  QueryBuilder<DailyCheckInModel, DailyCheckInModel, QAfterSortBy> thenById() {
    return QueryBuilder.apply(this, (query) {
      return query.addSortBy(r'id', Sort.asc);
    });
  }

  QueryBuilder<DailyCheckInModel, DailyCheckInModel, QAfterSortBy>
      thenByIdDesc() {
    return QueryBuilder.apply(this, (query) {
      return query.addSortBy(r'id', Sort.desc);
    });
  }

  QueryBuilder<DailyCheckInModel, DailyCheckInModel, QAfterSortBy>
      thenBySleepQuality() {
    return QueryBuilder.apply(this, (query) {
      return query.addSortBy(r'sleepQuality', Sort.asc);
    });
  }

  QueryBuilder<DailyCheckInModel, DailyCheckInModel, QAfterSortBy>
      thenBySleepQualityDesc() {
    return QueryBuilder.apply(this, (query) {
      return query.addSortBy(r'sleepQuality', Sort.desc);
    });
  }
}

extension DailyCheckInModelQueryWhereDistinct
    on QueryBuilder<DailyCheckInModel, DailyCheckInModel, QDistinct> {
  QueryBuilder<DailyCheckInModel, DailyCheckInModel, QDistinct>
      distinctBySleepQuality() {
    return QueryBuilder.apply(this, (query) {
      return query.addDistinctBy(r'sleepQuality');
    });
  }
}

extension DailyCheckInModelQueryProperty
    on QueryBuilder<DailyCheckInModel, DailyCheckInModel, QQueryProperty> {
  QueryBuilder<DailyCheckInModel, int, QQueryOperations> idProperty() {
    return QueryBuilder.apply(this, (query) {
      return query.addPropertyName(r'id');
    });
  }

  QueryBuilder<DailyCheckInModel, int, QQueryOperations>
      sleepQualityProperty() {
    return QueryBuilder.apply(this, (query) {
      return query.addPropertyName(r'sleepQuality');
    });
  }

  QueryBuilder<DailyCheckInModel, List<MuscleSorenessModel>, QQueryOperations>
      sorenessProperty() {
    return QueryBuilder.apply(this, (query) {
      return query.addPropertyName(r'soreness');
    });
  }
}

// **************************************************************************
// IsarEmbeddedGenerator
// **************************************************************************

// coverage:ignore-file
// ignore_for_file: duplicate_ignore, non_constant_identifier_names, constant_identifier_names, invalid_use_of_protected_member, unnecessary_cast, prefer_const_constructors, lines_longer_than_80_chars, require_trailing_commas, inference_failure_on_function_invocation, unnecessary_parenthesis, unnecessary_raw_strings, unnecessary_null_checks, join_return_with_assignment, prefer_final_locals, avoid_js_rounded_ints, avoid_positional_boolean_parameters, always_specify_types

const MuscleSorenessModelSchema = Schema(
  name: r'MuscleSorenessModel',
  id: -3878175487358125906,
  properties: {
    r'level': PropertySchema(
      id: 0,
      name: r'level',
      type: IsarType.long,
    ),
    r'muscleGroupId': PropertySchema(
      id: 1,
      name: r'muscleGroupId',
      type: IsarType.string,
    )
  },
  estimateSize: _muscleSorenessModelEstimateSize,
  serialize: _muscleSorenessModelSerialize,
  deserialize: _muscleSorenessModelDeserialize,
  deserializeProp: _muscleSorenessModelDeserializeProp,
);

int _muscleSorenessModelEstimateSize(
  MuscleSorenessModel object,
  List<int> offsets,
  Map<Type, List<int>> allOffsets,
) {
  var bytesCount = offsets.last;
  bytesCount += 3 + object.muscleGroupId.length * 3;
  return bytesCount;
}

void _muscleSorenessModelSerialize(
  MuscleSorenessModel object,
  IsarWriter writer,
  List<int> offsets,
  Map<Type, List<int>> allOffsets,
) {
  writer.writeLong(offsets[0], object.level);
  writer.writeString(offsets[1], object.muscleGroupId);
}

MuscleSorenessModel _muscleSorenessModelDeserialize(
  Id id,
  IsarReader reader,
  List<int> offsets,
  Map<Type, List<int>> allOffsets,
) {
  final object = MuscleSorenessModel();
  object.level = reader.readLong(offsets[0]);
  object.muscleGroupId = reader.readString(offsets[1]);
  return object;
}

P _muscleSorenessModelDeserializeProp<P>(
  IsarReader reader,
  int propertyId,
  int offset,
  Map<Type, List<int>> allOffsets,
) {
  switch (propertyId) {
    case 0:
      return (reader.readLong(offset)) as P;
    case 1:
      return (reader.readString(offset)) as P;
    default:
      throw IsarError('Unknown property with id $propertyId');
  }
}

extension MuscleSorenessModelQueryFilter on QueryBuilder<MuscleSorenessModel,
    MuscleSorenessModel, QFilterCondition> {
  QueryBuilder<MuscleSorenessModel, MuscleSorenessModel, QAfterFilterCondition>
      levelEqualTo(int value) {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(FilterCondition.equalTo(
        property: r'level',
        value: value,
      ));
    });
  }

  QueryBuilder<MuscleSorenessModel, MuscleSorenessModel, QAfterFilterCondition>
      levelGreaterThan(
    int value, {
    bool include = false,
  }) {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(FilterCondition.greaterThan(
        include: include,
        property: r'level',
        value: value,
      ));
    });
  }

  QueryBuilder<MuscleSorenessModel, MuscleSorenessModel, QAfterFilterCondition>
      levelLessThan(
    int value, {
    bool include = false,
  }) {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(FilterCondition.lessThan(
        include: include,
        property: r'level',
        value: value,
      ));
    });
  }

  QueryBuilder<MuscleSorenessModel, MuscleSorenessModel, QAfterFilterCondition>
      levelBetween(
    int lower,
    int upper, {
    bool includeLower = true,
    bool includeUpper = true,
  }) {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(FilterCondition.between(
        property: r'level',
        lower: lower,
        includeLower: includeLower,
        upper: upper,
        includeUpper: includeUpper,
      ));
    });
  }

  QueryBuilder<MuscleSorenessModel, MuscleSorenessModel, QAfterFilterCondition>
      muscleGroupIdEqualTo(
    String value, {
    bool caseSensitive = true,
  }) {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(FilterCondition.equalTo(
        property: r'muscleGroupId',
        value: value,
        caseSensitive: caseSensitive,
      ));
    });
  }

  QueryBuilder<MuscleSorenessModel, MuscleSorenessModel, QAfterFilterCondition>
      muscleGroupIdGreaterThan(
    String value, {
    bool include = false,
    bool caseSensitive = true,
  }) {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(FilterCondition.greaterThan(
        include: include,
        property: r'muscleGroupId',
        value: value,
        caseSensitive: caseSensitive,
      ));
    });
  }

  QueryBuilder<MuscleSorenessModel, MuscleSorenessModel, QAfterFilterCondition>
      muscleGroupIdLessThan(
    String value, {
    bool include = false,
    bool caseSensitive = true,
  }) {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(FilterCondition.lessThan(
        include: include,
        property: r'muscleGroupId',
        value: value,
        caseSensitive: caseSensitive,
      ));
    });
  }

  QueryBuilder<MuscleSorenessModel, MuscleSorenessModel, QAfterFilterCondition>
      muscleGroupIdBetween(
    String lower,
    String upper, {
    bool includeLower = true,
    bool includeUpper = true,
    bool caseSensitive = true,
  }) {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(FilterCondition.between(
        property: r'muscleGroupId',
        lower: lower,
        includeLower: includeLower,
        upper: upper,
        includeUpper: includeUpper,
        caseSensitive: caseSensitive,
      ));
    });
  }

  QueryBuilder<MuscleSorenessModel, MuscleSorenessModel, QAfterFilterCondition>
      muscleGroupIdStartsWith(
    String value, {
    bool caseSensitive = true,
  }) {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(FilterCondition.startsWith(
        property: r'muscleGroupId',
        value: value,
        caseSensitive: caseSensitive,
      ));
    });
  }

  QueryBuilder<MuscleSorenessModel, MuscleSorenessModel, QAfterFilterCondition>
      muscleGroupIdEndsWith(
    String value, {
    bool caseSensitive = true,
  }) {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(FilterCondition.endsWith(
        property: r'muscleGroupId',
        value: value,
        caseSensitive: caseSensitive,
      ));
    });
  }

  QueryBuilder<MuscleSorenessModel, MuscleSorenessModel, QAfterFilterCondition>
      muscleGroupIdContains(String value, {bool caseSensitive = true}) {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(FilterCondition.contains(
        property: r'muscleGroupId',
        value: value,
        caseSensitive: caseSensitive,
      ));
    });
  }

  QueryBuilder<MuscleSorenessModel, MuscleSorenessModel, QAfterFilterCondition>
      muscleGroupIdMatches(String pattern, {bool caseSensitive = true}) {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(FilterCondition.matches(
        property: r'muscleGroupId',
        wildcard: pattern,
        caseSensitive: caseSensitive,
      ));
    });
  }

  QueryBuilder<MuscleSorenessModel, MuscleSorenessModel, QAfterFilterCondition>
      muscleGroupIdIsEmpty() {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(FilterCondition.equalTo(
        property: r'muscleGroupId',
        value: '',
      ));
    });
  }

  QueryBuilder<MuscleSorenessModel, MuscleSorenessModel, QAfterFilterCondition>
      muscleGroupIdIsNotEmpty() {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(FilterCondition.greaterThan(
        property: r'muscleGroupId',
        value: '',
      ));
    });
  }
}

extension MuscleSorenessModelQueryObject on QueryBuilder<MuscleSorenessModel,
    MuscleSorenessModel, QFilterCondition> {}
