// coverage:ignore-file
// GENERATED CODE - DO NOT MODIFY BY HAND
// ignore_for_file: type=lint
// ignore_for_file: unused_element, deprecated_member_use, deprecated_member_use_from_same_package, use_function_type_syntax_for_parameters, unnecessary_const, avoid_init_to_null, invalid_override_different_default_values_named, prefer_expression_function_bodies, annotate_overrides, invalid_annotation_target, unnecessary_question_mark

part of 'reservation_detail_model.dart';

// **************************************************************************
// FreezedGenerator
// **************************************************************************

T _$identity<T>(T value) => value;

final _privateConstructorUsedError = UnsupportedError(
  'It seems like you constructed your class using `MyClass._()`. This constructor is only meant to be used by freezed and you are not supposed to need it nor use it.\nPlease check the documentation here for more information: https://github.com/rrousselGit/freezed#adding-getters-and-methods-to-our-models',
);

ReservationDetailModel _$ReservationDetailModelFromJson(
  Map<String, dynamic> json,
) {
  return _ReservationDetailModel.fromJson(json);
}

/// @nodoc
mixin _$ReservationDetailModel {
  String get driverId => throw _privateConstructorUsedError;
  String get parkingSpotId => throw _privateConstructorUsedError;
  String get checkIn => throw _privateConstructorUsedError;
  String get checkOut => throw _privateConstructorUsedError;
  String get status => throw _privateConstructorUsedError;
  double get totalPrice => throw _privateConstructorUsedError;

  /// Serializes this ReservationDetailModel to a JSON map.
  Map<String, dynamic> toJson() => throw _privateConstructorUsedError;

  /// Create a copy of ReservationDetailModel
  /// with the given fields replaced by the non-null parameter values.
  @JsonKey(includeFromJson: false, includeToJson: false)
  $ReservationDetailModelCopyWith<ReservationDetailModel> get copyWith =>
      throw _privateConstructorUsedError;
}

/// @nodoc
abstract class $ReservationDetailModelCopyWith<$Res> {
  factory $ReservationDetailModelCopyWith(
    ReservationDetailModel value,
    $Res Function(ReservationDetailModel) then,
  ) = _$ReservationDetailModelCopyWithImpl<$Res, ReservationDetailModel>;
  @useResult
  $Res call({
    String driverId,
    String parkingSpotId,
    String checkIn,
    String checkOut,
    String status,
    double totalPrice,
  });
}

/// @nodoc
class _$ReservationDetailModelCopyWithImpl<
  $Res,
  $Val extends ReservationDetailModel
>
    implements $ReservationDetailModelCopyWith<$Res> {
  _$ReservationDetailModelCopyWithImpl(this._value, this._then);

  // ignore: unused_field
  final $Val _value;
  // ignore: unused_field
  final $Res Function($Val) _then;

  /// Create a copy of ReservationDetailModel
  /// with the given fields replaced by the non-null parameter values.
  @pragma('vm:prefer-inline')
  @override
  $Res call({
    Object? driverId = null,
    Object? parkingSpotId = null,
    Object? checkIn = null,
    Object? checkOut = null,
    Object? status = null,
    Object? totalPrice = null,
  }) {
    return _then(
      _value.copyWith(
            driverId: null == driverId
                ? _value.driverId
                : driverId // ignore: cast_nullable_to_non_nullable
                      as String,
            parkingSpotId: null == parkingSpotId
                ? _value.parkingSpotId
                : parkingSpotId // ignore: cast_nullable_to_non_nullable
                      as String,
            checkIn: null == checkIn
                ? _value.checkIn
                : checkIn // ignore: cast_nullable_to_non_nullable
                      as String,
            checkOut: null == checkOut
                ? _value.checkOut
                : checkOut // ignore: cast_nullable_to_non_nullable
                      as String,
            status: null == status
                ? _value.status
                : status // ignore: cast_nullable_to_non_nullable
                      as String,
            totalPrice: null == totalPrice
                ? _value.totalPrice
                : totalPrice // ignore: cast_nullable_to_non_nullable
                      as double,
          )
          as $Val,
    );
  }
}

/// @nodoc
abstract class _$$ReservationDetailModelImplCopyWith<$Res>
    implements $ReservationDetailModelCopyWith<$Res> {
  factory _$$ReservationDetailModelImplCopyWith(
    _$ReservationDetailModelImpl value,
    $Res Function(_$ReservationDetailModelImpl) then,
  ) = __$$ReservationDetailModelImplCopyWithImpl<$Res>;
  @override
  @useResult
  $Res call({
    String driverId,
    String parkingSpotId,
    String checkIn,
    String checkOut,
    String status,
    double totalPrice,
  });
}

