// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'trash_metadata.dart';

// **************************************************************************
// IsarCollectionGenerator
// **************************************************************************

// coverage:ignore-file
// ignore_for_file: duplicate_ignore, non_constant_identifier_names, constant_identifier_names, invalid_use_of_protected_member, unnecessary_cast, prefer_const_constructors, lines_longer_than_80_chars, require_trailing_commas, inference_failure_on_function_invocation, unnecessary_parenthesis, unnecessary_raw_strings, unnecessary_null_checks, join_return_with_assignment, prefer_final_locals, avoid_js_rounded_ints, avoid_positional_boolean_parameters, always_specify_types

extension GetTrashMetadataCollection on Isar {
  IsarCollection<TrashMetadata> get trashMetadatas => this.collection();
}

const TrashMetadataSchema = CollectionSchema(
  name: r'TrashMetadata',
  id: 3011280270379870927,
  properties: {
    r'assetId': PropertySchema(
      id: 0,
      name: r'assetId',
      type: IsarType.string,
    ),
    r'deletedAt': PropertySchema(
      id: 1,
      name: r'deletedAt',
      type: IsarType.dateTime,
    ),
    r'originalPath': PropertySchema(
      id: 2,
      name: r'originalPath',
      type: IsarType.string,
    ),
    r'trashPath': PropertySchema(
      id: 3,
      name: r'trashPath',
      type: IsarType.string,
    )
  },
  estimateSize: _trashMetadataEstimateSize,
  serialize: _trashMetadataSerialize,
  deserialize: _trashMetadataDeserialize,
  deserializeProp: _trashMetadataDeserializeProp,
  idName: r'id',
  indexes: {
    r'originalPath': IndexSchema(
      id: -6553604992742942969,
      name: r'originalPath',
      unique: true,
      replace: false,
      properties: [
        IndexPropertySchema(
          name: r'originalPath',
          type: IndexType.hash,
          caseSensitive: true,
        )
      ],
    )
  },
  links: {},
  embeddedSchemas: {},
  getId: _trashMetadataGetId,
  getLinks: _trashMetadataGetLinks,
  attach: _trashMetadataAttach,
  version: '3.1.0+1',
);

int _trashMetadataEstimateSize(
  TrashMetadata object,
  List<int> offsets,
  Map<Type, List<int>> allOffsets,
) {
  var bytesCount = offsets.last;
  bytesCount += 3 + object.assetId.length * 3;
  bytesCount += 3 + object.originalPath.length * 3;
  bytesCount += 3 + object.trashPath.length * 3;
  return bytesCount;
}

void _trashMetadataSerialize(
  TrashMetadata object,
  IsarWriter writer,
  List<int> offsets,
  Map<Type, List<int>> allOffsets,
) {
  writer.writeString(offsets[0], object.assetId);
  writer.writeDateTime(offsets[1], object.deletedAt);
  writer.writeString(offsets[2], object.originalPath);
  writer.writeString(offsets[3], object.trashPath);
}

TrashMetadata _trashMetadataDeserialize(
  Id id,
  IsarReader reader,
  List<int> offsets,
  Map<Type, List<int>> allOffsets,
) {
  final object = TrashMetadata();
  object.assetId = reader.readString(offsets[0]);
  object.deletedAt = reader.readDateTime(offsets[1]);
  object.id = id;
  object.originalPath = reader.readString(offsets[2]);
  object.trashPath = reader.readString(offsets[3]);
  return object;
}

P _trashMetadataDeserializeProp<P>(
  IsarReader reader,
  int propertyId,
  int offset,
  Map<Type, List<int>> allOffsets,
) {
  switch (propertyId) {
    case 0:
      return (reader.readString(offset)) as P;
    case 1:
      return (reader.readDateTime(offset)) as P;
    case 2:
      return (reader.readString(offset)) as P;
    case 3:
      return (reader.readString(offset)) as P;
    default:
      throw IsarError('Unknown property with id $propertyId');
  }
}

Id _trashMetadataGetId(TrashMetadata object) {
  return object.id;
}

