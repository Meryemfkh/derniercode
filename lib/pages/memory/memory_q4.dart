import 'package:flutter/material.dart';
import '../../widgets/quiz_layout.dart';

class MemoryQ4 extends StatefulWidget {
  const MemoryQ4({super.key});

  @override
  State<MemoryQ4> createState() => _MemoryQ4State();
}

class _MemoryQ4State extends State<MemoryQ4> {
  String? selectedOption;

  @override
  Widget build(BuildContext context) {
    return QuizLayout(
      question: 'Quel parfum vous ferait revivre ce moment ? un parfum :',
      options: const [
        ' doux et floral',
        ' intense et envoûtant',
         
      ],
      selectedOption: selectedOption,
      onSelect: (option) => setState(() => selectedOption = option),
      onBackRoute: '/memory/1',
      onNextRoute: '/memory/2',
      category: 'memory',
    );
  }
}
