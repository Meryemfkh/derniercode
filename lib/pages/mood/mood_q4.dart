import 'package:flutter/material.dart';
import '../../widgets/quiz_layout.dart';

class MoodQ4 extends StatefulWidget {
  const MoodQ4({super.key});

  @override
  State<MoodQ4> createState() => _MoodQ4State();
}

class _MoodQ4State extends State<MoodQ4> {
  String? selectedOption;

  @override
  Widget build(BuildContext context) {
    return QuizLayout(
      question: ' Préférez-vous actuellement des senteurs :',
      options: const [
        'Fraîches et légères',
        'Chaudes et douces',
        'Fortes et audacieuses',
        'Sucrées et réconfortantes',
        'Naturelles et vertes'
      ],
      selectedOption: selectedOption,
      onSelect: (option) => setState(() => selectedOption = option),
      onBackRoute: '/mood/3',
      onNextRoute: '/complete',
      category: 'mood',
    );
  }
}
