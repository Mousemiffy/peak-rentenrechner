import 'dart:math';

class SalaryGrowthEngine {

  static List<double> calculate({

    required double startIncome,
    required double finalIncome,
    required int years,

  }) {

    double growthRate =
        pow(finalIncome / startIncome, 1 / years) - 1;

    List<double> result = [];

    double income = startIncome;

    for (int i = 0; i <= years; i++) {

      result.add(income);

      income = income * (1 + growthRate);

    }

    return result;
  }
}