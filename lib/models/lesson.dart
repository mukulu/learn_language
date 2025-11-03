/// Data models for lessons and conversations.
///
/// A [`Lesson`] groups together one or more [`Conversation`] objects.  Each
/// conversation contains the Japanese script with furigana (separate field
/// `furigana`), an English translation, an optional image and an audio file.

import 'dart:convert';

/// Represents a single vocabulary term with its translation.
class VocabularyItem {
  final String word;
  final String meaning;

  VocabularyItem({required this.word, required this.meaning});

  factory VocabularyItem.fromJson(Map<String, dynamic> json) {
    return VocabularyItem(
      word: json['word'] as String,
      meaning: json['meaning'] as String,
    );
  }
}

/// A line in a conversation, consisting of Japanese text, furigana readings
/// and an English translation.
class ConversationLine {
  final String japanese;
  final String furigana;
  final String english;

  ConversationLine({required this.japanese, required this.furigana, required this.english});

  factory ConversationLine.fromJson(Map<String, dynamic> json) {
    return ConversationLine(
      japanese: json['japanese'] as String,
      furigana: json['furigana'] as String,
      english: json['english'] as String,
    );
  }
}

/// Represents a single conversation within a lesson.
class Conversation {
  final String id;
  final String title;
  final String image;
  final String audio;
  final List<ConversationLine> lines;
  final List<VocabularyItem> vocabulary;

  Conversation({
    required this.id,
    required this.title,
    required this.image,
    required this.audio,
    required this.lines,
    required this.vocabulary,
  });

  factory Conversation.fromJson(Map<String, dynamic> json) {
    final linesJson = json['lines'] as List<dynamic>?;
    final vocabJson = json['vocabulary'] as List<dynamic>?;
    return Conversation(
      id: json['id'] as String,
      title: json['title'] as String,
      image: json['image'] as String,
      audio: json['audio'] as String,
      lines: linesJson != null
          ? linesJson.map((e) => ConversationLine.fromJson(e as Map<String, dynamic>)).toList()
          : [],
      vocabulary: vocabJson != null
          ? vocabJson.map((e) => VocabularyItem.fromJson(e as Map<String, dynamic>)).toList()
          : [],
    );
  }
}

/// Represents a lesson which may hold multiple conversations.
class Lesson {
  final String id;
  final String title;
  final List<Conversation> conversations;

  Lesson({required this.id, required this.title, required this.conversations});

  factory Lesson.fromJson(Map<String, dynamic> json) {
    final convJson = json['conversations'] as List<dynamic>?;
    return Lesson(
      id: json['id'] as String,
      title: json['title'] as String,
      conversations: convJson != null
          ? convJson.map((e) => Conversation.fromJson(e as Map<String, dynamic>)).toList()
          : [],
    );
  }
}

/// A container holding the entire data model loaded from JSON.
class LessonsData {
  final List<Lesson> lessons;
  LessonsData({required this.lessons});

  factory LessonsData.fromJson(Map<String, dynamic> json) {
    final lessonJson = json['lessons'] as List<dynamic>?;
    return LessonsData(
      lessons: lessonJson != null
          ? lessonJson.map((e) => Lesson.fromJson(e as Map<String, dynamic>)).toList()
          : [],
    );
  }

  static Future<LessonsData> loadFromAsset(String jsonString) async {
    // Use Dart conversion to decode JSON.
    final Map<String, dynamic> data = json.decode(jsonString);
    return LessonsData.fromJson(data);
  }
}