import 'long_term_input.dart';
import 'year_progress.dart';
import 'long_term_result.dart';
import 'long_term_calculator.dart';

class RecalculationEngine {

  static Future<LongTermResult> recalculate({
    required LongTermInput baseInput,
    required List<YearProgress> progress,
  }) async {

    final result = await LongTermCalculator.calculate(baseInput);

    const double growthRate = 0.05; // 🔥 5% default (anpassbar)

    for (int i = 0; i < result.ageTable.length; i++) {

      final row = result.ageTable[i];

      final match = progress.where((p) => p.age == row.age).isNotEmpty
          ? progress.firstWhere((p) => p.age == row.age)
          : null;

      if (match == null) continue;

      final newInvestment = match.investment ?? row.investment;
      final newIncome = match.income ?? row.income;

      // 🔥 set current year values
      double updatedWealth = row.wealth;

      updatedWealth = (updatedWealth + newInvestment) * (1 + growthRate);

      result.ageTable[i] = row.copyWith(
        investment: newInvestment,
        income: newIncome,
        wealth: updatedWealth,
      );

      // 🔥 propagate exponential growth forward
      double runningWealth = updatedWealth;

      for (int j = i + 1; j < result.ageTable.length; j++) {

        final future = result.ageTable[j];

        runningWealth = (runningWealth + future.investment) * (1 + growthRate);

        result.ageTable[j] = future.copyWith(
          wealth: runningWealth,
        );
      }
    }

    return result;
  }
}