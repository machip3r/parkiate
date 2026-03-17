// coverage:ignore-file
// GENERATED CODE - DO NOT MODIFY BY HAND
// ignore_for_file: type=lint
// ignore_for_file: unused_element, deprecated_member_use, deprecated_member_use_from_same_package, use_function_type_syntax_for_parameters, unnecessary_const, avoid_init_to_null, invalid_override_different_default_values_named, prefer_expression_function_bodies, annotate_overrides, invalid_annotation_target, unnecessary_question_mark

part of 'parking_model.dart';

// **************************************************************************
// FreezedGenerator
// **************************************************************************

T _$identity<T>(T value) => value;

final _privateConstructorUsedError = UnsupportedError(
  'It seems like you constructed your class using `MyClass._()`. This constructor is only meant to be used by freezed and you are not supposed to need it nor use it.\nPlease check the documentation here for more information: https://github.com/rrousselGit/freezed#adding-getters-and-methods-to-our-models',
);

ParkingModel _$ParkingModelFromJson(Map<String, dynamic> json) {
  return _ParkingModel.fromJson(json);
}

/// @nodoc
mixin _$ParkingModel {
  String get id => throw _privateConstructorUsedError;
  String get name => throw _privateConstructorUsedError;
  String get address => throw _privateConstructorUsedError;
  String get status => throw _privateConstructorUsedError;
  double get latitude => throw _privateConstructorUsedError;
  double get longitude => throw _privateConstructorUsedError;

  /// Serializes this ParkingModel to a JSON map.
  Map<String, dynamic> toJson() => throw _privateConstructorUsedError;

  /// Create a copy of ParkingModel
  /// with the given fields replaced by the non-null parameter values.
  @JsonKey(includeFromJson: false, includeToJson: false)
  $ParkingModelCopyWith<ParkingModel> get copyWith =>
      throw _privateConstructorUsedError;
}

/// @nodoc
abstract class $ParkingModelCopyWith<$Res> {
  factory $ParkingModelCopyWith(
    ParkingModel value,
    $Res Function(ParkingModel) then,
  ) = _$ParkingModelCopyWithImpl<$Res, ParkingModel>;
  @useResult
  $Res call({
    String id,
    String name,
    String address,
    String status,
    double latitude,
    double longitude,
  });
}

/// @nodoc
class _$ParkingModelCopyWithImpl<$Res, $Val extends ParkingModel>
    implements $ParkingModelCopyWith<$Res> {
  _$ParkingModelCopyWithImpl(this._value, this._then);

  // ignore: unused_field
  final $Val _value;
  // ignore: unused_field
  final $Res Function($Val) _then;

  /// Create a copy of ParkingModel
  /// with the given fields replaced by the non-null parameter values.
  @pragma('vm:prefer-inline')
  @override
  $Res call({
    Object? id = null,
    Object? name = null,
    Object? address = null,
    Object? status = null,
    Object? latitude = null,
    Object? longitude = null,
  }) {
    return _then(
      _value.copyWith(
            id: null == id
                ? _value.id
                : id // ignore: cast_nullable_to_non_nullable
                      as String,
            name: null == name
                ? _value.name
                : name // ignore: cast_nullable_to_non_nullable
                      as String,
            address: null == address
                ? _value.address
                : address // ignore: cast_nullable_to_non_nullable
                      as String,
            status: null == status
                ? _value.status
                : status // ignore: cast_nullable_to_non_nullable
                      as String,
            latitude: null == latitude
                ? _value.latitude
                : latitude // ignore: cast_nullable_to_non_nullable
                      as double,
            longitude: null == longitude
                ? _value.longitude
                : longitude // ignore: cast_nullable_to_non_nullable
                      as double,
          )
          as $Val,
    );
  }
}

/// @nodoc
abstract class _$$ParkingModelImplCopyWith<$Res>
    implements $ParkingModelCopyWith<$Res> {
  factory _$$ParkingModelImplCopyWith(
    _$ParkingModelImpl value,
    $Res Function(_$ParkingModelImpl) then,
  ) = __$$ParkingModelImplCopyWithImpl<$Res>;
  @override
  @useResult
  $Res call({
    String id,
    String name,
    String address,
    String status,
    double latitude,
    double longitude,
  });
}

