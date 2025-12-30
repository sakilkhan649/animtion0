// import 'package:flutter/material.dart';
// import 'Scoreboard.dart';
//
// void main() {
//   runApp(const MyApp());
// }
//
// class MyApp extends StatelessWidget {
//   const MyApp({super.key});
//
//   @override
//   Widget build(BuildContext context) {
//     return MaterialApp(
//       title: 'Scoreboard Demo',
//       home:  ScoreboardScreen(),
//       debugShowCheckedModeBanner: false,
//     );
//   }
// }

// import 'package:flutter/material.dart';
//
// void main() {
//   runApp( MaterialApp(
//     debugShowCheckedModeBanner: false,
//     home: ScoreboardScreen(),
//   ));
// }
//
// // -------------------- SCREEN --------------------
//
// class ScoreboardScreen extends StatelessWidget {
//   ScoreboardScreen({super.key});
//
//   final int currentScore = 3;
//   final int totalQuestions = 5;
//
//   final List<String> answers = ['Paris', 'London', 'Berlin', 'Rome'];
//   final int correctAnswer = 0;
//
//   void onTapped(int selectedIndex) {
//     print('Tapped: $selectedIndex');
//     // Implement your selection logic here
//   }
//
//   @override
//   Widget build(BuildContext context) {
//     return Scaffold(
//       appBar: AppBar(title: const Text('Scoreboard Demo')),
//       body: Column(
//         crossAxisAlignment: CrossAxisAlignment.stretch,
//         children: [
//           const SizedBox(height: 16),
//           Scoreboard(score: currentScore, totalQuestions: totalQuestions),
//           const SizedBox(height: 16),
//           const QuestionCard(question: 'What is the capital of France?'),
//           const SizedBox(height: 16),
//           AnswerGrid(
//             answers: answers,
//             correctAnswer: correctAnswer,
//             onTapped: onTapped,
//           ),
//         ],
//       ),
//     );
//   }
// }
//
// // -------------------- SCOREBOARD --------------------
//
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
//           Icon(
//             Icons.star,
//             size: 40,
//             color: score < i + 1
//                 ? Colors.grey.shade400
//                 : Colors.yellow.shade700,
//           ),
//       ],
//     );
//   }
// }
//
// // -------------------- QUESTION CARD --------------------
//
// class QuestionCard extends StatelessWidget {
//   final String? question;
//
//   const QuestionCard({required this.question, super.key});
//
//   @override
//   Widget build(BuildContext context) {
//     return AnimatedSwitcher(
//       duration: const Duration(milliseconds: 300),
//       switchInCurve: Curves.easeInCubic,
//       layoutBuilder: (currentChild, previousChildren) {
//         return Stack(
//           alignment: Alignment.topCenter,
//           children: [
//             ...previousChildren,
//             if (currentChild != null) currentChild,
//           ],
//         );
//       },
//       transitionBuilder: (child, animation) {
//         final curveAnimation =
//         CurvedAnimation(parent: animation, curve: Curves.easeInCubic);
//
//         final offsetAnimation = Tween<Offset>(
//           begin: const Offset(-0.1, 0.0),
//           end: Offset.zero,
//         ).animate(curveAnimation);
//
//         return FadeTransition(
//           opacity: curveAnimation,
//           child: SlideTransition(
//             position: offsetAnimation,
//             child: child,
//           ),
//         );
//       },
//       child: Card(
//         key: ValueKey(question),
//         elevation: 4,
//         margin: const EdgeInsets.all(16.0),
//         child: Padding(
//           padding: const EdgeInsets.all(24.0),
//           child: Text(
//             question ?? '',
//             style: Theme.of(context).textTheme.headlineSmall,
//             textAlign: TextAlign.center,
//           ),
//         ),
//       ),
//     );
//   }
// }
//
// // -------------------- ANSWER GRID --------------------
//
// class AnswerGrid extends StatelessWidget {
//   final List<String> answers;
//   final int correctAnswer;
//   final void Function(int) onTapped;
//
//   const AnswerGrid({
//     super.key,
//     required this.answers,
//     required this.correctAnswer,
//     required this.onTapped,
//   });
//
//   @override
//   Widget build(BuildContext context) {
//     return GridView.count(
//       shrinkWrap: true,
//       crossAxisCount: 2,
//       childAspectRatio: 5 / 2,
//       physics: const NeverScrollableScrollPhysics(),
//       children: List.generate(answers.length, (index) {
//         var color = Theme.of(context).colorScheme.primaryContainer;
//         if (correctAnswer == index) {
//           color = Theme.of(context).colorScheme.tertiaryContainer;
//         }
//
//         return CardFlipEffect(
//           duration: const Duration(milliseconds: 500),
//           child: Card.filled(
//             key: ValueKey(answers[index]),
//             color: color,
//             elevation: 2,
//             margin: const EdgeInsets.all(8),
//             clipBehavior: Clip.hardEdge,
//             child: InkWell(
//               onTap: () => onTapped(index),
//               child: Padding(
//                 padding: const EdgeInsets.all(16.0),
//                 child: Center(
//                   child: Text(
//                     answers.length > index ? answers[index] : '',
//                     style: Theme.of(context).textTheme.titleMedium,
//                     overflow: TextOverflow.clip,
//                   ),
//                 ),
//               ),
//             ),
//           ),
//         );
//       }),
//     );
//   }
// }
//
// // -------------------- CARD FLIP EFFECT --------------------
//
// class CardFlipEffect extends StatefulWidget {
//   final Widget child;
//   final Duration duration;
//
//   const CardFlipEffect({
//     super.key,
//     required this.child,
//     this.duration = const Duration(milliseconds: 300),
//   });
//
//   @override
//   State<CardFlipEffect> createState() => _CardFlipEffectState();
// }
//
// class _CardFlipEffectState extends State<CardFlipEffect>
//     with SingleTickerProviderStateMixin {
//   late final AnimationController _controller;
//   late final Animation<double> _flipAnimation;
//
//   @override
//   void initState() {
//     super.initState();
//     _controller = AnimationController(
//       vsync: this,
//       duration: widget.duration,
//     )..forward();
//
//     _flipAnimation = Tween<double>(begin: -1.0, end: 0.0).animate(
//       CurvedAnimation(parent: _controller, curve: Curves.easeInOut),
//     );
//   }
//
//   @override
//   void dispose() {
//     _controller.dispose();
//     super.dispose();
//   }
//
//   @override
//   Widget build(BuildContext context) {
//     return AnimatedBuilder(
//       animation: _flipAnimation,
//       builder: (context, child) {
//         return Transform(
//           alignment: Alignment.center,
//           transform: Matrix4.rotationY(_flipAnimation.value * 3.14),
//           child: widget.child,
//         );
//       },
//     );
//   }
// }


