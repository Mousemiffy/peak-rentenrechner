import 'package:flutter/material.dart';

class SurveySalaryPage extends StatelessWidget {

  final TextEditingController salaryTarget;
  final Function(double salaryTarget) onNext;
  final VoidCallback onBack;

  const SurveySalaryPage({
    super.key,
    required this.salaryTarget,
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
            "Salary Growth",
            style: TextStyle(
              fontSize: 24,
              fontWeight: FontWeight.bold,
            ),
          ),

          const SizedBox(height: 30),

          const Text(
            "Was für ein jährliches Einkommen strebst du final an?",
          ),

          const SizedBox(height: 15),
          const Text("Durchschnittlich verdienen Menschen ab 65 65.028EUR. Tendenziell steigt Gehalt mmit Alter und Erfahrung. Deshalb, denke dir, wie viel du etwa jährlich vor der Rente verdienen willst. Alternativ könntest du auch dein eigenes Business in der Rente starten. Gebe hierfür ein, was dein Zieleinkommen im Jahr ist."),
          TextField(
            controller: salaryTarget,
            keyboardType: TextInputType.number,
            decoration: const InputDecoration(
              labelText: "Jahreseinkommensziel",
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
                      double.tryParse(salaryTarget.text) ?? 0;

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