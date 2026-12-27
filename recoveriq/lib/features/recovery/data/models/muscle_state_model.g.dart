// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'muscle_state_model.dart';

// **************************************************************************
// IsarCollectionGenerator
// **************************************************************************

// coverage:ignore-file
// ignore_for_file: duplicate_ignore, non_constant_identifier_names, constant_identifier_names, invalid_use_of_protected_member, unnecessary_cast, prefer_const_constructors, lines_longer_than_80_chars, require_trailing_commas, inference_failure_on_function_invocation, unnecessary_parenthesis, unnecessary_raw_strings, unnecessary_null_checks, join_return_with_assignment, prefer_final_locals, avoid_js_rounded_ints, avoid_positional_boolean_parameters, always_specify_types

extension GetMuscleStateModelCollection on Isar {
  IsarCollection<MuscleStateModel> get muscleStateModels => this.collection();
}

const MuscleStateModelSchema = CollectionSchema(
  name: r'MuscleStateModel',
  id: 558744243197762550,
  properties: {
    r'fatigueScore': PropertySchema(
      id: 0,
      name: r'fatigueScore',
      type: IsarType.double,
    ),
    r'lastUpdated': PropertySchema(
      id: 1,
      name: r'lastUpdated',
      type: IsarType.dateTime,
    ),
    r'muscleGroupId': PropertySchema(
      id: 2,
      name: r'muscleGroupId',
      type: IsarType.string,
    )
  },
  estimateSize: _muscleStateModelEstimateSize,
  serialize: _muscleStateModelSerialize,
  deserialize: _muscleStateModelDeserialize,
  deserializeProp: _muscleStateModelDeserializeProp,
  idName: r'id',
  indexes: {
    r'muscleGroupId': IndexSchema(
      id: -5245124210926842278,
      name: r'muscleGroupId',
      unique: true,
      replace: false,
      properties: [
        IndexPropertySchema(
          name: r'muscleGroupId',
          type: IndexType.hash,
          caseSensitive: true,
        )
      ],
    )
  },
  links: {},
  embeddedSchemas: {},
  getId: _muscleStateModelGetId,
  getLinks: _muscleStateModelGetLinks,
  attach: _muscleStateModelAttach,
  version: '3.1.0+1',
);

int _muscleStateModelEstimateSize(
  MuscleStateModel object,
  List<int> offsets,
  Map<Type, List<int>> allOffsets,
) {
  var bytesCount = offsets.last;
  bytesCount += 3 + object.muscleGroupId.length * 3;
  return bytesCount;
}

void _muscleStateModelSerialize(
  MuscleStateModel object,
  IsarWriter writer,
  List<int> offsets,
  Map<Type, List<int>> allOffsets,
) {
  writer.writeDouble(offsets[0], object.fatigueScore);
  writer.writeDateTime(offsets[1], object.lastUpdated);
  writer.writeString(offsets[2], object.muscleGroupId);
}

MuscleStateModel _muscleStateModelDeserialize(
  Id id,
  IsarReader reader,
  List<int> offsets,
  Map<Type, List<int>> allOffsets,
) {
  final object = MuscleStateModel();
  object.fatigueScore = reader.readDouble(offsets[0]);
  object.id = id;
  object.lastUpdated = reader.readDateTime(offsets[1]);
  object.muscleGroupId = reader.readString(offsets[2]);
  return object;
}

P _muscleStateModelDeserializeProp<P>(
  IsarReader reader,
  int propertyId,
  int offset,
  Map<Type, List<int>> allOffsets,
) {
  switch (propertyId) {
    case 0:
      return (reader.readDouble(offset)) as P;
    case 1:
      return (reader.readDateTime(offset)) as P;
    case 2:
      return (reader.readString(offset)) as P;
    default:
      throw IsarError('Unknown property with id $propertyId');
  }
}

Id _muscleStateModelGetId(MuscleStateModel object) {
  return object.id;
}

List<IsarLinkBase<dynamic>> _muscleStateModelGetLinks(MuscleStateModel object) {
  return [];
}

void _muscleStateModelAttach(
    IsarCollection<dynamic> col, Id id, MuscleStateModel object) {
  object.id = id;
}

