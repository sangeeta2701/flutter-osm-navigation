import 'package:flutter/material.dart';

class ControlButton extends StatelessWidget {
  const ControlButton({super.key, required this.icon,required this.tooltip,required this.onTap, this.color, });
  final IconData icon;
  final String tooltip;
  final VoidCallback onTap;
  final Color? color;

  @override
  Widget build(BuildContext context) {
    return Tooltip(
      message: tooltip,
      child: Material(
        color: Colors.white,
        borderRadius: BorderRadius.circular(12),
        elevation: 3,
        shadowColor: Colors.black26,
        child: InkWell(
          onTap: onTap,
          child: Icon(icon),
        ),
      ),
    );
  }
}