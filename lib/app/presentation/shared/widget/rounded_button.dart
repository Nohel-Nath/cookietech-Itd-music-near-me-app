  
import 'package:music_near_me/app/presentation/styles/dimens.dart';



import 'package:flutter/material.dart';

class RoundedButton extends StatelessWidget {
  final Widget? child;
  final void Function()? onTap;
  final Color? backgroundColor;

  const RoundedButton({
    this.onTap,
    this.child,
    this.backgroundColor,
    super.key,
  });

  @override
  Widget build(BuildContext context) {
    return ElevatedButton(
      style: ButtonStyle(
        // Set background color
        backgroundColor:
            backgroundColor != null
                ? WidgetStateProperty.all<Color>(backgroundColor!)
                : null,
        shadowColor: WidgetStateProperty.all<Color>(Colors.transparent),
        padding: WidgetStateProperty.all<EdgeInsetsGeometry>(
          const EdgeInsets.all(dimen_10), // Adjust values as needed
        ),
        // Set rounded corners
        shape: WidgetStateProperty.all<RoundedRectangleBorder>(
          RoundedRectangleBorder(
            borderRadius: BorderRadius.circular(
              dimen_20,
            ), // Adjust circular value
          ),
        ),
        // // Optional: Set minimum size (e.g., for a consistent size)
        minimumSize: WidgetStateProperty.all<Size>(
          const Size(dimen_40, dimen_40),
        ),
      ),
      onPressed: onTap,
      child: child,
    );
  }
}
