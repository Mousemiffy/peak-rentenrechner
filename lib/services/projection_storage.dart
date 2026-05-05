import 'dart:convert';
import 'package:flutter/material.dart';
import 'package:shared_preferences/shared_preferences.dart';
import '../long_term_finance/age_row.dart';
import '../long_term_finance/long_term_input.dart';

class ProjectionStorage {

  static const String key = "age_projection";
  static const String inputKey = "long_term_input";

  static Future<void> saveProjection(List<AgeRow> table) async {
    debugPrint("SAVING projection, count: ${table.length}");
    final prefs = await SharedPreferences.getInstance();

    List<Map<String, dynamic>> data =
    table.map((row) => {
      "age": row.age,
      "income": row.income,
      "investment": row.investment,
      "wealth": row.wealth,
    }).toList();

    prefs.setString(key, jsonEncode(data));
  }

  static Future<List<AgeRow>> loadProjection() async {

    final prefs = await SharedPreferences.getInstance();

    String? jsonString = prefs.getString(key);
    debugPrint("LOADING projection, jsonString null: ${jsonString == null}");
    if (jsonString == null) return [];

    List decoded = jsonDecode(jsonString);

    return decoded.map((e) => AgeRow(
      age: e["age"],
      income: e["income"],
      investment: e["investment"],
      wealth: e["wealth"],
    )).toList();
  }
  static Future<void> saveInput(LongTermInput input) async {
    final prefs = await SharedPreferences.getInstance();

    final data = {
      "targetWealth": input.targetWealth,
      "currentAge": input.currentAge,
      "targetAge": input.targetAge,
      "currentIncome": input.currentIncome,
      "finalSalaryTarget": input.finalSalaryTarget,
      "yearlyExpense": input.yearlyExpense,
      "debts": input.debts,
      "nextYearLivingCostIncrease": input.nextYearLivingCostIncrease,
    };

    prefs.setString(inputKey, jsonEncode(data));
  }

  static Future<LongTermInput?> loadInput() async {
    final prefs = await SharedPreferences.getInstance();

    final jsonString = prefs.getString(inputKey);
    if (jsonString == null) return null;

    final data = jsonDecode(jsonString);

    return LongTermInput(
      targetWealth: (data["targetWealth"] ?? 0).toDouble(),
      currentAge: (data["currentAge"] ?? 0).toInt(),
      targetAge: (data["targetAge"] ?? 0).toInt(),
      currentIncome: (data["currentIncome"] ?? 0).toDouble(),
      finalSalaryTarget: (data["finalSalaryTarget"] ?? 0).toDouble(),
      yearlyExpense: (data["yearlyExpense"] ?? 0).toDouble(),
      debts: (data["debts"] ?? 0).toDouble(),
      nextYearLivingCostIncrease: (data["nextYearLivingCostIncrease"] ?? 0).toDouble(),
      events: [],
      investments: [],
    );
  }
}