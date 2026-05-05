import '../long_term_input.dart';

class EventCostEngine {

  static List<double> buildEventMatrix({

    required int years,
    required List<EventCost> events,
    required int currentAge,
  }) {

    List<double> matrix = List.filled(years + 1, 0);

    for (final event in events) {

      final startIndex = event.year - currentAge;

      const duration = 10; // 🔥 linear über 10 Jahre

      final yearlyAmount = event.amount / duration;

      for (int i = 0; i < duration; i++) {

        final index = startIndex + i;

        if (index >= 0 && index <= years) {
          matrix[index] += yearlyAmount;
        }
      }
    }

    return matrix;
  }
}