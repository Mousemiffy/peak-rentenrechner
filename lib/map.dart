import 'package:flutter/material.dart';
import 'dart:math';
import 'services/projection_storage.dart';
import 'long_term_finance/age_row.dart';
import 'long_term_finance/recalculation_engine.dart';
import 'long_term_finance/year_progress.dart';
import 'year_detail_page.dart';
import 'long_term_finance/long_term_input.dart';
import 'goals/ long_term_survey/long_term_survey_flow.dart';
import 'long_term_finance/long_term_input.dart';



class MapPage extends StatefulWidget {
  const MapPage({super.key});

  @override
  State<MapPage> createState() => _MapPageState();
}

class _MapPageState extends State<MapPage> {
  Widget _surveyBanner(BuildContext context) {
    return Positioned(
      top: 20,
      left: 20,
      right: 20,
      child: GestureDetector(
        onTap: () {
          Navigator.push(
            context,
            MaterialPageRoute(
              builder: (_) => const LongTermSurveyFlow(),
            ),
          );
        },
        child: Container(
          padding: const EdgeInsets.all(16),
          decoration: BoxDecoration(
            color: Colors.orange,
            borderRadius: BorderRadius.circular(16),
            boxShadow: [
              BoxShadow(
                color: Colors.black.withOpacity(0.2),
                blurRadius: 8,
              )
            ],
          ),
          child: const Row(
            children: [
              Icon(Icons.assignment, color: Colors.white),
              SizedBox(width: 12),
              Expanded(
                child: Text(
                  "Complete the long-term survey to unlock your financial journey 🚀",
                  style: TextStyle(
                    color: Colors.white,
                    fontWeight: FontWeight.bold,
                  ),
                ),
              ),
              Icon(Icons.arrow_forward_ios, color: Colors.white, size: 16),
            ],
          ),
        ),
      ),
    );
  }


  List<AgeRow> ageTable = [];

  double? goalWealth;

  // ✅ STATE gehört hier hin
  List<YearProgress> progressList = [];
  late LongTermInput originalInput;

  @override
  void initState() {
    super.initState();
    loadData();
  }

  void loadData() async {
    ageTable = await ProjectionStorage.loadProjection();

    final input = await ProjectionStorage.loadInput();
    goalWealth = input?.targetWealth;

    setState(() {});
  }

  // -------------------------------
  // PATH LOGIC
  // -------------------------------

  double getXPath(double y, double width) {
    if (y < 350) {
      return _quadraticBezierX(
        t: y / 350,
        p0: width / 2,
        p1: 50,
        p2: width - 80,
      );
    } else if (y < 750) {
      return _quadraticBezierX(
        t: (y - 350) / 400,
        p0: width - 80,
        p1: 60,
        p2: width - 60,
      );
    } else {
      return _quadraticBezierX(
        t: (y - 750) / 450,
        p0: width - 60,
        p1: width / 2,
        p2: width / 2,
      );
    }
  }

  double _quadraticBezierX({
    required double t,
    required double p0,
    required double p1,
    required double p2,
  }) {
    return pow(1 - t, 2) * p0 +
        2 * (1 - t) * t * p1 +
        pow(t, 2) * p2;
  }

  // -------------------------------
  // AGE NODES
  // -------------------------------

  List<Widget> buildAgeNodes(double width) {
    List<Widget> nodes = [];

    for (int i = 0; i < ageTable.length; i++) {
      double top = (i * 180);
      double x = getXPath(top, width);

      nodes.add(
        _ageButton(
          row: ageTable[i],
          top: top,
          left: x - 35,
        ),
      );
    }

    return nodes;
  }

  // -------------------------------
  // AGE BUTTON (FIXED)
  // -------------------------------

  Widget _ageButton({
    required AgeRow row,
    required double top,
    required double left,
  }) {
    return Positioned(
      top: top,
      left: left,
      child: GestureDetector(
        onTap: () async {
          final updated = await Navigator.push(
            context,
            MaterialPageRoute(
              builder: (_) => YearDetailPage(
                progress: YearProgress(age: row.age),
              ),
            ),
          );

          if (updated != null) {
            progressList.removeWhere((p) => p.age == updated.age);
            progressList.add(updated);

            final newResult =
            await RecalculationEngine.recalculate(
              baseInput: originalInput,
              progress: progressList,
            );

            setState(() {
              ageTable = newResult.ageTable;
            });
          }
        },
        child: Container(
          width: 70,
          height: 70,
          decoration: BoxDecoration(
            color: Colors.white,
            shape: BoxShape.circle,
            boxShadow: [
              BoxShadow(
                color: Colors.black.withOpacity(0.3),
                blurRadius: 8,
              )
            ],
          ),
          child: Center(
            child: Text(
              row.age.toString(),
              style: const TextStyle(
                fontSize: 20,
                fontWeight: FontWeight.bold,
              ),
            ),
          ),
        ),
      ),
    );
  }

  // -------------------------------
  // UI BUILD
  // -------------------------------

