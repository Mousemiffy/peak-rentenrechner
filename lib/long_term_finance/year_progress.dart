class YearProgress {

  final int age;
  final double income;
  final double investment;
  final double wealth;
  List<double> monthlyInvestments;

  YearProgress({
    required this.age,
    required this.income,
    required this.investment,
    required this.wealth,
    List<double>? monthlyInvestments,
  }) : monthlyInvestments = monthlyInvestments ?? List.filled(12, 0);

  double get yearlyTotal =>
      monthlyInvestments.fold(0, (a, b) => a + b);
}