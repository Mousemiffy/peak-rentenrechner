import 'package:flutter/material.dart';

class SurveyTargetPage extends StatelessWidget {

  final TextEditingController targetWealth;

  final VoidCallback onFinalise;
  final VoidCallback onBack;

  const SurveyTargetPage({
    super.key,
    required this.targetWealth,
    required this.onFinalise,
    required this.onBack,
  });

  @override
  Widget build(BuildContext context) {

    return Padding(
      padding: const EdgeInsets.all(30),
      child: Column(
        children: [

          const Text(
            "Wealth Target",
            style: TextStyle(
              fontSize: 24,
              fontWeight: FontWeight.bold,
            ),
          ),

          const SizedBox(height: 30),

          const Text(
            "Wie hoch sollen deine Rücklagen final sein? Gebe an, wie viel Geld du in deinem finalem Jahr in dieser Berechnung im Besitz haben möchtest.",
          ),

          const SizedBox(height: 15),

          TextField(
            controller: targetWealth,
            keyboardType: TextInputType.number,
            decoration: const InputDecoration(
              labelText: "Zielbetrag an Rücklagen",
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
                onPressed: onFinalise,
                child: const Text("Finalisieren & Berechnen"),
              ),

            ],
          )

        ],
      ),
    );
  }
}