List<IsarLinkBase<dynamic>> _trashMetadataGetLinks(TrashMetadata object) {
  return [];
}

void _trashMetadataAttach(
    IsarCollection<dynamic> col, Id id, TrashMetadata object) {
  object.id = id;
}

extension TrashMetadataByIndex on IsarCollection<TrashMetadata> {
  Future<TrashMetadata?> getByOriginalPath(String originalPath) {
    return getByIndex(r'originalPath', [originalPath]);
  }

  TrashMetadata? getByOriginalPathSync(String originalPath) {
    return getByIndexSync(r'originalPath', [originalPath]);
  }

  Future<bool> deleteByOriginalPath(String originalPath) {
    return deleteByIndex(r'originalPath', [originalPath]);
  }

  bool deleteByOriginalPathSync(String originalPath) {
    return deleteByIndexSync(r'originalPath', [originalPath]);
  }

  Future<List<TrashMetadata?>> getAllByOriginalPath(
      List<String> originalPathValues) {
    final values = originalPathValues.map((e) => [e]).toList();
    return getAllByIndex(r'originalPath', values);
  }

  List<TrashMetadata?> getAllByOriginalPathSync(
      List<String> originalPathValues) {
    final values = originalPathValues.map((e) => [e]).toList();
    return getAllByIndexSync(r'originalPath', values);
  }

  Future<int> deleteAllByOriginalPath(List<String> originalPathValues) {
    final values = originalPathValues.map((e) => [e]).toList();
    return deleteAllByIndex(r'originalPath', values);
  }

  int deleteAllByOriginalPathSync(List<String> originalPathValues) {
    final values = originalPathValues.map((e) => [e]).toList();
    return deleteAllByIndexSync(r'originalPath', values);
  }

  Future<Id> putByOriginalPath(TrashMetadata object) {
    return putByIndex(r'originalPath', object);
  }

  Id putByOriginalPathSync(TrashMetadata object, {bool saveLinks = true}) {
    return putByIndexSync(r'originalPath', object, saveLinks: saveLinks);
  }

  Future<List<Id>> putAllByOriginalPath(List<TrashMetadata> objects) {
    return putAllByIndex(r'originalPath', objects);
  }

  List<Id> putAllByOriginalPathSync(List<TrashMetadata> objects,
      {bool saveLinks = true}) {
    return putAllByIndexSync(r'originalPath', objects, saveLinks: saveLinks);
  }
}

extension TrashMetadataQueryWhereSort
    on QueryBuilder<TrashMetadata, TrashMetadata, QWhere> {
  QueryBuilder<TrashMetadata, TrashMetadata, QAfterWhere> anyId() {
    return QueryBuilder.apply(this, (query) {
      return query.addWhereClause(const IdWhereClause.any());
    });
  }
}

