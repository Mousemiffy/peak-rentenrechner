import 'package:flutter/material.dart';
import '../../long_term_finance/long_term_input.dart';

class InvestmentInput {
  final TextEditingController amount = TextEditingController();
  final TextEditingController returnRate = TextEditingController();
  String risk = "safe";
}

class SurveyInvestmentsPage extends StatefulWidget {

  final List<InvestmentInput> investments;
  final Function(List<InvestmentSource>) onNext;
  final VoidCallback onBack;

  const SurveyInvestmentsPage({
    super.key,
    required this.investments,
    required this.onNext,
    required this.onBack,
  });

  @override
  State<SurveyInvestmentsPage> createState() => _SurveyInvestmentsPageState();
}

class _SurveyInvestmentsPageState extends State<SurveyInvestmentsPage> {

  void addInvestment() {
    setState(() {
      widget.investments.add(InvestmentInput());
    });
  }

  Widget investmentCard(InvestmentInput inv, int index) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [

        Text(
          "Investment Source ${index + 1}",
          style: const TextStyle(
            fontWeight: FontWeight.bold,
            fontSize: 16,
          ),
        ),

        const SizedBox(height: 10),

        TextField(
          controller: inv.amount,
          keyboardType: TextInputType.number,
          decoration: const InputDecoration(
            labelText: "Betrag",
            border: OutlineInputBorder(),
          ),
        ),

        const SizedBox(height: 10),

        TextField(
          controller: inv.returnRate,
          keyboardType: TextInputType.number,
          decoration: const InputDecoration(
            labelText: "Erwartete Rendite (%)",
            border: OutlineInputBorder(),
          ),
        ),

        const SizedBox(height: 10),

        DropdownButtonFormField<String>(
          initialValue: inv.risk,
          decoration: const InputDecoration(
            labelText: "Risikolevel",
            border: OutlineInputBorder(),
          ),
          items: const [
            DropdownMenuItem(value: "safe", child: Text("Safe")),
            DropdownMenuItem(value: "medium", child: Text("Medium")),
            DropdownMenuItem(value: "high", child: Text("Hohes Risiko")),
          ],
          onChanged: (value) {
            setState(() {
              inv.risk = value!;
            });
          },
        ),

        const SizedBox(height: 25),
      ],
    );
  }

  @override
  Widget build(BuildContext context) {

    return Padding(
      padding: const EdgeInsets.all(30),

      child: Column(
        children: [

          const Text(
            "Investments",
            style: TextStyle(
              fontSize: 24,
              fontWeight: FontWeight.bold,
            ),
          ),

          const SizedBox(height: 30),

          Expanded(
            child: ListView(
              children: [

                ...widget.investments
                    .asMap()
                    .entries
                    .map((entry) =>
                    investmentCard(entry.value, entry.key)),

                ElevatedButton(
                  onPressed: addInvestment,
                  child: const Text("Investment hinzufügen"),
                ),

              ],
            ),
          ),

          const SizedBox(height: 10),

          Row(
            mainAxisAlignment: MainAxisAlignment.spaceBetween,
            children: [

              TextButton(
                onPressed: widget.onBack,
                child: const Text("Zurück"),
              ),

              ElevatedButton(
                onPressed: () {

                  List<InvestmentSource> result = [];

                  for (var inv in widget.investments) {

                    final amount =
                    double.tryParse(inv.amount.text);

                    final rate =
                    double.tryParse(inv.returnRate.text);

                    if (amount != null && rate != null) {
                      result.add(
                        InvestmentSource(
                          amount: amount,
                          returnRate: rate,
                        ),
                      );
                    }
                  }

                  widget.onNext(result);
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