import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:flutter_riverpod/legacy.dart';
import 'package:my_vocabulary/features/vocabulary/domain/repositories/vocabulary_repository_impl.dart';
import 'package:uuid/uuid.dart';

import '../../data/datasources/api_datasource.dart';
import '../../data/datasources/firebase_datasource.dart';
import '../../domain/entities/word.dart';

final repositoryProvider =
    Provider<VocabularyRepositoryImpl>((ref) {
  return VocabularyRepositoryImpl(
    firebase: FirebaseDatasource(),
    api: ApiDatasource(),
  );
});

final vocabularyProvider =
    StateNotifierProvider<VocabularyNotifier,
        AsyncValue<List<Word>>>((ref) {
  return VocabularyNotifier(
    ref.read(repositoryProvider),
  );
});

class VocabularyNotifier
    extends StateNotifier<AsyncValue<List<Word>>> {
  final VocabularyRepositoryImpl repository;

  VocabularyNotifier(this.repository)
      : super(const AsyncLoading()) {
    loadWords();
  }

  Future<void> loadWords() async {
    try {
      state = const AsyncLoading();

      final words =
          await repository.getSavedWords();

      state = AsyncData(words);
    } catch (e) {
      state = AsyncError(
        e,
        StackTrace.current,
      );
    }
  }

  Future<void> addWord({
    required String word,
    required String meaning,
    required String translation,
  }) async {
    final newWord = Word(
      id: const Uuid().v4(),
      word: word,
      meaning: meaning,
      translation: translation,
    );

    await repository.saveWord(newWord);

    loadWords();
  }
}