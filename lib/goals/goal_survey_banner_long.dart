import 'package:androidstudioprojects/goals/%20long_term_survey/long_term_survey_flow.dart';
import 'package:flutter/material.dart';

class GoalSurveyLong extends StatelessWidget {
  final bool isSurveyCompleted;
  final VoidCallback onStart;


  const GoalSurveyLong({
    super.key,
    required this.isSurveyCompleted,
    required this.onStart,
  });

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
            "Finde heraus, was du spezifisch in jedem Jahr ansparen musst & co. "
                "Das Ergebnis erscheint auf der MAP!",
            textAlign: TextAlign.center,
            style: TextStyle(color: Colors.white),
          ),

          const SizedBox(height: 15),
          ElevatedButton(
            style: ElevatedButton.styleFrom(
              backgroundColor: Colors.white,
              foregroundColor: const Color(0xFF825DDD),
              padding: const EdgeInsets.symmetric(horizontal: 30, vertical: 12),
              shape: RoundedRectangleBorder(
                borderRadius: BorderRadius.circular(10),
              ),
              elevation: 4,
            ),
            onPressed: () async {
              final result = await Navigator.push(
                context,
                MaterialPageRoute(
                  builder: (_) => LongTermSurveyFlow(
                    onFinish: () {
                      Navigator.pop(context, true);
                    },
                  ),
                ),
              );

              if (result == true) {}
            },
            child: const Text(
              "START",
              style: TextStyle(
                fontWeight: FontWeight.bold,
              ),
            ),
          )

        ],
      ),
    );
  }
}