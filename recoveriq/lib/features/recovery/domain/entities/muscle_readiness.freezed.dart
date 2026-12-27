// coverage:ignore-file
// GENERATED CODE - DO NOT MODIFY BY HAND
// ignore_for_file: type=lint
// ignore_for_file: unused_element, deprecated_member_use, deprecated_member_use_from_same_package, use_function_type_syntax_for_parameters, unnecessary_const, avoid_init_to_null, invalid_override_different_default_values_named, prefer_expression_function_bodies, annotate_overrides, invalid_annotation_target, unnecessary_question_mark

part of 'muscle_readiness.dart';

// **************************************************************************
// FreezedGenerator
// **************************************************************************

T _$identity<T>(T value) => value;

final _privateConstructorUsedError = UnsupportedError(
    'It seems like you constructed your class using `MyClass._()`. This constructor is only meant to be used by freezed and you are not supposed to need it nor use it.\nPlease check the documentation here for more information: https://github.com/rrousselGit/freezed#adding-getters-and-methods-to-our-models');

/// @nodoc
mixin _$MuscleReadiness {
  String get muscleGroupId => throw _privateConstructorUsedError;

  /// 0 (exhausted) to 100 (fully recovered).
  int get recoveryPercent => throw _privateConstructorUsedError;
  RecoveryStatus get status => throw _privateConstructorUsedError;

  /// Estimated time until the muscle is ready; zero when it already is.
  Duration get timeUntilReady => throw _privateConstructorUsedError;

  @JsonKey(ignore: true)
  $MuscleReadinessCopyWith<MuscleReadiness> get copyWith =>
      throw _privateConstructorUsedError;
}

/// @nodoc
abstract class $MuscleReadinessCopyWith<$Res> {
  factory $MuscleReadinessCopyWith(
          MuscleReadiness value, $Res Function(MuscleReadiness) then) =
      _$MuscleReadinessCopyWithImpl<$Res, MuscleReadiness>;
  @useResult
  $Res call(
      {String muscleGroupId,
      int recoveryPercent,
      RecoveryStatus status,
      Duration timeUntilReady});
}

/// @nodoc
class _$MuscleReadinessCopyWithImpl<$Res, $Val extends MuscleReadiness>
    implements $MuscleReadinessCopyWith<$Res> {
  _$MuscleReadinessCopyWithImpl(this._value, this._then);

  // ignore: unused_field
  final $Val _value;
  // ignore: unused_field
  final $Res Function($Val) _then;

  @pragma('vm:prefer-inline')
  @override
  $Res call({
    Object? muscleGroupId = null,
    Object? recoveryPercent = null,
    Object? status = null,
    Object? timeUntilReady = null,
  }) {
    return _then(_value.copyWith(
      muscleGroupId: null == muscleGroupId
          ? _value.muscleGroupId
          : muscleGroupId // ignore: cast_nullable_to_non_nullable
              as String,
      recoveryPercent: null == recoveryPercent
          ? _value.recoveryPercent
          : recoveryPercent // ignore: cast_nullable_to_non_nullable
              as int,
      status: null == status
          ? _value.status
          : status // ignore: cast_nullable_to_non_nullable
              as RecoveryStatus,
      timeUntilReady: null == timeUntilReady
          ? _value.timeUntilReady
          : timeUntilReady // ignore: cast_nullable_to_non_nullable
              as Duration,
    ) as $Val);
  }
}

/// @nodoc
abstract class _$$MuscleReadinessImplCopyWith<$Res>
    implements $MuscleReadinessCopyWith<$Res> {
  factory _$$MuscleReadinessImplCopyWith(_$MuscleReadinessImpl value,
          $Res Function(_$MuscleReadinessImpl) then) =
      __$$MuscleReadinessImplCopyWithImpl<$Res>;
  @override
  @useResult
  $Res call(
      {String muscleGroupId,
      int recoveryPercent,
      RecoveryStatus status,
      Duration timeUntilReady});
}

