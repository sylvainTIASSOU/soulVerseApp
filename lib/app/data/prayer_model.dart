import 'package:json_annotation/json_annotation.dart';

part 'prayer_model.g.dart';

@JsonSerializable()
class PrayerModel {
  PrayerModel({
    required this.prayerTitle,
    required this.prayerText,
    required this.blessing,
    required this.suggestedVerse,
    required this.generatedAt,
    required this.prayerType,
    this.specialOccasion,
    this.occasionDescription,
  });

  factory PrayerModel.fromJson(Map<String, dynamic> json) =>
      _$PrayerModelFromJson(json);
  @JsonKey(name: 'prayer_title')
  final String prayerTitle;

  @JsonKey(name: 'prayer_text')
  final String prayerText;

  final String blessing;

  @JsonKey(name: 'suggested_verse')
  final String suggestedVerse;

  @JsonKey(name: 'special_occasion')
  final String? specialOccasion;

  @JsonKey(name: 'occasion_description')
  final String? occasionDescription;

  @JsonKey(name: 'generated_at')
  final String generatedAt;

  @JsonKey(name: 'prayer_type')
  final String prayerType;

  Map<String, dynamic> toJson() => _$PrayerModelToJson(this);
}