extension MuscleStateModelByIndex on IsarCollection<MuscleStateModel> {
  Future<MuscleStateModel?> getByMuscleGroupId(String muscleGroupId) {
    return getByIndex(r'muscleGroupId', [muscleGroupId]);
  }

  MuscleStateModel? getByMuscleGroupIdSync(String muscleGroupId) {
    return getByIndexSync(r'muscleGroupId', [muscleGroupId]);
  }

  Future<bool> deleteByMuscleGroupId(String muscleGroupId) {
    return deleteByIndex(r'muscleGroupId', [muscleGroupId]);
  }

  bool deleteByMuscleGroupIdSync(String muscleGroupId) {
    return deleteByIndexSync(r'muscleGroupId', [muscleGroupId]);
  }

  Future<List<MuscleStateModel?>> getAllByMuscleGroupId(
      List<String> muscleGroupIdValues) {
    final values = muscleGroupIdValues.map((e) => [e]).toList();
    return getAllByIndex(r'muscleGroupId', values);
  }

  List<MuscleStateModel?> getAllByMuscleGroupIdSync(
      List<String> muscleGroupIdValues) {
    final values = muscleGroupIdValues.map((e) => [e]).toList();
    return getAllByIndexSync(r'muscleGroupId', values);
  }

  Future<int> deleteAllByMuscleGroupId(List<String> muscleGroupIdValues) {
    final values = muscleGroupIdValues.map((e) => [e]).toList();
    return deleteAllByIndex(r'muscleGroupId', values);
  }

  int deleteAllByMuscleGroupIdSync(List<String> muscleGroupIdValues) {
    final values = muscleGroupIdValues.map((e) => [e]).toList();
    return deleteAllByIndexSync(r'muscleGroupId', values);
  }

  Future<Id> putByMuscleGroupId(MuscleStateModel object) {
    return putByIndex(r'muscleGroupId', object);
  }

  Id putByMuscleGroupIdSync(MuscleStateModel object, {bool saveLinks = true}) {
    return putByIndexSync(r'muscleGroupId', object, saveLinks: saveLinks);
  }

  Future<List<Id>> putAllByMuscleGroupId(List<MuscleStateModel> objects) {
    return putAllByIndex(r'muscleGroupId', objects);
  }

  List<Id> putAllByMuscleGroupIdSync(List<MuscleStateModel> objects,
      {bool saveLinks = true}) {
    return putAllByIndexSync(r'muscleGroupId', objects, saveLinks: saveLinks);
  }
}

extension MuscleStateModelQueryWhereSort
    on QueryBuilder<MuscleStateModel, MuscleStateModel, QWhere> {
  QueryBuilder<MuscleStateModel, MuscleStateModel, QAfterWhere> anyId() {
    return QueryBuilder.apply(this, (query) {
      return query.addWhereClause(const IdWhereClause.any());
    });
  }
}

