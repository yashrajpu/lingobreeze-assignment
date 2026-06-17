import 'package:my_vocabulary/features/vocabulary/data/datasources/api_datasource.dart';
import 'package:my_vocabulary/features/vocabulary/data/datasources/firebase_datasource.dart';
import 'package:my_vocabulary/features/vocabulary/data/models/word_model.dart';

import '../../domain/entities/word.dart';
import '../../domain/repositories/vocabulary_repository.dart';


class VocabularyRepositoryImpl
    implements VocabularyRepository {
  final FirebaseDatasource firebase;
  final ApiDatasource api;

  VocabularyRepositoryImpl({
    required this.firebase,
    required this.api,
  });

  @override
  Future<List<Word>> getSavedWords() {
    return firebase.getWords();
  }

  @override
  Future<List<Word>> getApiWords() {
    return api.getWords();
  }

  @override
  Future<void> saveWord(
    Word word,
  ) async {
    await firebase.saveWord(
      WordModel(
        id: word.id,
        word: word.word,
        meaning: word.meaning,
        translation: word.translation,
      ),
    );
  }
}