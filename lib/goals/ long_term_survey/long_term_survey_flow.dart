import 'package:provider/provider.dart';
import 'package:flutter/material.dart';
import 'survey_income_page.dart';
import 'survey_age_page.dart';
import 'survey_salary_growth_page.dart';
import 'survey_living_cost_page.dart';
import 'survey_investments_page.dart';
import 'survey_events_page.dart';
import 'survey_target_page.dart';
import 'survey_result_page.dart';
import '../../long_term_finance/long_term_input.dart';
import '../../long_term_finance/long_term_calculator.dart';
import '../../long_term_finance/long_term_models/survey_viewmodel.dart';
import '../../long_term_finance/long_term_models/investment_source.dart';

class LongTermSurveyFlow extends StatelessWidget {
  final VoidCallback onFinish;

  const LongTermSurveyFlow({
    super.key,
    required this.onFinish,
  });

  @override
  Widget build(BuildContext context) {
    return ChangeNotifierProvider(
      create: (_) => SurveyViewModel(),
      child: _SurveyView(onFinish: onFinish),
    );
  }
}

class _SurveyView extends StatelessWidget {
  final VoidCallback onFinish;

  const _SurveyView({required this.onFinish});

  @override
  Widget build(BuildContext context) {
    final vm = context.read<SurveyViewModel>();

    return Scaffold(
      appBar: AppBar(title: const Text("Long Term Goal Planner")),
      body: PageView(
        controller: vm.controller,
        physics: const NeverScrollableScrollPhysics(),
        children: [

          // AGE
          SurveyAgePage(
            currentAge: vm.currentAgeController,
            futureAge: vm.futureAgeController,
            onNext: (age, targetAge) {
              vm.data.currentAge = age;
              vm.data.targetAge = targetAge;
              vm.nextPage();
            },
          ),

          // INCOME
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

          // SALARY
          SurveySalaryPage(
            salaryTarget: vm.salaryTargetController,
            onNext: (value) {
              vm.data.finalSalaryTarget = value;
              vm.nextPage();
            },
            onBack: vm.backPage,
          ),

          // LIVING
          SurveyLivingPage(
            livingCost: vm.livingCostController,
            onNext: (value) {
              vm.data.nextYearLivingCostIncrease = value;
              vm.nextPage();
            },
            onBack: vm.backPage,
          ),

          // INVESTMENTS
          SurveyInvestmentsPage(
            investments: vm.data.investments,

            onNext: (List<InvestmentSource> list) {
              vm.saveInvestments(list);
              vm.nextPage();
            },

            onBack: vm.backPage,
          ),

          // EVENTS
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

          SurveyTargetPage(
            targetWealth: vm.targetWealthController,
            onFinalise: () => vm.finaliseSurvey(context),
            onBack: vm.backPage,
          )
        ],
      ),
    );
  }
}