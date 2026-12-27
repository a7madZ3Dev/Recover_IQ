// coverage:ignore-file
// GENERATED CODE - DO NOT MODIFY BY HAND
// ignore_for_file: type=lint
// ignore_for_file: unused_element, deprecated_member_use, deprecated_member_use_from_same_package, use_function_type_syntax_for_parameters, unnecessary_const, avoid_init_to_null, invalid_override_different_default_values_named, prefer_expression_function_bodies, annotate_overrides, invalid_annotation_target, unnecessary_question_mark

part of 'recovery_summary.dart';

// **************************************************************************
// FreezedGenerator
// **************************************************************************

T _$identity<T>(T value) => value;

final _privateConstructorUsedError = UnsupportedError(
    'It seems like you constructed your class using `MyClass._()`. This constructor is only meant to be used by freezed and you are not supposed to need it nor use it.\nPlease check the documentation here for more information: https://github.com/rrousselGit/freezed#adding-getters-and-methods-to-our-models');

/// @nodoc
mixin _$RecoverySummary {
  /// Average recovery across every muscle group, 0–100.
  int get overallPercent => throw _privateConstructorUsedError;

  /// Muscles that can be trained now, in canonical muscle-group order.
  List<MuscleReadiness> get ready => throw _privateConstructorUsedError;

  /// Muscles still recovering, soonest-ready first.
  List<MuscleReadiness> get recovering => throw _privateConstructorUsedError;

  /// False until a workout has produced fatigue for at least one muscle.
  bool get hasTrackedMuscles => throw _privateConstructorUsedError;

  @JsonKey(ignore: true)
  $RecoverySummaryCopyWith<RecoverySummary> get copyWith =>
      throw _privateConstructorUsedError;
}

/// @nodoc
abstract class $RecoverySummaryCopyWith<$Res> {
  factory $RecoverySummaryCopyWith(
          RecoverySummary value, $Res Function(RecoverySummary) then) =
      _$RecoverySummaryCopyWithImpl<$Res, RecoverySummary>;
  @useResult
  $Res call(
      {int overallPercent,
      List<MuscleReadiness> ready,
      List<MuscleReadiness> recovering,
      bool hasTrackedMuscles});
}

/// @nodoc
class _$RecoverySummaryCopyWithImpl<$Res, $Val extends RecoverySummary>
    implements $RecoverySummaryCopyWith<$Res> {
  _$RecoverySummaryCopyWithImpl(this._value, this._then);

  // ignore: unused_field
  final $Val _value;
  // ignore: unused_field
  final $Res Function($Val) _then;

  @pragma('vm:prefer-inline')
  @override
  $Res call({
    Object? overallPercent = null,
    Object? ready = null,
    Object? recovering = null,
    Object? hasTrackedMuscles = null,
  }) {
    return _then(_value.copyWith(
      overallPercent: null == overallPercent
          ? _value.overallPercent
          : overallPercent // ignore: cast_nullable_to_non_nullable
              as int,
      ready: null == ready
          ? _value.ready
          : ready // ignore: cast_nullable_to_non_nullable
              as List<MuscleReadiness>,
      recovering: null == recovering
          ? _value.recovering
          : recovering // ignore: cast_nullable_to_non_nullable
              as List<MuscleReadiness>,
      hasTrackedMuscles: null == hasTrackedMuscles
          ? _value.hasTrackedMuscles
          : hasTrackedMuscles // ignore: cast_nullable_to_non_nullable
              as bool,
    ) as $Val);
  }
}

/// @nodoc
abstract class _$$RecoverySummaryImplCopyWith<$Res>
    implements $RecoverySummaryCopyWith<$Res> {
  factory _$$RecoverySummaryImplCopyWith(_$RecoverySummaryImpl value,
          $Res Function(_$RecoverySummaryImpl) then) =
      __$$RecoverySummaryImplCopyWithImpl<$Res>;
  @override
  @useResult
  $Res call(
      {int overallPercent,
      List<MuscleReadiness> ready,
      List<MuscleReadiness> recovering,
      bool hasTrackedMuscles});
}

