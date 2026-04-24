import '../../goals/ long_term_survey/survey_investments_page.dart';
import '../long_term_input.dart';

class SurveyData {
  int? currentAge;
  int? targetAge;

  double? currentIncome;
  double? yearlyExpense;
  double debts = 0;

  double? finalSalaryTarget;
  double? nextYearLivingCostIncrease;

  double? targetWealth;

  List<InvestmentInput> investments = [];

  List<EventCost> events = [];
}