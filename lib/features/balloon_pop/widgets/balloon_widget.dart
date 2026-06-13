import 'dart:math';

import 'package:flutter/material.dart';

class BalloonWidget extends StatefulWidget {
  final VoidCallback onTap;

  const BalloonWidget({super.key, required this.onTap});

  @override
  State<BalloonWidget> createState() => _BalloonWidgetState();
}

class _BalloonWidgetState extends State<BalloonWidget> {
  double top = 500;

  late double leftFactor;
  late Color balloonColor;

  @override
  void initState() {
    super.initState();

    final random = Random();

    leftFactor = random.nextDouble();

    balloonColor = Colors.primaries[random.nextInt(Colors.primaries.length)];

    Future.delayed(const Duration(milliseconds: 300), () {
      if (mounted) {
        setState(() {
          top = -150;
        });
      }
    });
  }

  @override
  Widget build(BuildContext context) {
    final screenWidth = MediaQuery.of(context).size.width;

    final leftPosition = leftFactor * (screenWidth - 90);

    return AnimatedPositioned(
      duration: const Duration(seconds: 6),
      curve: Curves.linear,
      top: top,
      left: leftPosition,
      child: GestureDetector(
        onTap: widget.onTap,
        child: Column(
          mainAxisSize: MainAxisSize.min,
          children: [
            SizedBox(
              width: 80,
              height: 110,
              child: CustomPaint(painter: BalloonPainter(balloonColor)),
            ),
            Container(width: 2, height: 25, color: Colors.grey),
          ],
        ),
      ),
    );
  }
}

class BalloonPainter extends CustomPainter {
  final Color color;

  BalloonPainter(this.color);

  @override
  void paint(Canvas canvas, Size size) {
    final paint = Paint()
      ..color = color
      ..style = PaintingStyle.fill;

    final path = Path();

    // Balloon body
    path.moveTo(size.width / 2, 0);

    path.cubicTo(
      size.width,
      10,
      size.width,
      size.height * 0.7,
      size.width / 2,
      size.height * 0.8,
    );

    path.cubicTo(0, size.height * 0.7, 0, 10, size.width / 2, 0);

    canvas.drawPath(path, paint);

    // Balloon knot
    final knotPaint = Paint()..color = color;

    final knotPath = Path()
      ..moveTo(size.width / 2 - 6, size.height * 0.8)
      ..lineTo(size.width / 2 + 6, size.height * 0.8)
      ..lineTo(size.width / 2, size.height * 0.9)
      ..close();

    canvas.drawPath(knotPath, knotPaint);

    // String
    final stringPaint = Paint()
      ..color = Colors.grey
      ..strokeWidth = 2;

    canvas.drawLine(
      Offset(size.width / 2, size.height * 0.9),
      Offset(size.width / 2, size.height),
      stringPaint,
    );

    // Shine effect
    final shinePaint = Paint()..color = Colors.white.withOpacity(0.5);

    canvas.drawOval(
      Rect.fromLTWH(size.width * 0.25, size.height * 0.15, 12, 22),
      shinePaint,
    );
  }

  @override
  bool shouldRepaint(covariant CustomPainter oldDelegate) {
    return false;
  }
}
