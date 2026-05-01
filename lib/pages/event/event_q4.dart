import 'package:flutter/material.dart';
import '../../widgets/quiz_layout.dart';

class EventQ4 extends StatefulWidget {
  const EventQ4({super.key});

  @override
  State<EventQ4> createState() => _EventQ4State();
}

class _EventQ4State extends State<EventQ4> {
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
      onBackRoute: '/event/3',
      onNextRoute: '/complete',
      category: 'event',
    );
  } 
}
