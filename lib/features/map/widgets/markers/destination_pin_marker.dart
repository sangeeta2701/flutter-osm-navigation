import 'package:flutter/material.dart';
import 'package:flutter_animate/flutter_animate.dart';

class DestinationPinMarker extends StatelessWidget {
  const DestinationPinMarker({super.key});

  @override
  Widget build(BuildContext context) {
    return Column(
      mainAxisSize: MainAxisSize.min,
      children: [
        Container(
          width: 36,
          height: 36,
          decoration: BoxDecoration(
            color: Colors.red,
            shape: BoxShape.circle,
            border: Border.all(color: Colors.white, width: 3),
            boxShadow: [BoxShadow(
              color: Colors.red.withAlpha(100),
              blurRadius: 8,
              spreadRadius: 2
            )]
          ),
          child: Icon(Icons.place_rounded,size: 18,color: Colors.white,),
        ),
        CustomPaint(size: Size(10, 8),painter: _PinTailPainter(),)
      ],
    ).animate().scale(begin: Offset(0.4, 0.4),
    duration: 300.ms,
    curve: Curves.elasticOut);
  }
}


class _PinTailPainter extends CustomPainter{
  @override
  void paint(Canvas canvas, Size size){
    final paint = Paint()
    ..color = Color(0xffe53935)
    ..style = PaintingStyle.fill;

    final path = Path()
    ..moveTo(0, 0)
    ..lineTo(size.width, 0)
    ..lineTo(size.width/2, size.height)
    ..close();

    canvas.drawPath(path, paint);
  }

  @override
  bool shouldRepaint(covariant CustomPainter oldDelegate) =>false;
}