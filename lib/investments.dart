
import 'package:flutter/material.dart';

class InvestmentPage extends StatefulWidget {
  const InvestmentPage({super.key});

  @override
  State<InvestmentPage> createState() => _InvestmentPageState();
}

class _InvestmentPageState extends State<InvestmentPage> {
  final PageController _verticalController = PageController();
  int selectedIndex = 0;

  final List<InvestmentCategory> categories = [
    InvestmentCategory(
      title: "SMALL",
      items: [
        InvestmentItem(
          image: "assets/geldintopf.jpg",
          text: "Tagesgeld\n\n"
              "Beschreibung: Spar- oder Tagesgeldkonto bei Bank (z.B. DKB, Raisin). Sehr kurzfristig (<1 Jahr), zinsgünstig (aktuell Spitzen bis 3%, aber meist 1–2%).\n"
              "Warum geeignet: Höchste Sicherheit (Einlagensicherung 100.000€), volle Liquidität. Ideal als Notgroschen. Horizont/Rendite: tgl. verfügbar; ~2–3% Zins (temporär bis 3,5%)\n"
              "Risiken: Fast null (Bankausfallrisiko bis 100k gedeckt). \n"
  "Kosten: Keine (i.d.R. kostenloses Konto). Min. Anlage: meist keiner (Einzahlung bereits ab wenigen Euro). \n"
  "Steuer: Zinsertrag voll steuerpflichtig (Abgeltungsteuer 25% zzgl. Soli \n"
  "Freistellungsauftrag bis 1.000€)",
        ),
        InvestmentItem(
          image: "assets/Aktie.jpg",
          text: "Aktien-ETF/ Weltindexfonds\n\n"
              "Beschreibung: Sparplan oder Einmalanlage in breit gestreute Aktien-ETFs (z.B. MSCI World) oder globale Aktienfonds. \n"
          "Warum: Langfristiges Wachstum (>5Jahre) mit hoher Diversifikation (Weltaktien). \n"
  "Horizont/Rendite: Langfristig >5J., historisch ~5–8% p.a. (BVI: globale Aktienfonds ~7–8%). \n"
  "Risiken: Hohe Volatilität (Marktrisiken, Kurseinbrüche) – Wachstumsorientiert. Keine Einlagensicherung (Aktienfonds = Kapitalmarktprodukt; \n"
  "Anlegerschutz: EdW bis 20.000€ (90% des Verlusts)). \n"
          "Kosten: ETF TER ca. 0,1–0,5% (keine Ausgabeaufschlag); Fonds TER ~1–2% plus max. 5% Ausgabeaufschlag"
      "Min. Anlage: oft schon eine Anteilseinheit (ab ~50€) möglich. Steuer: Dividenden und Kursgewinne nach Abgeltungsteuer (25% + Soli, Freibetrag 1.000€).",
        ),
        InvestmentItem(
          image: "assets/schein.jpg",
          text: "Kurzfristiges Festgeld\n\n"
              "Beschreibung: Festgeld bei Bank (z.B. TF Bank, Solarisbank) mit Laufzeit 1–3 Jahre. Günstig für konservative Anleger, da Zinsen höher als Tagesgeld. \n"
  "Warum: Etwas höhere Rendite (~2–3%) bei überschaubarem Risiko. \n"
  "Horizont/Rendite: z.B. 1 Jahr – ~2–3%"
  "Laufzeit flexibel 1–5 Jahre. \n"
  "Risiken: Zinsänderungsrisiko (Verlust vorzeitige Kündigung), Bankrisiko bis 100k gedeckt"
  "Kosten: Keine bis geringe (Abschluss meist kostenlos). Min. Anlage: oft 2.500–5.000€ je Anbieter. \n"
              "Steuer: Zinsen steuerpflichtig ",
        ),
      ],
    ),
    InvestmentCategory(
      title: "MEDIUM",
      items: [
        InvestmentItem(
          image: "assets/cent.jpg",
          text: "Rentenfonds (Euro)\n\n"
              "Beschreibung: Offene Rentenfonds, die in Euro-Staats- und -Unternehmensanleihen investieren (Laufzeit mittelfristig ~5–10J.). \n"
              "Warum: Schutz vor hohen Schwankungen, moderater Ertrag. \n"
              "Horizont/Rendite: 1–5Jahre. \n"
              "BVI: Rentenfonds Euro (mittlere Laufzeit) erzielten in Sparplänen ca. 1–2% p.a.\n"
              "Risiken: Zinsänderungsrisiko (Kursverluste bei steigenden Zinsen), Bonitätsrisiko (bei Unternehmensanleihen). \n"
              "Kosten: TER ~0.5–1%, Ausgabeaufschlag oft 0–3%. \n"
              "Min. Anlage: ab ca. 1.000–5.000€ (je nach Fonds). \n"
              "Steuer: Zinsen/Gewinne nach Abgeltungsteuer (Freistellung nutzen).",
        ),
        InvestmentItem(
          image: "assets/geld.jpg",
          text: "Mischfonds (ausgewogen)\n\n"
              "	Beschreibung: Globaler Mischfonds (Aktien-Renten etwa 50/50). \n"
              "Warum: Mix aus Wachstum (Aktien ~40–60%) und Stabilität (Anleihen ~40–60%) für mittleres Risiko. \n"
              "Horizont/Rendite: 1–5Jahre. \n"
              "BVI: Mischfonds Euro ~3% p.a.\n"
              "Risiken: Marktrisiko (Aktienanteil), Zinsrisiko (Anleihenanteil). \n"
              "Kosten: TER ~1–2% plus Ausgabeaufschlag bis 5%. \n"
              "Min. Anlage: typ. ≥5.000€. \n"
              "Steuer: Dividenden/Zinsgewinne nach Abgeltungsteuer."
        ),
        InvestmentItem(
          image: "assets/Aktie.jpg",
          text: "Aktienfonds (global)	\n\n"
  "Beschreibung: Weltweit anlegende Aktienfonds (aktiv oder ETF). \n"
  "Warum: Höheres Renditepotenzial für ambitionierte Anleger. \n"
  "Horizont/Rendite: >5Jahre. \n"
  "BVI: Globale Aktienfonds rund 7–8% p.a.(10–15J.-Sparplan). \n"
  "Risiken: Volatilität, regionale/Branchenrisiken. \n"
              "Kosten: ETF TER ~0,2–0,5% (kein Aufschlag), aktive Fonds TER ~1–2% plus bis 5% Ausgabeaufschlag. \n"
              "Min. Anlage: ab wenigen Hundert Euro. \n"
              "Steuer: Steuerpflicht (siehe oben).",
        ),
      ],
    ),
    InvestmentCategory(
      title: "HIGH",
      items: [
        InvestmentItem(
          image: "assets/Aktie.jpg",
          text: "Aktienfonds (global)\n\n"
  "Beschreibung: Globale Aktienfonds oder ETFs (wachstumsorientiert). \n"
              "Warum: Langfristiges Wachstum, Zugang zu großen Märkten. \n"
              "Horizont/Rendite: Langfristig >5J. Erwartet 6–8% p.a.\n"
              "Risiken: Hohe Volatilität, Währungs- und Marktrisiken. \n"
              "Kosten: siehe Aktienfonds (oben). \n"
              "Min. Anlage: je nach Fonds oft ≥5.000€, ETFs oft geringe Einzelkäufe. \n"
              "Steuer: Abgeltungsteuer",
        ),
        InvestmentItem(
          image: "assets/haus.jpg",
          text: "Offene Immobilienfonds	\n\n"
              "Beschreibung: Fonds, die in Gewerbe- und Wohnimmobilien in Deutschland/Europa investieren (z.B. Deka-Immobilien, Hausinvest). \n"
              "Warum: Diversifikation, stabile laufende Erträge. \n"
              "Horizont/Rendite: 5–10Jahre empfohlen (illiquide). Historisch ~2–3% p.a.\n"
              "Risiken: Marktrisiko Immobilien, Liquidität (Beschränkungen bei Anteilsrückgabe). \n"
              "Kosten: TER ~1–1.5%, Ausgabeaufschlag ~5%. \n"
              "Min. Anlage: ab 500–2.500€. \n"
              "Steuer: Ausschüttungen steuerpflichtig (Abgeltung).",
        ),
        InvestmentItem(
          image: "assets/europa.jpg",
          text: "Staatsanleihen / Euro-Rentenfonds	\n\n"
  "Beschreibung: Direkte Bundesanleihen oder breitgestreute Euro-Rentenfonds (lang). \n"
  "Warum: Höchste Sicherheit (Bundesrepublik, AAA-Rating). \n"
  "Horizont/Rendite: üblicherweise 5–10Jahre. \m"
  "ZDF: 10-jährige Bundesanleihen ~3% Rendite, vergleichbar mit Festgeld. \n"
              "Risiken: Zinsrisiko (Kursverluste bei vorzeitiger Verkäufe). \n"
              "Kosten: Bei ETF auf Bundesanleihen TER ≈0.1%, Fonds ~0.5–1%. Min. \n"
              "Anlage: ETF-Anteil ab ~50€. ",
        ),
      ],
    ),
  ];