/// @nodoc
class __$$ReservationDetailModelImplCopyWithImpl<$Res>
    extends
        _$ReservationDetailModelCopyWithImpl<$Res, _$ReservationDetailModelImpl>
    implements _$$ReservationDetailModelImplCopyWith<$Res> {
  __$$ReservationDetailModelImplCopyWithImpl(
    _$ReservationDetailModelImpl _value,
    $Res Function(_$ReservationDetailModelImpl) _then,
  ) : super(_value, _then);

  /// Create a copy of ReservationDetailModel
  /// with the given fields replaced by the non-null parameter values.
  @pragma('vm:prefer-inline')
  @override
  $Res call({
    Object? driverId = null,
    Object? parkingSpotId = null,
    Object? checkIn = null,
    Object? checkOut = null,
    Object? status = null,
    Object? totalPrice = null,
  }) {
    return _then(
      _$ReservationDetailModelImpl(
        driverId: null == driverId
            ? _value.driverId
            : driverId // ignore: cast_nullable_to_non_nullable
                  as String,
        parkingSpotId: null == parkingSpotId
            ? _value.parkingSpotId
            : parkingSpotId // ignore: cast_nullable_to_non_nullable
                  as String,
        checkIn: null == checkIn
            ? _value.checkIn
            : checkIn // ignore: cast_nullable_to_non_nullable
                  as String,
        checkOut: null == checkOut
            ? _value.checkOut
            : checkOut // ignore: cast_nullable_to_non_nullable
                  as String,
        status: null == status
            ? _value.status
            : status // ignore: cast_nullable_to_non_nullable
                  as String,
        totalPrice: null == totalPrice
            ? _value.totalPrice
            : totalPrice // ignore: cast_nullable_to_non_nullable
                  as double,
      ),
    );
  }
}

/// @nodoc
@JsonSerializable()
class _$ReservationDetailModelImpl implements _ReservationDetailModel {
  const _$ReservationDetailModelImpl({
    required this.driverId,
    required this.parkingSpotId,
    required this.checkIn,
    required this.checkOut,
    required this.status,
    required this.totalPrice,
  });

  factory _$ReservationDetailModelImpl.fromJson(Map<String, dynamic> json) =>
      _$$ReservationDetailModelImplFromJson(json);

  @override
  final String driverId;
  @override
  final String parkingSpotId;
  @override
  final String checkIn;
  @override
  final String checkOut;
  @override
  final String status;
  @override
  final double totalPrice;

  @override
  String toString() {
    return 'ReservationDetailModel(driverId: $driverId, parkingSpotId: $parkingSpotId, checkIn: $checkIn, checkOut: $checkOut, status: $status, totalPrice: $totalPrice)';
  }

  @override
  bool operator ==(Object other) {
    return identical(this, other) ||
        (other.runtimeType == runtimeType &&
            other is _$ReservationDetailModelImpl &&
            (identical(other.driverId, driverId) ||
                other.driverId == driverId) &&
            (identical(other.parkingSpotId, parkingSpotId) ||
                other.parkingSpotId == parkingSpotId) &&
            (identical(other.checkIn, checkIn) || other.checkIn == checkIn) &&
            (identical(other.checkOut, checkOut) ||
                other.checkOut == checkOut) &&
            (identical(other.status, status) || other.status == status) &&
            (identical(other.totalPrice, totalPrice) ||
                other.totalPrice == totalPrice));
  }

  @JsonKey(includeFromJson: false, includeToJson: false)
  @override
  int get hashCode => Object.hash(
    runtimeType,
    driverId,
    parkingSpotId,
    checkIn,
    checkOut,
    status,
    totalPrice,
  );

  /// Create a copy of ReservationDetailModel
  /// with the given fields replaced by the non-null parameter values.
  @JsonKey(includeFromJson: false, includeToJson: false)
  @override
  @pragma('vm:prefer-inline')
  _$$ReservationDetailModelImplCopyWith<_$ReservationDetailModelImpl>
  get copyWith =>
      __$$ReservationDetailModelImplCopyWithImpl<_$ReservationDetailModelImpl>(
        this,
        _$identity,
      );

  @override
  Map<String, dynamic> toJson() {
    return _$$ReservationDetailModelImplToJson(this);
  }
}

abstract class _ReservationDetailModel implements ReservationDetailModel {
  const factory _ReservationDetailModel({
    required final String driverId,
    required final String parkingSpotId,
    required final String checkIn,
    required final String checkOut,
    required final String status,
    required final double totalPrice,
  }) = _$ReservationDetailModelImpl;

  factory _ReservationDetailModel.fromJson(Map<String, dynamic> json) =
      _$ReservationDetailModelImpl.fromJson;

  @override
  String get driverId;
  @override
  String get parkingSpotId;
  @override
  String get checkIn;
  @override
  String get checkOut;
  @override
  String get status;
  @override
  double get totalPrice;

  /// Create a copy of ReservationDetailModel
  /// with the given fields replaced by the non-null parameter values.
  @override
  @JsonKey(includeFromJson: false, includeToJson: false)
  _$$ReservationDetailModelImplCopyWith<_$ReservationDetailModelImpl>
  get copyWith => throw _privateConstructorUsedError;
}
