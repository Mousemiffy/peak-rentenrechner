import 'package:flutter/material.dart';

class SurveyIncomePage extends StatelessWidget {

  final TextEditingController income;
  final TextEditingController expenses;
  final TextEditingController debts;

  final Function(double income, double expenses, double debts) onNext;
  final VoidCallback onBack;

  const SurveyIncomePage({
    super.key,
    required this.income,
    required this.expenses,
    required this.debts,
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
            "Savings: Alles über deine jetzigen Finanzen",
            style: TextStyle(fontSize: 24, fontWeight: FontWeight.bold),
          ),

          const Text(
            "Wie hoch ist dein Einkommen?",
            style: TextStyle(fontSize: 15),
          ),

          const SizedBox(height: 30),

          TextField(
            controller: income,
            keyboardType: TextInputType.number,
            decoration: const InputDecoration(
              labelText: "Einkommen (jährlich)",
              border: OutlineInputBorder(),
            ),
          ),

          const SizedBox(height: 20),

          TextField(
            controller: expenses,
            keyboardType: TextInputType.number,
            decoration: const InputDecoration(
              labelText: "Lebensunterhaltskosten (jährlich)",
              border: OutlineInputBorder(),
            ),
          ),

          const SizedBox(height: 20),
          const Text(
            "Hast du momentan Schulden? Wenn ja, gebe unten ein, wie hoch sie sind.",
            style: TextStyle(fontSize: 15),
          ),

          TextField(
            controller: debts,
            keyboardType: TextInputType.number,
            decoration: const InputDecoration(
              labelText: "Schulden (optional)",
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

                  final incomeValue =
                      double.tryParse(income.text) ?? 0;

                  final expenseValue =
                      double.tryParse(expenses.text) ?? 0;

                  final debtValue =
                      double.tryParse(debts.text) ?? 0;

                  onNext(incomeValue, expenseValue, debtValue);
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