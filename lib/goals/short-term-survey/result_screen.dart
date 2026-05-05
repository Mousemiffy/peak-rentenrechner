import 'package:flutter/material.dart';
import 'package:fl_chart/fl_chart.dart';
import '../../main_page.dart';

class ResultScreen extends StatelessWidget {
  final double income;
  final double investment;
  final List<double> growth;

  const ResultScreen({
    super.key,
    required this.income,
    required this.investment,
    required this.growth,
  });

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text("Your Results")),
      body: Padding(
        padding: const EdgeInsets.all(20),
        child: Column(
          children: [

            Text(
              "Income needed (per year):\n${income.toStringAsFixed(2)}",
              textAlign: TextAlign.center,
              style: const TextStyle(fontSize: 18),
            ),

            const SizedBox(height: 20),

            Text(
              "Investment (per year):\n${investment.toStringAsFixed(2)}",
              textAlign: TextAlign.center,
              style: const TextStyle(fontSize: 18),
            ),

            const SizedBox(height: 30),

            // 📈 Chart
            Expanded(
              child: LineChart(
                LineChartData(
                  gridData: const FlGridData(show: true),
                  titlesData: const FlTitlesData(show: true),
                  borderData: FlBorderData(show: true),
                  lineBarsData: [
                    LineChartBarData(
                      isCurved: true,
                      spots: growth
                          .asMap()
                          .entries
                          .map((e) => FlSpot(
                        e.key.toDouble(),
                        e.value,
                      ))
                          .toList(),
                      dotData: const FlDotData(show: false),
                    )
                  ],
                ),
              ),
            ),

            const SizedBox(height: 20),

            ElevatedButton(
              onPressed: () {
                Navigator.pushAndRemoveUntil(
                  context,
                  MaterialPageRoute(
                    builder: (_) => const MainPage(),
                  ),
                      (route) => false,
                );
              },
              child: const Text("Back to Goals"),
            )
          ],
        ),
      ),
    );
  }
}