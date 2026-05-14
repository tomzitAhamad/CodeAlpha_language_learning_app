import 'package:flutter/material.dart';
import 'package:flutter_tts/flutter_tts.dart';

import '../../domain/entities/vocabulary_entity.dart';

class VocabularyCard extends StatelessWidget {
  final VocabularyEntity vocabulary;

  VocabularyCard({super.key, required this.vocabulary});

  final FlutterTts flutterTts = FlutterTts();

  Future<void> speakWord() async {
    await flutterTts.speak(vocabulary.word);
  }

  @override
  Widget build(BuildContext context) {
    return Container(
      margin: const EdgeInsets.only(bottom: 20),
      padding: const EdgeInsets.all(20),

      decoration: BoxDecoration(
        color: Colors.white,
        borderRadius: BorderRadius.circular(20),

        boxShadow: [
          BoxShadow(color: Colors.grey.withOpacity(0.1), blurRadius: 10),
        ],
      ),

      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Row(
            mainAxisAlignment: MainAxisAlignment.spaceBetween,
            children: [
              Text(
                vocabulary.word,
                style: const TextStyle(
                  fontSize: 24,
                  fontWeight: FontWeight.bold,
                ),
              ),

              IconButton(
                onPressed: speakWord,
                icon: const Icon(Icons.volume_up, color: Colors.indigo),
              ),
            ],
          ),

          const SizedBox(height: 10),

          Text(
            vocabulary.meaning,
            style: const TextStyle(fontSize: 18, color: Colors.black87),
          ),

          const SizedBox(height: 10),

          Text(
            "Pronunciation: ${vocabulary.pronunciation}",
            style: const TextStyle(color: Colors.grey),
          ),

          const SizedBox(height: 10),

          Text(
            "Example: ${vocabulary.example}",
            style: const TextStyle(fontStyle: FontStyle.italic),
          ),

          const SizedBox(height: 10),

          Container(
            padding: const EdgeInsets.symmetric(horizontal: 12, vertical: 6),

            decoration: BoxDecoration(
              color: Colors.indigo.withOpacity(0.1),
              borderRadius: BorderRadius.circular(30),
            ),

            child: Text(
              vocabulary.category,
              style: const TextStyle(color: Colors.indigo),
            ),
          ),
        ],
      ),
    );
  }
}
