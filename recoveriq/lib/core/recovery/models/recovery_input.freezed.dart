// coverage:ignore-file
// GENERATED CODE - DO NOT MODIFY BY HAND
// ignore_for_file: type=lint
// ignore_for_file: unused_element, deprecated_member_use, deprecated_member_use_from_same_package, use_function_type_syntax_for_parameters, unnecessary_const, avoid_init_to_null, invalid_override_different_default_values_named, prefer_expression_function_bodies, annotate_overrides, invalid_annotation_target, unnecessary_question_mark

part of 'recovery_input.dart';

// **************************************************************************
// FreezedGenerator
// **************************************************************************

T _$identity<T>(T value) => value;

final _privateConstructorUsedError = UnsupportedError(
    'It seems like you constructed your class using `MyClass._()`. This constructor is only meant to be used by freezed and you are not supposed to need it nor use it.\nPlease check the documentation here for more information: https://github.com/rrousselGit/freezed#adding-getters-and-methods-to-our-models');

/// @nodoc
mixin _$RecoveryInput {
  double get currentFatigue => throw _privateConstructorUsedError;
  DateTime get lastUpdated => throw _privateConstructorUsedError;
  DateTime get now => throw _privateConstructorUsedError;
  int get sleepQuality => throw _privateConstructorUsedError;
  int get sorenessOverride => throw _privateConstructorUsedError;

  @JsonKey(ignore: true)
  $RecoveryInputCopyWith<RecoveryInput> get copyWith =>
      throw _privateConstructorUsedError;
}

/// @nodoc
abstract class $RecoveryInputCopyWith<$Res> {
  factory $RecoveryInputCopyWith(
          RecoveryInput value, $Res Function(RecoveryInput) then) =
      _$RecoveryInputCopyWithImpl<$Res, RecoveryInput>;
  @useResult
  $Res call(
      {double currentFatigue,
      DateTime lastUpdated,
      DateTime now,
      int sleepQuality,
      int sorenessOverride});
}

/// @nodoc
class _$RecoveryInputCopyWithImpl<$Res, $Val extends RecoveryInput>
    implements $RecoveryInputCopyWith<$Res> {
  _$RecoveryInputCopyWithImpl(this._value, this._then);

  // ignore: unused_field
  final $Val _value;
  // ignore: unused_field
  final $Res Function($Val) _then;

  @pragma('vm:prefer-inline')
  @override
  $Res call({
    Object? currentFatigue = null,
    Object? lastUpdated = null,
    Object? now = null,
    Object? sleepQuality = null,
    Object? sorenessOverride = null,
  }) {
    return _then(_value.copyWith(
      currentFatigue: null == currentFatigue
          ? _value.currentFatigue
          : currentFatigue // ignore: cast_nullable_to_non_nullable
              as double,
      lastUpdated: null == lastUpdated
          ? _value.lastUpdated
          : lastUpdated // ignore: cast_nullable_to_non_nullable
              as DateTime,
      now: null == now
          ? _value.now
          : now // ignore: cast_nullable_to_non_nullable
              as DateTime,
      sleepQuality: null == sleepQuality
          ? _value.sleepQuality
          : sleepQuality // ignore: cast_nullable_to_non_nullable
              as int,
      sorenessOverride: null == sorenessOverride
          ? _value.sorenessOverride
          : sorenessOverride // ignore: cast_nullable_to_non_nullable
              as int,
    ) as $Val);
  }
}

/// @nodoc
abstract class _$$RecoveryInputImplCopyWith<$Res>
    implements $RecoveryInputCopyWith<$Res> {
  factory _$$RecoveryInputImplCopyWith(
          _$RecoveryInputImpl value, $Res Function(_$RecoveryInputImpl) then) =
      __$$RecoveryInputImplCopyWithImpl<$Res>;
  @override
  @useResult
  $Res call(
      {double currentFatigue,
      DateTime lastUpdated,
      DateTime now,
      int sleepQuality,
      int sorenessOverride});
}

