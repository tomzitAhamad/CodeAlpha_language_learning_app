import 'package:flutter/material.dart';
import 'package:provider/provider.dart';

import '../provider/flashcard_provider.dart';
import '../widgets/flashcard_widget.dart';

class FlashcardScreen extends StatefulWidget {
  const FlashcardScreen({super.key});

  @override
  State<FlashcardScreen> createState() => _FlashcardScreenState();
}

class _FlashcardScreenState extends State<FlashcardScreen> {
  @override
  void initState() {
    super.initState();

    Future.microtask(() {
      Provider.of<FlashcardProvider>(context, listen: false).loadFlashcards();
    });
  }

  @override
  Widget build(BuildContext context) {
    final provider = Provider.of<FlashcardProvider>(context);

    if (provider.flashcards.isEmpty) {
      return const Scaffold(body: Center(child: CircularProgressIndicator()));
    }

    final flashcard = provider.currentFlashcard;

    return Scaffold(
      appBar: AppBar(title: const Text("Flashcards")),

      body: Padding(
        padding: const EdgeInsets.all(20),

        child: Column(
          children: [
            const SizedBox(height: 20),

            FlashcardWidget(flashcard: flashcard),

            const SizedBox(height: 30),

            Text(
              "Card ${provider.currentIndex + 1} of ${provider.flashcards.length}",
            ),

            const SizedBox(height: 30),

            Row(
              mainAxisAlignment: MainAxisAlignment.spaceBetween,
              children: [
                ElevatedButton(
                  onPressed: provider.previousCard,

                  child: const Text("Previous"),
                ),

                ElevatedButton(
                  onPressed: () {
                    provider.markAsLearned(flashcard.word);

                    ScaffoldMessenger.of(context).showSnackBar(
                      const SnackBar(content: Text("Marked as learned")),
                    );
                  },

                  child: Text(
                    provider.isLearned(flashcard.word)
                        ? "Learned"
                        : "Mark Learned",
                  ),
                ),

                ElevatedButton(
                  onPressed: provider.nextCard,

                  child: const Text("Next"),
                ),
              ],
            ),
          ],
        ),
      ),
    );
  }
}
