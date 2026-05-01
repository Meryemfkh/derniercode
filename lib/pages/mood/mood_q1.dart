import 'package:flutter/material.dart';
import '../../widgets/quiz_layout.dart';

class MoodQ1 extends StatefulWidget {
  const MoodQ1({super.key});

  @override
  State<MoodQ1> createState() => _MoodQ1State();
}

class _MoodQ1State extends State<MoodQ1> {
  String? selectedOption;

  @override
  Widget build(BuildContext context) {
    return QuizLayout(
      question: 'Comment décrivez-vous votre état actuel ?',
      options: const [
        'Heureuse / Optimiste',
        'Calme / Détendue',
        'Stressée / Anxieuse',
        'Triste / Faible énergie',
        'Enthousiaste / Dynamique',
        'Romantique',
      ],
      selectedOption: selectedOption,
      onSelect: (option) => setState(() => selectedOption = option),
      onBackRoute: '/category',
      onNextRoute: '/mood/2',
      category: 'mood',
    );
  }
}
