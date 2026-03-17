// coverage:ignore-file
// GENERATED CODE - DO NOT MODIFY BY HAND
// ignore_for_file: type=lint
// ignore_for_file: unused_element, deprecated_member_use, deprecated_member_use_from_same_package, use_function_type_syntax_for_parameters, unnecessary_const, avoid_init_to_null, invalid_override_different_default_values_named, prefer_expression_function_bodies, annotate_overrides, invalid_annotation_target, unnecessary_question_mark

part of 'reservation_amenity_detail_model.dart';

// **************************************************************************
// FreezedGenerator
// **************************************************************************

T _$identity<T>(T value) => value;

final _privateConstructorUsedError = UnsupportedError(
  'It seems like you constructed your class using `MyClass._()`. This constructor is only meant to be used by freezed and you are not supposed to need it nor use it.\nPlease check the documentation here for more information: https://github.com/rrousselGit/freezed#adding-getters-and-methods-to-our-models',
);

ReservationAmenityDetailModel _$ReservationAmenityDetailModelFromJson(
  Map<String, dynamic> json,
) {
  return _ReservationAmenityDetailModel.fromJson(json);
}

/// @nodoc
mixin _$ReservationAmenityDetailModel {
  String get reservationId => throw _privateConstructorUsedError;
  String get amenityId => throw _privateConstructorUsedError;
  double get price => throw _privateConstructorUsedError;

  /// Serializes this ReservationAmenityDetailModel to a JSON map.
  Map<String, dynamic> toJson() => throw _privateConstructorUsedError;

  /// Create a copy of ReservationAmenityDetailModel
  /// with the given fields replaced by the non-null parameter values.
  @JsonKey(includeFromJson: false, includeToJson: false)
  $ReservationAmenityDetailModelCopyWith<ReservationAmenityDetailModel>
  get copyWith => throw _privateConstructorUsedError;
}

/// @nodoc
abstract class $ReservationAmenityDetailModelCopyWith<$Res> {
  factory $ReservationAmenityDetailModelCopyWith(
    ReservationAmenityDetailModel value,
    $Res Function(ReservationAmenityDetailModel) then,
  ) =
      _$ReservationAmenityDetailModelCopyWithImpl<
        $Res,
        ReservationAmenityDetailModel
      >;
  @useResult
  $Res call({String reservationId, String amenityId, double price});
}

/// @nodoc
class _$ReservationAmenityDetailModelCopyWithImpl<
  $Res,
  $Val extends ReservationAmenityDetailModel
>
    implements $ReservationAmenityDetailModelCopyWith<$Res> {
  _$ReservationAmenityDetailModelCopyWithImpl(this._value, this._then);

  // ignore: unused_field
  final $Val _value;
  // ignore: unused_field
  final $Res Function($Val) _then;

  /// Create a copy of ReservationAmenityDetailModel
  /// with the given fields replaced by the non-null parameter values.
  @pragma('vm:prefer-inline')
  @override
  $Res call({
    Object? reservationId = null,
    Object? amenityId = null,
    Object? price = null,
  }) {
    return _then(
      _value.copyWith(
            reservationId: null == reservationId
                ? _value.reservationId
                : reservationId // ignore: cast_nullable_to_non_nullable
                      as String,
            amenityId: null == amenityId
                ? _value.amenityId
                : amenityId // ignore: cast_nullable_to_non_nullable
                      as String,
            price: null == price
                ? _value.price
                : price // ignore: cast_nullable_to_non_nullable
                      as double,
          )
          as $Val,
    );
  }
}

/// @nodoc
abstract class _$$ReservationAmenityDetailModelImplCopyWith<$Res>
    implements $ReservationAmenityDetailModelCopyWith<$Res> {
  factory _$$ReservationAmenityDetailModelImplCopyWith(
    _$ReservationAmenityDetailModelImpl value,
    $Res Function(_$ReservationAmenityDetailModelImpl) then,
  ) = __$$ReservationAmenityDetailModelImplCopyWithImpl<$Res>;
  @override
  @useResult
  $Res call({String reservationId, String amenityId, double price});
}

