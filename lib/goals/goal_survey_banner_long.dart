import 'package:androidstudioprojects/goals/%20long_term_survey/long_term_survey_flow.dart';
import 'package:flutter/material.dart';

class GoalSurveyLong extends StatelessWidget {
  const GoalSurveyLong({super.key});

  @override
  Widget build(BuildContext context) {
    return Container(
      padding: const EdgeInsets.all(20),
      decoration: BoxDecoration(
        color: const Color(0xFF825DDD),
        borderRadius: BorderRadius.circular(12),
      ),
      child: Column(
        children: [
          const Text(
            "Finde heraus, was du spezifisch in jedem Jahr ansparen musst & co. Das Ergebnis hier erschein auf der MAP!",
            textAlign: TextAlign.center,
            style: TextStyle(color: Colors.white),
          ),
          const SizedBox(height: 15),
          ElevatedButton(
            onPressed: () {
              Navigator.push(
                context,
                MaterialPageRoute(
                  builder: (_) => const LongTermSurveyFlow(),
                ),
              );
            },
            child: const Text("START"),
          )
        ],
      ),
    );
  }
}