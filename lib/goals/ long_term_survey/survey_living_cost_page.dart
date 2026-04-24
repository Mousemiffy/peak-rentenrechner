import 'package:flutter/material.dart';

class SurveyLivingPage extends StatelessWidget {

  final TextEditingController livingCost;
  final Function(double livingCost) onNext;
  final VoidCallback onBack;

  const SurveyLivingPage({
    super.key,
    required this.livingCost,
    required this.onNext,
    required this.onBack,
  });

  @override
  Widget build(BuildContext context) {

    return Padding(
      padding: const EdgeInsets.all(30),
      child: Column(
        children: [

          const Text(
            "Wachstum von Lebensunterhaltskosten",
            style: TextStyle(
              fontSize: 24,
              fontWeight: FontWeight.bold,
            ),
          ),

          const SizedBox(height: 30),

          const Text(
            "Um wie viel glaubst du, steigen deine Lebensunterhaltskosten jedes Jahr? (%)\n \n Bedenke auch, ob du nächstes Jahr mehr für Luxus & co. ausgeben könntest.\n"
                "Durchschnittlich machen Lebensunterhaltskosten ein Viertel des Nettoeinkommens aus.\n\n Es wird für 2026 geschätzt, dass Kosten 3-4% steigen werden, wobei man zusätzlich noch bedenken muss, dass man mit dem Alter mehr ausgibt.",
          ),

          const SizedBox(height: 15),

          TextField(
            controller: livingCost,
            keyboardType: TextInputType.number,
            decoration: const InputDecoration(
              labelText: "Wachtumsrate der Lebensunterhaltskosten (%)",
              border: OutlineInputBorder(),
            ),
          ),

          const Spacer(),

          Row(
            mainAxisAlignment: MainAxisAlignment.spaceBetween,
            children: [

              TextButton(
                onPressed: onBack,
                child: const Text("Zurück"),
              ),

              ElevatedButton(
                onPressed: () {

                  final value =
                      double.tryParse(livingCost.text) ?? 0;

                  onNext(value);
                },
                child: const Text("Weiter"),
              ),

            ],
          )

        ],
      ),
    );
  }
}