import 'package:flutter/material.dart';
import '../../widgets/quiz_layout.dart';

class MemoryNegative extends StatefulWidget {
  const MemoryNegative({super.key});

  @override
  State<MemoryNegative> createState() => _MemoryNegativeState();
}

class _MemoryNegativeState extends State<MemoryNegative> {
  String? selectedOption;

  @override
  Widget build(BuildContext context) {
    return QuizLayout(
      question: 'Quelle émotion ressentez-vous quand vous pensez à ce moment ?',
      options: const [
        'Tristesse',
        'Colère',
        'Peur',
      ],
      selectedOption: selectedOption,
      onSelect: (option) => setState(() => selectedOption = option),
      onBackRoute: '/memory/2',
      onNextRoute: '/complete',
      category: 'memory',
    );
  }
}
