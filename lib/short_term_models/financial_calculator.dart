import 'dart:math';
import 'financial_input.dart';
import 'financial_result.dart';

class FinancialCalculator {

  // 🔒 Fixed economic assumptions
  static const double inflation = 0.019;
  static const double nominalReturn = 0.027;

  static FinancialResult calculate(FinancialInput input) {

    if (input.years <= 0) {
      throw ArgumentError("Years must be greater than 0.");
    }

    final double realReturn =
        ((1 + nominalReturn) / (1 + inflation)) - 1;

    final double savingsRate =
        input.savedAmount / input.income;

    final double denominator =
        (pow(1 + realReturn, input.years) - 1) / realReturn;

    final double requiredInvestment =
        input.targetAmount / denominator;

    final double requiredIncome =
        requiredInvestment / savingsRate;

    // 📈 Growth Simulation
    List<double> growth = [];
    double capital = 0;

    for (int year = 1; year <= input.years; year++) {
      capital = capital * (1 + realReturn) + requiredInvestment;
      growth.add(capital);
    }

    return FinancialResult(
      realReturn: realReturn,
      requiredInvestment: requiredInvestment,
      requiredIncome: requiredIncome,
      growthCurve: growth,


    );
  }

}
