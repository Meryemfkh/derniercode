import 'package:flutter/material.dart';
import '../../widgets/quiz_layout.dart';

class MoodQ3 extends StatefulWidget {
  const MoodQ3({super.key});

  @override
  State<MoodQ3> createState() => _MoodQ3State();
}

class _MoodQ3State extends State<MoodQ3> {
  String? selectedOption;

  @override
  Widget build(BuildContext context) {
    return QuizLayout(
      question: 'Que souhaitez-vous que le parfum vous apporte ?',
      options: const [
        'Plus de confiance',
        'De la sérénité',
        "Un regain d'énergie",
        'Une sensation de chaleur',
        "Plus d'attraction",
      ],
      selectedOption: selectedOption,
      onSelect: (option) => setState(() => selectedOption = option),
      onBackRoute: '/mood/2',
      onNextRoute: '/mood/4',
      category: 'mood',
    );
  }
}