extension MuscleStateModelQueryWhere
    on QueryBuilder<MuscleStateModel, MuscleStateModel, QWhereClause> {
  QueryBuilder<MuscleStateModel, MuscleStateModel, QAfterWhereClause> idEqualTo(
      Id id) {
    return QueryBuilder.apply(this, (query) {
      return query.addWhereClause(IdWhereClause.between(
        lower: id,
        upper: id,
      ));
    });
  }

  QueryBuilder<MuscleStateModel, MuscleStateModel, QAfterWhereClause>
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

  QueryBuilder<MuscleStateModel, MuscleStateModel, QAfterWhereClause>
      idGreaterThan(Id id, {bool include = false}) {
    return QueryBuilder.apply(this, (query) {
      return query.addWhereClause(
        IdWhereClause.greaterThan(lower: id, includeLower: include),
      );
    });
  }

  QueryBuilder<MuscleStateModel, MuscleStateModel, QAfterWhereClause>
      idLessThan(Id id, {bool include = false}) {
    return QueryBuilder.apply(this, (query) {
      return query.addWhereClause(
        IdWhereClause.lessThan(upper: id, includeUpper: include),
      );
    });
  }

  QueryBuilder<MuscleStateModel, MuscleStateModel, QAfterWhereClause> idBetween(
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

  QueryBuilder<MuscleStateModel, MuscleStateModel, QAfterWhereClause>
      muscleGroupIdEqualTo(String muscleGroupId) {
    return QueryBuilder.apply(this, (query) {
      return query.addWhereClause(IndexWhereClause.equalTo(
        indexName: r'muscleGroupId',
        value: [muscleGroupId],
      ));
    });
  }

  QueryBuilder<MuscleStateModel, MuscleStateModel, QAfterWhereClause>
      muscleGroupIdNotEqualTo(String muscleGroupId) {
    return QueryBuilder.apply(this, (query) {
      if (query.whereSort == Sort.asc) {
        return query
            .addWhereClause(IndexWhereClause.between(
              indexName: r'muscleGroupId',
              lower: [],
              upper: [muscleGroupId],
              includeUpper: false,
            ))
            .addWhereClause(IndexWhereClause.between(
              indexName: r'muscleGroupId',
              lower: [muscleGroupId],
              includeLower: false,
              upper: [],
            ));
      } else {
        return query
            .addWhereClause(IndexWhereClause.between(
              indexName: r'muscleGroupId',
              lower: [muscleGroupId],
              includeLower: false,
              upper: [],
            ))
            .addWhereClause(IndexWhereClause.between(
              indexName: r'muscleGroupId',
              lower: [],
              upper: [muscleGroupId],
              includeUpper: false,
            ));
      }
    });
  }
}

extension MuscleStateModelQueryFilter
    on QueryBuilder<MuscleStateModel, MuscleStateModel, QFilterCondition> {
  QueryBuilder<MuscleStateModel, MuscleStateModel, QAfterFilterCondition>
      fatigueScoreEqualTo(
    double value, {
    double epsilon = Query.epsilon,
  }) {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(FilterCondition.equalTo(
        property: r'fatigueScore',
        value: value,
        epsilon: epsilon,
      ));
    });
  }

  QueryBuilder<MuscleStateModel, MuscleStateModel, QAfterFilterCondition>
      fatigueScoreGreaterThan(
    double value, {
    bool include = false,
    double epsilon = Query.epsilon,
  }) {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(FilterCondition.greaterThan(
        include: include,
        property: r'fatigueScore',
        value: value,
        epsilon: epsilon,
      ));
    });
  }

  QueryBuilder<MuscleStateModel, MuscleStateModel, QAfterFilterCondition>
      fatigueScoreLessThan(
    double value, {
    bool include = false,
    double epsilon = Query.epsilon,
  }) {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(FilterCondition.lessThan(
        include: include,
        property: r'fatigueScore',
        value: value,
        epsilon: epsilon,
      ));
    });
  }

  QueryBuilder<MuscleStateModel, MuscleStateModel, QAfterFilterCondition>
      fatigueScoreBetween(
    double lower,
    double upper, {
    bool includeLower = true,
    bool includeUpper = true,
    double epsilon = Query.epsilon,
  }) {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(FilterCondition.between(
        property: r'fatigueScore',
        lower: lower,
        includeLower: includeLower,
        upper: upper,
        includeUpper: includeUpper,
        epsilon: epsilon,
      ));
    });
  }

  QueryBuilder<MuscleStateModel, MuscleStateModel, QAfterFilterCondition>
      idEqualTo(Id value) {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(FilterCondition.equalTo(
        property: r'id',
        value: value,
      ));
    });
  }

  QueryBuilder<MuscleStateModel, MuscleStateModel, QAfterFilterCondition>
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

  QueryBuilder<MuscleStateModel, MuscleStateModel, QAfterFilterCondition>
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

  QueryBuilder<MuscleStateModel, MuscleStateModel, QAfterFilterCondition>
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

  QueryBuilder<MuscleStateModel, MuscleStateModel, QAfterFilterCondition>
      lastUpdatedEqualTo(DateTime value) {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(FilterCondition.equalTo(
        property: r'lastUpdated',
        value: value,
      ));
    });
  }

  QueryBuilder<MuscleStateModel, MuscleStateModel, QAfterFilterCondition>
      lastUpdatedGreaterThan(
    DateTime value, {
    bool include = false,
  }) {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(FilterCondition.greaterThan(
        include: include,
        property: r'lastUpdated',
        value: value,
      ));
    });
  }

  QueryBuilder<MuscleStateModel, MuscleStateModel, QAfterFilterCondition>
      lastUpdatedLessThan(
    DateTime value, {
    bool include = false,
  }) {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(FilterCondition.lessThan(
        include: include,
        property: r'lastUpdated',
        value: value,
      ));
    });
  }

  QueryBuilder<MuscleStateModel, MuscleStateModel, QAfterFilterCondition>
      lastUpdatedBetween(
    DateTime lower,
    DateTime upper, {
    bool includeLower = true,
    bool includeUpper = true,
  }) {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(FilterCondition.between(
        property: r'lastUpdated',
        lower: lower,
        includeLower: includeLower,
        upper: upper,
        includeUpper: includeUpper,
      ));
    });
  }

  QueryBuilder<MuscleStateModel, MuscleStateModel, QAfterFilterCondition>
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

  QueryBuilder<MuscleStateModel, MuscleStateModel, QAfterFilterCondition>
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

  QueryBuilder<MuscleStateModel, MuscleStateModel, QAfterFilterCondition>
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

  QueryBuilder<MuscleStateModel, MuscleStateModel, QAfterFilterCondition>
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

  QueryBuilder<MuscleStateModel, MuscleStateModel, QAfterFilterCondition>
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

  QueryBuilder<MuscleStateModel, MuscleStateModel, QAfterFilterCondition>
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

  QueryBuilder<MuscleStateModel, MuscleStateModel, QAfterFilterCondition>
      muscleGroupIdContains(String value, {bool caseSensitive = true}) {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(FilterCondition.contains(
        property: r'muscleGroupId',
        value: value,
        caseSensitive: caseSensitive,
      ));
    });
  }

  QueryBuilder<MuscleStateModel, MuscleStateModel, QAfterFilterCondition>
      muscleGroupIdMatches(String pattern, {bool caseSensitive = true}) {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(FilterCondition.matches(
        property: r'muscleGroupId',
        wildcard: pattern,
        caseSensitive: caseSensitive,
      ));
    });
  }

  QueryBuilder<MuscleStateModel, MuscleStateModel, QAfterFilterCondition>
      muscleGroupIdIsEmpty() {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(FilterCondition.equalTo(
        property: r'muscleGroupId',
        value: '',
      ));
    });
  }

  QueryBuilder<MuscleStateModel, MuscleStateModel, QAfterFilterCondition>
      muscleGroupIdIsNotEmpty() {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(FilterCondition.greaterThan(
        property: r'muscleGroupId',
        value: '',
      ));
    });
  }
}

