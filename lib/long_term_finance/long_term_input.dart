class LongTermInput {

  final int currentAge;
  final int targetAge;

  final double currentIncome;
  final double yearlyExpense;
  final double debts;

  final double targetWealth;

  final double finalSalaryTarget;
  final double nextYearLivingCostIncrease;

  final List<InvestmentSource> investments;
  final List<EventCost> events;

  const LongTermInput({
    required this.currentAge,
    required this.targetAge,
    required this.currentIncome,
    required this.yearlyExpense,
    required this.debts,
    required this.targetWealth,
    required this.finalSalaryTarget,
    required this.nextYearLivingCostIncrease,
    required this.investments,
    required this.events,
  });

  int get years => targetAge - currentAge;
}

class InvestmentSource {

  final double amount;
  final double returnRate;

  const InvestmentSource({
    required this.amount,
    required this.returnRate,
  });
}

class EventCost {

  final double amount;
  final int year;

  const EventCost({
    required this.amount,
    required this.year,
  });
}