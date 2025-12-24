
import 'package:music_near_me/app/utlis/context_ext.dart';



import 'package:flutter/material.dart';

class YesNoToggle extends StatelessWidget {
  final bool value;
  final ValueChanged<bool> onChanged;

  const YesNoToggle({
    Key? key,
    required this.value,
    required this.onChanged,
  }) : super(key: key);

  @override
  Widget build(BuildContext context) {
    final selectedColor = context.color.primary;
    final borderRadius = BorderRadius.circular(32);

    Widget buildOption(String label, bool selected, VoidCallback onTap, {bool showCheck = false}) {
      return Expanded(
        child: GestureDetector(
          onTap: onTap,
          child: AnimatedContainer(
            duration: const Duration(milliseconds: 250),
            padding: const EdgeInsets.symmetric(horizontal: 12, vertical: 10),
            decoration: BoxDecoration(
              color: selected ? selectedColor : Colors.transparent,
              border: Border.all(color: selectedColor),
              borderRadius: borderRadius,
            ),
            child: Row(
              mainAxisAlignment: MainAxisAlignment.spaceBetween,
              children: [
                Text(
                  label,
                  style: context.textTheme.bodyLarge?.copyWith(
                    color: selected ? Colors.white : selectedColor,
                    fontWeight: FontWeight.w600,
                  ),
                ),
                if (showCheck)
                  const SizedBox(width: 6),
                if (showCheck)
                  Icon(Icons.check_circle, color: context.color.secondary, size: 24),
              ],
            ),
          ),
        ),
      );
    }

    return Padding(
      padding: EdgeInsets.symmetric(horizontal: 24),
      child: Row(
        children: [
          buildOption("No", !value, () => onChanged(false), showCheck: !value),
          const SizedBox(width: 8),
          buildOption("Yes", value, () => onChanged(true), showCheck: value),
        ],
      ),
    );
  }
}