import 'package:freezed_annotation/freezed_annotation.dart';

part 'amenity_model.freezed.dart';
part 'amenity_model.g.dart';

@freezed
class AmenityModel with _$AmenityModel {
  const factory AmenityModel({
    required String id,
    required String name,
    required String description,
    required double price,
  }) = _AmenityModel;

  factory AmenityModel.fromJson(Map<String, dynamic> json) =>
      _$AmenityModelFromJson(json);
}