/// @nodoc
class __$$ParkingModelImplCopyWithImpl<$Res>
    extends _$ParkingModelCopyWithImpl<$Res, _$ParkingModelImpl>
    implements _$$ParkingModelImplCopyWith<$Res> {
  __$$ParkingModelImplCopyWithImpl(
    _$ParkingModelImpl _value,
    $Res Function(_$ParkingModelImpl) _then,
  ) : super(_value, _then);

  /// Create a copy of ParkingModel
  /// with the given fields replaced by the non-null parameter values.
  @pragma('vm:prefer-inline')
  @override
  $Res call({
    Object? id = null,
    Object? name = null,
    Object? address = null,
    Object? status = null,
    Object? latitude = null,
    Object? longitude = null,
  }) {
    return _then(
      _$ParkingModelImpl(
        id: null == id
            ? _value.id
            : id // ignore: cast_nullable_to_non_nullable
                  as String,
        name: null == name
            ? _value.name
            : name // ignore: cast_nullable_to_non_nullable
                  as String,
        address: null == address
            ? _value.address
            : address // ignore: cast_nullable_to_non_nullable
                  as String,
        status: null == status
            ? _value.status
            : status // ignore: cast_nullable_to_non_nullable
                  as String,
        latitude: null == latitude
            ? _value.latitude
            : latitude // ignore: cast_nullable_to_non_nullable
                  as double,
        longitude: null == longitude
            ? _value.longitude
            : longitude // ignore: cast_nullable_to_non_nullable
                  as double,
      ),
    );
  }
}

/// @nodoc
@JsonSerializable()
class _$ParkingModelImpl implements _ParkingModel {
  const _$ParkingModelImpl({
    required this.id,
    required this.name,
    required this.address,
    required this.status,
    required this.latitude,
    required this.longitude,
  });

  factory _$ParkingModelImpl.fromJson(Map<String, dynamic> json) =>
      _$$ParkingModelImplFromJson(json);

  @override
  final String id;
  @override
  final String name;
  @override
  final String address;
  @override
  final String status;
  @override
  final double latitude;
  @override
  final double longitude;

  @override
  String toString() {
    return 'ParkingModel(id: $id, name: $name, address: $address, status: $status, latitude: $latitude, longitude: $longitude)';
  }

  @override
  bool operator ==(Object other) {
    return identical(this, other) ||
        (other.runtimeType == runtimeType &&
            other is _$ParkingModelImpl &&
            (identical(other.id, id) || other.id == id) &&
            (identical(other.name, name) || other.name == name) &&
            (identical(other.address, address) || other.address == address) &&
            (identical(other.status, status) || other.status == status) &&
            (identical(other.latitude, latitude) ||
                other.latitude == latitude) &&
            (identical(other.longitude, longitude) ||
                other.longitude == longitude));
  }

  @JsonKey(includeFromJson: false, includeToJson: false)
  @override
  int get hashCode =>
      Object.hash(runtimeType, id, name, address, status, latitude, longitude);

  /// Create a copy of ParkingModel
  /// with the given fields replaced by the non-null parameter values.
  @JsonKey(includeFromJson: false, includeToJson: false)
  @override
  @pragma('vm:prefer-inline')
  _$$ParkingModelImplCopyWith<_$ParkingModelImpl> get copyWith =>
      __$$ParkingModelImplCopyWithImpl<_$ParkingModelImpl>(this, _$identity);

  @override
  Map<String, dynamic> toJson() {
    return _$$ParkingModelImplToJson(this);
  }
}

abstract class _ParkingModel implements ParkingModel {
  const factory _ParkingModel({
    required final String id,
    required final String name,
    required final String address,
    required final String status,
    required final double latitude,
    required final double longitude,
  }) = _$ParkingModelImpl;

  factory _ParkingModel.fromJson(Map<String, dynamic> json) =
      _$ParkingModelImpl.fromJson;

  @override
  String get id;
  @override
  String get name;
  @override
  String get address;
  @override
  String get status;
  @override
  double get latitude;
  @override
  double get longitude;

  /// Create a copy of ParkingModel
  /// with the given fields replaced by the non-null parameter values.
  @override
  @JsonKey(includeFromJson: false, includeToJson: false)
  _$$ParkingModelImplCopyWith<_$ParkingModelImpl> get copyWith =>
      throw _privateConstructorUsedError;
}
