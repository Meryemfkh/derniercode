import 'package:flutter/material.dart';
import '../../widgets/quiz_layout.dart';

class EventQ2 extends StatefulWidget {
  const EventQ2({super.key});

  @override
  State<EventQ2> createState() => _EventQ2State();
}

class _EventQ2State extends State<EventQ2> {
  String? selectedOption;

  @override
  Widget build(BuildContext context) {
    return QuizLayout(
      question: 'Préférez-vous actuellement des senteurs :',
      options: const [
        'Fraîs et légèrs',
        'Chauds et doucs',
        'Forts et audacieus',
        'Sucrés et réconfortants',
        'Naturels et verts',
      ],
      selectedOption: selectedOption,
      onSelect: (option) => setState(() => selectedOption = option),
      onBackRoute: '/event/1',
      onNextRoute: '/event/3',
      category: 'event',
    );
  }
}
