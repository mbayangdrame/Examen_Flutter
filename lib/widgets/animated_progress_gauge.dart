import 'package:flutter/material.dart';

class AnimatedProgressGauge extends StatelessWidget {
  final double value;
  final Color startColor;
  final Color endColor;

  const AnimatedProgressGauge({
    super.key,
    required this.value,
    this.startColor = Colors.lightGreenAccent,
    this.endColor = Colors.greenAccent,
  });

  @override
  Widget build(BuildContext context) {
    return Column(
      children: [
        ClipRRect(
          borderRadius: BorderRadius.circular(10),
          child: LinearProgressIndicator(
            value: value,
            minHeight: 12,
            backgroundColor: Colors.white30,
            valueColor: AlwaysStoppedAnimation<Color>(
              Color.lerp(startColor, endColor, value)!,
            ),
          ),
        ),
        const SizedBox(height: 16),
        Text(
          '${(value * 100).toStringAsFixed(0)}%',
          style: const TextStyle(
            fontSize: 24,
            fontWeight: FontWeight.bold,
            color: Colors.white,
          ),
        ),
      ],
    );
  }
}