extension MuscleStateModelQueryObject
    on QueryBuilder<MuscleStateModel, MuscleStateModel, QFilterCondition> {}

extension MuscleStateModelQueryLinks
    on QueryBuilder<MuscleStateModel, MuscleStateModel, QFilterCondition> {}

extension MuscleStateModelQuerySortBy
    on QueryBuilder<MuscleStateModel, MuscleStateModel, QSortBy> {
  QueryBuilder<MuscleStateModel, MuscleStateModel, QAfterSortBy>
      sortByFatigueScore() {
    return QueryBuilder.apply(this, (query) {
      return query.addSortBy(r'fatigueScore', Sort.asc);
    });
  }

  QueryBuilder<MuscleStateModel, MuscleStateModel, QAfterSortBy>
      sortByFatigueScoreDesc() {
    return QueryBuilder.apply(this, (query) {
      return query.addSortBy(r'fatigueScore', Sort.desc);
    });
  }

  QueryBuilder<MuscleStateModel, MuscleStateModel, QAfterSortBy>
      sortByLastUpdated() {
    return QueryBuilder.apply(this, (query) {
      return query.addSortBy(r'lastUpdated', Sort.asc);
    });
  }

  QueryBuilder<MuscleStateModel, MuscleStateModel, QAfterSortBy>
      sortByLastUpdatedDesc() {
    return QueryBuilder.apply(this, (query) {
      return query.addSortBy(r'lastUpdated', Sort.desc);
    });
  }

  QueryBuilder<MuscleStateModel, MuscleStateModel, QAfterSortBy>
      sortByMuscleGroupId() {
    return QueryBuilder.apply(this, (query) {
      return query.addSortBy(r'muscleGroupId', Sort.asc);
    });
  }

  QueryBuilder<MuscleStateModel, MuscleStateModel, QAfterSortBy>
      sortByMuscleGroupIdDesc() {
    return QueryBuilder.apply(this, (query) {
      return query.addSortBy(r'muscleGroupId', Sort.desc);
    });
  }
}

