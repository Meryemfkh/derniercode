import 'package:flutter/material.dart';
import '../../widgets/quiz_layout.dart';
 

class PersonalityQ1 extends StatefulWidget {
  const PersonalityQ1({super.key});

  @override
  State<PersonalityQ1> createState() => _PersonalityQ1State();
}

class _PersonalityQ1State extends State<PersonalityQ1> {
  String? selectedOption;

  @override
  Widget build(BuildContext context) {
    return QuizLayout(
  question: 'Après une longue journée, préférez-vous ?',
  options: const [
    'Rester seule',
    'Sortir avec des amies',
  ],
  selectedOption: selectedOption,
  onSelect: (option) => setState(() => selectedOption = option),
  onBackRoute: '/category',
  onNextRoute: '/personality/2',

  category: 'personality', // 🔥 AJOUT
);
  }
}
