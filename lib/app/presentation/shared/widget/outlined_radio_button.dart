
import 'package:music_near_me/app/utlis/context_ext.dart';



import 'package:flutter/material.dart';

class OutlinedRadioButton extends StatelessWidget {
  final String label;
  final bool selected;
  final VoidCallback onTap;

  const OutlinedRadioButton({
    super.key,
    required this.label,
    required this.selected,
    required this.onTap,
  });

  @override
  Widget build(BuildContext context) {
    final borderColor = selected ? const Color(0xFF003E7E) : Colors.grey.shade400;

    return GestureDetector(
      onTap: onTap,
      child: Container(
        padding: const EdgeInsets.symmetric(horizontal: 20, vertical: 12),
        decoration: BoxDecoration(
          border: Border.all(color: borderColor, width: 1.8),
          borderRadius: BorderRadius.circular(8),
        ),
        child: Row(
          mainAxisSize: MainAxisSize.min,
          children: [
            Icon(
              selected ? Icons.radio_button_checked : Icons.radio_button_off,
              color: borderColor,
            ),
            const SizedBox(width: 8),
            Text(
              label,
              style: context.textTheme.titleMedium?.copyWith(
                fontSize: 16,
                fontWeight: FontWeight.w600,
              ),
            ),
          ],
        ),
      ),
    );
  }
}
