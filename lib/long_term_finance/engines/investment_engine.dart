import '../long_term_input.dart';

class InvestmentEngine {

  static List<double> simulateInvestments({

    required int years,
    required List<InvestmentSource> investments,

  }) {

    List<double> wealth = List.filled(years + 1, 0);

    for (final inv in investments) {

      double capital = inv.amount;

      for (int year = 0; year <= years; year++) {

        wealth[year] += capital;

        capital = capital * (1 + inv.returnRate);

      }

    }

    return wealth;
  }
}