import 'package:flutter/material.dart';
import '../../widgets/quiz_layout.dart';

class MoodQ2 extends StatefulWidget {
  const MoodQ2({super.key});

  @override
  State<MoodQ2> createState() => _MoodQ2State();
}

class _MoodQ2State extends State<MoodQ2> {
  String? selectedOption;

  @override
  Widget build(BuildContext context) {
    return QuizLayout(
      question: "Votre niveau d'énergie actuellement :",
      options: const [
        'Très faible',
        'Faible',
        'Moyen',
        'Élevée',
        'Très élevée',
      ],
      selectedOption: selectedOption,
      onSelect: (option) => setState(() => selectedOption = option),
      onBackRoute: '/mood/1',
      onNextRoute: '/mood/3',
      category: 'mood',
    );
  }
}
