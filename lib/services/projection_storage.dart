import 'dart:convert';
import 'package:shared_preferences/shared_preferences.dart';
import '../long_term_finance/age_row.dart';
import '../long_term_finance/long_term_input.dart';

class ProjectionStorage {

  static const String key = "age_projection";
  static const String inputKey = "long_term_input";

  static Future<void> saveProjection(List<AgeRow> table) async {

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
      targetWealth: data["targetWealth"],
      currentAge: data["currentAge"],
      targetAge: data["targetyears"],
      currentIncome: data["currentIncome"],
      finalSalaryTarget: data["finalSalaryTarget"],
      yearlyExpense: data["yearlyExpense"],
      debts: data["debts"],
      nextYearLivingCostIncrease: data["nextYearLivingCostIncrease"],
      events: [],       // 👉 ggf. anpassen
      investments: [],  // 👉 ggf. anpassen
    );
  }
}