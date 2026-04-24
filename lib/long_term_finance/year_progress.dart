class YearProgress {

  final int age;
  List<double> monthlyInvestments;

  YearProgress({
    required this.age,
    List<double>? monthlyInvestments,
  }) : monthlyInvestments = monthlyInvestments ?? List.filled(12, 0);

  double get yearlyTotal =>
      monthlyInvestments.fold(0, (a, b) => a + b);
}