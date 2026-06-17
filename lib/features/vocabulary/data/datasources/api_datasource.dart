import 'package:dio/dio.dart';

import '../models/word_model.dart';

class ApiDatasource {
  final Dio dio = Dio();

  Future<List<WordModel>> getWords() async {
    final response = await dio.get(
      'http://10.0.2.2:3000/words',
    );

    return (response.data as List)
        .map(
          (e) => WordModel.fromJson(e),
        )
        .toList();
  }
}