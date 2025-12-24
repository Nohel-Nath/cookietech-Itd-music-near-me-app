
import 'package:music_near_me/app/presentation/shared/widget/rounded_button.dart' show RoundedButton;
import 'package:flutter/material.dart';
class RoundedCloseButton extends StatelessWidget {
  final void Function()? onTap;

  const RoundedCloseButton({
    this.onTap,
    super.key,
  });

  @override
  Widget build(BuildContext context) {
    return RoundedButton(
      backgroundColor: Colors.grey,
      onTap: onTap,
      child: const Icon(
        Icons.close,
        color: Colors.black,
      ),
    );
  }
}
