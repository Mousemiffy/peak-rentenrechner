
import '../long_term_models/investment_source.dart';


class InvestmentEngine {

  static List<double> simulateInvestments({

    required int years,
    required List<InvestmentSource> investments,

  }) {

    List<double> yearlyReturns = List.filled(years + 1, 0);

    for (final inv in investments) {

      double capital = inv.amount;

      for (int year = 0; year <= years; year++) {
        double yearlyReturn = capital * inv.returnRate;
        yearlyReturns[year] += yearlyReturn;
        capital = capital * (1 + inv.returnRate);

      }

    }

    return yearlyReturns;
  }
}