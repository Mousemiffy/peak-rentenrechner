import 'package:flutter/material.dart';
import '../../long_term_finance/age_row.dart';

class AgeTable extends StatelessWidget {

  final List<AgeRow> ageTable;

  const AgeTable({super.key, required this.ageTable});

  @override
  Widget build(BuildContext context) {

    return SingleChildScrollView(
      scrollDirection: Axis.horizontal,
      child: DataTable(

        columns: const [

          DataColumn(label: Text("Age")),
          DataColumn(label: Text("Income")),
          DataColumn(label: Text("Investment")),
          DataColumn(label: Text("Wealth")),

        ],

        rows: List.generate(

          ageTable.length,

              (index) => DataRow(

            cells: [

              DataCell(
                Text(
                  ageTable[index].age.toString(),
                ),
              ),

              DataCell(
                Text(
                  ageTable[index].income
                      .toStringAsFixed(0),
                ),
              ),

              DataCell(
                Text(
                  ageTable[index].investment
                      .toStringAsFixed(0),
                ),
              ),

              DataCell(
                Text(
                  ageTable[index].wealth.toStringAsFixed(0),
                ),
              ),

            ],

          ),

        ),

      ),
    );
  }
}