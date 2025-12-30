// import 'package:flutter/material.dart';
//
// void main() {
//   runApp(const MaterialApp(
//     debugShowCheckedModeBanner: false,
//     home: ScoreboardScreen(),
//   ));
// }
//
// /// This is your ViewModel (Model class)
// class QuizViewModel {
//   final int score;
//   final int totalQuestions;
//
//   QuizViewModel({
//     required this.score,
//     required this.totalQuestions,
//   });
// }
//
// /// Your main screen
// class ScoreboardScreen extends StatelessWidget {
//   const ScoreboardScreen({super.key});
//
//   @override
//   Widget build(BuildContext context) {
//     final quizViewModel = QuizViewModel(score: 3, totalQuestions: 5);
//
//     return Scaffold(
//       appBar: AppBar(title: const Text('Scoreboard Demo')),
//       body: Center(
//         child: StatusBar(viewModel: quizViewModel),
//       ),
//     );
//   }
// }
//
// /// Status bar showing Scoreboard
// class StatusBar extends StatelessWidget {
//   final QuizViewModel viewModel;
//
//   const StatusBar({required this.viewModel, super.key});
//
//   @override
//   Widget build(BuildContext context) {
//     return Card(
//       elevation: 4,
//       margin: const EdgeInsets.all(16),
//       child: Padding(
//         padding: const EdgeInsets.all(12.0),
//         child: Row(
//           mainAxisAlignment: MainAxisAlignment.spaceAround,
//           children: [
//             Scoreboard(
//               score: viewModel.score,
//               totalQuestions: viewModel.totalQuestions,
//             ),
//           ],
//         ),
//       ),
//     );
//   }
// }
//
// /// Scoreboard that shows animated stars
// class Scoreboard extends StatelessWidget {
//   final int score;
//   final int totalQuestions;
//
//   const Scoreboard({
//     super.key,
//     required this.score,
//     required this.totalQuestions,
//   });
//
//   @override
//   Widget build(BuildContext context) {
//     return Row(
//       mainAxisAlignment: MainAxisAlignment.center,
//       children: [
//         for (var i = 0; i < totalQuestions; i++)
//           AnimatedStar(isActive: score > i),
//       ],
//     );
//   }
// }
//
// /// Animated star widget
// class AnimatedStar extends StatelessWidget {
//   final bool isActive;
//   final Duration _duration = const Duration(milliseconds: 1000);
//   final Color _deactivatedColor = Colors.grey;
//   final Color _activatedColor = Colors.yellow.shade700;
//   final Curve _curve = Curves.elasticOut;
//
//   AnimatedStar({super.key, required this.isActive});
//
//   @override
//   Widget build(BuildContext context) {
//     return AnimatedScale(
//       scale: isActive ? 1.0 : 0.5,
//       curve: _curve,
//       duration: _duration,
//       child: TweenAnimationBuilder(
//         curve: _curve,
//         duration: _duration,
//         tween: ColorTween(
//           begin: _deactivatedColor,
//           end: isActive ? _activatedColor : _deactivatedColor,
//         ),
//         builder: (context, value, child) {
//           return Icon(Icons.star, size: 50, color: value);
//         },
//       ),
//     );
//   }
// }
