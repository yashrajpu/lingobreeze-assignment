import '../entities/word.dart';

abstract class VocabularyRepository {
  Future<List<Word>> getSavedWords();

  Future<void> saveWord(
    Word word,
  );

  Future<List<Word>> getApiWords();
}