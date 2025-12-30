import 'package:flutter/material.dart';
import 'package:new_app/widget/question_card.dart';

class ScoreboardScreen extends StatelessWidget {
  const ScoreboardScreen({super.key});

  @override
  Widget build(BuildContext context) {
    // Example usage: 3 correct answers out of 5
    const int currentScore = 3;
    const int totalQuestions = 5;

    return Scaffold(
      appBar: AppBar(title: const Text('Scoreboard Demo')),
      body: Column(
        children: [
          Center(
            child: Scoreboard(score: currentScore, totalQuestions: totalQuestions),
          ),
        ],
      ),
    );
  }
}

class Scoreboard extends StatelessWidget {
  final int score;
  final int totalQuestions;

  const Scoreboard({
    super.key,
    required this.score,
    required this.totalQuestions,
  });

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: const EdgeInsets.all(8.0),
      child: Row(
        mainAxisAlignment: MainAxisAlignment.center,
        children: [
          for (var i = 0; i < totalQuestions; i++)
            Icon(
              Icons.star,
              size: 50,
              color: score < i + 1
                  ? Colors.grey.shade400
                  : Colors.yellow.shade700,
            ),
        ],
      ),
    );
  }
}
