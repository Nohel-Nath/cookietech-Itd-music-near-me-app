
import 'package:music_near_me/app/presentation/styles/dimens.dart';
import 'package:music_near_me/app/utlis/context_ext.dart';



import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';

class OtpWidget extends StatefulWidget {
  final int otpLength;
  final void Function(String, bool)? onChanged;
  final void Function(int index, String value)? onOtpValueChanged;
  final List<String>? otpValues;
  final Color Function(int index, bool isFilled)? getBorderColor;

  const OtpWidget({
    super.key,
    this.otpLength = 4,
    this.onChanged,
    this.onOtpValueChanged,
    this.otpValues,
    this.getBorderColor,
  });

  @override
  State<OtpWidget> createState() => _OtpWidgetState();
}


class _OtpWidgetState extends State<OtpWidget> {
  late final List<TextEditingController> otpControllers;
  late final List<FocusNode> focusNodes;

  String get otpValue => otpControllers.map((c) => c.text).join();

  bool get isComplete => otpControllers.every((c) => c.text.isNotEmpty);

  @override
  void initState() {
    super.initState();
    otpControllers = List.generate(widget.otpLength, (_) => TextEditingController());
    focusNodes = List.generate(widget.otpLength, (_) => FocusNode());
    
    // Initialize controllers with provided values if available
    if (widget.otpValues != null) {
      for (int i = 0; i < widget.otpLength && i < widget.otpValues!.length; i++) {
        otpControllers[i].text = widget.otpValues![i];
      }
    }
  }

  @override
  void didUpdateWidget(OtpWidget oldWidget) {
    super.didUpdateWidget(oldWidget);
    
    // Update controllers if otpValues changed
    if (widget.otpValues != null) {
      for (int i = 0; i < widget.otpLength && i < widget.otpValues!.length; i++) {
        if (otpControllers[i].text != widget.otpValues![i]) {
          otpControllers[i].text = widget.otpValues![i];
        }
      }
    }
  }

  @override
  void dispose() {
    for (final controller in otpControllers) {
      controller.dispose();
    }
    for (final node in focusNodes) {
      node.dispose();
    }
    super.dispose();
  }

  void onOtpChanged(int index, String value) {
    if (value.isNotEmpty && index < widget.otpLength - 1) {
      focusNodes[index + 1].requestFocus();
    } else if (value.isEmpty) {
      if (otpControllers[index].text.isNotEmpty) {
        otpControllers[index].clear();
        focusNodes[index].requestFocus();
      } else if (index > 0) {
        focusNodes[index - 1].requestFocus();
      }
    }
    
    // Notify parent widget about the change
    widget.onOtpValueChanged?.call(index, value);
    
    if (isComplete) {
      for (final node in focusNodes) {
        node.unfocus();
      }
    }
    
    // Call the original onChanged callback for backward compatibility
    if (widget.onChanged != null) {
      widget.onChanged!(otpValue, isComplete);
    }
  }


  @override
  Widget build(BuildContext context) {
    return Row(
      mainAxisAlignment: MainAxisAlignment.spaceBetween,
      children: List.generate(widget.otpLength, (index) {
        final isFilled = otpControllers[index].text.isNotEmpty;
        
        Color borderColor;
        if (widget.getBorderColor != null) {
          borderColor = widget.getBorderColor!(index, isFilled);
        } else {
          // Default border color logic
          if (isFilled) {
            borderColor = context.color.primary;
          } else {
            borderColor = context.color.surfaceDim;
          }
        }
        
        return Container(
          width: dimen_64.w,
          height: dimen_64.w,
          decoration: BoxDecoration(
            borderRadius: BorderRadius.circular(dimen_12.r),
            boxShadow: [
              BoxShadow(
                color: (Color.lerp(context.color.primary, Colors.white, 0.3) ?? context.color.primary).withValues(alpha: 0.2),
                blurRadius: 8,
                offset: const Offset(0, 2),
              ),
              BoxShadow(
                color: (Color.lerp(context.color.primary, Colors.white, 0.3) ?? context.color.primary).withValues(alpha: 0.1),
                blurRadius: 16,
                offset: const Offset(0, 4),
              ),
            ],
          ),
          child: TextField(
            controller: otpControllers[index],
            focusNode: focusNodes[index],
            keyboardType: TextInputType.number,
            textAlign: TextAlign.center,
            style: context.textTheme.headlineLarge?.copyWith(
              fontWeight: FontWeight.bold,
            ),
            maxLength: 1,
            decoration: InputDecoration(
              fillColor: context.color.surfaceDim,
              filled: true,
              counterText: '',
              border: OutlineInputBorder(
                borderRadius: BorderRadius.circular(dimen_12.r),
                borderSide: BorderSide(color: borderColor),
              ),
              enabledBorder: OutlineInputBorder(
                borderRadius: BorderRadius.circular(dimen_12.r),
                borderSide: BorderSide(color: borderColor),
              ),
              focusedBorder: OutlineInputBorder(
                borderRadius: BorderRadius.circular(dimen_12.r),
                borderSide: BorderSide(color: borderColor, width: dimen_2),
              ),
            ),
            onChanged: (value) {
              onOtpChanged(index, value);
            },
          ),
        );
      }),
    );
  }
}
