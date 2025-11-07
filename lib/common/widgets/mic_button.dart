import 'package:flutter/material.dart';

class MicButton extends StatelessWidget {
  const MicButton({
    super.key,
    required this.isActive,
    required this.isSpeaking,
    required this.onPressed,
  });

  final bool isActive;
  final bool isSpeaking;
  final VoidCallback onPressed;

  @override
  Widget build(BuildContext context) {
    final color = isActive
        ? Colors.blueAccent
        : isSpeaking
        ? Colors.orange
        : Colors.grey.shade400;

    return GestureDetector(
      onTap: onPressed,
      child: AnimatedContainer(
        duration: const Duration(milliseconds: 200),
        width: 160,
        height: 160,
        decoration: BoxDecoration(
          shape: BoxShape.circle,
          color: color,
          boxShadow: [
            if (isActive)
              BoxShadow(
                color: Colors.blueAccent.withAlpha((0.4 * 255).round()),
                blurRadius: 24,
                spreadRadius: 6,
              ),
          ],
        ),
        child: Icon(
          isActive ? Icons.hearing : Icons.mic,
          size: 64,
          color: Colors.white,
        ),
      ),
    );
  }
}
