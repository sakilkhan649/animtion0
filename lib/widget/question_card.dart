import 'package:flutter/material.dart';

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
        key: ValueKey(question), // VERY important for AnimatedSwitcher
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