/// @nodoc
class __$$ReservationAmenityDetailModelImplCopyWithImpl<$Res>
    extends
        _$ReservationAmenityDetailModelCopyWithImpl<
          $Res,
          _$ReservationAmenityDetailModelImpl
        >
    implements _$$ReservationAmenityDetailModelImplCopyWith<$Res> {
  __$$ReservationAmenityDetailModelImplCopyWithImpl(
    _$ReservationAmenityDetailModelImpl _value,
    $Res Function(_$ReservationAmenityDetailModelImpl) _then,
  ) : super(_value, _then);

  /// Create a copy of ReservationAmenityDetailModel
  /// with the given fields replaced by the non-null parameter values.
  @pragma('vm:prefer-inline')
  @override
  $Res call({
    Object? reservationId = null,
    Object? amenityId = null,
    Object? price = null,
  }) {
    return _then(
      _$ReservationAmenityDetailModelImpl(
        reservationId: null == reservationId
            ? _value.reservationId
            : reservationId // ignore: cast_nullable_to_non_nullable
                  as String,
        amenityId: null == amenityId
            ? _value.amenityId
            : amenityId // ignore: cast_nullable_to_non_nullable
                  as String,
        price: null == price
            ? _value.price
            : price // ignore: cast_nullable_to_non_nullable
                  as double,
      ),
    );
  }
}

/// @nodoc
@JsonSerializable()
class _$ReservationAmenityDetailModelImpl
    implements _ReservationAmenityDetailModel {
  const _$ReservationAmenityDetailModelImpl({
    required this.reservationId,
    required this.amenityId,
    required this.price,
  });

  factory _$ReservationAmenityDetailModelImpl.fromJson(
    Map<String, dynamic> json,
  ) => _$$ReservationAmenityDetailModelImplFromJson(json);

  @override
  final String reservationId;
  @override
  final String amenityId;
  @override
  final double price;

  @override
  String toString() {
    return 'ReservationAmenityDetailModel(reservationId: $reservationId, amenityId: $amenityId, price: $price)';
  }

  @override
  bool operator ==(Object other) {
    return identical(this, other) ||
        (other.runtimeType == runtimeType &&
            other is _$ReservationAmenityDetailModelImpl &&
            (identical(other.reservationId, reservationId) ||
                other.reservationId == reservationId) &&
            (identical(other.amenityId, amenityId) ||
                other.amenityId == amenityId) &&
            (identical(other.price, price) || other.price == price));
  }

  @JsonKey(includeFromJson: false, includeToJson: false)
  @override
  int get hashCode => Object.hash(runtimeType, reservationId, amenityId, price);

  /// Create a copy of ReservationAmenityDetailModel
  /// with the given fields replaced by the non-null parameter values.
  @JsonKey(includeFromJson: false, includeToJson: false)
  @override
  @pragma('vm:prefer-inline')
  _$$ReservationAmenityDetailModelImplCopyWith<
    _$ReservationAmenityDetailModelImpl
  >
  get copyWith =>
      __$$ReservationAmenityDetailModelImplCopyWithImpl<
        _$ReservationAmenityDetailModelImpl
      >(this, _$identity);

  @override
  Map<String, dynamic> toJson() {
    return _$$ReservationAmenityDetailModelImplToJson(this);
  }
}

abstract class _ReservationAmenityDetailModel
    implements ReservationAmenityDetailModel {
  const factory _ReservationAmenityDetailModel({
    required final String reservationId,
    required final String amenityId,
    required final double price,
  }) = _$ReservationAmenityDetailModelImpl;

  factory _ReservationAmenityDetailModel.fromJson(Map<String, dynamic> json) =
      _$ReservationAmenityDetailModelImpl.fromJson;

  @override
  String get reservationId;
  @override
  String get amenityId;
  @override
  double get price;

  /// Create a copy of ReservationAmenityDetailModel
  /// with the given fields replaced by the non-null parameter values.
  @override
  @JsonKey(includeFromJson: false, includeToJson: false)
  _$$ReservationAmenityDetailModelImplCopyWith<
    _$ReservationAmenityDetailModelImpl
  >
  get copyWith => throw _privateConstructorUsedError;
}
