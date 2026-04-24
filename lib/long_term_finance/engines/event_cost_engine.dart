import '../long_term_input.dart';

class EventCostEngine {

  static List<double> buildEventMatrix({

    required int years,
    required List<EventCost> events,

  }) {

    List<double> matrix = List.filled(years + 1, 0);

    for (final event in events) {

      if (event.year <= years) {

        matrix[event.year] += event.amount;

      }

    }

    return matrix;
  }
}