/// @nodoc
class __$$RecoverySummaryImplCopyWithImpl<$Res>
    extends _$RecoverySummaryCopyWithImpl<$Res, _$RecoverySummaryImpl>
    implements _$$RecoverySummaryImplCopyWith<$Res> {
  __$$RecoverySummaryImplCopyWithImpl(
      _$RecoverySummaryImpl _value, $Res Function(_$RecoverySummaryImpl) _then)
      : super(_value, _then);

  @pragma('vm:prefer-inline')
  @override
  $Res call({
    Object? overallPercent = null,
    Object? ready = null,
    Object? recovering = null,
    Object? hasTrackedMuscles = null,
  }) {
    return _then(_$RecoverySummaryImpl(
      overallPercent: null == overallPercent
          ? _value.overallPercent
          : overallPercent // ignore: cast_nullable_to_non_nullable
              as int,
      ready: null == ready
          ? _value._ready
          : ready // ignore: cast_nullable_to_non_nullable
              as List<MuscleReadiness>,
      recovering: null == recovering
          ? _value._recovering
          : recovering // ignore: cast_nullable_to_non_nullable
              as List<MuscleReadiness>,
      hasTrackedMuscles: null == hasTrackedMuscles
          ? _value.hasTrackedMuscles
          : hasTrackedMuscles // ignore: cast_nullable_to_non_nullable
              as bool,
    ));
  }
}

/// @nodoc

class _$RecoverySummaryImpl extends _RecoverySummary {
  const _$RecoverySummaryImpl(
      {required this.overallPercent,
      required final List<MuscleReadiness> ready,
      required final List<MuscleReadiness> recovering,
      required this.hasTrackedMuscles})
      : _ready = ready,
        _recovering = recovering,
        super._();

  /// Average recovery across every muscle group, 0–100.
  @override
  final int overallPercent;

  /// Muscles that can be trained now, in canonical muscle-group order.
  final List<MuscleReadiness> _ready;

  /// Muscles that can be trained now, in canonical muscle-group order.
  @override
  List<MuscleReadiness> get ready {
    if (_ready is EqualUnmodifiableListView) return _ready;
    // ignore: implicit_dynamic_type
    return EqualUnmodifiableListView(_ready);
  }

  /// Muscles still recovering, soonest-ready first.
  final List<MuscleReadiness> _recovering;

  /// Muscles still recovering, soonest-ready first.
  @override
  List<MuscleReadiness> get recovering {
    if (_recovering is EqualUnmodifiableListView) return _recovering;
    // ignore: implicit_dynamic_type
    return EqualUnmodifiableListView(_recovering);
  }

  /// False until a workout has produced fatigue for at least one muscle.
  @override
  final bool hasTrackedMuscles;

  @override
  String toString() {
    return 'RecoverySummary(overallPercent: $overallPercent, ready: $ready, recovering: $recovering, hasTrackedMuscles: $hasTrackedMuscles)';
  }

  @override
  bool operator ==(Object other) {
    return identical(this, other) ||
        (other.runtimeType == runtimeType &&
            other is _$RecoverySummaryImpl &&
            (identical(other.overallPercent, overallPercent) ||
                other.overallPercent == overallPercent) &&
            const DeepCollectionEquality().equals(other._ready, _ready) &&
            const DeepCollectionEquality()
                .equals(other._recovering, _recovering) &&
            (identical(other.hasTrackedMuscles, hasTrackedMuscles) ||
                other.hasTrackedMuscles == hasTrackedMuscles));
  }

  @override
  int get hashCode => Object.hash(
      runtimeType,
      overallPercent,
      const DeepCollectionEquality().hash(_ready),
      const DeepCollectionEquality().hash(_recovering),
      hasTrackedMuscles);

  @JsonKey(ignore: true)
  @override
  @pragma('vm:prefer-inline')
  _$$RecoverySummaryImplCopyWith<_$RecoverySummaryImpl> get copyWith =>
      __$$RecoverySummaryImplCopyWithImpl<_$RecoverySummaryImpl>(
          this, _$identity);
}

abstract class _RecoverySummary extends RecoverySummary {
  const factory _RecoverySummary(
      {required final int overallPercent,
      required final List<MuscleReadiness> ready,
      required final List<MuscleReadiness> recovering,
      required final bool hasTrackedMuscles}) = _$RecoverySummaryImpl;
  const _RecoverySummary._() : super._();

  @override

  /// Average recovery across every muscle group, 0–100.
  int get overallPercent;
  @override

  /// Muscles that can be trained now, in canonical muscle-group order.
  List<MuscleReadiness> get ready;
  @override

  /// Muscles still recovering, soonest-ready first.
  List<MuscleReadiness> get recovering;
  @override

  /// False until a workout has produced fatigue for at least one muscle.
  bool get hasTrackedMuscles;
  @override
  @JsonKey(ignore: true)
  _$$RecoverySummaryImplCopyWith<_$RecoverySummaryImpl> get copyWith =>
      throw _privateConstructorUsedError;
}
