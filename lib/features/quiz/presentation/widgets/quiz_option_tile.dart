import 'package:flutter/material.dart';

class QuizOptionTile extends StatelessWidget {
  final String option;
  final VoidCallback onTap;

  const QuizOptionTile({super.key, required this.option, required this.onTap});

  @override
  Widget build(BuildContext context) {
    return GestureDetector(
      onTap: onTap,

      child: Container(
        width: double.infinity,
        margin: const EdgeInsets.only(bottom: 16),

        padding: const EdgeInsets.all(18),

        decoration: BoxDecoration(
          color: Colors.indigo,
          borderRadius: BorderRadius.circular(18),
        ),

        child: Text(
          option,
          style: const TextStyle(color: Colors.white, fontSize: 18),
        ),
      ),
    );
  }
}
