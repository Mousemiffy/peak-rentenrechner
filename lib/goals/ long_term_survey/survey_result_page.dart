import 'package:androidstudioprojects/map.dart';
import 'package:flutter/material.dart';
import '../../long_term_finance/long_term_result.dart';
import 'age_table.dart';
import '../../services/projection_storage.dart';
import '../../main_page.dart';

class LongTermResultPage extends StatelessWidget {
  final LongTermResult result;

  const LongTermResultPage({super.key, required this.result});

  @override
  Widget build(BuildContext context) {

    return Scaffold(
      appBar: AppBar(
        title: const Text("Deine Finanzen über die Jahre: Ausgerechnet!"),
      ),

      body: SingleChildScrollView(
        physics: const BouncingScrollPhysics(),
        padding: const EdgeInsets.all(20),

        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [

            const SizedBox(height: 20),

            const Text(
              "Benötigte Finanzen",
              style: TextStyle(
                fontSize: 26,
                fontWeight: FontWeight.bold,
              ),
            ),

            const SizedBox(height: 30),

            Text(
              "Investmentbetrag im Jahr, um dein Ziel zu erreichen: ${result.requiredInvestment.toStringAsFixed(0)}",
              style: const TextStyle(fontSize: 18),
            ),

            const SizedBox(height: 10),

            Text(
              "Benötigtes Einkommensziel: ${result.requiredIncome.toStringAsFixed(0)}",
              style: const TextStyle(fontSize: 18),
            ),

            const SizedBox(height: 40),

            const Text(
              "Finanzen: Projektion über Alter",
              style: TextStyle(
                fontSize: 22,
                fontWeight: FontWeight.bold,
              ),
            ),

            const SizedBox(height: 20),

            AgeTable(ageTable: result.ageTable),

            const SizedBox(height: 40),

            const SizedBox(height: 20),

            ElevatedButton(
              onPressed: () async {
                // 🔥 sicherstellen, dass Daten existieren
                final projection = await ProjectionStorage.loadProjection();
                final input = await ProjectionStorage.loadInput();

                if (projection.isEmpty || input == null) {
                  ScaffoldMessenger.of(context).showSnackBar(
                    const SnackBar(
                      content: Text("Keine Daten vorhanden. Bitte zuerst Survey abschließen."),
                    ),
                  );
                  return;
                }

                Navigator.pushAndRemoveUntil(
                  context,
                  MaterialPageRoute(builder: (_) => const MainPage()),
                      (route) => false,
                );
              },
              child: const Text(
                "Siehe dir deine Finanzen als Map an",
                style: TextStyle(fontSize: 20),
              ),
            )
          ],
        ),
      ),
    );
  }
}