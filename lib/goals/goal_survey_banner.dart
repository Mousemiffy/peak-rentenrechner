import 'package:flutter/material.dart';
import 'short-term-survey/goal_survey_flow.dart';

class GoalSurveyBanner extends StatelessWidget {
  const GoalSurveyBanner({super.key});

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
            "Finde dein finanzielles Ziel heraus: Berechne Finanzen, um deinen Traum zu verwirklichen!",
            textAlign: TextAlign.center,
            style: TextStyle(color: Colors.white),
          ),
          const SizedBox(height: 15),
          ElevatedButton(
            onPressed: () {
              Navigator.push(
                context,
                MaterialPageRoute(
                  builder: (_) => const GoalSurveyFlow(),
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