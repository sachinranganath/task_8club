import 'package:flutter/material.dart';

class QuestionWidget extends StatelessWidget {
  final String question;
  final int questionNumber;

  const QuestionWidget({
    super.key,
    required this.question,
    required this.questionNumber,
  });

  @override
  Widget build(BuildContext context) {
    return Column(
      mainAxisSize: MainAxisSize.min,
      crossAxisAlignment: CrossAxisAlignment.stretch,
      children: [
        Text('0$questionNumber', style: TextTheme.of(context).bodyLarge),
        Text(question, style: TextTheme.of(context).headlineMedium),
      ],
    );
  }
}
