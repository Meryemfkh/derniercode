import 'package:flutter/material.dart';
import '../../widgets/quiz_layout.dart';

class PersonalityQ4 extends StatefulWidget {
  const PersonalityQ4({super.key});

  @override
  State<PersonalityQ4> createState() => _PersonalityQ4State();
}

class _PersonalityQ4State extends State<PersonalityQ4> {
  String? selectedOption;

  @override
  Widget build(BuildContext context) {
    return QuizLayout(
      question: 'Comment votre entourage vous perçoit-il généralement ?',
      options: const [
        'Calme',
        'coquette',
        'Sociable',
        'Mystérieuse',
        'Élégante',
        'Adventurieuse',
      ],
      selectedOption: selectedOption,
      onSelect: (option) => setState(() => selectedOption = option),
      onBackRoute: '/personality/3',
      onNextRoute: '/complete',

       category: 'personality',
    );
  }
}