extension MuscleStateModelQuerySortThenBy
    on QueryBuilder<MuscleStateModel, MuscleStateModel, QSortThenBy> {
  QueryBuilder<MuscleStateModel, MuscleStateModel, QAfterSortBy>
      thenByFatigueScore() {
    return QueryBuilder.apply(this, (query) {
      return query.addSortBy(r'fatigueScore', Sort.asc);
    });
  }

  QueryBuilder<MuscleStateModel, MuscleStateModel, QAfterSortBy>
      thenByFatigueScoreDesc() {
    return QueryBuilder.apply(this, (query) {
      return query.addSortBy(r'fatigueScore', Sort.desc);
    });
  }

  QueryBuilder<MuscleStateModel, MuscleStateModel, QAfterSortBy> thenById() {
    return QueryBuilder.apply(this, (query) {
      return query.addSortBy(r'id', Sort.asc);
    });
  }

  QueryBuilder<MuscleStateModel, MuscleStateModel, QAfterSortBy>
      thenByIdDesc() {
    return QueryBuilder.apply(this, (query) {
      return query.addSortBy(r'id', Sort.desc);
    });
  }

  QueryBuilder<MuscleStateModel, MuscleStateModel, QAfterSortBy>
      thenByLastUpdated() {
    return QueryBuilder.apply(this, (query) {
      return query.addSortBy(r'lastUpdated', Sort.asc);
    });
  }

  QueryBuilder<MuscleStateModel, MuscleStateModel, QAfterSortBy>
      thenByLastUpdatedDesc() {
    return QueryBuilder.apply(this, (query) {
      return query.addSortBy(r'lastUpdated', Sort.desc);
    });
  }

  QueryBuilder<MuscleStateModel, MuscleStateModel, QAfterSortBy>
      thenByMuscleGroupId() {
    return QueryBuilder.apply(this, (query) {
      return query.addSortBy(r'muscleGroupId', Sort.asc);
    });
  }

  QueryBuilder<MuscleStateModel, MuscleStateModel, QAfterSortBy>
      thenByMuscleGroupIdDesc() {
    return QueryBuilder.apply(this, (query) {
      return query.addSortBy(r'muscleGroupId', Sort.desc);
    });
  }
}

extension MuscleStateModelQueryWhereDistinct
    on QueryBuilder<MuscleStateModel, MuscleStateModel, QDistinct> {
  QueryBuilder<MuscleStateModel, MuscleStateModel, QDistinct>
      distinctByFatigueScore() {
    return QueryBuilder.apply(this, (query) {
      return query.addDistinctBy(r'fatigueScore');
    });
  }

  QueryBuilder<MuscleStateModel, MuscleStateModel, QDistinct>
      distinctByLastUpdated() {
    return QueryBuilder.apply(this, (query) {
      return query.addDistinctBy(r'lastUpdated');
    });
  }

  QueryBuilder<MuscleStateModel, MuscleStateModel, QDistinct>
      distinctByMuscleGroupId({bool caseSensitive = true}) {
    return QueryBuilder.apply(this, (query) {
      return query.addDistinctBy(r'muscleGroupId',
          caseSensitive: caseSensitive);
    });
  }
}

extension MuscleStateModelQueryProperty
    on QueryBuilder<MuscleStateModel, MuscleStateModel, QQueryProperty> {
  QueryBuilder<MuscleStateModel, int, QQueryOperations> idProperty() {
    return QueryBuilder.apply(this, (query) {
      return query.addPropertyName(r'id');
    });
  }

  QueryBuilder<MuscleStateModel, double, QQueryOperations>
      fatigueScoreProperty() {
    return QueryBuilder.apply(this, (query) {
      return query.addPropertyName(r'fatigueScore');
    });
  }

  QueryBuilder<MuscleStateModel, DateTime, QQueryOperations>
      lastUpdatedProperty() {
    return QueryBuilder.apply(this, (query) {
      return query.addPropertyName(r'lastUpdated');
    });
  }

  QueryBuilder<MuscleStateModel, String, QQueryOperations>
      muscleGroupIdProperty() {
    return QueryBuilder.apply(this, (query) {
      return query.addPropertyName(r'muscleGroupId');
    });
  }
}
