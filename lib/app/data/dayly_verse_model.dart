import 'package:json_annotation/json_annotation.dart';

part 'dayly_verse_model.g.dart';

@JsonSerializable()
class DaylyVerseModel {
  DaylyVerseModel({
    required this.aiResponse,
    required this.aiReflection,
    required this.moodContext,
    required this.reference,
    required this.generatedAt,
    required this.userId,
    required this.translation,
    required this.hasFullVerse,
    required this.hasImage,
    this.verse,
    this.verseImage,
  });

  factory DaylyVerseModel.fromJson(Map<String, dynamic> json) =>
      _$DaylyVerseModelFromJson(json);

  final Verse? verse;

  @JsonKey(name: 'ai_response')
  final AiResponse aiResponse;

  @JsonKey(name: 'ai_reflection')
  final String aiReflection;

  @JsonKey(name: 'verse_image')
  final VerseImage? verseImage;

  @JsonKey(name: 'mood_context')
  final String moodContext;

  final String reference;

  @JsonKey(name: 'generated_at')
  final DateTime generatedAt;

  @JsonKey(name: 'user_id')
  final String userId;

  final String translation;

  @JsonKey(name: 'has_full_verse')
  final bool hasFullVerse;

  @JsonKey(name: 'has_image')
  final bool hasImage;

  Map<String, dynamic> toJson() => _$DaylyVerseModelToJson(this);
}

@JsonSerializable()
class AiResponse {
  AiResponse({required this.reference, required this.reflection});

  factory AiResponse.fromJson(Map<String, dynamic> json) =>
      _$AiResponseFromJson(json);
  final String reference;
  final String reflection;

  Map<String, dynamic> toJson() => _$AiResponseToJson(this);
}

@JsonSerializable()
class VerseImage {
  VerseImage({
    required this.imagePath,
    required this.imageUrl,
    required this.imageHash,
    required this.method,
    required this.generatedAt,
  });

  factory VerseImage.fromJson(Map<String, dynamic> json) =>
      _$VerseImageFromJson(json);

  @JsonKey(name: 'image_path')
  final String imagePath;

  @JsonKey(name: 'image_url')
  final String imageUrl;

  @JsonKey(name: 'image_hash')
  final String imageHash;

  final String method;

  @JsonKey(name: 'generated_at')
  final DateTime generatedAt;

  Map<String, dynamic> toJson() => _$VerseImageToJson(this);
}

// ✅ Modèle complet pour "verse"
@JsonSerializable()
class Verse {
  Verse({
    required this.book,
    required this.chapter,
    required this.verse,
    required this.text,
    required this.translation,
  });

  factory Verse.fromJson(Map<String, dynamic> json) => _$VerseFromJson(json);
  final String book;
  final int chapter;
  final int verse;
  final String text;
  final String translation;

  Map<String, dynamic> toJson() => _$VerseToJson(this);
}
