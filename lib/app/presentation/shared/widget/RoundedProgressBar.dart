import 'package:flutter/material.dart';

class RoundedProgressBar extends StatelessWidget {
  final double progress; // 0.0 to 1.0

  const RoundedProgressBar({super.key, required this.progress});

  @override
  Widget build(BuildContext context) {
    return SizedBox(
      height: 12,
      width: double.infinity,
      child: Stack(
        children: [
          // Background
          Container(
            decoration: BoxDecoration(
              color: Colors.grey.shade200,
              borderRadius: BorderRadius.circular(6),
            ),
          ),
          // Foreground progress
          Align(
            alignment: Alignment.centerLeft,
            child: FractionallySizedBox(
              widthFactor: progress.clamp(0.0, 1.0),
              child: Container(
                decoration: BoxDecoration(
                  color: const Color(0xFF003E7E),
                  borderRadius: BorderRadius.circular(6), // Rounded even on partial fill
                ),
              ),
            ),
          ),
        ],
      ),
    );
  }
}
