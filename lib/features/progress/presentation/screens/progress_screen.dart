import 'package:flutter/material.dart';
import 'package:provider/provider.dart';

import '../provider/progress_provider.dart';
import '../widgets/stat_card.dart';

class ProgressScreen extends StatefulWidget {
  const ProgressScreen({super.key});

  @override
  State<ProgressScreen> createState() => _ProgressScreenState();
}

class _ProgressScreenState extends State<ProgressScreen> {
  @override
  void initState() {
    super.initState();

    Future.microtask(() {
      Provider.of<ProgressProvider>(context, listen: false).loadProgress();
    });
  }

  @override
  Widget build(BuildContext context) {
    final provider = Provider.of<ProgressProvider>(context);

    return Scaffold(
      appBar: AppBar(title: const Text("My Progress")),

      body: Padding(
        padding: const EdgeInsets.all(20),

        child: SingleChildScrollView(
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              const Text(
                "Learning Analytics",
                style: TextStyle(fontSize: 30, fontWeight: FontWeight.bold),
              ),

              const SizedBox(height: 30),

              Row(
                children: [
                  StatCard(
                    title: "Learned Words",
                    value: provider.learnedWords.toString(),
                    icon: Icons.school,
                  ),

                  StatCard(
                    title: "Daily Streak",
                    value: provider.dailyStreak.toString(),
                    icon: Icons.local_fire_department,
                  ),
                ],
              ),

              Row(
                children: [
                  StatCard(
                    title: "Quiz Attempts",
                    value: provider.quizScores.length.toString(),
                    icon: Icons.quiz,
                  ),

                  StatCard(
                    title: "Average Score",
                    value: provider.averageScore.toStringAsFixed(1),
                    icon: Icons.bar_chart,
                  ),
                ],
              ),

              const SizedBox(height: 40),

              const Text(
                "Quiz History",
                style: TextStyle(fontSize: 24, fontWeight: FontWeight.bold),
              ),

              const SizedBox(height: 20),
              const SizedBox(height: 40),

              Container(
                padding: const EdgeInsets.all(20),

                decoration: BoxDecoration(
                  color: Colors.indigo,
                  borderRadius: BorderRadius.circular(20),
                ),

                child: const Row(
                  children: [
                    Icon(Icons.cloud_done, color: Colors.white, size: 40),

                    SizedBox(width: 20),

                    Expanded(
                      child: Text(
                        "Your learning progress is synced securely with Firebase Cloud.",
                        style: TextStyle(color: Colors.white, fontSize: 16),
                      ),
                    ),
                  ],
                ),
              ),

              ...provider.quizScores.map(
                (score) => Container(
                  margin: const EdgeInsets.only(bottom: 15),

                  padding: const EdgeInsets.all(18),

                  decoration: BoxDecoration(
                    color: Colors.indigo.withOpacity(0.08),

                    borderRadius: BorderRadius.circular(18),
                  ),

                  child: Row(
                    mainAxisAlignment: MainAxisAlignment.spaceBetween,

                    children: [
                      const Text(
                        "Quiz Completed",
                        style: TextStyle(fontSize: 16),
                      ),

                      Text(
                        "$score Points",
                        style: const TextStyle(
                          fontWeight: FontWeight.bold,
                          color: Colors.indigo,
                        ),
                      ),
                    ],
                  ),
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }
}
