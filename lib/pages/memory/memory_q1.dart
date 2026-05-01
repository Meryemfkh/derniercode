import 'package:flutter/material.dart';
import '../../widgets/quiz_layout.dart';

class MemoryQ1 extends StatefulWidget {
  const MemoryQ1({super.key});

  @override
  State<MemoryQ1> createState() => _MemoryQ1State();
}

class _MemoryQ1State extends State<MemoryQ1> {
  String? selectedOption;

  @override
  Widget build(BuildContext context) {
    return QuizLayout(
      question: "Dans quel endroit ce souvenir a t'il laissé son empreinte ?",
      options: const [
        'Mer',
        'Montagne',
        'Maison',
        'Jardin',
        'Autre',
      ],
      selectedOption: selectedOption,
      onSelect: (option) => setState(() => selectedOption = option),
      onBackRoute: '/category',
      onNextRoute: '/memory/4',
      category: 'memory',
    );
  }
}
