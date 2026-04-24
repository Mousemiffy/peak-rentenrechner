import 'package:flutter/material.dart';
import 'loading_screen.dart';
import '../../main_page.dart';
import '../../investments.dart';

class GoalSurveyFlow extends StatefulWidget {
  const GoalSurveyFlow({super.key});

  @override
  State<GoalSurveyFlow> createState() => _GoalSurveyFlowState();
}

class _GoalSurveyFlowState extends State<GoalSurveyFlow> {
  final _formKey = GlobalKey<FormState>();
  final PageController _controller = PageController();
  int currentPage = 0;
  int selectedIndex = 1; // Goals tab active

  final TextEditingController targetController = TextEditingController();
  final TextEditingController yearsController = TextEditingController();
  final TextEditingController incomeController = TextEditingController();
  final TextEditingController savedController = TextEditingController();

  void nextPage() {
    if (currentPage < 2) {
      setState(() => currentPage++);
      _controller.nextPage(
        duration: const Duration(milliseconds: 400),
        curve: Curves.easeInOut,
      );
    }
  }

  void previousPage() {
    if (currentPage > 0) {
      setState(() => currentPage--);
      _controller.previousPage(
        duration: const Duration(milliseconds: 400),
        curve: Curves.easeInOut,
      );
    }
  }

  void finishSurvey() {
    final double target = double.parse(targetController.text);
    final int years = int.parse(yearsController.text);
    final double income = double.parse(incomeController.text);
    final double saved = double.parse(savedController.text);

    Navigator.push(
      context,
      MaterialPageRoute(
        builder: (_) => LoadingScreen(
          target: target,
          years: years,
          income: income,
          saved: saved,
        ),
      ),
    );
  }

  Widget _buildPage() {
    switch (selectedIndex) {
      case 0:
        return const MainPage(); // Map
      case 1:
        return _surveyContent();
      case 2:
        return const InvestmentPage();
      default:
        return _surveyContent();
    }
  }

  Widget _surveyContent() {
    return Column(
      children: [
        // 🔙 Top Bar
        Padding(
          padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 12),
          child: Row(
            children: [
              TextButton(
                onPressed: () {
                  Navigator.pop(context);
                },
                child: const Text("← Back to Goals"),
              ),
            ],
          ),
        ),

    Expanded(
    child: Form(
    key: _formKey,
    child: PageView(
            controller: _controller,
            physics: const NeverScrollableScrollPhysics(),
            children: [
              _questionPage(
                title: "What is your target saving?",
                child: _inputBox(targetController, "Target wealth"),
                buttonText: "Next",
                onNext: nextPage,
                showBack: false,
              ),
              _questionPage(
                title: "When are you achieving this goal?",
                child: _inputBox(yearsController, "In ... years"),
                buttonText: "Next",
                onNext: nextPage,
                showBack: true,
              ),
              _questionPage(
                title: "Saving Rate",
                child: Column(
                  children: [
                    _inputBox(incomeController, "Current total income"),
                    const SizedBox(height: 15),
                    _inputBox(savedController, "Amount saved"),
                    const SizedBox(height: 10),
                    const Text(
                      "Both monthly and yearly is fine. Just stay consistent.",
                      style: TextStyle(fontSize: 12),
                    ),
                  ],
                ),
                buttonText: "Calculate my needed income",
                onNext: finishSurvey,
                showBack: true,
              ),
            ],
    ),
    ),
    ),
      ],
    );
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: SafeArea(
        child: _surveyContent(),
      ),
    );
  }

  Widget _questionPage({
    required String title,
    required Widget child,
    required String buttonText,
    required VoidCallback onNext,
    required bool showBack,
  }) {
    return Padding(
      padding: const EdgeInsets.all(30),
      child: Column(
        mainAxisAlignment: MainAxisAlignment.center,
        children: [
          Text(title,
              style:
              const TextStyle(fontSize: 22, fontWeight: FontWeight.bold)),
          const SizedBox(height: 30),
          child,
          const SizedBox(height: 30),

          Row(
            mainAxisAlignment: MainAxisAlignment.spaceBetween,
            children: [
              if (showBack)
                TextButton(
                  onPressed: previousPage,
                  child: const Text("Back"),
                )
              else
                const SizedBox(width: 60),

              ElevatedButton(
                onPressed: () {
                  if (_formKey.currentState!.validate()) {
                    onNext();
                  }
                },
                child: Text(buttonText),
              )
            ],
          )
        ],
      ),
    );
  }

  Widget _inputBox(TextEditingController controller, String label) {
    return TextFormField(
      controller: controller,
      keyboardType: TextInputType.number,
      decoration: InputDecoration(
        hintText: label,

        // Normal border
        border: OutlineInputBorder(
          borderRadius: BorderRadius.circular(10),
        ),

        // Red border when error
        errorBorder: OutlineInputBorder(
          borderRadius: BorderRadius.circular(10),
          borderSide: const BorderSide(color: Colors.red, width: 2),
        ),

        focusedErrorBorder: OutlineInputBorder(
          borderRadius: BorderRadius.circular(10),
          borderSide: const BorderSide(color: Colors.red, width: 2),
        ),
      ),

      validator: (value) {
        if (value == null || value.trim().isEmpty) {
          return "Please fill this field";
        }
        return null;
      },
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
          style: TextStyle(
            fontWeight: FontWeight.w700,
            color: isSelected ? Colors.blue : Colors.black,
          ),
        ),
      ),
    );
  }
}