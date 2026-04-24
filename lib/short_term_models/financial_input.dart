
class FinancialInput {
  final double targetAmount;     // T// r (e.g. 0.07)   // i (e.g. 0.02)
  final int years;               // n   // s (e.g. 0.2)
  final double income;
  final double savedAmount;

  const FinancialInput({
    required this.targetAmount,
    required this.years,
    required this.income,
    required this.savedAmount,
  });
}
