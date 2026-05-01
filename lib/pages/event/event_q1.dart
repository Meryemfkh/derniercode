import 'package:flutter/material.dart';
import '../../widgets/quiz_layout.dart';

class EventQ1 extends StatefulWidget {
  const EventQ1({super.key});

  @override
  State<EventQ1> createState() => _EventQ1State();
}

class _EventQ1State extends State<EventQ1> {
  String? selectedOption;

  @override
  Widget build(BuildContext context) {
    return QuizLayout(
      question: 'Dans quel contexte souhaitez-vous utiliser ce parfum ?',
      options: const [
        'Quotidien',
        'Travail',
        'Mariage',
        'Soirée',
      ],
      selectedOption: selectedOption,
      onSelect: (option) => setState(() => selectedOption = option),
      onBackRoute: '/category',
      onNextRoute: '/event/2',

      category: 'event',
    );
  }
}
