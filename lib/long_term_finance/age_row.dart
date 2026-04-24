class AgeRow {

  final int age;
  final double income;
  final double investment;
  final double wealth;

  AgeRow({
    required this.age,
    required this.income,
    required this.investment,
    required this.wealth,
  });

  AgeRow copyWith({
    double? income,
    double? investment,
    double? wealth,
  }) {
    return AgeRow(
      age: age,
      income: income ?? this.income,
      investment: investment ?? this.investment,
      wealth: wealth ?? this.wealth,
    );
  }
}