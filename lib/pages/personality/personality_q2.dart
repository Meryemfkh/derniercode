import 'package:flutter/material.dart';
import '../../widgets/quiz_layout.dart';

class PersonalityQ2 extends StatefulWidget {
  const PersonalityQ2({super.key});

  @override
  State<PersonalityQ2> createState() => _PersonalityQ2State();
}

class _PersonalityQ2State extends State<PersonalityQ2> {
  String? selectedOption;

  @override
  Widget build(BuildContext context) {
    return QuizLayout(
      question: "Avez-vous l'habitude d'exprimer facilement vos émotions ?",
      options: const [
        'Oui',
        'Non',
        'Seulement avec les proches',
      ],
      selectedOption: selectedOption,
      onSelect: (option) => setState(() => selectedOption = option),
      onBackRoute: '/personality/1',
      onNextRoute: '/personality/3',

       category: 'personality',
    );
  }
}
