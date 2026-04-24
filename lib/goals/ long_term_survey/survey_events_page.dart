import 'package:flutter/material.dart';
import '../../long_term_finance/long_term_input.dart';

class SurveyEventsPage extends StatelessWidget {
  final TextEditingController weddingAmount;
  final TextEditingController weddingYear;

  final TextEditingController houseAmount;
  final TextEditingController houseYear;

  final TextEditingController travelAmount;
  final TextEditingController travelYear;

  final TextEditingController childrenAmount;
  final TextEditingController childrenYear;

  final TextEditingController emergencyAmount;
  final TextEditingController emergencyYear;

  final Function(List<EventCost>) onNext;
  final VoidCallback onBack;

  const SurveyEventsPage({
    super.key,
    required this.weddingAmount,
    required this.weddingYear,
    required this.houseAmount,
    required this.houseYear,
    required this.travelAmount,
    required this.travelYear,
    required this.childrenAmount,
    required this.childrenYear,
    required this.emergencyAmount,
    required this.emergencyYear,
    required this.onNext,
    required this.onBack,
  });

  Widget eventField(
      String title,
      String description,
      TextEditingController amount,
      TextEditingController year,
      ) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Text(
          title,
          style: const TextStyle(
            fontWeight: FontWeight.bold,
            fontSize: 18,
          ),
        ),

        const SizedBox(height: 8),

        Text(
          description,
          style: const TextStyle(fontSize: 14),
        ),

        const SizedBox(height: 12),

        Row(
          children: [
            Expanded(
              child: TextField(
                controller: amount,
                keyboardType: TextInputType.number,
                decoration: const InputDecoration(
                  labelText: "Betrag",
                  border: OutlineInputBorder(),
                ),
              ),
            ),
            const SizedBox(width: 10),
            Expanded(
              child: TextField(
                controller: year,
                keyboardType: TextInputType.number,
                decoration: const InputDecoration(
                  labelText: "Alter",
                  border: OutlineInputBorder(),
                ),
              ),
            ),
          ],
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
            "Größere Kosten im Lauf des Lebens",
            style: TextStyle(
              fontSize: 24,
              fontWeight: FontWeight.bold,
            ),
          ),

          const SizedBox(height: 30),
          const Text("Gib hier gerne Schätzungen ein, falls du dir nicht sicher sein solltest. "),

          const SizedBox(height: 30),

          Expanded(
            child: SingleChildScrollView(
              child: Column(
                children: [
                  eventField(
                    "Hochzeit",
                    "Durchschnitt: 17.006€",
                    weddingAmount,
                    weddingYear,
                  ),

                  eventField(
                    "Hauskauf",
                    "Ø 137.000€ (in städtischen Kreisen) Ø 163.000€ (in top 7 Metropolen)",
                    houseAmount,
                    houseYear,
                  ),

                  eventField(
                    "Reisen",
                    "Ø 1.200€/Monat pro Person",
                    travelAmount,
                    travelYear,
                  ),

                  eventField(
                    "Kinder",
                    "Ø 200.000€ pro Kind bis Volljährigkeit.\n Gebe im Betrag die Gesamtkosten aller Kinder ein. (z.B 400.000EUR für 2 Kinder)",
                    childrenAmount,
                    childrenYear,
                  ),

                  eventField(
                    "Notfallrücklage",
                    "Empfohlen: 2-3 Monatsgehälter",
                    emergencyAmount,
                    emergencyYear,
                  ),
                ],
              ),
            ),
          ),

          Row(
            mainAxisAlignment: MainAxisAlignment.spaceBetween,
            children: [
              TextButton(
                onPressed: onBack,
                child: const Text("Zurück"),
              ),
              ElevatedButton(
                onPressed: () {
                  List<EventCost> events = [];

                  void addEvent(
                      TextEditingController amountCtrl,
                      TextEditingController yearCtrl,
                      ) {
                    final amount = double.tryParse(amountCtrl.text);
                    final year = int.tryParse(yearCtrl.text);

                    if (amount != null && year != null) {
                      events.add(EventCost(amount: amount, year: year));
                    }
                  }

                  addEvent(weddingAmount, weddingYear);
                  addEvent(houseAmount, houseYear);
                  addEvent(travelAmount, travelYear);
                  addEvent(childrenAmount, childrenYear);
                  addEvent(emergencyAmount, emergencyYear);

                  onNext(events);
                },
                child: const Text("Weiter"),
              ),
            ],
          ),
        ],
      ),
    );
  }
}