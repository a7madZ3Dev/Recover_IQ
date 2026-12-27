// coverage:ignore-file
// GENERATED CODE - DO NOT MODIFY BY HAND
// ignore_for_file: type=lint
// ignore_for_file: unused_element, deprecated_member_use, deprecated_member_use_from_same_package, use_function_type_syntax_for_parameters, unnecessary_const, avoid_init_to_null, invalid_override_different_default_values_named, prefer_expression_function_bodies, annotate_overrides, invalid_annotation_target, unnecessary_question_mark

part of 'muscle_state.dart';

// **************************************************************************
// FreezedGenerator
// **************************************************************************

T _$identity<T>(T value) => value;

final _privateConstructorUsedError = UnsupportedError(
    'It seems like you constructed your class using `MyClass._()`. This constructor is only meant to be used by freezed and you are not supposed to need it nor use it.\nPlease check the documentation here for more information: https://github.com/rrousselGit/freezed#adding-getters-and-methods-to-our-models');

/// @nodoc
mixin _$MuscleState {
  String get muscleGroupId => throw _privateConstructorUsedError;
  double get fatigueScore => throw _privateConstructorUsedError;
  DateTime get lastUpdated => throw _privateConstructorUsedError;
  RecoveryStatus get status => throw _privateConstructorUsedError;

  @JsonKey(ignore: true)
  $MuscleStateCopyWith<MuscleState> get copyWith =>
      throw _privateConstructorUsedError;
}

/// @nodoc
abstract class $MuscleStateCopyWith<$Res> {
  factory $MuscleStateCopyWith(
          MuscleState value, $Res Function(MuscleState) then) =
      _$MuscleStateCopyWithImpl<$Res, MuscleState>;
  @useResult
  $Res call(
      {String muscleGroupId,
      double fatigueScore,
      DateTime lastUpdated,
      RecoveryStatus status});
}

/// @nodoc
class _$MuscleStateCopyWithImpl<$Res, $Val extends MuscleState>
    implements $MuscleStateCopyWith<$Res> {
  _$MuscleStateCopyWithImpl(this._value, this._then);

  // ignore: unused_field
  final $Val _value;
  // ignore: unused_field
  final $Res Function($Val) _then;

  @pragma('vm:prefer-inline')
  @override
  $Res call({
    Object? muscleGroupId = null,
    Object? fatigueScore = null,
    Object? lastUpdated = null,
    Object? status = null,
  }) {
    return _then(_value.copyWith(
      muscleGroupId: null == muscleGroupId
          ? _value.muscleGroupId
          : muscleGroupId // ignore: cast_nullable_to_non_nullable
              as String,
      fatigueScore: null == fatigueScore
          ? _value.fatigueScore
          : fatigueScore // ignore: cast_nullable_to_non_nullable
              as double,
      lastUpdated: null == lastUpdated
          ? _value.lastUpdated
          : lastUpdated // ignore: cast_nullable_to_non_nullable
              as DateTime,
      status: null == status
          ? _value.status
          : status // ignore: cast_nullable_to_non_nullable
              as RecoveryStatus,
    ) as $Val);
  }
}

/// @nodoc
abstract class _$$MuscleStateImplCopyWith<$Res>
    implements $MuscleStateCopyWith<$Res> {
  factory _$$MuscleStateImplCopyWith(
          _$MuscleStateImpl value, $Res Function(_$MuscleStateImpl) then) =
      __$$MuscleStateImplCopyWithImpl<$Res>;
  @override
  @useResult
  $Res call(
      {String muscleGroupId,
      double fatigueScore,
      DateTime lastUpdated,
      RecoveryStatus status});
}

/// @nodoc
class __$$MuscleStateImplCopyWithImpl<$Res>
    extends _$MuscleStateCopyWithImpl<$Res, _$MuscleStateImpl>
    implements _$$MuscleStateImplCopyWith<$Res> {
  __$$MuscleStateImplCopyWithImpl(
      _$MuscleStateImpl _value, $Res Function(_$MuscleStateImpl) _then)
      : super(_value, _then);

  @pragma('vm:prefer-inline')
  @override
  $Res call({
    Object? muscleGroupId = null,
    Object? fatigueScore = null,
    Object? lastUpdated = null,
    Object? status = null,
  }) {
    return _then(_$MuscleStateImpl(
      muscleGroupId: null == muscleGroupId
          ? _value.muscleGroupId
          : muscleGroupId // ignore: cast_nullable_to_non_nullable
              as String,
      fatigueScore: null == fatigueScore
          ? _value.fatigueScore
          : fatigueScore // ignore: cast_nullable_to_non_nullable
              as double,
      lastUpdated: null == lastUpdated
          ? _value.lastUpdated
          : lastUpdated // ignore: cast_nullable_to_non_nullable
              as DateTime,
      status: null == status
          ? _value.status
          : status // ignore: cast_nullable_to_non_nullable
              as RecoveryStatus,
    ));
  }
}

/// @nodoc

class _$MuscleStateImpl implements _MuscleState {
  const _$MuscleStateImpl(
      {required this.muscleGroupId,
      required this.fatigueScore,
      required this.lastUpdated,
      required this.status});

  @override
  final String muscleGroupId;
  @override
  final double fatigueScore;
  @override
  final DateTime lastUpdated;
  @override
  final RecoveryStatus status;

  @override
  String toString() {
    return 'MuscleState(muscleGroupId: $muscleGroupId, fatigueScore: $fatigueScore, lastUpdated: $lastUpdated, status: $status)';
  }

  @override
  bool operator ==(Object other) {
    return identical(this, other) ||
        (other.runtimeType == runtimeType &&
            other is _$MuscleStateImpl &&
            (identical(other.muscleGroupId, muscleGroupId) ||
                other.muscleGroupId == muscleGroupId) &&
            (identical(other.fatigueScore, fatigueScore) ||
                other.fatigueScore == fatigueScore) &&
            (identical(other.lastUpdated, lastUpdated) ||
                other.lastUpdated == lastUpdated) &&
            (identical(other.status, status) || other.status == status));
  }

  @override
  int get hashCode => Object.hash(
      runtimeType, muscleGroupId, fatigueScore, lastUpdated, status);

  @JsonKey(ignore: true)
  @override
  @pragma('vm:prefer-inline')
  _$$MuscleStateImplCopyWith<_$MuscleStateImpl> get copyWith =>
      __$$MuscleStateImplCopyWithImpl<_$MuscleStateImpl>(this, _$identity);
}

abstract class _MuscleState implements MuscleState {
  const factory _MuscleState(
      {required final String muscleGroupId,
      required final double fatigueScore,
      required final DateTime lastUpdated,
      required final RecoveryStatus status}) = _$MuscleStateImpl;

  @override
  String get muscleGroupId;
  @override
  double get fatigueScore;
  @override
  DateTime get lastUpdated;
  @override
  RecoveryStatus get status;
  @override
  @JsonKey(ignore: true)
  _$$MuscleStateImplCopyWith<_$MuscleStateImpl> get copyWith =>
      throw _privateConstructorUsedError;
}