extension TrashMetadataQueryWhere
    on QueryBuilder<TrashMetadata, TrashMetadata, QWhereClause> {
  QueryBuilder<TrashMetadata, TrashMetadata, QAfterWhereClause> idEqualTo(
      Id id) {
    return QueryBuilder.apply(this, (query) {
      return query.addWhereClause(IdWhereClause.between(
        lower: id,
        upper: id,
      ));
    });
  }

  QueryBuilder<TrashMetadata, TrashMetadata, QAfterWhereClause> idNotEqualTo(
      Id id) {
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

  QueryBuilder<TrashMetadata, TrashMetadata, QAfterWhereClause> idGreaterThan(
      Id id,
      {bool include = false}) {
    return QueryBuilder.apply(this, (query) {
      return query.addWhereClause(
        IdWhereClause.greaterThan(lower: id, includeLower: include),
      );
    });
  }

  QueryBuilder<TrashMetadata, TrashMetadata, QAfterWhereClause> idLessThan(
      Id id,
      {bool include = false}) {
    return QueryBuilder.apply(this, (query) {
      return query.addWhereClause(
        IdWhereClause.lessThan(upper: id, includeUpper: include),
      );
    });
  }

  QueryBuilder<TrashMetadata, TrashMetadata, QAfterWhereClause> idBetween(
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

  QueryBuilder<TrashMetadata, TrashMetadata, QAfterWhereClause>
      originalPathEqualTo(String originalPath) {
    return QueryBuilder.apply(this, (query) {
      return query.addWhereClause(IndexWhereClause.equalTo(
        indexName: r'originalPath',
        value: [originalPath],
      ));
    });
  }

  QueryBuilder<TrashMetadata, TrashMetadata, QAfterWhereClause>
      originalPathNotEqualTo(String originalPath) {
    return QueryBuilder.apply(this, (query) {
      if (query.whereSort == Sort.asc) {
        return query
            .addWhereClause(IndexWhereClause.between(
              indexName: r'originalPath',
              lower: [],
              upper: [originalPath],
              includeUpper: false,
            ))
            .addWhereClause(IndexWhereClause.between(
              indexName: r'originalPath',
              lower: [originalPath],
              includeLower: false,
              upper: [],
            ));
      } else {
        return query
            .addWhereClause(IndexWhereClause.between(
              indexName: r'originalPath',
              lower: [originalPath],
              includeLower: false,
              upper: [],
            ))
            .addWhereClause(IndexWhereClause.between(
              indexName: r'originalPath',
              lower: [],
              upper: [originalPath],
              includeUpper: false,
            ));
      }
    });
  }
}

extension TrashMetadataQueryFilter
    on QueryBuilder<TrashMetadata, TrashMetadata, QFilterCondition> {
  QueryBuilder<TrashMetadata, TrashMetadata, QAfterFilterCondition>
      assetIdEqualTo(
    String value, {
    bool caseSensitive = true,
  }) {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(FilterCondition.equalTo(
        property: r'assetId',
        value: value,
        caseSensitive: caseSensitive,
      ));
    });
  }

  QueryBuilder<TrashMetadata, TrashMetadata, QAfterFilterCondition>
      assetIdGreaterThan(
    String value, {
    bool include = false,
    bool caseSensitive = true,
  }) {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(FilterCondition.greaterThan(
        include: include,
        property: r'assetId',
        value: value,
        caseSensitive: caseSensitive,
      ));
    });
  }

  QueryBuilder<TrashMetadata, TrashMetadata, QAfterFilterCondition>
      assetIdLessThan(
    String value, {
    bool include = false,
    bool caseSensitive = true,
  }) {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(FilterCondition.lessThan(
        include: include,
        property: r'assetId',
        value: value,
        caseSensitive: caseSensitive,
      ));
    });
  }

  QueryBuilder<TrashMetadata, TrashMetadata, QAfterFilterCondition>
      assetIdBetween(
    String lower,
    String upper, {
    bool includeLower = true,
    bool includeUpper = true,
    bool caseSensitive = true,
  }) {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(FilterCondition.between(
        property: r'assetId',
        lower: lower,
        includeLower: includeLower,
        upper: upper,
        includeUpper: includeUpper,
        caseSensitive: caseSensitive,
      ));
    });
  }

  QueryBuilder<TrashMetadata, TrashMetadata, QAfterFilterCondition>
      assetIdStartsWith(
    String value, {
    bool caseSensitive = true,
  }) {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(FilterCondition.startsWith(
        property: r'assetId',
        value: value,
        caseSensitive: caseSensitive,
      ));
    });
  }

  QueryBuilder<TrashMetadata, TrashMetadata, QAfterFilterCondition>
      assetIdEndsWith(
    String value, {
    bool caseSensitive = true,
  }) {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(FilterCondition.endsWith(
        property: r'assetId',
        value: value,
        caseSensitive: caseSensitive,
      ));
    });
  }

  QueryBuilder<TrashMetadata, TrashMetadata, QAfterFilterCondition>
      assetIdContains(String value, {bool caseSensitive = true}) {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(FilterCondition.contains(
        property: r'assetId',
        value: value,
        caseSensitive: caseSensitive,
      ));
    });
  }

  QueryBuilder<TrashMetadata, TrashMetadata, QAfterFilterCondition>
      assetIdMatches(String pattern, {bool caseSensitive = true}) {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(FilterCondition.matches(
        property: r'assetId',
        wildcard: pattern,
        caseSensitive: caseSensitive,
      ));
    });
  }

  QueryBuilder<TrashMetadata, TrashMetadata, QAfterFilterCondition>
      assetIdIsEmpty() {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(FilterCondition.equalTo(
        property: r'assetId',
        value: '',
      ));
    });
  }

  QueryBuilder<TrashMetadata, TrashMetadata, QAfterFilterCondition>
      assetIdIsNotEmpty() {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(FilterCondition.greaterThan(
        property: r'assetId',
        value: '',
      ));
    });
  }

  QueryBuilder<TrashMetadata, TrashMetadata, QAfterFilterCondition>
      deletedAtEqualTo(DateTime value) {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(FilterCondition.equalTo(
        property: r'deletedAt',
        value: value,
      ));
    });
  }

  QueryBuilder<TrashMetadata, TrashMetadata, QAfterFilterCondition>
      deletedAtGreaterThan(
    DateTime value, {
    bool include = false,
  }) {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(FilterCondition.greaterThan(
        include: include,
        property: r'deletedAt',
        value: value,
      ));
    });
  }

  QueryBuilder<TrashMetadata, TrashMetadata, QAfterFilterCondition>
      deletedAtLessThan(
    DateTime value, {
    bool include = false,
  }) {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(FilterCondition.lessThan(
        include: include,
        property: r'deletedAt',
        value: value,
      ));
    });
  }

  QueryBuilder<TrashMetadata, TrashMetadata, QAfterFilterCondition>
      deletedAtBetween(
    DateTime lower,
    DateTime upper, {
    bool includeLower = true,
    bool includeUpper = true,
  }) {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(FilterCondition.between(
        property: r'deletedAt',
        lower: lower,
        includeLower: includeLower,
        upper: upper,
        includeUpper: includeUpper,
      ));
    });
  }

  QueryBuilder<TrashMetadata, TrashMetadata, QAfterFilterCondition> idEqualTo(
      Id value) {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(FilterCondition.equalTo(
        property: r'id',
        value: value,
      ));
    });
  }

  QueryBuilder<TrashMetadata, TrashMetadata, QAfterFilterCondition>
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

  QueryBuilder<TrashMetadata, TrashMetadata, QAfterFilterCondition> idLessThan(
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

  QueryBuilder<TrashMetadata, TrashMetadata, QAfterFilterCondition> idBetween(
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

  QueryBuilder<TrashMetadata, TrashMetadata, QAfterFilterCondition>
      originalPathEqualTo(
    String value, {
    bool caseSensitive = true,
  }) {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(FilterCondition.equalTo(
        property: r'originalPath',
        value: value,
        caseSensitive: caseSensitive,
      ));
    });
  }

  QueryBuilder<TrashMetadata, TrashMetadata, QAfterFilterCondition>
      originalPathGreaterThan(
    String value, {
    bool include = false,
    bool caseSensitive = true,
  }) {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(FilterCondition.greaterThan(
        include: include,
        property: r'originalPath',
        value: value,
        caseSensitive: caseSensitive,
      ));
    });
  }

  QueryBuilder<TrashMetadata, TrashMetadata, QAfterFilterCondition>
      originalPathLessThan(
    String value, {
    bool include = false,
    bool caseSensitive = true,
  }) {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(FilterCondition.lessThan(
        include: include,
        property: r'originalPath',
        value: value,
        caseSensitive: caseSensitive,
      ));
    });
  }

  QueryBuilder<TrashMetadata, TrashMetadata, QAfterFilterCondition>
      originalPathBetween(
    String lower,
    String upper, {
    bool includeLower = true,
    bool includeUpper = true,
    bool caseSensitive = true,
  }) {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(FilterCondition.between(
        property: r'originalPath',
        lower: lower,
        includeLower: includeLower,
        upper: upper,
        includeUpper: includeUpper,
        caseSensitive: caseSensitive,
      ));
    });
  }

  QueryBuilder<TrashMetadata, TrashMetadata, QAfterFilterCondition>
      originalPathStartsWith(
    String value, {
    bool caseSensitive = true,
  }) {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(FilterCondition.startsWith(
        property: r'originalPath',
        value: value,
        caseSensitive: caseSensitive,
      ));
    });
  }

  QueryBuilder<TrashMetadata, TrashMetadata, QAfterFilterCondition>
      originalPathEndsWith(
    String value, {
    bool caseSensitive = true,
  }) {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(FilterCondition.endsWith(
        property: r'originalPath',
        value: value,
        caseSensitive: caseSensitive,
      ));
    });
  }

  QueryBuilder<TrashMetadata, TrashMetadata, QAfterFilterCondition>
      originalPathContains(String value, {bool caseSensitive = true}) {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(FilterCondition.contains(
        property: r'originalPath',
        value: value,
        caseSensitive: caseSensitive,
      ));
    });
  }

  QueryBuilder<TrashMetadata, TrashMetadata, QAfterFilterCondition>
      originalPathMatches(String pattern, {bool caseSensitive = true}) {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(FilterCondition.matches(
        property: r'originalPath',
        wildcard: pattern,
        caseSensitive: caseSensitive,
      ));
    });
  }

  QueryBuilder<TrashMetadata, TrashMetadata, QAfterFilterCondition>
      originalPathIsEmpty() {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(FilterCondition.equalTo(
        property: r'originalPath',
        value: '',
      ));
    });
  }

  QueryBuilder<TrashMetadata, TrashMetadata, QAfterFilterCondition>
      originalPathIsNotEmpty() {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(FilterCondition.greaterThan(
        property: r'originalPath',
        value: '',
      ));
    });
  }

  QueryBuilder<TrashMetadata, TrashMetadata, QAfterFilterCondition>
      trashPathEqualTo(
    String value, {
    bool caseSensitive = true,
  }) {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(FilterCondition.equalTo(
        property: r'trashPath',
        value: value,
        caseSensitive: caseSensitive,
      ));
    });
  }

  QueryBuilder<TrashMetadata, TrashMetadata, QAfterFilterCondition>
      trashPathGreaterThan(
    String value, {
    bool include = false,
    bool caseSensitive = true,
  }) {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(FilterCondition.greaterThan(
        include: include,
        property: r'trashPath',
        value: value,
        caseSensitive: caseSensitive,
      ));
    });
  }

  QueryBuilder<TrashMetadata, TrashMetadata, QAfterFilterCondition>
      trashPathLessThan(
    String value, {
    bool include = false,
    bool caseSensitive = true,
  }) {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(FilterCondition.lessThan(
        include: include,
        property: r'trashPath',
        value: value,
        caseSensitive: caseSensitive,
      ));
    });
  }

  QueryBuilder<TrashMetadata, TrashMetadata, QAfterFilterCondition>
      trashPathBetween(
    String lower,
    String upper, {
    bool includeLower = true,
    bool includeUpper = true,
    bool caseSensitive = true,
  }) {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(FilterCondition.between(
        property: r'trashPath',
        lower: lower,
        includeLower: includeLower,
        upper: upper,
        includeUpper: includeUpper,
        caseSensitive: caseSensitive,
      ));
    });
  }

  QueryBuilder<TrashMetadata, TrashMetadata, QAfterFilterCondition>
      trashPathStartsWith(
    String value, {
    bool caseSensitive = true,
  }) {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(FilterCondition.startsWith(
        property: r'trashPath',
        value: value,
        caseSensitive: caseSensitive,
      ));
    });
  }

  QueryBuilder<TrashMetadata, TrashMetadata, QAfterFilterCondition>
      trashPathEndsWith(
    String value, {
    bool caseSensitive = true,
  }) {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(FilterCondition.endsWith(
        property: r'trashPath',
        value: value,
        caseSensitive: caseSensitive,
      ));
    });
  }

  QueryBuilder<TrashMetadata, TrashMetadata, QAfterFilterCondition>
      trashPathContains(String value, {bool caseSensitive = true}) {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(FilterCondition.contains(
        property: r'trashPath',
        value: value,
        caseSensitive: caseSensitive,
      ));
    });
  }

  QueryBuilder<TrashMetadata, TrashMetadata, QAfterFilterCondition>
      trashPathMatches(String pattern, {bool caseSensitive = true}) {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(FilterCondition.matches(
        property: r'trashPath',
        wildcard: pattern,
        caseSensitive: caseSensitive,
      ));
    });
  }

  QueryBuilder<TrashMetadata, TrashMetadata, QAfterFilterCondition>
      trashPathIsEmpty() {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(FilterCondition.equalTo(
        property: r'trashPath',
        value: '',
      ));
    });
  }

  QueryBuilder<TrashMetadata, TrashMetadata, QAfterFilterCondition>
      trashPathIsNotEmpty() {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(FilterCondition.greaterThan(
        property: r'trashPath',
        value: '',
      ));
    });
  }
}

