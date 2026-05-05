import 'package:flutter/material.dart';
import 'long_term_finance/year_progress.dart';
import 'long_term_finance/age_row.dart';

class YearDetailPage extends StatefulWidget {
  final AgeRow row;
  final YearProgress progress;

  const YearDetailPage({
    super.key,
    required this.row,
    required this.progress,
  });

  @override
  State<YearDetailPage> createState() => _YearDetailPageState();
}

class _YearDetailPageState extends State<YearDetailPage> {

  late List<TextEditingController> controllers;

  @override
  void initState() {
    super.initState();

    controllers = List.generate(
      12,
          (i) => TextEditingController(
        text: widget.progress.monthlyInvestments[i].toString(),
      ),
    );
  }

  void save() {

    for (int i = 0; i < 12; i++) {
      widget.progress.monthlyInvestments[i] =
          double.tryParse(controllers[i].text) ?? 0;
    }

    Navigator.pop(context, widget.progress);
  }

  @override
  Widget build(BuildContext context) {

    final income = widget.progress.income ?? widget.row.income;
    final investment = widget.progress.investment ?? widget.row.investment;
    final wealth = widget.progress.wealth ?? widget.row.wealth;

    final months = [
      "Jan","Feb","Mar","Apr","May","Jun",
      "Jul","Aug","Sep","Oct","Nov","Dec"
    ];

    return Scaffold(
      appBar: AppBar(
        title: Text("Age ${widget.row.age}"),
      ),

      body: Column(
        children: [

          // 🔥 TOP DATA (FIXED)
          Padding(
            padding: const EdgeInsets.all(16),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text("Income: ¥${income.toStringAsFixed(0)}"),
                Text("Investment: ¥${investment.toStringAsFixed(0)}"),
                Text("Wealth: ¥${wealth.toStringAsFixed(0)}"),
              ],
            ),
          ),

          // 🔥 SCROLLABLE LIST
          Expanded(
            child: ListView.builder(
              padding: const EdgeInsets.all(16),
              itemCount: 12,
              itemBuilder: (_, index) {

                return Padding(
                  padding: const EdgeInsets.only(bottom: 12),
                  child: TextField(
                    controller: controllers[index],
                    keyboardType: TextInputType.number,
                    decoration: InputDecoration(
                      labelText: months[index],
                      border: OutlineInputBorder(
                        borderRadius: BorderRadius.circular(10),
                      ),
                    ),
                  ),
                );
              },
            ),
          ),
        ],
      ),

      floatingActionButton: FloatingActionButton(
        onPressed: save,
        child: const Icon(Icons.check),
      ),
    );
  }
}