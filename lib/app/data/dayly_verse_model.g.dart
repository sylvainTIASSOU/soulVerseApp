// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'dayly_verse_model.dart';

// **************************************************************************
// JsonSerializableGenerator
// **************************************************************************

DaylyVerseModel _$DaylyVerseModelFromJson(Map<String, dynamic> json) =>
    DaylyVerseModel(
      aiResponse: AiResponse.fromJson(
        json['ai_response'] as Map<String, dynamic>,
      ),
      aiReflection: json['ai_reflection'] as String,
      moodContext: json['mood_context'] as String,
      reference: json['reference'] as String,
      generatedAt: DateTime.parse(json['generated_at'] as String),
      userId: json['user_id'] as String,
      translation: json['translation'] as String,
      hasFullVerse: json['has_full_verse'] as bool,
      hasImage: json['has_image'] as bool,
      verse: json['verse'] == null
          ? null
          : Verse.fromJson(json['verse'] as Map<String, dynamic>),
      verseImage: json['verse_image'] == null
          ? null
          : VerseImage.fromJson(json['verse_image'] as Map<String, dynamic>),
    );

Map<String, dynamic> _$DaylyVerseModelToJson(DaylyVerseModel instance) =>
    <String, dynamic>{
      'verse': instance.verse,
      'ai_response': instance.aiResponse,
      'ai_reflection': instance.aiReflection,
      'verse_image': instance.verseImage,
      'mood_context': instance.moodContext,
      'reference': instance.reference,
      'generated_at': instance.generatedAt.toIso8601String(),
      'user_id': instance.userId,
      'translation': instance.translation,
      'has_full_verse': instance.hasFullVerse,
      'has_image': instance.hasImage,
    };

AiResponse _$AiResponseFromJson(Map<String, dynamic> json) => AiResponse(
  reference: json['reference'] as String,
  reflection: json['reflection'] as String,
);

Map<String, dynamic> _$AiResponseToJson(AiResponse instance) =>
    <String, dynamic>{
      'reference': instance.reference,
      'reflection': instance.reflection,
    };

VerseImage _$VerseImageFromJson(Map<String, dynamic> json) => VerseImage(
  imagePath: json['image_path'] as String,
  imageUrl: json['image_url'] as String,
  imageHash: json['image_hash'] as String,
  method: json['method'] as String,
  generatedAt: DateTime.parse(json['generated_at'] as String),
);

Map<String, dynamic> _$VerseImageToJson(VerseImage instance) =>
    <String, dynamic>{
      'image_path': instance.imagePath,
      'image_url': instance.imageUrl,
      'image_hash': instance.imageHash,
      'method': instance.method,
      'generated_at': instance.generatedAt.toIso8601String(),
    };

Verse _$VerseFromJson(Map<String, dynamic> json) => Verse(
  book: json['book'] as String,
  chapter: (json['chapter'] as num).toInt(),
  verse: (json['verse'] as num).toInt(),
  text: json['text'] as String,
  translation: json['translation'] as String,
);

Map<String, dynamic> _$VerseToJson(Verse instance) => <String, dynamic>{
  'book': instance.book,
  'chapter': instance.chapter,
  'verse': instance.verse,
  'text': instance.text,
  'translation': instance.translation,
};
