import 'package:flutter/material.dart';
import 'goal_survey_banner.dart';
import 'goal_survey_banner_long.dart';

class GoalsPage extends StatelessWidget {
  const GoalsPage({super.key});

  @override
  Widget build(BuildContext context) {
    return SafeArea(
      child: SingleChildScrollView(
        padding: const EdgeInsets.all(20),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: const [
            SizedBox(height: 20),
            Text(
              "Goals",
              style: TextStyle(
                fontFamily: "bebasNeue",
                fontSize: 70,
                decoration: TextDecoration.underline,
                decorationColor: Color(0xFF36ABF4),
                fontWeight: FontWeight.bold,
                color: Color(0xAE4208D3),
              ),
            ),
            SizedBox(height: 30),
            Text(
              "Simple Goal Making",
              style: TextStyle(
                fontSize: 30,
                decoration: TextDecoration.underline,
                decorationColor: Color(0xFF36ABF4),
                fontFamily: "bebasNeue",
                fontWeight: FontWeight. bold,
                color: Color(0xAE5908D3),
              ),
            ),

            SizedBox(height: 30),

         Text(
              "Berechne, wie hoch dein Einkommen ungefähr sein muss, um dein finanzielles Ziel zu erreichen. \n\n "
                  "Benutze diese schnellere Version, um die ein einfaches Bild von deinen Finanzen in der Zukunft zu machen\n"
                  "Was ist in dieser Version anders?\n\n"
                  " Diese Berechnung eignet sich nur für ungefähre Berechnungen, weil sie Investitionen, wie z.B Aktien, größere Kosten im Leben wie Heirat und Hauskauf, sowie Kostenwachstum nicht in Betracht nimmt",
              textAlign: TextAlign.center,
              style: TextStyle(color: Colors.black),
            ),

            SizedBox(height: 30),
            GoalSurveyBanner(),

            SizedBox(height: 30),
            Text(
              "Detailed Goal Making",
              style: TextStyle(
                fontSize: 30,
                decoration: TextDecoration.underline,
                decorationColor: Color(0xFF36ABF4),
                fontFamily: "bebasNeue",
                fontWeight: FontWeight.bold,
                color: Color(0xAE5908D3),
              ),
            ),
            SizedBox(height: 30),

            Text(
              "Wie werde ich Milliadär? \n\nLasse dir einen Finanzplan für deine Zukunft erstellen:\n Von benötigtem Einkommen bis zu Investitionen, finde heraus, was du alles für deine Zielrücklagen benötigst.",
              textAlign: TextAlign.center,
              style: TextStyle(color: Colors.black),
            ),
            SizedBox(height: 30),

            GoalSurveyLong(),

          ],
        ),
      ),
    );
  }
}