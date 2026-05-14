import 'package:flutter/material.dart';
import 'package:provider/provider.dart';

import '../provider/vocabulary_provider.dart';
import '../widgets/vocabulary_card.dart';

class VocabularyScreen extends StatefulWidget {
  const VocabularyScreen({super.key});

  @override
  State<VocabularyScreen> createState() => _VocabularyScreenState();
}

class _VocabularyScreenState extends State<VocabularyScreen> {
  @override
  void initState() {
    super.initState();

    Future.microtask(() {
      Provider.of<VocabularyProvider>(context, listen: false).loadVocabulary();
    });
  }

  @override
  Widget build(BuildContext context) {
    final provider = Provider.of<VocabularyProvider>(context);

    return Scaffold(
      appBar: AppBar(title: const Text("Vocabulary Lessons")),

      body: Padding(
        padding: const EdgeInsets.all(20),

        child: ListView.builder(
          itemCount: provider.vocabularyList.length,

          itemBuilder: (context, index) {
            final vocabulary = provider.vocabularyList[index];

            return VocabularyCard(vocabulary: vocabulary);
          },
        ),
      ),
    );
  }
}
