import '../../goals/ long_term_survey/survey_investments_page.dart';
import '../long_term_input.dart';
import 'investment_source.dart';

class SurveyData {
  int currentAge = 0;
  int targetAge = 0;

  double currentIncome = 0;
  double yearlyExpense = 0;
  double debts = 0;

  double targetWealth = 0;

  double finalSalaryTarget = 0;
  double nextYearLivingCostIncrease = 0;

  List<InvestmentSource> investments = [];
  List<EventCost> events = [];

  int get years => targetAge - currentAge;
}