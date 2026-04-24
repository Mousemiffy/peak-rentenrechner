class FinancialResult {
  final double realReturn;
  final double requiredInvestment;
  final double requiredIncome;
  final List<double> growthCurve; // NEW

  const FinancialResult({
    required this.realReturn,
    required this.requiredInvestment,
    required this.requiredIncome,
    required this.growthCurve,
  });
}