  @override
  Widget build(BuildContext context) {
    final width = MediaQuery.of(context).size.width;

    final double totalHeight = (ageTable.length * 180);
    final lastNodeY = 100 + ((ageTable.length - 1) * 180);
    return SafeArea(
      child: Stack(
        children: [
          Container(
            decoration: const BoxDecoration(
              gradient: LinearGradient(
                colors: [
                  Color(0xFF4CAF50),
                  Color(0xFF2E7D32),
                ],
                begin: Alignment.topCenter,
                end: Alignment.bottomCenter,
              ),
            ),
          ),

          SingleChildScrollView(
            child: SizedBox(
              height: totalHeight,
              child: Stack(
                children: [
                  // 🌳 TREES (unchanged)
                  Positioned(
                    top: 1000,
                    left: 40,
                    child: Image.asset('assets/coinmap.png', width: 150),
                  ),
                  Positioned(
                    top: 2200,
                    left: 150,
                    child: Image.asset('assets/coinmap.png', width: 150),
                  ),
                  Positioned(
                    top: 220,
                    left: 60,
                    child: Image.asset('assets/coinmap.png', width: 150),
                  ),
                  Positioned(
                    top: 2100,
                    left: 10,
                    child: Image.asset('assets/coinmap.png', width: 150),
                  ),
                  Positioned(
                    top: 2300,
                    left: 70,
                    child: Image.asset('assets/coinmap.png', width: 150),
                  ),
                  Positioned(
                    top: 200,
                    left: 40,
                    child: Image.asset('assets/tree.png', width: 110),
                  ),
                  Positioned(
                    top: 10,
                    left: 50,
                    child: Image.asset('assets/tree.png', width: 150),
                  ),
                  Positioned(
                    top: 400,
                    left: 190,
                    child: Image.asset('assets/tree.png', width: 170),
                  ),
                  Positioned(
                    top: 500,
                    left: 300,
                    child: Image.asset('assets/tree.png', width: 200),
                  ),
                  Positioned(
                    top: 1000,
                    left: 120,
                    child: Image.asset('assets/tree.png', width: 170),
                  ),
                  Positioned(
                    top: 900,
                    left: 50,
                    child: Image.asset('assets/tree.png', width: 80),
                  ),
                  Positioned(
                    top: 500,
                    left: 40,
                    child: Image.asset('assets/tree.png', width: 100),
                  ),


                  CustomPaint(
                    size: Size(double.infinity, totalHeight),
                    painter: PathPainter(
                      lastNodeY: lastNodeY.toDouble(),
                      getXPath: getXPath, // ✅ DIESELBE Funktion wie Nodes
                    ),
                  ),

                  // 🔵 NODES
                  ...buildAgeNodes(width),

                  Positioned(
                    bottom: 60,
                    left: 0,
                    right: 0,
                    child: GestureDetector(
                      onTap: () async { // ✅ async hinzufügen

                        final input = await ProjectionStorage.loadInput();
                        final goal = input?.targetWealth;

                        showDialog(
                          context: context,
                          builder: (_) => AlertDialog(
                            title: const Text("Your Goal 💰"),
                            content: Text(
                              goal != null
                                  ? "¥${goal.toStringAsFixed(0)}"
                                  : "No goal set! For setting a Goal measurable in long-term, try doing the detailed goal-making!",
                            ),
                          ),
                        );
                      },

                      child: Column(
                        children: [
                          const Icon(Icons.flag, size: 50, color: Colors.white),
                          const SizedBox(height: 10),
                          Text(
                            goalWealth != null
                                ? "¥${goalWealth!.toStringAsFixed(0)}"
                                : "SET GOAL",
                            style: const TextStyle(
                              fontSize: 22,
                              fontWeight: FontWeight.bold,
                              color: Colors.white,
                            ),
                          ),
                        ],
                      ),
                    ),
                  ),
                ],
              ),
            ),
          ),

          // 📢 Banner
          if (ageTable.isEmpty) _surveyBanner(context),
        ],
      ),
    );
  }
}


class PathPainter extends CustomPainter {
  final double lastNodeY;
  final double Function(double y, double width) getXPath;

  PathPainter({
    required this.lastNodeY,
    required this.getXPath,
  });

  @override
  void paint(Canvas canvas, Size size) {
    final paint = Paint()
      ..color = const Color(0xFFD7B98E)
      ..strokeWidth = 40
      ..style = PaintingStyle.stroke
      ..strokeCap = StrokeCap.round;

    final path = Path();

    double y = 0;
    double x = getXPath(y, size.width);

    path.moveTo(x, y);

    final extensionY = lastNodeY + 100;

    // 👉 exakt gleiche Kurve wie Nodes
    for (y = 0; y <= extensionY; y += 5) {
      x = getXPath(y, size.width);
      path.lineTo(x, y);
    }

    // 👉 sanfter Übergang zur Mitte (Goal)
    final startX = getXPath(extensionY, size.width);

    path.quadraticBezierTo(
      startX,
      extensionY + 100,
      size.width / 2,
      size.height,
    );

    canvas.drawPath(path, paint);
  }

  @override
  bool shouldRepaint(covariant PathPainter oldDelegate) {
    return oldDelegate.lastNodeY != lastNodeY;
  }
}