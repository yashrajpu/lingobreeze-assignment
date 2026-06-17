import 'package:cloud_firestore/cloud_firestore.dart';

import '../models/word_model.dart';

class FirebaseDatasource {
  final FirebaseFirestore firestore =
      FirebaseFirestore.instance;

  Future<void> saveWord(
    WordModel word,
  ) async {
    await firestore
        .collection('vocabulary')
        .doc(word.id)
        .set(word.toJson());
  }

  Future<List<WordModel>> getWords() async {
    final snapshot =
        await firestore.collection('vocabulary').get();

    return snapshot.docs
        .map(
          (e) => WordModel.fromJson(
            e.data(),
          ),
        )
        .toList();
  }
}