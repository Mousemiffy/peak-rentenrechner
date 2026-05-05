import 'package:flutter/material.dart';
import 'dart:math';
import 'services/projection_storage.dart';
import 'long_term_finance/age_row.dart';
import 'long_term_finance/recalculation_engine.dart';
import 'long_term_finance/year_progress.dart';
import 'year_detail_page.dart';
import 'long_term_finance/long_term_input.dart';
import 'goals/ long_term_survey/long_term_survey_flow.dart';



class MapPage extends StatefulWidget {
  final bool isSurveyCompleted;
  final VoidCallback onSurveyCompleted;

  const MapPage({
    super.key,
    required this.isSurveyCompleted,
    required this.onSurveyCompleted,
  });

  @override
  State<MapPage> createState() => _MapPageState();
}

class _MapPageState extends State<MapPage> with WidgetsBindingObserver {
  @override
  void initState() {
    super.initState();
    WidgetsBinding.instance.addObserver(this);
    loadData();
  }

  @override
  void dispose() {
    WidgetsBinding.instance.removeObserver(this);
    super.dispose();
  }
  @override
  void didChangeDependencies() {
    super.didChangeDependencies();
    loadData();
  }

  Widget _surveyBanner(BuildContext context) {
    if (ageTable.isEmpty) return const SizedBox();

    return Positioned(
      top: 20,
      left: 20,
      right: 20,
      child: GestureDetector(
        onTap: () async {
          final result = await Navigator.push(
            context,
            MaterialPageRoute(
              builder: (_) => LongTermSurveyFlow(
                onFinish: () {
                  Navigator.pop(context, true);
                },
              ),
            ),
          );

          if (result == true) {
            widget.onSurveyCompleted(); // 🔥 wichtig
          }
        },
        child: Container(
          padding: const EdgeInsets.all(16),
          color:     Color(0xFFFFFFFF),
          child: const Row(
            children: [
              Icon(Icons.assignment, color: Color(0xEA6F14F1), fontWeight: FontWeight.bold,),
              SizedBox(width: 12),
              Expanded(
                child: Text(
                  "Complete the long-term survey to unlock your financial journey 🚀",
                  style: TextStyle(
                    color: Color(0xEA6F14F1),
                    fontWeight: FontWeight.bold,
                    fontFamily: 'bebasNeue'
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


  List<YearProgress> progressList = [];
  late LongTermInput originalInput;


  void loadData() async {
    debugPrint("ageTable length: ${ageTable.length}");
    debugPrint("ageTable ages: ${ageTable.map((e) => e.age).toList()}");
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
      double top = i * 180;
      double x = getXPath(top, width);
      nodes.add(
        _ageButton(row: ageTable[i], top: top, left: x - 35),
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
                  row: row,
                  progress: progressList.firstWhere(
                        (p) => p.age == row.age,
                    orElse: () => YearProgress(
                      age: row.age,
                      income: row.income,
                      investment: row.investment,
                      wealth: row.wealth,
                      monthlyInvestments: List.filled(12, 0),
                    ),
                  ),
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



  @override
  Widget build(BuildContext context) {
    final width = MediaQuery.of(context).size.width;

    final double lastNodeY = (ageTable.length - 1) * 180;
    final double totalHeight = lastNodeY + 300;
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
                    top: 2000,
                    left: 200,
                    child: Image.asset('assets/coinmap.png', width: 250),
                  ),
                  Positioned(
                    top: 220,
                    left: 20,
                    child: Image.asset('assets/coinmap.png', width: 230),
                  ),
                  Positioned(
                    top: 2100,
                    left: -40,
                    child: Image.asset('assets/coinmap.png', width: 400),
                  ),
                  Positioned(
                    top: 1800,
                    left: 70,
                    child: Image.asset('assets/coinmap.png', width: 300),
                  ),
                  Positioned(
                    top: 1400,
                    left: -20,
                    child: Image.asset('assets/coinmap.png', width: 300),
                  ),
                  Positioned(
                    top: 1200,
                    left: 200,
                    child: Image.asset('assets/coinmap.png', width: 200),
                  ),
                  Positioned(
                    top: 2400,
                    left: -80,
                    child: Image.asset('assets/coinmap.png', width: 300),
                  ),
                  Positioned(
                    top: 200,
                    left: 40,
                    child: Image.asset('assets/tree.png', width: 110),
                  ),
                  Positioned(
                    top: 10,
                    left: 130,
                    child: Image.asset('assets/tree.png', width: 300),
                  ),
                  Positioned(
                    top: 400,
                    left: 190,
                    child: Image.asset('assets/tree.png', width: 170),
                  ),
                  Positioned(
                    top: 500,
                    left: 200,
                    child: Image.asset('assets/tree.png', width: 200),
                  ),
                  Positioned(
                    top: 1000,
                    left: 200,
                    child: Image.asset('assets/tree.png', width: 170),
                  ),
                  Positioned(
                    top: 600,
                    left: -20,
                    child: Image.asset('assets/tree.png', width: 300),
                  ),
                  Positioned(
                    top: 500,
                    left: 40,
                    child: Image.asset('assets/tree.png', width: 100),
                  ),


                  CustomPaint(
                    size: Size(double.infinity, totalHeight),
                    painter: PathPainter(
                      lastNodeY: lastNodeY,
                      getXPath: getXPath,
                    ),
                  ),

                  // 🔵 NODES
                  ...buildAgeNodes(width),

                  Positioned(
                    bottom: 100,
                    left: 0,
                    right: 0,
                    child: GestureDetector(
                      onTap: () async {

                        final input = await ProjectionStorage.loadInput();
                        final goal = input?.targetWealth;

                        showDialog(
                          context: context,
                          builder: (_) => AlertDialog(
                            title: const Text("Your Goal 💰"),
                            content: Text(
                              goal != null
                                  ? "€${goal.toStringAsFixed(0)}"
                                  : "No goal set! For setting a Goal measurable in long-term, try doing the detailed goal-making!",
                            ),
                          ),
                        );
                      },

                      child: Column(
                        children: [
                          const Icon(Icons.flag, size: 400, color: Colors.white),
                          const SizedBox(height: 10),
                          Text(
                            goalWealth != null
                                ? "€${goalWealth!.toStringAsFixed(0)}"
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
                  const SizedBox(height: 100),
                ],
              ),
            ),
          ),


          if (ageTable.isEmpty)
            _surveyBanner(context),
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

    for (y = 0; y <= extensionY; y += 5) {
      x = getXPath(y, size.width);
      path.lineTo(x, y);
    }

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