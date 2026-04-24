import '../../goals/ long_term_survey/survey_investments_page.dart';
import 'package:flutter/material.dart';
import 'survey_data.dart';
import '../../goals/ long_term_survey/survey_result_page.dart';
import '../../long_term_finance/long_term_calculator.dart';
import '../../services/projection_storage.dart';
import '../long_term_input.dart';
class SurveyViewModel extends ChangeNotifier {
  final SurveyData data = SurveyData();

  final PageController controller = PageController();

  // Controllers
  final currentAgeController = TextEditingController();
  final futureAgeController = TextEditingController();

  final incomeController = TextEditingController();
  final expensesController = TextEditingController();
  final debtsController = TextEditingController();

  final TextEditingController salaryTargetController = TextEditingController();
  final TextEditingController livingCostController = TextEditingController();

  List<InvestmentInput> investments = [];

  final TextEditingController weddingAmountController = TextEditingController();
  final TextEditingController weddingYearController = TextEditingController();
  final TextEditingController houseAmountController = TextEditingController();
  final TextEditingController houseYearController = TextEditingController();
  final TextEditingController travelAmountController = TextEditingController();
  final TextEditingController travelYearController = TextEditingController();
  final TextEditingController childrenAmountController = TextEditingController();
  final TextEditingController childrenYearController = TextEditingController();
  final TextEditingController emergencyAmountController = TextEditingController();
  final TextEditingController emergencyYearController = TextEditingController();

  final TextEditingController targetWealthController = TextEditingController();


  // Navigation
  void nextPage() {
    controller.nextPage(
      duration: const Duration(milliseconds: 300),
      curve: Curves.easeInOut,
    );
  }

  void backPage() {
    controller.previousPage(
      duration: const Duration(milliseconds: 300),
      curve: Curves.easeInOut,
    );
  }

  // Save data from controllers
  void saveAge() {
    data.currentAge = int.tryParse(currentAgeController.text) ?? 0;
    data.targetAge = int.tryParse(futureAgeController.text) ?? 0;
  }

  void saveIncome() {
    data.currentIncome = double.tryParse(incomeController.text) ?? 0;
    data.yearlyExpense = double.tryParse(expensesController.text) ?? 0;
    data.debts = double.tryParse(debtsController.text) ?? 0;
  }

  void saveSalary() {
    data.finalSalaryTarget = double.tryParse(salaryTargetController.text) ?? 0;
  }

  void saveLivingCost() {
    data.nextYearLivingCostIncrease =
        double.tryParse(livingCostController.text) ?? 0;
  }

  void saveTargetWealth() {
    data.targetWealth = double.tryParse(targetWealthController.text) ?? 0;
  }

  void saveInvestments(List<InvestmentInput> list) {
    data.investments = list;
  }

  void saveEvents(List<EventCost> list) {
    data.events = list;
  }

  Future<void> finaliseSurvey(BuildContext context) async {
    saveAge();
    saveIncome();
    saveSalary();
    saveLivingCost();
    saveTargetWealth();

    final input = LongTermInput(
      currentAge: data.currentAge!,
      targetAge: data.targetAge!,
      currentIncome: data.currentIncome!,
      yearlyExpense: data.yearlyExpense!,
      debts: data.debts,
      targetWealth: data.targetWealth!,
      finalSalaryTarget: data.finalSalaryTarget!,
      nextYearLivingCostIncrease: data.nextYearLivingCostIncrease!,

        investments: investments.map((inv) => InvestmentSource(
          amount: double.tryParse(inv.amount.text) ?? 0,
          returnRate: double.tryParse(inv.returnRate.text) ?? 0,
        )).toList(),

      events: [
        if (weddingAmountController.text.isNotEmpty &&
            weddingYearController.text.isNotEmpty)
          EventCost(
            amount: double.parse(weddingAmountController.text),
            year: int.parse(weddingYearController.text),
          ),

        if (houseAmountController.text.isNotEmpty &&
            houseYearController.text.isNotEmpty)
          EventCost(
            amount: double.parse(houseAmountController.text),
            year: int.parse(houseYearController.text),
          ),

        if (travelAmountController.text.isNotEmpty &&
            travelYearController.text.isNotEmpty)
          EventCost(
            amount: double.parse(travelAmountController.text),
            year: int.parse(travelYearController.text),
          ),

        if (childrenAmountController.text.isNotEmpty &&
            childrenYearController.text.isNotEmpty)
          EventCost(
            amount: double.parse(childrenAmountController.text),
            year: int.parse(childrenYearController.text),
          ),

        if (emergencyAmountController.text.isNotEmpty &&
            emergencyYearController.text.isNotEmpty)
          EventCost(
            amount: double.parse(emergencyAmountController.text),
            year: int.parse(emergencyYearController.text),
          ),
      ],
    );

    // 🔥 CALCULATOR
    final result = await LongTermCalculator.calculate(input);

    // 🔥 SPEICHERN (für MapPage)
    await ProjectionStorage.saveProjection(result.ageTable);
    await ProjectionStorage.saveInput(input);

    // 🔥 NAVIGATION
    Navigator.push(
      context,
      MaterialPageRoute(
        builder: (_) => LongTermResultPage(result: result),
      ),
    );
  }

  @override
  void dispose() {
    controller.dispose();
    currentAgeController.dispose();
    futureAgeController.dispose();
    incomeController.dispose();
    expensesController.dispose();
    debtsController.dispose();
    salaryTargetController.dispose();
    livingCostController.dispose();
    weddingAmountController.dispose();
    weddingYearController.dispose();
    houseAmountController.dispose();
    houseYearController.dispose();
    travelAmountController.dispose();
    travelYearController.dispose();
    childrenAmountController.dispose();
    childrenYearController.dispose();
    emergencyAmountController.dispose();
    emergencyYearController.dispose();
    targetWealthController.dispose();
    super.dispose();
  }
}
