import 'package:flutter/material.dart';
import '../../long_term_finance/long_term_input.dart';
import '../../long_term_finance/investment_form_state.dart';
import '../../long_term_finance/long_term_models/investment_source.dart';

import 'package:flutter/material.dart';

class SurveyInvestmentsPage extends StatefulWidget {
  final List<InvestmentSource> investments;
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

/// 🧠 FORM STATE (clean & controlled)
class InvestmentFormState {
  final TextEditingController amountController = TextEditingController();
  final TextEditingController returnController = TextEditingController();
  String risk = "safe";

  void dispose() {
    amountController.dispose();
    returnController.dispose();
  }
}

class _SurveyInvestmentsPageState extends State<SurveyInvestmentsPage> {
  final List<InvestmentFormState> forms = [];

  @override
  void initState() {
    super.initState();

    // 🔁 initialize from existing data (if any)
    if (widget.investments.isNotEmpty) {
      for (final inv in widget.investments) {
        final form = InvestmentFormState();
        form.amountController.text = inv.amount.toString();
        form.returnController.text = inv.returnRate.toString();
        form.risk = inv.risk;
        forms.add(form);
      }
    } else {
      forms.add(InvestmentFormState());
    }
  }

  void addInvestment() {
    setState(() {
      forms.add(InvestmentFormState());
    });
  }

  void removeInvestment(int index) {
    setState(() {
      forms[index].dispose();
      forms.removeAt(index);
    });
  }

  Widget investmentCard(InvestmentFormState form, int index) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Text(
          "Investment ${index + 1}",
          style: const TextStyle(
            fontWeight: FontWeight.bold,
            fontSize: 16,
          ),
        ),

        const SizedBox(height: 10),

        TextField(
          controller: form.amountController,
          keyboardType: TextInputType.number,
          decoration: const InputDecoration(
            labelText: "Betrag",
            border: OutlineInputBorder(),
          ),
        ),

        const SizedBox(height: 10),

        TextField(
          controller: form.returnController,
          keyboardType: TextInputType.number,
          decoration: const InputDecoration(
            labelText: "Erwartete Rendite (%)",
            border: OutlineInputBorder(),
          ),
        ),

        const SizedBox(height: 10),

        DropdownButtonFormField<String>(
          value: form.risk,
          decoration: const InputDecoration(
            labelText: "Risikolevel",
            border: OutlineInputBorder(),
          ),
          items: const [
            DropdownMenuItem(value: "safe", child: Text("Safe")),
            DropdownMenuItem(value: "medium", child: Text("Medium")),
            DropdownMenuItem(value: "high", child: Text("High Risk")),
          ],
          onChanged: (value) {
            setState(() {
              form.risk = value ?? "safe";
            });
          },
        ),

        const SizedBox(height: 10),

        Align(
          alignment: Alignment.centerRight,
          child: TextButton(
            onPressed: () => removeInvestment(index),
            child: const Text("Entfernen"),
          ),
        ),

        const SizedBox(height: 20),
      ],
    );
  }

  void submit() {
    final List<InvestmentSource> result = forms.map((form) {
      return InvestmentSource(
        amount: double.tryParse(form.amountController.text) ?? 0,
        returnRate: double.tryParse(form.returnController.text) ?? 0,
        risk: form.risk, // ✅ FIXED (required field!)
      );
    }).toList();

    widget.onNext(result);
  }

  @override
  void dispose() {
    for (final form in forms) {
      form.dispose();
    }
    super.dispose();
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

          const SizedBox(height: 20),

          Expanded(
            child: ListView(
              children: [
                ...forms.asMap().entries.map(
                      (entry) => investmentCard(entry.value, entry.key),
                ),

                const SizedBox(height: 10),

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
                onPressed: submit,
                child: const Text("Weiter"),
              ),
            ],
          ),
        ],
      ),
    );
  }
}