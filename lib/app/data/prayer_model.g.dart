// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'prayer_model.dart';

// **************************************************************************
// JsonSerializableGenerator
// **************************************************************************

PrayerModel _$PrayerModelFromJson(Map<String, dynamic> json) => PrayerModel(
  prayerTitle: json['prayer_title'] as String,
  prayerText: json['prayer_text'] as String,
  blessing: json['blessing'] as String,
  suggestedVerse: json['suggested_verse'] as String,
  generatedAt: json['generated_at'] as String,
  prayerType: json['prayer_type'] as String,
  specialOccasion: json['special_occasion'] as String?,
  occasionDescription: json['occasion_description'] as String?,
);

Map<String, dynamic> _$PrayerModelToJson(PrayerModel instance) =>
    <String, dynamic>{
      'prayer_title': instance.prayerTitle,
      'prayer_text': instance.prayerText,
      'blessing': instance.blessing,
      'suggested_verse': instance.suggestedVerse,
      'special_occasion': instance.specialOccasion,
      'occasion_description': instance.occasionDescription,
      'generated_at': instance.generatedAt,
      'prayer_type': instance.prayerType,
    };
