import 'package:provider/provider.dart';
import 'package:flutter/material.dart';
import 'survey_income_page.dart';
import 'survey_age_page.dart';
import 'survey_salary_growth_page.dart';
import 'survey_living_cost_page.dart';
import 'survey_investments_page.dart';
import 'survey_events_page.dart';
import 'survey_target_page.dart';
import '../../long_term_finance/long_term_models/survey_viewmodel.dart';


class LongTermSurveyFlow extends StatelessWidget {
  const LongTermSurveyFlow({super.key});

  @override
  Widget build(BuildContext context) {
    return ChangeNotifierProvider(
      create: (_) => SurveyViewModel(),
      child: const _SurveyView(),
    );
  }
}

class _SurveyView extends StatelessWidget {
  const _SurveyView();

  @override
  Widget build(BuildContext context) {
    final vm = context.watch<SurveyViewModel>();

    return Scaffold(
      appBar: AppBar(title: const Text("Long Term Goal Planner")),

        body: PageView(
          controller: vm.controller,
          physics: const NeverScrollableScrollPhysics(),
          children: [

      // AGE PAGE
            // AGE PAGE
            SurveyAgePage(
              currentAge: vm.currentAgeController,
              futureAge: vm.futureAgeController,
              onNext: (age, targetAge) {
                vm.data.currentAge = age;
                vm.data.targetAge = targetAge;
                vm.nextPage();
              },
            ),

// INCOME PAGE
            SurveyIncomePage(
              income: vm.incomeController,
              expenses: vm.expensesController,
              debts: vm.debtsController,
              onNext: (income, expenses, debts) {
                vm.data.currentIncome = income;
                vm.data.yearlyExpense = expenses;
                vm.data.debts = debts;
                vm.nextPage();
              },
              onBack: vm.backPage,
            ),

// SALARY PAGE
            SurveySalaryPage(
              salaryTarget: vm.salaryTargetController,
              onNext: (value) {
                vm.data.finalSalaryTarget = value;
                vm.nextPage();
              },
              onBack: vm.backPage,
            ),

// LIVING COST PAGE
            SurveyLivingPage(
              livingCost: vm.livingCostController,
              onNext: (value) {
                vm.data.nextYearLivingCostIncrease = value;
                vm.nextPage();
              },
              onBack: vm.backPage,
            ),

// INVESTMENTS PAGE
            SurveyInvestmentsPage(
              investments: vm.data.investments,
              onNext: (list) {
                vm.data.investments;
                vm.nextPage();
              },
              onBack: vm.backPage,
            ),

// EVENTS PAGE
        SurveyEventsPage(
          weddingAmount: vm.weddingAmountController,
          weddingYear: vm.weddingYearController,
          houseAmount: vm.houseAmountController,
          houseYear: vm.houseYearController,
          travelAmount: vm.travelAmountController,
          travelYear: vm.travelYearController,
          childrenAmount: vm.childrenAmountController,
          childrenYear: vm.childrenYearController,
          emergencyAmount: vm.emergencyAmountController,
          emergencyYear: vm.emergencyYearController,
          onNext: (eventsList) {
            vm.data.events = eventsList;
            vm.nextPage();
          },
          onBack: vm.backPage,
        ),

// TARGET PAGE
    SurveyTargetPage(
    targetWealth: vm.targetWealthController,
    onFinalise: () async {
    vm.saveTargetWealth();
    await vm.finaliseSurvey(context);
    },
    onBack: vm.backPage,
    ),

          ],
        )
    );
  }
}