extension TrashMetadataQueryObject
    on QueryBuilder<TrashMetadata, TrashMetadata, QFilterCondition> {}

extension TrashMetadataQueryLinks
    on QueryBuilder<TrashMetadata, TrashMetadata, QFilterCondition> {}

extension TrashMetadataQuerySortBy
    on QueryBuilder<TrashMetadata, TrashMetadata, QSortBy> {
  QueryBuilder<TrashMetadata, TrashMetadata, QAfterSortBy> sortByAssetId() {
    return QueryBuilder.apply(this, (query) {
      return query.addSortBy(r'assetId', Sort.asc);
    });
  }

  QueryBuilder<TrashMetadata, TrashMetadata, QAfterSortBy> sortByAssetIdDesc() {
    return QueryBuilder.apply(this, (query) {
      return query.addSortBy(r'assetId', Sort.desc);
    });
  }

  QueryBuilder<TrashMetadata, TrashMetadata, QAfterSortBy> sortByDeletedAt() {
    return QueryBuilder.apply(this, (query) {
      return query.addSortBy(r'deletedAt', Sort.asc);
    });
  }

  QueryBuilder<TrashMetadata, TrashMetadata, QAfterSortBy>
      sortByDeletedAtDesc() {
    return QueryBuilder.apply(this, (query) {
      return query.addSortBy(r'deletedAt', Sort.desc);
    });
  }

  QueryBuilder<TrashMetadata, TrashMetadata, QAfterSortBy>
      sortByOriginalPath() {
    return QueryBuilder.apply(this, (query) {
      return query.addSortBy(r'originalPath', Sort.asc);
    });
  }

  QueryBuilder<TrashMetadata, TrashMetadata, QAfterSortBy>
      sortByOriginalPathDesc() {
    return QueryBuilder.apply(this, (query) {
      return query.addSortBy(r'originalPath', Sort.desc);
    });
  }

  QueryBuilder<TrashMetadata, TrashMetadata, QAfterSortBy> sortByTrashPath() {
    return QueryBuilder.apply(this, (query) {
      return query.addSortBy(r'trashPath', Sort.asc);
    });
  }

  QueryBuilder<TrashMetadata, TrashMetadata, QAfterSortBy>
      sortByTrashPathDesc() {
    return QueryBuilder.apply(this, (query) {
      return query.addSortBy(r'trashPath', Sort.desc);
    });
  }
}

