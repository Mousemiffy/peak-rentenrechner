import 'package:flutter/material.dart';
import '../../short_term_models/financial_calculator.dart';
import '../../short_term_models/financial_input.dart';
import 'result_screen.dart';

class LoadingScreen extends StatefulWidget {
  final double target;
  final int years;
  final double income;
  final double saved;

  const LoadingScreen({
    super.key,
    required this.target,
    required this.years,
    required this.income,
    required this.saved,
  });

  @override
  State<LoadingScreen> createState() => _LoadingScreenState();
}

class _LoadingScreenState extends State<LoadingScreen> {

  @override
  void initState() {
    super.initState();
    Future.delayed(
      const Duration(seconds: 2),
      _calculateResult,
    );
  }

  void _calculateResult() {

    final input = FinancialInput(
      targetAmount: widget.target,
      years: widget.years,
      income: widget.income,
      savedAmount: widget.saved,
    );

    final result = FinancialCalculator.calculate(input);

    Navigator.pushReplacement(
      context,
      MaterialPageRoute(
        builder: (_) => ResultScreen(
          income: result.requiredIncome,
          investment: result.requiredInvestment,
          growth: result.growthCurve,
        ),
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
    return const Scaffold(
      body: Center(
        child: CircularProgressIndicator(),
      ),
    );
  }
}

