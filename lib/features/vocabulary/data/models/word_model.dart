import '../../domain/entities/word.dart';

class WordModel extends Word {
  WordModel({
    required super.id,
    required super.word,
    required super.meaning,
    required super.translation,
  });

  factory WordModel.fromJson(Map<String, dynamic> json) {
    return WordModel(
      id: json['id'],
      word: json['word'],
      meaning: json['meaning'],
      translation: json['translation'],
    );
  }

  Map<String, dynamic> toJson() {
    return {
      'id': id,
      'word': word,
      'meaning': meaning,
      'translation': translation,
    };
  }
}