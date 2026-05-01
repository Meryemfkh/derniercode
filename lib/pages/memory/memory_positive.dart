import 'package:flutter/material.dart';
import '../../widgets/quiz_layout.dart';

class MemoryPositive extends StatefulWidget {
  const MemoryPositive({super.key});

  @override
  State<MemoryPositive> createState() => _MemoryPositiveState();
}

class _MemoryPositiveState extends State<MemoryPositive> {
  String? selectedOption;

  @override
  Widget build(BuildContext context) {
    return QuizLayout(
      question: 'Quelle émotion ressentez-vous quand vous pensez à ce moment ?',
      options: const [
        'Joie',
        'Surprise',
        'Confiance',
        'fièrté',
      ],
      selectedOption: selectedOption,
      onSelect: (option) => setState(() => selectedOption = option),
      onBackRoute: '/memory/2',
      onNextRoute: '/complete',
      category: 'memory',
    );
  }
}