/// @nodoc
class __$$MuscleReadinessImplCopyWithImpl<$Res>
    extends _$MuscleReadinessCopyWithImpl<$Res, _$MuscleReadinessImpl>
    implements _$$MuscleReadinessImplCopyWith<$Res> {
  __$$MuscleReadinessImplCopyWithImpl(
      _$MuscleReadinessImpl _value, $Res Function(_$MuscleReadinessImpl) _then)
      : super(_value, _then);

  @pragma('vm:prefer-inline')
  @override
  $Res call({
    Object? muscleGroupId = null,
    Object? recoveryPercent = null,
    Object? status = null,
    Object? timeUntilReady = null,
  }) {
    return _then(_$MuscleReadinessImpl(
      muscleGroupId: null == muscleGroupId
          ? _value.muscleGroupId
          : muscleGroupId // ignore: cast_nullable_to_non_nullable
              as String,
      recoveryPercent: null == recoveryPercent
          ? _value.recoveryPercent
          : recoveryPercent // ignore: cast_nullable_to_non_nullable
              as int,
      status: null == status
          ? _value.status
          : status // ignore: cast_nullable_to_non_nullable
              as RecoveryStatus,
      timeUntilReady: null == timeUntilReady
          ? _value.timeUntilReady
          : timeUntilReady // ignore: cast_nullable_to_non_nullable
              as Duration,
    ));
  }
}

/// @nodoc

class _$MuscleReadinessImpl implements _MuscleReadiness {
  const _$MuscleReadinessImpl(
      {required this.muscleGroupId,
      required this.recoveryPercent,
      required this.status,
      required this.timeUntilReady});

  @override
  final String muscleGroupId;

  /// 0 (exhausted) to 100 (fully recovered).
  @override
  final int recoveryPercent;
  @override
  final RecoveryStatus status;

  /// Estimated time until the muscle is ready; zero when it already is.
  @override
  final Duration timeUntilReady;

  @override
  String toString() {
    return 'MuscleReadiness(muscleGroupId: $muscleGroupId, recoveryPercent: $recoveryPercent, status: $status, timeUntilReady: $timeUntilReady)';
  }

  @override
  bool operator ==(Object other) {
    return identical(this, other) ||
        (other.runtimeType == runtimeType &&
            other is _$MuscleReadinessImpl &&
            (identical(other.muscleGroupId, muscleGroupId) ||
                other.muscleGroupId == muscleGroupId) &&
            (identical(other.recoveryPercent, recoveryPercent) ||
                other.recoveryPercent == recoveryPercent) &&
            (identical(other.status, status) || other.status == status) &&
            (identical(other.timeUntilReady, timeUntilReady) ||
                other.timeUntilReady == timeUntilReady));
  }

  @override
  int get hashCode => Object.hash(
      runtimeType, muscleGroupId, recoveryPercent, status, timeUntilReady);

  @JsonKey(ignore: true)
  @override
  @pragma('vm:prefer-inline')
  _$$MuscleReadinessImplCopyWith<_$MuscleReadinessImpl> get copyWith =>
      __$$MuscleReadinessImplCopyWithImpl<_$MuscleReadinessImpl>(
          this, _$identity);
}

abstract class _MuscleReadiness implements MuscleReadiness {
  const factory _MuscleReadiness(
      {required final String muscleGroupId,
      required final int recoveryPercent,
      required final RecoveryStatus status,
      required final Duration timeUntilReady}) = _$MuscleReadinessImpl;

  @override
  String get muscleGroupId;
  @override

  /// 0 (exhausted) to 100 (fully recovered).
  int get recoveryPercent;
  @override
  RecoveryStatus get status;
  @override

  /// Estimated time until the muscle is ready; zero when it already is.
  Duration get timeUntilReady;
  @override
  @JsonKey(ignore: true)
  _$$MuscleReadinessImplCopyWith<_$MuscleReadinessImpl> get copyWith =>
      throw _privateConstructorUsedError;
}