  void _jumpTo(int index) {
    _verticalController.animateToPage(
      index,
      duration: const Duration(milliseconds: 500),
      curve: Curves.easeInOut,
    );
    setState(() => selectedIndex = index);
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: SafeArea(
        child: Column(
          children: [
            const SizedBox(height: 20),

            const Text(
              "Investments",
              style: TextStyle(fontSize: 32, decoration: TextDecoration.underline,
                  decorationColor: Color(0xFF36ABF4), fontWeight: FontWeight.bold, color: Color(0xFF825DDD), fontFamily: "bebasNeue"),
            ),

            const SizedBox(height: 20),

            const Text(
              "Anlegemöglichkeiten für kleine, mittel und große Investitionen zusammengefasst",
              style: TextStyle(fontSize: 15),
            ),

            const SizedBox(height: 25),
            Row(
              children: List.generate(
                categories.length,
                    (i) => _topButton(categories[i].title, i),
              ),
            ),

            Expanded(
              child: PageView.builder(
                controller: _verticalController,
                scrollDirection: Axis.vertical,
                itemCount: categories.length,
                onPageChanged: (i) =>
                    setState(() => selectedIndex = i),
                itemBuilder: (_, i) {
                  return CategoryView(category: categories[i]);
                },
              ),
            ),
          ],
        ),
      ),
    );
  }

  Widget _topButton(String text, int index) {
    final isSelected = selectedIndex == index;

    return Expanded(
      child: GestureDetector(
        onTap: () => _jumpTo(index),
        child: AnimatedContainer(
          duration: const Duration(milliseconds: 200),
          margin: const EdgeInsets.all(8),
          padding: const EdgeInsets.symmetric(vertical: 12),
          decoration: BoxDecoration(
            color: Colors.white,
            boxShadow: isSelected
                ? [
              BoxShadow(
                color: Colors.black.withOpacity(0.3),
                blurRadius: 10,
              )
            ]
                : [],
            borderRadius: BorderRadius.circular(8),
          ),
          child: Center(child: Text(text)),
        ),
      ),
    );
  }
}

