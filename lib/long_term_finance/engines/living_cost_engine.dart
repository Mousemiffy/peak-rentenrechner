import 'dart:math';

class LivingCostEngine {

  static List<double> calculate({
    required double startCost,
    required double growthRate, // e.g. 0.03
    required int years,
  }) {

    List<double> costs = [];

    for (int year = 0; year <= years; year++) {

      double cost =
          startCost * pow((1 + growthRate), year);

      costs.add(cost);
    }

    return costs;
  }
}