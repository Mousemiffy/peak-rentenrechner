import 'package:flutter/material.dart';
import 'map.dart';
import 'investments.dart';
import 'goals/goals.dart';
import 'goals/ long_term_survey/long_term_survey_flow.dart';

class MainPage extends StatefulWidget {
  const MainPage({super.key});

  @override
  State<MainPage> createState() => _MainPageState();
}

class _MainPageState extends State<MainPage> {
  int selectedIndex = 0;
  bool isSurveyCompleted = false;

  Widget _buildPage() {
    switch (selectedIndex) {

      case 0:
        return MapPage(
          isSurveyCompleted: isSurveyCompleted,
          onSurveyCompleted: () {
            setState(() {
              isSurveyCompleted = true;
            });
          },
        );

      case 1:
        return GoalsPage(
          isSurveyCompleted: isSurveyCompleted,
          onStartSimple: () {
          },
          onStartDetailed: () async {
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
              setState(() {
                isSurveyCompleted = true;
                selectedIndex = 0;
              });
            }
          },
        );

      case 2:
        return const InvestmentPage();

      default:
        return MapPage(
          isSurveyCompleted: isSurveyCompleted,
          onSurveyCompleted: () {
            setState(() {
              isSurveyCompleted = true;
            });
          },
        );
    }
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Colors.white,
      body: SafeArea(
        child: Column(
          children: [
            Expanded(child: _buildPage()),
            Container(
              height: 80,
              decoration: const BoxDecoration(
                border: Border(top: BorderSide(color: Colors.black12)),
              ),
              child: Row(
                children: [
                  _FooterButton(
                    label: "Map",
                    index: 0,
                    selectedIndex: selectedIndex,
                    onTap: () => setState(() => selectedIndex = 0),
                  ),
                  _FooterButton(
                    label: "Goals",
                    index: 1,
                    selectedIndex: selectedIndex,
                    onTap: () => setState(() => selectedIndex = 1),
                  ),
                  _FooterButton(
                    label: "Investment",
                    index: 2,
                    selectedIndex: selectedIndex,
                    onTap: () => setState(() => selectedIndex = 2),
                  ),
                ],
              ),
            ),
          ],
        ),
      ),
    );
  }
}

class _FooterButton extends StatelessWidget {
  final String label;
  final int index;
  final int selectedIndex;
  final VoidCallback onTap;

  const _FooterButton({
    required this.label,
    required this.index,
    required this.selectedIndex,
    required this.onTap,
  });

  @override
  Widget build(BuildContext context) {
    final bool isSelected = index == selectedIndex;

    return Expanded(
      child: TextButton(
        onPressed: onTap,
        child: Text(
          label,
          style: Theme.of(context).textTheme.bodyMedium?.copyWith(
            fontWeight: FontWeight.w700,
            fontFamily: "bebasNeue",
            color: isSelected ? Color(0xAE4208D3) : Colors.black,
          ),
        ),
      ),
    );
  }
}