import 'package:flutter/material.dart';
import '../../widgets/quiz_layout.dart';

class PersonalityQ3 extends StatefulWidget {
  const PersonalityQ3({super.key});

  @override
  State<PersonalityQ3> createState() => _PersonalityQ3State();
}

class _PersonalityQ3State extends State<PersonalityQ3> {
  String? selectedOption;

  @override
  Widget build(BuildContext context) {
    return QuizLayout(
      question: "Le parfum se distingue selon chaque saison de l'année ,quelle est celle que vous préférez ?"  ,
      options: const [
        'été',
        'Printemps',
        'Automne',
        'Hiver'
      ],
      selectedOption: selectedOption,
      onSelect: (option) => setState(() => selectedOption = option),
      onBackRoute: '/personality/2',
      onNextRoute: '/personality/4',

       category: 'personality',
    );
  }
}
