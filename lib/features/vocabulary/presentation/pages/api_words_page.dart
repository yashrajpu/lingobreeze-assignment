import 'package:flutter/material.dart';

import '../../data/datasources/api_datasource.dart';
import '../../data/models/word_model.dart';

class ApiWordsPage extends StatefulWidget {
  const ApiWordsPage({super.key});

  @override
  State<ApiWordsPage> createState() =>
      _ApiWordsPageState();
}

class _ApiWordsPageState
    extends State<ApiWordsPage> {
  late Future<List<WordModel>> words;

  @override
  void initState() {
    super.initState();
    words = ApiDatasource().getWords();
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text("API Words"),
      ),
      body: FutureBuilder(
        future: words,
        builder: (context, snapshot) {
          if (snapshot.connectionState ==
              ConnectionState.waiting) {
            return const Center(
              child:
                  CircularProgressIndicator(),
            );
          }

          if (snapshot.hasError) {
            return Center(
              child:
                  Text(snapshot.error.toString()),
            );
          }

          final data = snapshot.data ?? [];

          return ListView.builder(
            itemCount: data.length,
            itemBuilder: (context, index) {
              final word = data[index];

              return ListTile(
                title: Text(word.word),
                subtitle:
                    Text(word.meaning),
                trailing: ElevatedButton(
                  onPressed: () {
                    Navigator.pop(
                      context,
                      word,
                    );
                  },
                  child:
                      const Text("Save"),
                ),
              );
            },
          );
        },
      ),
    );
  }
}