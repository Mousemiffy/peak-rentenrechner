import 'long_term_input.dart';
import 'long_term_result.dart';
import 'age_row.dart';
import 'engines/salary_growth_engine.dart';
import 'engines/living_cost_engine.dart';
import 'engines/event_cost_engine.dart';
import 'engines/investment_engine.dart';


class LongTermCalculator {

  static Future<LongTermResult> calculate(LongTermInput input) async{

    int years = input.years;

    /// SALARY PROJECTION
    final salaryProjection =
    SalaryGrowthEngine.calculate(
      startIncome: input.currentIncome,
      finalIncome: input.finalSalaryTarget,
      years: years,
    );

    /// LIVING COST PROJECTION
    final livingCosts =
    LivingCostEngine.calculate(
      startCost: input.yearlyExpense,
      growthRate: input.nextYearLivingCostIncrease,
      years: years,
    );

    /// EVENT MATRIX
    final eventCosts =
    EventCostEngine.buildEventMatrix(
      years: years,
      events: input.events,
    );

    /// INVESTMENT RETURNS
    final investmentReturns =
    InvestmentEngine.simulateInvestments(
      years: years,
      investments: input.investments,
    );

    /// RESULT LISTS
    List<AgeRow> ageTable = [];

    double wealth = 0;

    for (int year = 0; year <= years; year++) {

      int age = input.currentAge + year;

      double income = salaryProjection[year];

      double cost =
          livingCosts[year] +
              eventCosts[year];

      double savings = income - cost;
      if (savings < 0) savings = 0;

      wealth += savings;
      wealth += investmentReturns[year];

      ageTable.add(
        AgeRow(
          age: age,
          income: income,
          investment: savings,
          wealth: wealth,
        ),
      );

    }

    double requiredInvestment =
        input.targetWealth / years;

    double requiredIncome =
        input.finalSalaryTarget;

    void onPressed() async {
      final result = await LongTermCalculator.calculate(input);
    }

    return LongTermResult(
      requiredInvestment: requiredInvestment,
      requiredIncome: requiredIncome,
      ageTable: ageTable,
    );


  }
}