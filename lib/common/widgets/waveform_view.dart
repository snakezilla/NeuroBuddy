import 'package:flutter/material.dart';

class WaveformView extends StatelessWidget {
  const WaveformView({
    super.key,
    required this.level,
    required this.isListening,
  });

  final double level;
  final bool isListening;

  @override
  Widget build(BuildContext context) {
    final constrained = level.clamp(0, 1).toDouble();
    final height = 24 + (constrained * 120);
    return AnimatedContainer(
      duration: const Duration(milliseconds: 120),
      curve: Curves.easeOut,
      width: double.infinity,
      height: 160,
      alignment: Alignment.center,
      child: AnimatedContainer(
        duration: const Duration(milliseconds: 100),
        width: double.infinity,
        margin: const EdgeInsets.symmetric(horizontal: 32),
        decoration: BoxDecoration(
          borderRadius: BorderRadius.circular(16),
          color: isListening ? Colors.blue.shade100 : Colors.grey.shade200,
        ),
        child: Align(
          alignment: Alignment.center,
          child: Container(
            height: height,
            width: double.infinity,
            margin: const EdgeInsets.symmetric(horizontal: 24),
            decoration: BoxDecoration(
              gradient: LinearGradient(
                colors: [Colors.blue.shade300, Colors.blue.shade600],
                begin: Alignment.bottomCenter,
                end: Alignment.topCenter,
              ),
              borderRadius: BorderRadius.circular(24),
            ),
          ),
        ),
      ),
    );
  }
}