import 'dart:math' as math;
import 'package:flutter/material.dart';

void main() {
  runApp( MaterialApp(
    debugShowCheckedModeBanner: false,
    home: ScoreboardScreen(),
  ));
}

// -------------------- SCREEN --------------------

class ScoreboardScreen extends StatelessWidget {
   ScoreboardScreen({super.key});

  final int currentScore = 3;
  final int totalQuestions = 5;

  final List<String> answers = ['Paris', 'London', 'Berlin', 'Rome'];
  final int correctAnswer = 0;

  void onTapped(int selectedIndex) {
    print('Tapped: $selectedIndex');
    // Optional: handle tap logic
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text('Scoreboard Demo')),
      body: Column(
        crossAxisAlignment: CrossAxisAlignment.stretch,
        children: [
          const SizedBox(height: 16),
          Scoreboard(score: currentScore, totalQuestions: totalQuestions),
          const SizedBox(height: 16),
          const QuestionCard(question: 'What is the capital of France?'),
          const SizedBox(height: 16),
          AnswerGrid(
            answers: answers,
            correctAnswer: correctAnswer,
            onTapped: onTapped,
          ),
        ],
      ),
    );
  }
}

// -------------------- SCOREBOARD --------------------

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
    return Row(
      mainAxisAlignment: MainAxisAlignment.center,
      children: [
        for (var i = 0; i < totalQuestions; i++)
          Icon(
            Icons.star,
            size: 40,
            color: score < i + 1
                ? Colors.grey.shade400
                : Colors.yellow.shade700,
          ),
      ],
    );
  }
}

// -------------------- QUESTION CARD --------------------

class QuestionCard extends StatelessWidget {
  final String? question;

  const QuestionCard({required this.question, super.key});

