import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:my_vocabulary/features/vocabulary/presentation/pages/api_words_page.dart';

import '../providers/vocabulary_provider.dart';
import '../widgets/add_word_sheet.dart';
import '../widgets/empty_state.dart';
import '../widgets/word_card.dart';

class VocabularyPage
    extends ConsumerWidget {
  const VocabularyPage({
    super.key,
  });

  @override
  Widget build(
    BuildContext context,
    WidgetRef ref,
  ) {
    final state =
        ref.watch(vocabularyProvider);

    return Scaffold(
      appBar: AppBar(
        title: const Text(
          "My Vocabulary",
        ),
      ),
     floatingActionButton:
    FloatingActionButton(
  child: const Icon(Icons.add),
  onPressed: () async {
    final selectedWord =
        await Navigator.push(
      context,
      MaterialPageRoute(
        builder: (_) =>
            const ApiWordsPage(),
      ),
    );

    if (selectedWord != null) {
      ref
          .read(
            vocabularyProvider
                .notifier,
          )
          .addWord(
            word: selectedWord.word,
            meaning:
                selectedWord.meaning,
            translation:
                selectedWord.translation,
          );
    }
  },
),
      body: state.when(
        loading: () =>
            const Center(
              child:
                  CircularProgressIndicator(),
            ),

        error: (e, _) => Center(
          child: Text(
            e.toString(),
          ),
        ),

        data: (words) {
          if (words.isEmpty) {
            return EmptyState(
              onAdd: () {},
            );
          }

          return RefreshIndicator(
            onRefresh: () async {
              ref
                  .read(
                    vocabularyProvider
                        .notifier,
                  )
                  .loadWords();
            },
            child: ListView.builder(
              itemCount: words.length,
              itemBuilder:
                  (context, index) {
                return WordCard(
                  word: words[index],
                );
              },
            ),
          );
        },
      ),
    );
  }
}