// 📦 MODELS

class InvestmentCategory {
  final String title;
  final List<InvestmentItem> items;

  InvestmentCategory({
    required this.title,
    required this.items,
  });
}

class InvestmentItem {
  final String image;
  final String text;

  InvestmentItem({
    required this.image,
    required this.text,
  });
}

// 🧩 CATEGORY VIEW

class CategoryView extends StatefulWidget {
  final InvestmentCategory category;

  const CategoryView({super.key, required this.category});

  @override
  State<CategoryView> createState() => _CategoryViewState();
}

class _CategoryViewState extends State<CategoryView> {
  final PageController _horizontalController =
  PageController(viewportFraction: 0.9);

  bool showHint = true;

  @override
  Widget build(BuildContext context) {
    return Column(
      children: [
        const SizedBox(height: 20),

        Text(
          widget.category.title,
          style: const TextStyle(fontSize: 24, fontWeight: FontWeight.bold),
        ),

        const SizedBox(height: 20),

        Expanded(
          child: Stack(
            children: [
              PageView.builder(
                controller: _horizontalController,
                itemCount: widget.category.items.length,
                onPageChanged: (_) {
                  if (showHint) {
                    setState(() => showHint = false);
                  }
                },
                itemBuilder: (_, index) {
                  final item = widget.category.items[index];

                  return ImageCard(item: item);
                },
              ),

              if (showHint)
                const Positioned(
                  right: 20,
                  bottom: 40,
                  child: SwipeHintArrow(),
                ),
            ],
          ),
        ),
      ],
    );
  }
}

// 🖼 IMAGE CARD

class ImageCard extends StatelessWidget {
  final InvestmentItem item;

  const ImageCard({super.key, required this.item});

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: const EdgeInsets.all(12),
      child: SingleChildScrollView(
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            ClipRRect(
              borderRadius: BorderRadius.circular(16),
              child: Image.asset(
                item.image,
                fit: BoxFit.cover,
              ),
            ),

            const SizedBox(height: 10),

            ExpandableText(text: item.text),
          ],
        ),
      ),
    );
  }
}

// 🔽 EXPANDABLE TEXT

class ExpandableText extends StatefulWidget {
  final String text;

  const ExpandableText({super.key, required this.text});

  @override
  State<ExpandableText> createState() => _ExpandableTextState();
}

class _ExpandableTextState extends State<ExpandableText> {
  bool expanded = false;

  @override
  Widget build(BuildContext context) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Text(
          widget.text,
          maxLines: expanded ? null : 2,
          overflow: TextOverflow.fade,
        ),
        GestureDetector(
          onTap: () => setState(() => expanded = !expanded),
          child: Text(
            expanded ? "weniger anzeigen" : "weiter lesen",
            style: const TextStyle(color: Colors.blue),
          ),
        ),
      ],
    );
  }
}

// 👉 SWIPE HINT

class SwipeHintArrow extends StatefulWidget {
  const SwipeHintArrow({super.key});

  @override
  State<SwipeHintArrow> createState() => _SwipeHintArrowState();
}

class _SwipeHintArrowState extends State<SwipeHintArrow>
    with SingleTickerProviderStateMixin {
  late AnimationController controller;

  @override
  void initState() {
    controller = AnimationController(
      vsync: this,
      duration: const Duration(milliseconds: 800),
    )..repeat(reverse: true);
    super.initState();
  }

  @override
  void dispose() {
    controller.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return FadeTransition(
      opacity: Tween(begin: 0.3, end: 1.0).animate(controller),
      child: SlideTransition(
        position: Tween(
          begin: const Offset(0, 0),
          end: const Offset(0.3, 0),
        ).animate(controller),
        child: const Icon(
          Icons.arrow_forward_ios,
          color: Colors.black54,
        ),
      ),
    );
  }
}