/// @nodoc
class __$$RecoveryInputImplCopyWithImpl<$Res>
    extends _$RecoveryInputCopyWithImpl<$Res, _$RecoveryInputImpl>
    implements _$$RecoveryInputImplCopyWith<$Res> {
  __$$RecoveryInputImplCopyWithImpl(
      _$RecoveryInputImpl _value, $Res Function(_$RecoveryInputImpl) _then)
      : super(_value, _then);

  @pragma('vm:prefer-inline')
  @override
  $Res call({
    Object? currentFatigue = null,
    Object? lastUpdated = null,
    Object? now = null,
    Object? sleepQuality = null,
    Object? sorenessOverride = null,
  }) {
    return _then(_$RecoveryInputImpl(
      currentFatigue: null == currentFatigue
          ? _value.currentFatigue
          : currentFatigue // ignore: cast_nullable_to_non_nullable
              as double,
      lastUpdated: null == lastUpdated
          ? _value.lastUpdated
          : lastUpdated // ignore: cast_nullable_to_non_nullable
              as DateTime,
      now: null == now
          ? _value.now
          : now // ignore: cast_nullable_to_non_nullable
              as DateTime,
      sleepQuality: null == sleepQuality
          ? _value.sleepQuality
          : sleepQuality // ignore: cast_nullable_to_non_nullable
              as int,
      sorenessOverride: null == sorenessOverride
          ? _value.sorenessOverride
          : sorenessOverride // ignore: cast_nullable_to_non_nullable
              as int,
    ));
  }
}

/// @nodoc

class _$RecoveryInputImpl implements _RecoveryInput {
  const _$RecoveryInputImpl(
      {required this.currentFatigue,
      required this.lastUpdated,
      required this.now,
      this.sleepQuality = 7,
      this.sorenessOverride = 0});

  @override
  final double currentFatigue;
  @override
  final DateTime lastUpdated;
  @override
  final DateTime now;
  @override
  @JsonKey()
  final int sleepQuality;
  @override
  @JsonKey()
  final int sorenessOverride;

  @override
  String toString() {
    return 'RecoveryInput(currentFatigue: $currentFatigue, lastUpdated: $lastUpdated, now: $now, sleepQuality: $sleepQuality, sorenessOverride: $sorenessOverride)';
  }

  @override
  bool operator ==(Object other) {
    return identical(this, other) ||
        (other.runtimeType == runtimeType &&
            other is _$RecoveryInputImpl &&
            (identical(other.currentFatigue, currentFatigue) ||
                other.currentFatigue == currentFatigue) &&
            (identical(other.lastUpdated, lastUpdated) ||
                other.lastUpdated == lastUpdated) &&
            (identical(other.now, now) || other.now == now) &&
            (identical(other.sleepQuality, sleepQuality) ||
                other.sleepQuality == sleepQuality) &&
            (identical(other.sorenessOverride, sorenessOverride) ||
                other.sorenessOverride == sorenessOverride));
  }

  @override
  int get hashCode => Object.hash(runtimeType, currentFatigue, lastUpdated, now,
      sleepQuality, sorenessOverride);

  @JsonKey(ignore: true)
  @override
  @pragma('vm:prefer-inline')
  _$$RecoveryInputImplCopyWith<_$RecoveryInputImpl> get copyWith =>
      __$$RecoveryInputImplCopyWithImpl<_$RecoveryInputImpl>(this, _$identity);
}

abstract class _RecoveryInput implements RecoveryInput {
  const factory _RecoveryInput(
      {required final double currentFatigue,
      required final DateTime lastUpdated,
      required final DateTime now,
      final int sleepQuality,
      final int sorenessOverride}) = _$RecoveryInputImpl;

  @override
  double get currentFatigue;
  @override
  DateTime get lastUpdated;
  @override
  DateTime get now;
  @override
  int get sleepQuality;
  @override
  int get sorenessOverride;
  @override
  @JsonKey(ignore: true)
  _$$RecoveryInputImplCopyWith<_$RecoveryInputImpl> get copyWith =>
      throw _privateConstructorUsedError;
}
