import 'dart:async';
import 'package:flutter/material.dart';
import 'main_page.dart';

class LoaderPage extends StatefulWidget {
  const LoaderPage({super.key});

  @override
  State<LoaderPage> createState() => _LoaderPageState();
}

class _LoaderPageState extends State<LoaderPage>
    with SingleTickerProviderStateMixin {
  late final AnimationController _controller;
  late final Animation<double> _thickness;

  @override
  void initState() {
    super.initState();

    _controller = AnimationController(
      vsync: this,
      duration: const Duration(milliseconds: 1200),
    );

    _thickness = Tween<double>(begin: 0, end: 2000).animate(
      CurvedAnimation(parent: _controller, curve: Curves.easeInOut),
    );

    Timer(const Duration(seconds: 2), () {
      _controller.forward();
    });

    _controller.addStatusListener((status) {
      if (status == AnimationStatus.completed) {
        Navigator.pushReplacement(
          context,
          MaterialPageRoute(builder: (_) => const MainPage()),
        );
      }
    });
  }

  @override
  void dispose() {
    _controller.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: AnimatedBuilder(
        animation: _controller,
        builder: (context, child) {
          return CustomPaint(
            painter: DiagonalPainter(_thickness.value),
            child: Container(),
          );
        },
      ),
    );
  }
}

class DiagonalPainter extends CustomPainter {
  final double thickness;

  DiagonalPainter(this.thickness);

  @override
  void paint(Canvas canvas, Size size) {
    final rect = Offset.zero & size;

    final gradient = LinearGradient(
      begin: Alignment.topLeft,
      end: Alignment.bottomRight,
      colors: [
        Colors.teal.shade400,
        Colors.blue.shade900,
      ],
    );

    final paintBackground = Paint()
      ..shader = gradient.createShader(rect);

    canvas.drawRect(rect, paintBackground);

    final paintLine = Paint()
      ..color = Colors.white;

    final path = Path()
      ..moveTo(0, 0)
      ..lineTo(size.width, size.height)
      ..lineTo(size.width, size.height + thickness)
      ..lineTo(0, thickness)
      ..close();

    canvas.drawPath(path, paintLine);
  }

  @override
  bool shouldRepaint(covariant DiagonalPainter oldDelegate) =>
      oldDelegate.thickness != thickness;
}