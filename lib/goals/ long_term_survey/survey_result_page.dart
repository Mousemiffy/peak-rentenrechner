import 'package:androidstudioprojects/map.dart';
import 'package:flutter/material.dart';
import '../../long_term_finance/long_term_result.dart';
import 'age_table.dart';
import '../../map.dart';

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
              onPressed: () {
                Navigator.push(
                  context,
                  MaterialPageRoute(
                    builder: (_) => const MapPage(),
                  ),
                );
              },
              child: const Text(
                "Siehe dir deine Finanzen als Map an",
                style: TextStyle(fontSize: 20),
              ),
            ),

          ],
        ),
      ),
    );
  }
}