import 'long_term_input.dart';
import 'year_progress.dart';
import 'long_term_result.dart';
import 'long_term_calculator.dart';
import 'age_row.dart';

class RecalculationEngine {

  static Future<LongTermResult> recalculate({
    required LongTermInput baseInput,
    required List<YearProgress> progress,
  }) async {

    final result = await LongTermCalculator.calculate(baseInput);

    // Apply actual investments
    for (int i = 0; i < result.ageTable.length; i++) {

      final age = result.ageTable[i].age;

      final match = progress.firstWhere(
            (p) => p.age == age,
        orElse: () => YearProgress(age: age),
      );

      double actual = match.yearlyTotal;

      if (actual > 0) {

        double delta =
            actual - result.ageTable[i].investment;

        // adjust future years
        for (int j = i; j < result.ageTable.length; j++) {

          result.ageTable[j] = result.ageTable[j].copyWith(
            investment: result.ageTable[j].investment - delta,
            wealth: result.ageTable[j].wealth - delta,
          );
        }
      }
    }

    return result;
  }
}