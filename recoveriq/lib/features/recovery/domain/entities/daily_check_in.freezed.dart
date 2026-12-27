// coverage:ignore-file
// GENERATED CODE - DO NOT MODIFY BY HAND
// ignore_for_file: type=lint
// ignore_for_file: unused_element, deprecated_member_use, deprecated_member_use_from_same_package, use_function_type_syntax_for_parameters, unnecessary_const, avoid_init_to_null, invalid_override_different_default_values_named, prefer_expression_function_bodies, annotate_overrides, invalid_annotation_target, unnecessary_question_mark

part of 'daily_check_in.dart';

// **************************************************************************
// FreezedGenerator
// **************************************************************************

T _$identity<T>(T value) => value;

final _privateConstructorUsedError = UnsupportedError(
    'It seems like you constructed your class using `MyClass._()`. This constructor is only meant to be used by freezed and you are not supposed to need it nor use it.\nPlease check the documentation here for more information: https://github.com/rrousselGit/freezed#adding-getters-and-methods-to-our-models');

/// @nodoc
mixin _$DailyCheckIn {
  /// Local midnight at the start of the day this check-in covers.
  DateTime get day => throw _privateConstructorUsedError;

  /// Last night's sleep, 1 (worst) to 10 (best).
  int get sleepQuality => throw _privateConstructorUsedError;

  /// Soreness from 1 (mild) to 5 (severe) by muscle group id. Muscles that
  /// are not sore are absent.
  Map<String, int> get soreness => throw _privateConstructorUsedError;

  @JsonKey(ignore: true)
  $DailyCheckInCopyWith<DailyCheckIn> get copyWith =>
      throw _privateConstructorUsedError;
}

/// @nodoc
abstract class $DailyCheckInCopyWith<$Res> {
  factory $DailyCheckInCopyWith(
          DailyCheckIn value, $Res Function(DailyCheckIn) then) =
      _$DailyCheckInCopyWithImpl<$Res, DailyCheckIn>;
  @useResult
  $Res call({DateTime day, int sleepQuality, Map<String, int> soreness});
}

/// @nodoc
class _$DailyCheckInCopyWithImpl<$Res, $Val extends DailyCheckIn>
    implements $DailyCheckInCopyWith<$Res> {
  _$DailyCheckInCopyWithImpl(this._value, this._then);

  // ignore: unused_field
  final $Val _value;
  // ignore: unused_field
  final $Res Function($Val) _then;

  @pragma('vm:prefer-inline')
  @override
  $Res call({
    Object? day = null,
    Object? sleepQuality = null,
    Object? soreness = null,
  }) {
    return _then(_value.copyWith(
      day: null == day
          ? _value.day
          : day // ignore: cast_nullable_to_non_nullable
              as DateTime,
      sleepQuality: null == sleepQuality
          ? _value.sleepQuality
          : sleepQuality // ignore: cast_nullable_to_non_nullable
              as int,
      soreness: null == soreness
          ? _value.soreness
          : soreness // ignore: cast_nullable_to_non_nullable
              as Map<String, int>,
    ) as $Val);
  }
}

/// @nodoc
abstract class _$$DailyCheckInImplCopyWith<$Res>
    implements $DailyCheckInCopyWith<$Res> {
  factory _$$DailyCheckInImplCopyWith(
          _$DailyCheckInImpl value, $Res Function(_$DailyCheckInImpl) then) =
      __$$DailyCheckInImplCopyWithImpl<$Res>;
  @override
  @useResult
  $Res call({DateTime day, int sleepQuality, Map<String, int> soreness});
}

/// @nodoc
class __$$DailyCheckInImplCopyWithImpl<$Res>
    extends _$DailyCheckInCopyWithImpl<$Res, _$DailyCheckInImpl>
    implements _$$DailyCheckInImplCopyWith<$Res> {
  __$$DailyCheckInImplCopyWithImpl(
      _$DailyCheckInImpl _value, $Res Function(_$DailyCheckInImpl) _then)
      : super(_value, _then);

  @pragma('vm:prefer-inline')
  @override
  $Res call({
    Object? day = null,
    Object? sleepQuality = null,
    Object? soreness = null,
  }) {
    return _then(_$DailyCheckInImpl(
      day: null == day
          ? _value.day
          : day // ignore: cast_nullable_to_non_nullable
              as DateTime,
      sleepQuality: null == sleepQuality
          ? _value.sleepQuality
          : sleepQuality // ignore: cast_nullable_to_non_nullable
              as int,
      soreness: null == soreness
          ? _value._soreness
          : soreness // ignore: cast_nullable_to_non_nullable
              as Map<String, int>,
    ));
  }
}

/// @nodoc

class _$DailyCheckInImpl implements _DailyCheckIn {
  const _$DailyCheckInImpl(
      {required this.day,
      required this.sleepQuality,
      final Map<String, int> soreness = const <String, int>{}})
      : _soreness = soreness;

  /// Local midnight at the start of the day this check-in covers.
  @override
  final DateTime day;

  /// Last night's sleep, 1 (worst) to 10 (best).
  @override
  final int sleepQuality;

  /// Soreness from 1 (mild) to 5 (severe) by muscle group id. Muscles that
  /// are not sore are absent.
  final Map<String, int> _soreness;

  /// Soreness from 1 (mild) to 5 (severe) by muscle group id. Muscles that
  /// are not sore are absent.
  @override
  @JsonKey()
  Map<String, int> get soreness {
    if (_soreness is EqualUnmodifiableMapView) return _soreness;
    // ignore: implicit_dynamic_type
    return EqualUnmodifiableMapView(_soreness);
  }

  @override
  String toString() {
    return 'DailyCheckIn(day: $day, sleepQuality: $sleepQuality, soreness: $soreness)';
  }

  @override
  bool operator ==(Object other) {
    return identical(this, other) ||
        (other.runtimeType == runtimeType &&
            other is _$DailyCheckInImpl &&
            (identical(other.day, day) || other.day == day) &&
            (identical(other.sleepQuality, sleepQuality) ||
                other.sleepQuality == sleepQuality) &&
            const DeepCollectionEquality().equals(other._soreness, _soreness));
  }

  @override
  int get hashCode => Object.hash(runtimeType, day, sleepQuality,
      const DeepCollectionEquality().hash(_soreness));

  @JsonKey(ignore: true)
  @override
  @pragma('vm:prefer-inline')
  _$$DailyCheckInImplCopyWith<_$DailyCheckInImpl> get copyWith =>
      __$$DailyCheckInImplCopyWithImpl<_$DailyCheckInImpl>(this, _$identity);
}

abstract class _DailyCheckIn implements DailyCheckIn {
  const factory _DailyCheckIn(
      {required final DateTime day,
      required final int sleepQuality,
      final Map<String, int> soreness}) = _$DailyCheckInImpl;

  @override

  /// Local midnight at the start of the day this check-in covers.
  DateTime get day;
  @override

  /// Last night's sleep, 1 (worst) to 10 (best).
  int get sleepQuality;
  @override

  /// Soreness from 1 (mild) to 5 (severe) by muscle group id. Muscles that
  /// are not sore are absent.
  Map<String, int> get soreness;
  @override
  @JsonKey(ignore: true)
  _$$DailyCheckInImplCopyWith<_$DailyCheckInImpl> get copyWith =>
      throw _privateConstructorUsedError;
}