extension TrashMetadataQuerySortThenBy
    on QueryBuilder<TrashMetadata, TrashMetadata, QSortThenBy> {
  QueryBuilder<TrashMetadata, TrashMetadata, QAfterSortBy> thenByAssetId() {
    return QueryBuilder.apply(this, (query) {
      return query.addSortBy(r'assetId', Sort.asc);
    });
  }

  QueryBuilder<TrashMetadata, TrashMetadata, QAfterSortBy> thenByAssetIdDesc() {
    return QueryBuilder.apply(this, (query) {
      return query.addSortBy(r'assetId', Sort.desc);
    });
  }

  QueryBuilder<TrashMetadata, TrashMetadata, QAfterSortBy> thenByDeletedAt() {
    return QueryBuilder.apply(this, (query) {
      return query.addSortBy(r'deletedAt', Sort.asc);
    });
  }

  QueryBuilder<TrashMetadata, TrashMetadata, QAfterSortBy>
      thenByDeletedAtDesc() {
    return QueryBuilder.apply(this, (query) {
      return query.addSortBy(r'deletedAt', Sort.desc);
    });
  }

  QueryBuilder<TrashMetadata, TrashMetadata, QAfterSortBy> thenById() {
    return QueryBuilder.apply(this, (query) {
      return query.addSortBy(r'id', Sort.asc);
    });
  }

  QueryBuilder<TrashMetadata, TrashMetadata, QAfterSortBy> thenByIdDesc() {
    return QueryBuilder.apply(this, (query) {
      return query.addSortBy(r'id', Sort.desc);
    });
  }

  QueryBuilder<TrashMetadata, TrashMetadata, QAfterSortBy>
      thenByOriginalPath() {
    return QueryBuilder.apply(this, (query) {
      return query.addSortBy(r'originalPath', Sort.asc);
    });
  }

  QueryBuilder<TrashMetadata, TrashMetadata, QAfterSortBy>
      thenByOriginalPathDesc() {
    return QueryBuilder.apply(this, (query) {
      return query.addSortBy(r'originalPath', Sort.desc);
    });
  }

  QueryBuilder<TrashMetadata, TrashMetadata, QAfterSortBy> thenByTrashPath() {
    return QueryBuilder.apply(this, (query) {
      return query.addSortBy(r'trashPath', Sort.asc);
    });
  }

  QueryBuilder<TrashMetadata, TrashMetadata, QAfterSortBy>
      thenByTrashPathDesc() {
    return QueryBuilder.apply(this, (query) {
      return query.addSortBy(r'trashPath', Sort.desc);
    });
  }
}

