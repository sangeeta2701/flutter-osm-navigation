import 'package:flutter/material.dart';
import 'package:latlong2/latlong.dart';

class NavigationMarker extends StatelessWidget {
  const NavigationMarker({super.key, this.bearing = 0});
  final double bearing;

  @override
  Widget build(BuildContext context) {
    return Transform.rotate(
      angle: bearing * pi / 180,
      child: Container(
        width: 32,
        height: 32,
        decoration: BoxDecoration(
          color: Color(0xff00bcd4),
          shape: BoxShape.circle,
          border: Border.all(color: Colors.white, width: 3),
          boxShadow: [
            BoxShadow(
              color: Colors.lightBlueAccent.withAlpha(125),
              blurRadius: 10,
              spreadRadius: 2,
            ),
          ],
        ),
        child: Icon(Icons.navigation_rounded, size: 18, color: Colors.white),
      ),
    );
  }
}
