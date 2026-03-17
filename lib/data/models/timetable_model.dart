import 'package:freezed_annotation/freezed_annotation.dart';

part 'timetable_model.freezed.dart';
part 'timetable_model.g.dart';

@Freezed(fromJson: true, toJson: true)
class TimetableModel with _$TimetableModel {
  const factory TimetableModel({
    required String id,
    required String parkingSpotId,
    required String weekDay,
    required String openTime,
    required String closeTime,
  }) = _TimetableModel;

  factory TimetableModel.fromJson(Map<String, dynamic> json) =>
      _$TimetableModelFromJson(json);
}