extension TrashMetadataQueryWhereDistinct
    on QueryBuilder<TrashMetadata, TrashMetadata, QDistinct> {
  QueryBuilder<TrashMetadata, TrashMetadata, QDistinct> distinctByAssetId(
      {bool caseSensitive = true}) {
    return QueryBuilder.apply(this, (query) {
      return query.addDistinctBy(r'assetId', caseSensitive: caseSensitive);
    });
  }

  QueryBuilder<TrashMetadata, TrashMetadata, QDistinct> distinctByDeletedAt() {
    return QueryBuilder.apply(this, (query) {
      return query.addDistinctBy(r'deletedAt');
    });
  }

  QueryBuilder<TrashMetadata, TrashMetadata, QDistinct> distinctByOriginalPath(
      {bool caseSensitive = true}) {
    return QueryBuilder.apply(this, (query) {
      return query.addDistinctBy(r'originalPath', caseSensitive: caseSensitive);
    });
  }

  QueryBuilder<TrashMetadata, TrashMetadata, QDistinct> distinctByTrashPath(
      {bool caseSensitive = true}) {
    return QueryBuilder.apply(this, (query) {
      return query.addDistinctBy(r'trashPath', caseSensitive: caseSensitive);
    });
  }
}

extension TrashMetadataQueryProperty
    on QueryBuilder<TrashMetadata, TrashMetadata, QQueryProperty> {
  QueryBuilder<TrashMetadata, int, QQueryOperations> idProperty() {
    return QueryBuilder.apply(this, (query) {
      return query.addPropertyName(r'id');
    });
  }

  QueryBuilder<TrashMetadata, String, QQueryOperations> assetIdProperty() {
    return QueryBuilder.apply(this, (query) {
      return query.addPropertyName(r'assetId');
    });
  }

  QueryBuilder<TrashMetadata, DateTime, QQueryOperations> deletedAtProperty() {
    return QueryBuilder.apply(this, (query) {
      return query.addPropertyName(r'deletedAt');
    });
  }

  QueryBuilder<TrashMetadata, String, QQueryOperations> originalPathProperty() {
    return QueryBuilder.apply(this, (query) {
      return query.addPropertyName(r'originalPath');
    });
  }

  QueryBuilder<TrashMetadata, String, QQueryOperations> trashPathProperty() {
    return QueryBuilder.apply(this, (query) {
      return query.addPropertyName(r'trashPath');
    });
  }
}
