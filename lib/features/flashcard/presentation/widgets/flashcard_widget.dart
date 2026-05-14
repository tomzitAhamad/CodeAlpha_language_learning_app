import 'package:flip_card/flip_card.dart';
import 'package:flutter/material.dart';

import '../../domain/entities/flashcard_entity.dart';

class FlashcardWidget extends StatelessWidget {
  final FlashcardEntity flashcard;

  const FlashcardWidget({super.key, required this.flashcard});

  @override
  Widget build(BuildContext context) {
    return FlipCard(
      front: Container(
        width: double.infinity,
        height: 350,

        decoration: BoxDecoration(
          color: Colors.indigo,
          borderRadius: BorderRadius.circular(25),
        ),

        child: Center(
          child: Text(
            flashcard.word,
            style: const TextStyle(
              color: Colors.white,
              fontSize: 34,
              fontWeight: FontWeight.bold,
            ),
          ),
        ),
      ),

      back: Container(
        width: double.infinity,
        height: 350,

        decoration: BoxDecoration(
          color: Colors.orange,
          borderRadius: BorderRadius.circular(25),
        ),

        child: Padding(
          padding: const EdgeInsets.all(24),

          child: Column(
            mainAxisAlignment: MainAxisAlignment.center,
            children: [
              Text(
                flashcard.meaning,
                style: const TextStyle(
                  color: Colors.white,
                  fontSize: 28,
                  fontWeight: FontWeight.bold,
                ),
              ),

              const SizedBox(height: 20),

              Text(
                flashcard.example,
                textAlign: TextAlign.center,
                style: const TextStyle(color: Colors.white70, fontSize: 18),
              ),
            ],
          ),
        ),
      ),
    );
  }
}