  @override
  Widget build(BuildContext context) {
    return AnimatedSwitcher(
      duration: const Duration(milliseconds: 300),
      switchInCurve: Curves.easeInCubic,
      layoutBuilder: (currentChild, previousChildren) {
        return Stack(
          alignment: Alignment.topCenter,
          children: [
            ...previousChildren,
            if (currentChild != null) currentChild,
          ],
        );
      },
      transitionBuilder: (child, animation) {
        final curveAnimation =
        CurvedAnimation(parent: animation, curve: Curves.easeInCubic);

        final offsetAnimation = Tween<Offset>(
          begin: const Offset(-0.1, 0.0),
          end: Offset.zero,
        ).animate(curveAnimation);

        return FadeTransition(
          opacity: curveAnimation,
          child: SlideTransition(
            position: offsetAnimation,
            child: child,
          ),
        );
      },
      child: Card(
        key: ValueKey(question),
        elevation: 4,
        margin: const EdgeInsets.all(16.0),
        child: Padding(
          padding: const EdgeInsets.all(24.0),
          child: Text(
            question ?? '',
            style: Theme.of(context).textTheme.headlineSmall,
            textAlign: TextAlign.center,
          ),
        ),
      ),
    );
  }
}

// -------------------- ANSWER GRID --------------------

class AnswerGrid extends StatelessWidget {
  final List<String> answers;
  final int correctAnswer;
  final void Function(int) onTapped;

  const AnswerGrid({
    super.key,
    required this.answers,
    required this.correctAnswer,
    required this.onTapped,
  });

  @override
  Widget build(BuildContext context) {
    return GridView.count(
      shrinkWrap: true,
      crossAxisCount: 2,
      childAspectRatio: 5 / 2,
      physics: const NeverScrollableScrollPhysics(),
      children: List.generate(answers.length, (index) {
        var color = Theme.of(context).colorScheme.primaryContainer;
        if (correctAnswer == index) {
          color = Theme.of(context).colorScheme.tertiaryContainer;
        }

        return CardFlipEffect(
          duration: const Duration(milliseconds: 400),
          delayAmount: index.toDouble(), // ✨ delay per card
          child: Card.filled(
            key: ValueKey(answers[index]),
            color: color,
            elevation: 2,
            margin: const EdgeInsets.all(8),
            clipBehavior: Clip.hardEdge,
            child: InkWell(
              onTap: () => onTapped(index),
              child: Padding(
                padding: const EdgeInsets.all(16.0),
                child: Center(
                  child: Text(
                    answers[index],
                    style: Theme.of(context).textTheme.titleMedium,
                  ),
                ),
              ),
            ),
          ),
        );
      }),
    );
  }
}

// -------------------- CARD FLIP EFFECT (with delayAmount) --------------------

class CardFlipEffect extends StatefulWidget {
  final Widget child;
  final Duration duration;
  final double delayAmount;

  const CardFlipEffect({
    super.key,
    required this.child,
    this.duration = const Duration(milliseconds: 300),
    this.delayAmount = 0.0,
  });

  @override
  State<CardFlipEffect> createState() => _CardFlipEffectState();
}

class _CardFlipEffectState extends State<CardFlipEffect>
    with SingleTickerProviderStateMixin {
  late final AnimationController _animationController;
  late final Animation<double> _animationWithDelay;
  Widget? _previousChild;

  @override
  void initState() {
    super.initState();

    _animationController = AnimationController(
      vsync: this,
      duration: widget.duration * (widget.delayAmount + 1),
    )..forward();

    _animationController.addListener(() {
      if (_animationController.value == 1) {
        _animationController.reset();
      }
    });

    _animationWithDelay = TweenSequence<double>([
      if (widget.delayAmount > 0)
        TweenSequenceItem(
          tween: ConstantTween<double>(0.0),
          weight: widget.delayAmount,
        ),
      TweenSequenceItem(
        tween: Tween(begin: 0.0, end: 1.0),
        weight: 1.0,
      ),
    ]).animate(_animationController);
  }

  @override
  void didUpdateWidget(CardFlipEffect oldWidget) {
    super.didUpdateWidget(oldWidget);
    if (widget.child.key != oldWidget.child.key) {
      _previousChild = oldWidget.child;
      _animationController.forward(from: 0.0);
    }
  }

  @override
  void dispose() {
    _animationController.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return AnimatedBuilder(
      animation: _animationWithDelay,
      builder: (context, child) {
        final value = _animationWithDelay.value;
        final isFront = value < 0.5;

        return Transform(
          alignment: Alignment.center,
          transform: Matrix4.identity()
            ..rotateX(value * math.pi),
          child: _animationController.isAnimating
              ? isFront
              ? _previousChild
              : Transform(
            transform: Matrix4.rotationX(math.pi),
            alignment: Alignment.center,
            child: child,
          )
              : child,
        );
      },
      child: widget.child,
    );
  }
}
