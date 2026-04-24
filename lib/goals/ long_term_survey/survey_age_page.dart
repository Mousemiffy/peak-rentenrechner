import 'package:flutter/material.dart';

class SurveyAgePage extends StatelessWidget {

  final TextEditingController currentAge;
  final TextEditingController futureAge;

  final Function(int currentAge, int targetAge) onNext;

  const SurveyAgePage({
    super.key,
    required this.currentAge,
    required this.futureAge,
    required this.onNext,
  });

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: const EdgeInsets.all(30),
      child: Column(
        children: [

          const Text(
            "Age Planning",
            style: TextStyle(fontSize: 24, fontWeight: FontWeight.bold),
          ),

          const SizedBox(height: 30),

          const Text(
            "Was ist dein Alter?",
            style: TextStyle(fontSize: 15),
          ),

          const SizedBox(height: 30),

          TextField(
            controller: currentAge,
            keyboardType: TextInputType.number,
            decoration: const InputDecoration(
              labelText: "Alter",
              border: OutlineInputBorder(),
            ),
          ),

          const SizedBox(height: 20),
          const Text(
            "Wie alt bist du in dem Jahr, in welchem du einen bestimmten Betrag an Ersparnissen besitzen möchtest?\n Achte darauf, dass du ein Alter angibst, vor welchem du regelmäßig Geld verdienst. Zum Beispiel wenn du planst, mit 65 Jahren in die Rente zu gehen, solltest du nur 80 angeben, falls du z.B deinen Traum als Bäcker wieder zum Leben erweckst. D.h, du verdienst immer noch Geld.",
            style: TextStyle(fontSize: 15),
          ),

          const SizedBox(height: 30),
          TextField(
            controller: futureAge,
            keyboardType: TextInputType.number,
            decoration: const InputDecoration(
              labelText: "Alter bei Target Wealth",
              border: OutlineInputBorder(),
            ),
          ),

          const Spacer(),

          ElevatedButton(
            onPressed: () {
              final age = int.tryParse(currentAge.text) ?? 0;
              final target = int.tryParse(futureAge.text) ?? 0;

              onNext(age, target);
            },
            child: const Text("Next"),
          )

        ],
      ),
    );
  }
}